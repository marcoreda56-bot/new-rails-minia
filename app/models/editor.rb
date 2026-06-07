class Editor < ApplicationRecord
    has_many :editor_posts
    has_many :posts, through: :editor_posts
end
