#!/usr/bin/env python3
"""Compile one independent design/testbench pair at a time and require its PASS."""
from pathlib import Path
import argparse
import json
import shutil
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]


def run_activity(activity):
    output = ROOT / 'build' / activity['id']
    output.mkdir(parents=True, exist_ok=True)
    source = ROOT / 'online_lab' / activity['folder']
    executable = output / 'simulation.vvp'
    # Remove the old waveform so a failed run cannot leave a misleading result.
    (output / 'dump.vcd').unlink(missing_ok=True)
    commands = [
        ['iverilog', '-g2012', '-Wall', '-s', 'tb', '-o', str(executable),
         str(source / 'design.sv'), str(source / 'testbench.sv')],
        ['vvp', str(executable)],
    ]
    logs = []
    status = 'PASS'
    reason = ''
    for command in commands:
        logs.append('$ ' + ' '.join(command) + '\n')
        try:
            result = subprocess.run(command, cwd=output, text=True,
                                    stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                                    timeout=30)
        except subprocess.TimeoutExpired:
            status, reason = 'FAIL', 'simulation/compilation exceeded 30 seconds'
            break
        logs.append(result.stdout)
        if result.returncode != 0:
            status, reason = 'FAIL', f'{command[0]} exited with {result.returncode}'
            break
    log = '\n'.join(logs)
    if status == 'PASS' and activity['pass_message'] not in result.stdout.splitlines():
        status, reason = 'FAIL', 'expected final PASS message is missing'
    waveform = output / 'dump.vcd'
    if status == 'PASS' and (not waveform.is_file() or waveform.stat().st_size == 0):
        status, reason = 'FAIL', 'waveform is missing or empty'
    (output / 'simulation.log').write_text(log + ('\n' + reason if reason else ''))
    print(f"{status}: {activity['title']} ({activity['checks']} checks)")
    if reason:
        print(f'  {reason}; see {output / "simulation.log"}')
    return dict(activity=activity['id'], status=status, reason=reason,
                checks=activity['checks'] if status == 'PASS' else None,
                log=str((output / 'simulation.log').relative_to(ROOT)),
                waveform=str(waveform.relative_to(ROOT)))


def main():
    activities = json.loads((ROOT / 'online_lab' / 'activities.json').read_text())
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument('--list', action='store_true', help='list activities without running tools')
    mode.add_argument('--activity', choices=[a['id'] for a in activities], help='run one activity')
    mode.add_argument('--all', action='store_true', help='run every activity (also the default)')
    args = parser.parse_args()
    if args.list:
        for a in activities:
            print(f"{a['id']:<21} {a['title']}")
        return 0
    missing = [tool for tool in ['iverilog', 'vvp'] if shutil.which(tool) is None]
    if missing:
        parser.error('Missing ' + ', '.join(missing) + '. Install Icarus Verilog, or use EDA Playground.')
    selected = [a for a in activities if args.activity is None or a['id'] == args.activity]
    results = [run_activity(a) for a in selected]
    report = dict(scope='Functional RTL simulation with Icarus Verilog; not FPGA timing or board validation',
                  results=results)
    (ROOT / 'build' / 'simulation_results.json').write_text(json.dumps(report, indent=2) + '\n')
    return 0 if all(a['status'] == 'PASS' for a in results) else 1


if __name__ == '__main__':
    sys.exit(main())
