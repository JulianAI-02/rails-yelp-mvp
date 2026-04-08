# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

puts "Cleaning database..."
Restaurant.destroy_all # immer zuerst durchführen (keine Duplikate)

puts "Creating restaurants..."
5.times do
  Restaurant.create!(
    name: [ "Pizza Palace", "Sushi Sun", "Burger Bar", "Pasta Pronto", "Dim Sumi" ].sample,
    address: "Street #{rand(1..100)}",
    phone_number: "0151 #{rand(10000..99999)}",
    category: [ "chinese", "italian", "japanese", "french", "belgian" ].sample
  )
end
puts "Finished!"
