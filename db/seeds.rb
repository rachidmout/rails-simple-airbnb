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
Flat.destroy_all

puts "Creating flats..."

Flat.create!(
  name: "Light & Spacious Garden Flat London",
  address: "10 Clifton Gardens London W9 1DT",
  description: "A lovely summer feel for this spacious garden flat. Two double bedrooms, open plan living area, large kitchen and a beautiful conservatory",
  price_per_night: 75,
  number_of_guests: 3,
  picture_url: "https://images.unsplash.com/photo-1564013799919-ab600027ffc6"

)

Flat.create!(
  name: "Modern Apartment in Central Paris",
  address: "25 Rue de Rivoli, 75004 Paris",
  description: "A modern and comfortable apartment located in the heart of Paris, close to restaurants, shops and public transport.",
  price_per_night: 120,
  number_of_guests: 4,
  picture_url: "https://images.unsplash.com/photo-1600585154340-be6161a56a0c"
)

Flat.create!(
  name: "Cozy Studio Near Montmartre",
  address: "18 Rue des Abbesses, 75018 Paris",
  description: "A cozy studio in the charming Montmartre neighborhood, perfect for a couple looking to explore Paris.",
  price_per_night: 85,
  number_of_guests: 2,
  picture_url: "https://images.unsplash.com/photo-1600607687939-ce8a6c25118c"
)

Flat.create!(
  name: "Beautiful Family Flat With Terrace",
  address: "42 Avenue de Versailles, 75016 Paris",
  description: "A spacious family apartment with a sunny terrace, large living room and everything needed for a comfortable stay.",
  price_per_night: 160,
  number_of_guests: 6,
  picture_url: "https://images.unsplash.com/photo-1600566753190-17f0baa2a6c3"
)


puts "Created #{Flat.count} flats."
