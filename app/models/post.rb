class Post < ApplicationRecord
  belongs_to :user
  validates :title, :body, presence: true
  validates :body, :title, length: { minimum: 5 }
end
