class ActionFactory
  # Map instruction letters to lambda actions
  ACTIONS = {
    "L" => ->(robot) { robot.geo_direction = robot.geo_direction.turn_left },
    "R" => ->(robot) { robot.geo_direction = robot.geo_direction.turn_right },
    "F" => ->(robot) { robot.move_forward }
  }.freeze

  def self.get_action(instruction)
    action = ACTIONS[instruction]

    if action.nil?
      raise ArgumentError, "Unknown instruction: #{instruction}"
    end

    action
  end

  # Register a new action dynamically
  def self.register_action(letter, lambda_action)
    ACTIONS[letter] = lambda_action
  end
end
