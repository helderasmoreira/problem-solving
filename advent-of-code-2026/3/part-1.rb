require 'pry-byebug'

$map = File.readlines('puzzle.input', chomp: true).map { |line| line.split('') }
$column_size = $map.first.size

def has_square?(line_i, column_i, size)
  return false if line_i + size >= $map.size
  return false if column_i + size >= $column_size

  $map[line_i][column_i] == '#' &&
    $map[line_i + size][column_i] == '#' &&
    $map[line_i][column_i + size] == '#' &&
    $map[line_i + size][column_i + size] == '#'
end

squares = 0

0.upto($map.size - 1) do |line_i|
  0.upto($column_size - 1) do |column_i|
    next unless $map[line_i][column_i] == '#'

    1.upto($column_size - 1) do |size|
      if has_square?(line_i, column_i, size)
        squares += 1
      end
    end
  end
end

puts squares
