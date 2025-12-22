require 'spec_helper'
require 'surface'

RSpec.describe Surface do
  let(:surface) { Surface.new(5, 5) }

  describe '#initialize' do
    it 'sets maximum x and y coordinates' do
      expect(surface.max_x).to eq(5)
      expect(surface.max_y).to eq(5)
    end
  end

  describe '#position_is_valid?' do
    context 'when position is within bounds' do
      it 'returns true for default position' do
        expect(surface.position_is_valid?(0, 0)).to be true
      end

      it 'returns true for maximum bounds' do
        expect(surface.position_is_valid?(5, 5)).to be true
      end
    end

    context 'when  position is out of bounds' do
      it 'returns false for negative position' do
        expect(surface.position_is_valid?(-1, 0)).to be false
      end

      it 'returns false for y-axis when beyond maximum' do
        expect(surface.position_is_valid?(5, 6)).to be false
      end
    end
  end

  describe 'scent tracking' do
    it 'tracks scent after adding' do
      surface.add_scent(3, 3)
      expect(surface.has_scent?(3, 3)).to be true
    end
  end
end
