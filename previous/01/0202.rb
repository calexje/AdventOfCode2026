DAY = 2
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

# --- puzzle code ---

#red (r), orange (o), yellow (y), green (g), blue (b), and violet (v)
#pattern repeats roygbvroygbvroygbv
index = ["r","o","y","g","b","v"]
current = "r"
answer = 0
for line in lines
  rcount = line.count('r')
  ocount = line.count('o')
  ycount = line.count('y')
  gcount = line.count('g')
  bcount = line.count('b')
  vcount = line.count('v')
  points = (("r"*rcount)+("v"*vcount)+("b"*bcount)+("g"*gcount)+("y"*ycount)+("o"*ocount)).split("")
  for point in points
    #this is the pattern to cover
    pointindex = index.filter_map.with_index { |a, i| a == point ? i : nil }[0]
    currentindex = index.filter_map.with_index { |a, i| a == current ? i : nil }[0]
    if currentindex == pointindex then answer += 6; end
    if currentindex < pointindex then answer += pointindex-currentindex end
    if currentindex > pointindex then answer += pointindex+6-currentindex; end
    current = point
  end
end

puts "The answer is: #{answer}"
