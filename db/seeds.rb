require 'csv'
require 'faker'

puts "Clearing existing data..."
Review.destroy_all
Restaurant.destroy_all
City.destroy_all

puts "\nImporting city data..."
CSV.foreach(Rails.root.join('db', 'cities.csv'), headers: true) do |row|
  City.create!(
    name: row['name'],
    province: row['province'],
    population: row['population']
  )
  print "."
end

puts "\nSuccessfully created #{City.count} cities"

puts "\nImporting restaurant data..."
CSV.foreach(Rails.root.join('db', 'restaurants.csv'), headers: true) do |row|
  city = City.find_by(name: row['city_name'])
  if city
    Restaurant.create!(
      name: row['name'],
      city: city,
      cuisine: row['cuisine'],
      rating: row['rating'],
      address: row['address']
    )
    print "."
  end
end

puts "\nSuccessfully created #{Restaurant.count} restaurants"

puts "\nGenerating review data with Faker..."
Restaurant.all.each do |restaurant|
  rand(5..15).times do
    Review.create!(
      restaurant: restaurant,
      rating: rand(1..5),
      comment: Faker::Restaurant.review,
      reviewer_name: Faker::Name.name
    )
  end
  print "."
end

puts "\nSuccessfully created #{Review.count} reviews"

puts "\n" + "="*50
puts "Data import complete!"
puts "Cities: #{City.count}"
puts "Restaurants: #{Restaurant.count}"
puts "Reviews: #{Review.count}"
puts "Total records: #{City.count + Restaurant.count + Review.count}"
puts "="*50
