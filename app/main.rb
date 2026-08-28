# TODO: Uncomment the code below to pass the first stage

valid_commands = %w[type echo exit]

def command_in_path?(cmd)
  path = ENV["PATH"].split(":")

  for path_it in path
    Dir.chdir(path_it) do
      path_it if (File.exist?(path_it) && File.executable?(path_it))
    end
  end
end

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
  when "type"
    if valid_commands.include?(command_parts[1])
      $stdout.write("#{command_parts[1]} is a shell builtin\n")
    elsif command_in_path?(command_parts[1])
      $stdout.write("${command[1]} is #{command_in_path?(command_parts[1])}")
    else
      $stdout.write("#{command_parts[1]}: not found\n")
    end
  else
    $stdout.write("#{command}: command not found\n")
  end
end
