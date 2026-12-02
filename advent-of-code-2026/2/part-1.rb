pattern = 'roygbv'

position = 0
loops = 0
instructions = File.readlines('puzzle.input', chomp: true).first.split('')

instructions.each do |target|
  while true do
    position += 1

    if position == pattern.size
      position = 0
      loops += 1
    end

    break if pattern[position] == target
  end
end

puts "position #{position} | loops #{loops}"
puts loops * 6 + position
