# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
User.create(name: "Abdulrahman Al-Dahrawy", email: "abdulrahman.dahrawy@gmail.com", password: "1", password_confirmation: "1")
User.create(name: "Test", email: "test@case.com", password: "test", password_confirmation: "test")

4.times do |x|
  Post.create(title: "Title #{x+1}", body: "Body #{x+1} Words go here Idk", user_id: User.last.id)
end

Post.create(title: "Dahrawy created this", body: "Words go here Idk", user_id: User.first.id)
