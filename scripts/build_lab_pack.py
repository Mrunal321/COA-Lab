#!/usr/bin/env python3
"""Package the handout, independent activities, and local simulation tools."""
from pathlib import Path
import zipfile

ROOT = Path(__file__).resolve().parents[1]
DESTINATION = ROOT / 'handout' / 'FDP_Online_Lab_Pack.zip'


def main():
    required = ['README.md', '.gitignore',
                'handout/FDP_Online_Verilog_Lab.tex',
                'handout/FDP_Online_Verilog_Lab.pdf']
    files = [ROOT / name for name in required]
    for folder, patterns in [('online_lab', ['*.sv', '*.md', '*.json']),
                             ('scripts', ['*.py']), ('verilog', ['*.v']),
                             ('demo', ['*.md', '*.pdf']),
                             ('vivado_lab_02', ['*.md', '*.v', '*.tcl', '*.xdc', '*.tex', '*.pdf'])]:
        for pattern in patterns:
            files.extend((ROOT / folder).rglob(pattern))
    files.extend(ROOT / name for name in ['handout/COA_Lab_Work.tex',
                                          'handout/COA_Lab_Work.pdf'])
    if not all(path.is_file() for path in files):
        raise SystemExit('Missing required file; compile the PDF handout before packaging.')
    # Fixed timestamps and sorted members make repeated packaging reproducible.
    with zipfile.ZipFile(DESTINATION, 'w', compression=zipfile.ZIP_DEFLATED) as archive:
        for path in sorted(set(files)):
            info = zipfile.ZipInfo(path.relative_to(ROOT).as_posix(), (2026, 1, 1, 0, 0, 0))
            info.compress_type = zipfile.ZIP_DEFLATED
            info.external_attr = 0o100644 << 16
            archive.writestr(info, path.read_bytes())
    print(f'Created {DESTINATION} ({len(set(files))} files)')


if __name__ == '__main__':
    main()
