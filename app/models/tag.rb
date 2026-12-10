class Tag < ApplicationRecord
  has_many :taggings, dependent: :destroy
  has_many :posts, through: :taggings

  normalizes :name, with: ->(n) { n.strip.downcase }
  validates :name, presence: true, uniqueness: true
end
