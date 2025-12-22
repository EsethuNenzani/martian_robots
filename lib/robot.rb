require_relative "action_factory"

class Robot
  attr_accessor :x, :y, :geo_direction, :lost, :surface

  def initialize(x, y, geo_direction, surface)
    @x = x
    @y = y
    @geo_direction = geo_direction
    @surface = surface
    @lost = false
  end

  def move_forward
    return if @lost

    x_change, y_change = @geo_direction.step_offset
    new_x = @x + x_change
    new_y = @y + y_change

    unless @surface.position_is_valid?(new_x, new_y)
      unless @surface.has_scent?(@x, @y)
        @surface.add_scent(@x, @y)
        @lost = true
      end
      return
    end

    @x = new_x
    @y = new_y
  end


def execute_instructions(instructions)
  instructions.each_char do |instruction|
    if @lost
      break
    end

    action = ActionFactory.get_action(instruction)
    # Execute the action on this robot
    action.call(self)
  end
end


  def print_position
    result = "#{@x} #{@y} #{@geo_direction}"
    result += " LOST" if @lost
    result
  end

  def lost?
    @lost
  end
end
