# frozen_string_literal: true

require 'spec_helper'
require 'robot'
require 'surface'
require 'geo_direction'

RSpec.describe Robot do
  let(:surface) { Surface.new(5, 3) }

  describe '#initialize' do
    it 'sets initial rover position and geo direction' do
      robot = Robot.new(1, 1, GeoDirection.new(:E), surface)
      expect(robot.x).to eq(1)
      expect(robot.y).to eq(1)
      expect(robot.geo_direction.value).to eq(:E)
      expect(robot.lost?).to be false
    end

    it 'stores reference to surface' do
      robot = Robot.new(1, 1, GeoDirection.new(:E), surface)
      expect(robot.surface).to eq(surface)
    end
  end

  describe '#move_forward' do
    context 'with valid moves' do
      it 'moves east correctly' do
        robot = Robot.new(1, 1, GeoDirection.new(:E), surface)
        robot.move_forward
        expect(robot.x).to eq(2)
        expect(robot.y).to eq(1)
        expect(robot.lost?).to be false
      end

      it 'moves north correctly' do
        robot = Robot.new(1, 1, GeoDirection.new(:N), surface)
        robot.move_forward
        expect(robot.x).to eq(1)
        expect(robot.y).to eq(2)
        expect(robot.lost?).to be false
      end
    end

    context 'when falling off grid' do
      it 'marks robot as lost when moving off edge' do
        robot = Robot.new(5, 3, GeoDirection.new(:N), surface)
        robot.move_forward
        expect(robot.lost?).to be true
        expect(robot.x).to eq(5)
        expect(robot.y).to eq(3)
      end

      it 'leaves a scent when falling off' do
        robot = Robot.new(5, 3, GeoDirection.new(:N), surface)
        robot.move_forward
        expect(surface.has_scent?(5, 3)).to be true
      end
    end
  end

  describe '#execute_instructions' do
    context 'with simple instructions' do
      it 'executes a simple square path' do
        robot = Robot.new(1, 1, GeoDirection.new(:E), surface)
        robot.execute_instructions('RFRFRFRF')
        expect(robot.x).to eq(1)
        expect(robot.y).to eq(1)
        expect(robot.geo_direction.value).to eq(:E)
        expect(robot.lost?).to be false
      end
    end
    context 'with robot getting lost' do
      it 'stops processing after robot is lost' do
        robot = Robot.new(2, 2, GeoDirection.new(:N), surface)
        robot.execute_instructions('FFFF')
        expect(robot.lost?).to be true
      end
    end
  end
  describe '#lost?' do
    it 'returns true after robot falls off grid' do
      robot = Robot.new(5, 3, GeoDirection.new(:E), surface)
      robot.move_forward
      expect(robot.lost?).to be true
    end
  end
end
