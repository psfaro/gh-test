# Repository instructions for GitHub Copilot  (Q89, Q39 statement 3)

This is a small Python 3.12 repository used for GH-600 practice labs.

## Build, test and validate before every change
- Run the tests: `python -m unittest discover -s tests -v`
- Do not open or update a pull request while tests fail.

## Rules
- Fix the underlying code when a check fails. Never edit files under `.github/workflows/`
  to skip, disable or weaken a check (Q90).
- Keep changes small and add a unit test for every bug fix.

## Code review guidance (applies to Copilot code review too)
- Flag any division, file or network call that lacks error handling.
