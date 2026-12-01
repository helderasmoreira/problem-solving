numbers = Hash.new(0)

File.readlines('puzzle.input', chomp: true).each do |line|
  numbers[line.to_i] += 1
end

puts numbers.sort_by { |_, count| -count }.first(3).inject(1) { |product, (number, _)| product * number }
