# frozen_string_literal: true

require "rails_helper"

RSpec.describe MartianRobotRunner do
  describe ".run_robot" do
    it "returns the final position for a single robot" do
      input = <<~INPUT
        5 3
        1 1 E
        RFRFRFRF
      INPUT

      result = MartianRobotRunner.run_robot(input)

      expect(result).to eq("1 1 E")
    end

    it "marks the robot as LOST when it falls off the grid" do
      input = <<~INPUT
        5 3
        3 2 N
        FFFF
      INPUT

      result = MartianRobotRunner.run_robot(input)

      expect(result).to eq("3 3 N LOST")
    end
  end
end
