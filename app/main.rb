# TODO: Uncomment the code below to pass the first stage

valid_commands = %w[type echo exit pwd]

def command_in_path?(cmd)
  path = ENV["PATH"].split(":")

  for path_it in path
    full_path = File.join(path_it, cmd)
    return full_path if (File.file?(full_path) && File.executable?(full_path))
  end
  return false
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
      pth = command_in_path?(command_parts[1])
      $stdout.write("#{command_parts[1]} is #{pth}\n")
    else
      $stdout.write("#{command_parts[1]}: not found\n")
    end
  when "pwd"
    $stdout.write(Dir.pwd + "\n")
  when "cd"
    if File.exist?(command_parts[1])
      Dir.chdir(command_parts[1])
    else
      $stdout.write("cd: #{command_parts[1]}: No such file or directory\n")
    end
  else
    if command_in_path?(command_parts[0])
      system(command)
    else
      $stdout.write("#{command}: command not found\n")
    end
  end
end
