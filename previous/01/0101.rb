DAY = 1
CHALLENGE = 1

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
counts = Hash.new(0)
lines.each {|line| counts[line] += 1}
sorted = counts.sort_by {|_key, value| -value}
puts "Multiplying the three most common counts: #{sorted[0][0]} * #{sorted[1][0]}* #{sorted[2][0]}"
answer = sorted[0][0].to_i * sorted[1][0].to_i * sorted[2][0].to_i
puts "The answer is: #{answer}"
