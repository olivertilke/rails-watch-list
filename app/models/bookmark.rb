class Bookmark < ApplicationRecord
  belongs_to :movie
  belongs_to :list

  validates :comment, length: { minimum: 6 }
  # movie is only allowed in list ONCE
  validates :movie_id, uniqueness: { scope: :list_id, message: "is already in the list, bro, choose a different one!" }
end
