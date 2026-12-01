def run(filename = 'input.txt')
  ids = Hash.new(0)
  File.read(filename).split("\n").map do |id|
    ids[id] += 1
  end
  ids.sort_by { |k, v| v }.reverse.first(3).map(&:first).map(&:to_i).inject(&:*)
end

puts run
