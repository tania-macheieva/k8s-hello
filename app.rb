require 'sinatra'
require 'socket'

set :bind, '0.0.0.0'
set :port, 8080

get '/' do
  "Hello from Kubernetes! Served by pod: #{Socket.gethostname}\n"
end
