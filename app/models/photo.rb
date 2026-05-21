class Photo < ApplicationRecord
  has_many :likes, dependent: :destroy
  has_many :liked_by_users, through: :likes, source: :user

  def liked_by?(user)
    return false unless user
    likes.any? { |l| l.user_id == user.id }
  end

  def like_for(user)
    likes.find { |l| l.user_id == user.id }
  end

  def likes_count
    likes.size
  end
end
