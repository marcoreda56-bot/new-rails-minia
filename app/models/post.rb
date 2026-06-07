class Post < ApplicationRecord
  belongs_to :creator, class_name: 'User', foreign_key: 'user_id'
  has_many :editor_posts
  has_many :editors, through: :editor_posts
end
