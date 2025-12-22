# frozen_string_literal: true

require 'spec_helper'
require 'action_factory'
require 'geo_direction'
require 'surface'
require 'robot'

RSpec.describe ActionFactory do
  let(:surface) { Surface.new(5, 3) }

  describe '.get_action' do
    it 'returns a lambda that executes the correct action' do
      robot = Robot.new(2, 2, GeoDirection.new(:N), surface)

      left_action = ActionFactory.get_action('L')
      left_action.call(robot)
      expect(robot.geo_direction.value).to eq(:W)

      right_action = ActionFactory.get_action('R')
      right_action.call(robot)
      expect(robot.geo_direction.value).to eq(:N)

      forward_action = ActionFactory.get_action('F')
      forward_action.call(robot)
      expect(robot.y).to eq(3)
    end

    it 'raises error for unknown instruction' do
      expect { ActionFactory.get_action('X') }.to raise_error(ArgumentError, /Unknown instruction/)
    end
  end

  # describe '.register_action' do
  #   it 'allows registering new lambda actions' do
  #     backward_action = lambda { |robot|
  #       dx, dy = robot.geo_direction.delta
  #       new_x = robot.x - dx
  #       new_y = robot.y - dy
  #       if robot.grid.valid_position?(new_x, new_y)
  #         robot.x = new_x
  #         robot.y = new_y
  #       end
  #     }

  #     ActionFactory.register_action('B', backward_action)

  #     robot = Robot.new(2, 2, GeoDirection.new(:E), surface)
  #     action = ActionFactory.get_action('B')
  #     action.call(robot)

  #     expect(robot.x).to eq(1)
  #     expect(robot.y).to eq(2)
  #   end
  # end
end
