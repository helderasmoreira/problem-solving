require 'pry-byebug'

$map = File.readlines('puzzle-small.input', chomp: true).map { |line| line.split('') }
$column_size = $map.first.size

def has_square?(line_i, column_i, a, b)
  return false if line_i - b < 0
  return false if column_i + a >= $map.size
  return false if line_i + a >= $map.size
  return false if column_i + b < 0
  return false if line_i + a - b >= $map.size
  return false if column_i + a + b >= $map.size

  $map[line_i - b][column_i + a] == '#' &&
    $map[line_i + a][column_i + b] == '#' &&
    $map[line_i + a - b][column_i + a + b] == '#'
end

squares = 0

0.upto($map.size - 1) do |line_i|
  0.upto($column_size - 1) do |column_i|
    next unless $map[line_i][column_i] == '#'

    0.upto($map.size - 1) do |a|
      1.upto($map.size - 1) do |b|
        if has_square?(line_i, column_i, a, b)
          squares += 1
        end
      end
    end
  end
end

puts squares
