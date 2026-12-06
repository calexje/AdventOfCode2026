DAY = 5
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
buttons = lines[0].gsub!(/\[/,'').gsub!(/\]/,'').split(" ")
p buttons

#produce all variations of 3x buttons, add to list
#run each mutation, add result to set (which handles duplicates)
#sum set

sequences = []
numbers = Set.new()

def press(value, button)
  new_value = case button
  when /\A\d+\z/                 # [9] append (replaces a 0)
    value == 0 ? button.to_i : (value.to_s + button).to_i
  when /\A\*(\d+)\z/             # [*9] multiply
    value * $1.to_i
  when /\A\/(\d+)\z/             # [/2] divide, rounded down
    value / $1.to_i
  when /\A(\d+)->(\d+)\z/        # [1->9] replace digits
    value.to_s.gsub($1, $2).to_i
  when "oct"                     # [oct] octal digits
    value.to_s(8).to_i
  when "bksp"                    # [bksp] drop last digit
    value.to_s.chop.to_i
  end
  new_value > 9999 ? value : new_value
end
numbers = Set.new([0])
queue = [0]

until queue.empty?
  value = queue.shift
  buttons.each do |button|
    new_value = press(value, button)
    next if numbers.include?(new_value)   # already found, don't revisit
    numbers << new_value
    queue << new_value
  end
  p queue.length
end

answer = numbers.sum

puts "The answer is: #{answer}"
