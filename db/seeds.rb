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

def find_or_create_tags(names)
  names.reject(&:blank?).map { |name| Tag.find_or_create_by(name: name.strip.downcase) }
end

def extract_tags(ar)
  return [] if ar.blank?

  ar.split(",").map(&:strip).uniq.map do |tag|
    Tag.find_or_create_by(name: tag.downcase)
  end
end

4.times do |x|
  @post = Post.new(title: "Title #{x+1}", body: "Body #{x+1} Words go here Idk", user_id: User.last.id)
  @post.tags = extract_tags("tag3, tag2")
  @post.save
end

@post = Post.new(title: "Dahrawy created this", body: "Words go here Idk", user_id: User.first.id)
@post.tags = extract_tags("tag1, tag2")
@post.save
