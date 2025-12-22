class Surface
  attr_reader :max_x, :max_y

  def initialize(max_x, max_y)
    @max_x = max_x
    @max_y = max_y
    @scents = []
  end

  def position_is_valid?(x, y)
    x_is_valid = (x >= 0 && x <= max_x)
    y_is_valid = (y >= 0 && y <= max_y)
    x_is_valid && y_is_valid
  end

  def has_scent?(x, y)
    @scents.include?([ x, y ])
  end

  def add_scent(x, y)
    position = [ x, y ]
    unless has_scent?(x, y)
      @scents << position
    end
  end
end
