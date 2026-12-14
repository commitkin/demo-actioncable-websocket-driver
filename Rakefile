require "rake/testtask"

Rake::TestTask.new do |test|
  test.libs << "actioncable/test" << "railties/lib"
  test.pattern = "actioncable/test/server/socket_test.rb"
  test.ruby_opts << "-r./demo/verify"
end
