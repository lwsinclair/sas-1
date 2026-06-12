# Jenner compatibility tests

This directory was added by a pull request from the
[Jenner](https://jenneranalytics.com) project. Each `tNNN_*` subdirectory
holds a small SAS bundle derived from `xioabai.sas` in this repository. The
goal is simply to show that Jenner — a SAS-compatible engine — runs your
code and produces the results you'd expect.

## What's in here

```
jenner-check/
├── README.md            # this file
├── run_jenner.sh        # mac/linux runner
├── run_jenner.bat       # windows runner (single-file mode)
├── run_jenner.sas       # SAS-side runner
└── tNNN_<name>/
    ├── script.sas       # the SAS under test (from xioabai.sas)
    ├── autoexec.sas     # options obs=100;
    ├── expected.json    # stable fields pinned from a passing run
    ├── expected/        # log.txt + output.txt + files.md snapshot
    └── meta.json        # provenance (source file, commit, notes)
```

## How to run it

From inside `jenner-check/`:

```bash
./run_jenner.sh --all          # run every bundle, print a pass/fail summary
./run_jenner.sh t001_substrn_idcard   # run just one
./run_jenner.sh --list         # list the bundles
```

Each bundle concatenates `autoexec.sas` and `script.sas` and submits them
to the Jenner API. The runner needs only `bash` and `curl` (both ship with
macOS 12+ and every mainstream Linux). On Windows, use `run_jenner.bat` or
WSL.

You can also paste any `script.sas` into the hosted workspace at
[jenneranalytics.com](https://jenneranalytics.com) and run it there.
