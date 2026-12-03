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
          #Candidate is Tree A
        #x no - check if value is a .
          #x yes - skip cell
          #no - trying to start a square
          p "looking for square"
            #check every other tree to the right and on the same row or below
              #if you find a tree, get the difference between the two trees using (y,x)
              #0,2 to 1,4 is a vector of (1,2) (dr, dc) - diff row, diff column.
              #Call this "Tree B"
              #flip the digits (2,1) and invert the column (2,-1) (dc, -dr)
              #transform from Tree A - 0,2 -> 2,-1 -> (2,1)
              #check both dimensions are inside the grid (not below 0, not above array_index). If either aren't, move to the next treeB
              #check if there's a tree there. If it exists, call it Tree C
              #Check for diagonal (dr+dc, dc-dr), (1 + 2, 2-1)
              #transform from Tree A - (0,2) -> (0+3, 2+1) -> (3,3). 
              #check both dimensions are inside the grid (not below 0, not above array_index). If either aren't, move to the next treeB
              #If you're in bounds and there's a tree, you have a square            
              #square exists at 0,2 - 1,4 - 2,1 - 3,3
              for br in (r..array_index)              # same row or below
                for bc in ((c + 1)..array_index)      # strictly to the right
                  next if arraymap[br][bc] != "#"     # not a tree, try the next cell
                  dr = br - r
                  dc = bc - c
                  #check for TreeC
                  next if r+dc > array_index || c-dr < 0
                  next if arraymap[r + dc][c-dr] != "#"
                  #check for TreeD
                  next if r+dr+dc > array_index || c+(dc-dr) < 0
                  next if arraymap[r + (dr+dc)][c+(dc-dr)] != "#"
                  p "Square: A[#{r},#{c}] B[#{br},#{bc}] C[#{r + dc},#{c - dr}] D[#{r + dr + dc},#{c + dc - dr}]"
                  answer +=1
                end
              end
        end
      else
      end
    else
    end

  end
end


puts "The answer is: #{answer}"
