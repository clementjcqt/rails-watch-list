require 'faker'

p "destroying old DB"

Movie.destroy_all
List.destroy_all

p "starting seeding"
15.times do
  Movie.create(
    title: Faker::Movie.title,
    overview: Faker::Movies::Hobbit.quote,
    poster_url: "https://m.media-amazon.com/images/M/MV5BNzIxMDQ2YTctNDY4MC00ZTRhLTk4ODQtMTVlOWY4NTdiYmMwXkEyXkFqcGc@._V1_FMjpg_UX1000_.jpg",
    rating: Faker::Number.between(from: 0.0, to: 10.0).round(1)
  )
end

List.create(name:"Classic", img_url:"https://images.pexels.com/photos/63328/wells-theatre-norfolk-virginian-seats-63328.jpeg")
List.create(name:"Horror", img_url:"https://images.pexels.com/photos/31769962/pexels-photo-31769962.jpeg")
List.create(name:"Fantasy", img_url:"https://images.pexels.com/photos/2085831/pexels-photo-2085831.jpeg")
List.create(name:"Thriller", img_url:"https://images.pexels.com/photos/7299593/pexels-photo-7299593.jpeg")


p "seeding finsished"
