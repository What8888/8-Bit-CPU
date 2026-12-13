# Simulation

From the project root in Linux or WSL with Python 3, GNU Make and Icarus Verilog installed, run the following commands.

```sh
python3 -m venv .venv
source .venv/bin/activate
python -m pip install -r test/requirements.txt
(cd test && make)
```

For the VS Code test task, make sure cocotb-config is on the PATH inherited by VS Code. If using a virtual environment, you can run the shell commands above directly in the integrated terminal.

The initial test checks only the template adder (20 + 30 = 50). Replace it when integrating the CPU. Test individual blocks, a four-instruction program with dependencies, then SPI load, execute and readback with independent clock phases. Compare the returned bytes with expected register values.
