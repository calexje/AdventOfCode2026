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
  case button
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
end

#run through all button combinations
numbers << 0   # no presses

buttons.each do |buttona|
  sequences.push([buttona])
  value_a = press(0, buttona)
  numbers << value_a

  buttons.each do |buttonb|
    sequences.push([buttona, buttonb])
    value_b = press(value_a, buttonb)
    numbers << value_b

    buttons.each do |buttonc|
      sequences.push([buttona, buttonb, buttonc])
      value_c = press(value_b, buttonc)
      numbers << value_c
    end
  end
end

answer= numbers.sum


puts "The answer is: #{answer}"
