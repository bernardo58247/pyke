require "json"
command = ARGV[0]

if command.nil?
	puts "No task specified or the tasks dir doesn't exist"
	exit(1)
end

unless File.exist?("pykeconfig.json")
  puts "pykeconfig.json not found"
  exit(1)
end

config = JSON.parse(File.read("pykeconfig.json"))
script = File.join(config["dir"], command)

unless File.exist?(script)
	puts "Task #{command} not found"
	exit(1)
end
success = system("bash", script)

unless success
	puts "Task failed!"
	exit(1)
end
