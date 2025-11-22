# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

puts "creating user"
user = User.create!(
  email: "admin@example.com",
  password: "123123",
  password_confirmation: "123123"
  )

puts "creating user"
user2 = User.create!(
  email: "admin2@example.com",
  password: "123123",
  password_confirmation: "123123"
  )

puts "creating post"
Post.create!(
  title: "My first post",
  body: "This is a seeded post",
  user: user
)

Post.create!(
  title: "My second post",
  body: "This is a second seeded post",
  user: user
)

Post.create!(
  title: "My second post",
  body: "This is a second seeded post",
  user: user2
)

puts "done"
