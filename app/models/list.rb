class List < ApplicationRecord
  # if list dies also the bookmarks die
  has_many :bookmarks, dependent: :destroy
  has_many :movies, through: :bookmarks
  validates :name, presence: true, uniqueness: true
end
