require 'pry-byebug'

pattern = 'roygbv'.chars
instructions = File.readlines('puzzle.input', chomp: true).first.split('')

travel = 0
n_skips = 0

while !pattern.empty?
  char = pattern.shift
  count = instructions.count(char)

  if count > 0
    travel += (count * 6) - n_skips
    n_skips = 1
    pattern.reverse!
  else
    n_skips += 1
  end
end

puts travel
