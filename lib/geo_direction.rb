class GeoDirection
  VALID_DIRECTIONS = [ :N, :E, :S, :W ].freeze

  attr_reader :value

  def initialize(value)
    @value = value.to_sym
    unless VALID_DIRECTIONS.include?(@value)
      raise ArgumentError, "Invalid direction: #{value}"
    end
  end

  def turn_left
    case @value
    when :N then GeoDirection.new(:W)
    when :W then GeoDirection.new(:S)
    when :S then GeoDirection.new(:E)
    when :E then GeoDirection.new(:N)
    end
  end

  def turn_right
    case @value
    when :N then GeoDirection.new(:E)
    when :E then GeoDirection.new(:S)
    when :S then GeoDirection.new(:W)
    when :W then GeoDirection.new(:N)
    end
  end

  def step_offset
    case @value
    when :N then [ 0, 1 ]
    when :E then [ 1, 0 ]
    when :S then [ 0, -1 ]
    when :W then [ -1, 0 ]
    end
  end

  def to_s
    @value.to_s
  end

  def ==(other)
    other.is_a?(GeoDirection) && @value == other.value
  end
end
