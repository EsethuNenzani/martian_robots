require_relative "surface"
require_relative "robot"
require_relative "geo_direction"

# Main class
class MartianRobotRunner
  def self.run_robot(input_text)
    surface, robots = parse_input(input_text)

    robots.map do |robot_data|
      robot = Robot.new(
        robot_data[:x],
        robot_data[:y],
        robot_data[:direction],
        surface
      )

      robot.execute_instructions(robot_data[:instructions])
      robot.print_position
    end.join("\n")
  end

  def self.parse_input(input_text)
    lines = input_text.lines.map(&:strip).reject(&:empty?)

    surface = build_surface(lines.first)
    robots  = build_robots(lines.drop(1))

    [ surface, robots ]
  end

  def self.build_surface(line)
    max_x, max_y = line.split.map(&:to_i)
    Surface.new(max_x, max_y)
  end

  def self.build_robots(lines)
    robots = []

    lines.each_slice(2) do |position_line, instruction_line|
      robots << parse_robot(position_line, instruction_line)
    end

    robots
  end

  def self.parse_robot(position_line, instruction_line)
    x, y, orientation = position_line.split

    {
      x: x.to_i,
      y: y.to_i,
      direction: GeoDirection.new(orientation),
      instructions: instruction_line || ""
    }
  end
end
