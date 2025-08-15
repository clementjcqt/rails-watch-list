require 'uri'
require 'net/http'
require 'dotenv'
require 'json'
Dotenv.load

url = URI("https://api.themoviedb.org/3/discover/movie?include_adult=false&include_video=false&language=en-US&page=1&sort_by=popularity.desc")

http = Net::HTTP.new(url.host, url.port)
http.use_ssl = true

request = Net::HTTP::Get.new(url)
request["accept"] = 'application/json'
request["Authorization"] = "Bearer eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJlZjdiNjZmNzlkNTIyYTAwMTYyZGI4ZTM1NTFlNDJhMCIsIm5iZiI6MTc0NTMzNDIwMS4yNTQwMDAyLCJzdWIiOiI2ODA3YWZiOTE0MmIwOWNlY2Y4OTk3NmIiLCJzY29wZXMiOlsiYXBpX3JlYWQiXSwidmVyc2lvbiI6MX0.N7FCQ41BB5wqoypk0ij55GT6os7-SoF952Ryv2XrxZg"

response = http.request(request)
data = JSON.parse(response.read_body)
results = data["results"]
results.each do |result|
  p result["original_title"]
end
