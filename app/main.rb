# TODO: Uncomment the code below to pass the first stage

while true
  $stdout.write("$ ")
  $stdout.flush()
  command = $stdin.gets()
  command = command ? command.chomp : ""

  break if (command == "exit")

  command_parts = command.split(" ")

  if command_parts[0] == "echo"
    puts command_parts[1..].join(" ") + "\n"
  else
    $stdout.write("#{command}: command not found\n")
  end
end
