# TODO: Uncomment the code below to pass the first stage

while true
  $stdout.write("$ ")
  $stdout.flush()
  command = $stdin.gets()
  command = command ? command.chomp : ""

  break if (command == "exit")

  $stdout.write("#{command}: command not found\n")
end
