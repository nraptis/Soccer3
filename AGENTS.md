# Project workflow

- Keep edits within the tests. Soccer3 and all other files outside the tests are frozen unless the user explicitly requests an override.
- Use braces for every C/C++/Objective-C control-flow body, including single-statement `if`, `else`, `for`, and `while` bodies.
- Do not add or expand tests unless the user explicitly asks for them.
- This project uses intentional human verification. Do not introduce a conventional automated unit-testing workflow. Use build checks and the human-readable diagnostics or benchmarks requested by the user.
- A requested application benchmark such as `QBTests` is a human-facing diagnostic, not an invitation to add automated tests or correctness suites.
- Do not fully read files in `Scramble/Expander/Family`. Treat them as generic RNG implementations and inspect their use in `Soccer3.hpp/cpp` instead.
