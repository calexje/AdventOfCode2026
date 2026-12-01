DAY = 1
CHALLENGE = 0

DEBUG = true

# Prints only when DEBUG is true, so you can leave debug lines in place.
def debug(*things)
  return unless DEBUG

  things.each { |thing| p thing }
end

input_path = File.join(__dir__, "inputs", format("%02d%02d.txt", DAY, CHALLENGE))
abort "Input file not found: #{input_path}" unless File.exist?(input_path)

input = File.read(input_path)
lines = input.lines(chomp: true)

debug "Day #{DAY}, challenge #{CHALLENGE}: #{lines.length} lines read"

answer = nil

# --- Your puzzle code goes here ---

answer = lines.tally.min_by(3){|key, value| value}.reduce(1){|product, pair| product * pair[0].to_i}
puts "The answer is: #{answer}"
