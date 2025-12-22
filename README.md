# Martian Robots

This application simulates robots moving on a Martian grid. Each robot follows a sequence of instructions and may become **LOST** if it moves off the grid.

---

## Usage

The program is designed to be run via the Rails console.

### Start the Rails console

1. Type in your input in the console like this:
```
input = <<~INPUT
  5 3
  1 1 E
  RFRFRFRF
  3 2 N
  FFFF
INPUT
```

2. and then call the main class with your input to print out the output like so:

```
output = MartianRobotRunner.run_robot(input)
puts output
``` 


