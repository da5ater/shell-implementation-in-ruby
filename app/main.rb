# TODO: Uncomment the code below to pass the first stage

while true
  $stdout.write("$ ")
  $stdout.flush()
  command = $stdin.gets()
  command = command ? command.chomp : ""
  $stdout.write("#{command}: command not found\n")
end
