require "digest"

# Check after Minitest autorun so this probe cannot load the driver for Rails.
at_exit do
  spec = Gem.loaded_specs.fetch("websocket-driver")
  root = spec.full_gem_path
  source = WebSocket::Driver.method(:rack).source_location.first
  native = $LOADED_FEATURES.find { |path| path.end_with?("/websocket_mask.so") }
  raise "Unexpected driver" unless spec.version.to_s == "0.8.2" && source == File.join(root, "lib/websocket/driver.rb")
  raise "Wrong native extension" unless native&.start_with?(root + "/", spec.extension_dir + "/")
  raise "Unexpected mask fallback" if WebSocket::Mask.method(:mask).source_location
  artifact = Digest::SHA256.file("/inputs/change.gem").hexdigest
  digest = Digest::SHA256.file(source).hexdigest
  puts RUBY_DESCRIPTION
  puts "driver=#{source} sha256=#{digest}"
  puts "native=#{native} gem_sha256=#{artifact}"
  puts "socket_test.rb sha256=#{Digest::SHA256.file("actioncable/test/server/socket_test.rb").hexdigest}"
end
