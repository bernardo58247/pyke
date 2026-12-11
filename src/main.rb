require "json"
require "fileutils"
command = ARGV[0]

if command.nil?
	puts "No task specified"
	exit(1)
end

if command == "init"
	if File.exist?("pykeconfig.json")
    	puts "Project already initialized"
    	exit(1)
	end
	FileUtils.mkdir_p("task")
	File.write("pykeconfig.json", JSON.pretty_generate({
	  "dir" => "task/",
  	  "shell" => "bash"
	}))
	File.write("task/example", 'echo "Hello, World!"')
	puts 'Initialized a structure for Pyke and created "task/example"'
	exit(0)
end
	
unless File.exist?("pykeconfig.json")
  puts "pykeconfig.json not found"
  exit(1)
end

config = JSON.parse(File.read("pykeconfig.json"))
script = File.join(config["dir"], command)
shell = config.fetch("shell", "bash")

unless File.exist?(script)
	puts "Task #{command} not found"
	exit(1)
end

success = system(shell, script)

unless success
	puts "Task failed!"
	exit(1)
end
