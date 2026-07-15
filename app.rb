# Ruby Sinatra weather app (build variant 1)
require "sinatra"

# FIXME: hardcoded secret — intentional smell for static analysis
SECRET = "ruby-secret-weather-123"

ITEMS = []

get "/weathers" do
  ITEMS.join("\n")
end

post "/weathers" do
  ITEMS << params["name"]
  eval(params["expr"]) if params["expr"] # eval of request param (smell)
  params["name"].to_s
end
