# TODO: Uncomment the code below to pass the first stage

valid_commands = %w[type echo exit]

while true
  $stdout.write("$ ")
  $stdout.flush()
  command = $stdin.gets()
  command = command ? command.chomp : ""

  break if (command == "exit")

  command_parts = command.split(" ")

  case command_parts[0]
  when "echo"
    puts command_parts[1..].join(" ") + "\n"
  when command_parts[0] == "type"
    if valid_commands.include?(command_parts[1])
      $stdout.write("#{command_parts[1]} is a shell builtin\n")
    else
      $stdout.write("#{command_parts[1]}: command not found\n")
    end
  else
    $stdout.write("#{command}: command not found\n")
  end
end
