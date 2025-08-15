require 'uri'
require 'net/http'
require 'dotenv'
require 'json'
Dotenv.load
require 'faker'

p "destroying old DB"

Movie.destroy_all

url = URI("https://api.themoviedb.org/3/discover/movie?include_adult=false&include_video=false&language=en-US&page=1&sort_by=popularity.desc")

http = Net::HTTP.new(url.host, url.port)
http.use_ssl = true

request = Net::HTTP::Get.new(url)
request["accept"] = 'application/json'
request["Authorization"] = "Bearer #{ENV["IMDB_KEY"]}"

response = http.request(request)
data = JSON.parse(response.read_body)
results = data["results"]


p "starting seeding"

results.each do |result|
  Movie.create(
    title: result["title"], overview: result["overview"],
    rating: result["vote_average"],
    poster_url:"https://api.themoviedb.org/3/movie/#{result["id"]}/images"
  )
end

p "seeding finsished"
