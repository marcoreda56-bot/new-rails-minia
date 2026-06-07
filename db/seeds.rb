# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
EditorPost.destroy_all
Editor.destroy_all
Post.destroy_all
User.destroy_all

user = User.create!(name: "Marco", email: "marco@gmail.com")
editor = Editor.create!(name: "mahmoud")
post = user.posts.create!(title: "Lab 4", content: "Learning associations!")

EditorPost.create!(post: post, editor: editor)

puts "Seed data created successfully!"