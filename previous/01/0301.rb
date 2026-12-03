DAY = 3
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
  row.each_with_index do |cell, c|
    #check if it's the last row
    if r != array_index
      #x yes - skip cell
      #x no - check if it's the last cell
      if c != row.length-1
        p "Checking #{r},#{c}"
        #x yes - skip cell
        if cell != "."
          p "cell is start candidate"
        #x no - check if value is a .
          #x yes - skip cell
          #no - trying to start a square
          p "looking for square"
            for d in (1..(array_index-r))
              p "checking #{d} of #{array_index-r}"
            #loop from 1 to (array_index - row index) (distance left between current cell and the end of the document)
            #check if [row + loop value], [column + loop value] is in bounds using .nil?
              break if arraymap[r + d].nil? || arraymap[r + d][c + d].nil?
              #no - exit loop
              #yes - check if [row + loop value], [column + loop value] contains a .
                if arraymap[r+d][c+d] != "."
                  p "found opposite corner at #{r+d},#{c+d}"
                  if arraymap[r][c+d] == "#" && arraymap[r+d][c] == "#"
                    p "Made a square! [#{r},#{c}] to [#{r+d},#{c+d}]"
                    answer +=1
                  end
                else
                end
                #yes - go next iteration of loop
                #no - check [row][column + loop value] and [row + loop value][column] contain #
                  #yes - increment answer
                  #no - failed square. Next iteration of loop
            end
        end
      else
      end
    else
    end

  end
end


puts "The answer is: #{answer}"
