# TODO: Uncomment the code below to pass the first stage

valid_commands = %w[type echo exit]

def command_in_path?(cmd)
  path = ENV["PATH"].split(":")

  for path_it in path
    full_path = File.join(path_it, cmd)
    if (File.file?(full_path) && File.executable?(full_path))
      return full_path
    else
      return flase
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
      $stdout.write(
        "#{command_parts[1]} is #{command_in_path?(command_parts[1])}"
      )
    else
      $stdout.write("#{command_parts[1]}: not found\n")
    end
  else
    $stdout.write("#{command}: command not found\n")
  end
end
