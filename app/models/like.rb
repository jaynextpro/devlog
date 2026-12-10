class Like < ApplicationRecord
  belongs_to :post, counter_cache: false
  belongs_to :user

  validates :user_id, uniqueness: { scope: :post_id }
end
