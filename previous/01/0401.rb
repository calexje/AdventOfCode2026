DAY = 4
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

answer = 0
# --- puzzle code ---
arraymap = []
for line in lines
  chars = line.split("")
  arraymap.push(chars)
end


array_index = arraymap.length-1
answer = 0

arraymap.each_with_index do |row, r|
  for loopA in (1..row.length)
    #instruction window, start with char 1 repeated until length, then char 2 etc
    pattern = {}
    clash = false
    for loopB in (0..row.length - 1)
      #if it's a ?, we don't need to process it
      next if row[loopB] == "?"
      slot = loopB % loopA
      #if the pattern repeats, where will it repeat? item in position 4 should be in position 1 of a 3 character pattern
      if pattern.key?(slot) && pattern[slot] != row[loopB]
        #slot is occupied, this pattern length doesn't work. Break
        clash = true
        break
      end
      #slot is currently empty, claim it
      pattern[slot] = row[loopB] unless pattern.key?(slot)
    end
    #pattern had a clash, try the next one
    next if clash
    #no clash? This is our barcode length. Increment and move on
    answer += loopA
    break
  end
end
end
puts "The answer is: #{answer}"
