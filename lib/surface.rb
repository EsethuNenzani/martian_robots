class Surface
  attr_reader :max_x, :max_y

  def initialize(max_x, max_y)
    @max_x = max_x
    @max_y = max_y
    @scents = []
  end

  def position_is_valid?(x, y)
     x >= 0 && x <= max_x && y >= 0 && y <= max_y
  end

  def has_scent?(x, y)
    @scents.include?([ x, y ])
  end

  def add_scent(x, y)
  @scents << [ x, y ] unless has_scent?(x, y)
  end
end
