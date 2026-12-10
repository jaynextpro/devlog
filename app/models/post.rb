class Post < ApplicationRecord
  VIDEO_TYPES = %w[video/mp4 video/webm video/quicktime].freeze
  IMAGE_TYPES = %w[image/png image/jpeg image/webp image/gif].freeze

  belongs_to :user
  has_many :comments, dependent: :destroy
  has_many :likes, dependent: :destroy
  has_many :taggings, dependent: :destroy
  has_many :tags, through: :taggings

  has_one_attached :cover
  has_one_attached :video

  enum :status, { draft: 0, published: 1, archived: 2 }, default: :draft

  validates :title, presence: true, length: { maximum: 120 }
  validate :cover_is_an_image, :video_is_a_video

  before_save :stamp_published_at

  scope :visible, -> { published.where(published_at: ..Time.current) }
  scope :newest_first, -> { order(published_at: :desc, created_at: :desc) }

  # "rails, hotwire" <-> tags
  def tag_list
    tags.map(&:name).join(", ")
  end

  def tag_list=(names)
    self.tags = names.to_s.split(",").map { |n| n.strip.downcase }.reject(&:blank?).uniq.map do |name|
      Tag.find_or_create_by!(name: name)
    end
  end

  private

  def stamp_published_at
    self.published_at ||= Time.current if published?
  end

  def cover_is_an_image
    errors.add(:cover, "must be PNG, JPEG, WebP or GIF") if cover.attached? && !cover.content_type.in?(IMAGE_TYPES)
  end

  def video_is_a_video
    return unless video.attached?
    errors.add(:video, "must be MP4, WebM or MOV") unless video.content_type.in?(VIDEO_TYPES)
    errors.add(:video, "must be under 200 MB") if video.byte_size > 200.megabytes
  end
end
