# frozen_string_literal: true

require 'spec_helper'
require 'geo_direction'

RSpec.describe GeoDirection do
  describe '#initialize' do
    it 'creates a geo_direction with valid value' do
      geo_direction = GeoDirection.new(:N)
      expect(geo_direction.value).to eq(:N)
    end

    it 'raises error for invalid direction' do
      expect { GeoDirection.new(:X) }.to raise_error(ArgumentError, /Invalid direction/)
    end

    it 'accepts string direction and converts to symbol' do
      geo_direction = GeoDirection.new('N')
      expect(geo_direction.value).to eq(:N)
    end
  end

  describe '#turn_left' do
    it 'North to West' do
      expect(GeoDirection.new(:N).turn_left.value).to eq(:W)
    end

    it 'West to South' do
      expect(GeoDirection.new(:W).turn_left.value).to eq(:S)
    end

    it 'South to East' do
      expect(GeoDirection.new(:S).turn_left.value).to eq(:E)
    end

    it 'East to North' do
      expect(GeoDirection.new(:E).turn_left.value).to eq(:N)
    end
  end

  describe '#turn_right' do
    it 'North to East' do
      expect(GeoDirection.new(:N).turn_right.value).to eq(:E)
    end

    it 'East to South' do
      expect(GeoDirection.new(:E).turn_right.value).to eq(:S)
    end

    it 'South to West' do
      expect(GeoDirection.new(:S).turn_right.value).to eq(:W)
    end

    it 'West to North' do
      expect(GeoDirection.new(:W).turn_right.value).to eq(:N)
    end

    it 'returns a new GeoDirection object' do
      north = GeoDirection.new(:N)
      east = north.turn_right
      expect(east).to be_a(GeoDirection)
      expect(east.value).not_to eq(north.value)
    end
  end
end
