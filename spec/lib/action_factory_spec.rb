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
end
