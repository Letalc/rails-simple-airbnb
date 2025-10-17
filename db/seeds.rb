# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
Flat.destroy_all

Flat.create!(
  name: "Light & Spacious Garden Flat London",
  address: "10 Clifton Gardens London W9 1DT",
  description: "A lovely summer feel for this spacious garden flat. Two double bedrooms, open plan living area, large kitchen and a beautiful conservatory",
  price_per_night: 75,
  number_of_guests: 3
)

Flat.create!(
  name: "Cozy Studio Paris",
  address: "5 Rue de la Paix, Paris",
  description: "Charming studio steps from Opera, perfect for couples.",
  price_per_night: 120,
  number_of_guests: 2
)

Flat.create!(
  name: "Modern Loft NYC",
  address: "200 Broadway, New York",
  description: "Open space loft with skyline views.",
  price_per_night: 220,
  number_of_guests: 4
)

Flat.create!(
  name: "Beach House Barcelona",
  address: "Passeig Marítim, Barcelona",
  description: "Sunny house near the beach with terrace.",
  price_per_night: 160,
  number_of_guests: 5
)

Flat.create!(
  name: "Cozy Studio Paris",
  address: "5 Rue de la Paix, Paris",
  description: "Charming studio steps from Opera, perfect for couples.",
  price_per_night: 120,
  number_of_guests: 2,
  picture_url: "https://images.unsplash.com/photo-1505692794403-34d4982c13e2?q=80&w=1200&auto=format&fit=crop"
)


puts "Seeded #{Flat.count} flats"
