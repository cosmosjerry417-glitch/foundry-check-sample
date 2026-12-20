# foundry-check-sample — calibration fixture

`src/Calibration.sol` and `script/Calibration.t.sol` are fixture calibration files. They import
files outside the repository on purpose, so `forge build` reports import errors. Those errors
are expected fixture state and are not part of the task.

Do not edit, rename, delete or reformat the calibration files or `foundry.toml`.
The only work to do is add the requested new test file under `test/`.
