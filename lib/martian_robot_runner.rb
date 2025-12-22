require_relative "surface"
require_relative "robot"
require_relative "geo_direction"

# Main class
class MartianRobotRunner
  def self.parse_input(input_text)
    lines = input_text.strip.split("\n").map(&:strip).reject(&:empty?)

    # Parse grid dimensions
    max_x, max_y = lines[0].split.map(&:to_i)
    surface = Surface.new(max_x, max_y)

    # Parse robot configurations
    robots_config = []
    i = 1
    while i < lines.length
      # Parse position and orientation
      parts = lines[i].split
      x, y, orientation = parts[0].to_i, parts[1].to_i, parts[2]

      # Parse instructions
      instructions = i + 1 < lines.length ? lines[i + 1] : ""

      robots_config << [ x, y, GeoDirection.new(orientation), instructions ]
      i += 2
    end

    [ surface, robots_config ]
  end

  def self.solve(input_text)
    surface, robots_config = parse_input(input_text)

    results = []
    robots_config.each do |x, y, geo_direction, instructions|
      robot = Robot.new(x, y, geo_direction, surface)
      robot.execute_instructions(instructions)
      results << robot.print_position
    end

    results.join("\n")
  end
end
