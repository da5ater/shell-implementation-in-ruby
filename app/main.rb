# TODO: Uncomment the code below to pass the first stage
$stdout.write("$ ")
$stdout.flush()
command = $stdin.gets()
command = command ? command.chomp : ""
$stdout.write("#{command}: command not found")
