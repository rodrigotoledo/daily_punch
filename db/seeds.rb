# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Create admin user
User.find_or_create_by!(email: "admin@daily_punch.com") do |user|
  user.password = "asdqwe123"
  user.password_confirmation = "asdqwe123"
  user.is_admin = true
end

puts "Admin user created: admin@daily_punch.com"
