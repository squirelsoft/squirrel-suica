# squirrel-suica

Squirrelsoft Suica reader **and** debug analyzer in one repository.

- Consumer reader: `squirrelsuica/` (Android applicationId `works.squirrel.suica`)
- Debug analyzer: `squirrelsuica-analysis/` (Android applicationId `works.squirrel.suicaanalysis`)
- Analyzer `--history` uses the shared parser at `../squirrelsuica/felica_parse.py`
- Shared cores (pinned): https://github.com/squirelsoft/squirrel-core (`sqfelica`)
- Suite hub: https://github.com/squirelsoft/squirrelsoft
- License: [LICENSE](LICENSE)

```bash
make -C squirrelsuica test
make -C squirrelsuica-analysis test
```
