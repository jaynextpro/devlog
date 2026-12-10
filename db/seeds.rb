# Idempotent sample data: bin/rails db:seed (or db:reset to start over)
users = [
  { name: "Ana", email_address: "ana@example.com" },
  { name: "Luis", email_address: "luis@example.com" },
  { name: "Marta", email_address: "marta@example.com" }
].map do |attrs|
  User.find_or_create_by!(email_address: attrs[:email_address]) do |u|
    u.name = attrs[:name]
    u.password = "password"
  end
end

topics = {
  "Turbo Frames vs. Streams" => %w[hotwire rails],
  "Closures explained with counters" => %w[javascript],
  "Async/await without tears" => %w[javascript],
  "Why React re-renders" => %w[react javascript],
  "TanStack Query for Rails developers" => %w[react rails],
  "Stimulus controllers in practice" => %w[hotwire javascript],
  "Active Storage direct uploads" => %w[rails],
  "Django ORM for ActiveRecord users" => %w[django python],
  "HTMX vs. Hotwire" => %w[htmx hotwire django],
  "TypeScript narrowing in five minutes" => %w[typescript],
  "Testing React with Vitest" => %w[react testing],
  "pytest-django basics" => %w[django testing python],
  "Deploying Rails 8 with SQLite" => %w[rails devops],
  "ES modules and import maps" => %w[javascript rails],
  "Fetch and CSRF tokens" => %w[javascript rails security],
  "Designing a JSON API in Rails" => %w[rails api],
  "DRF serializers vs. Jbuilder" => %w[django rails api],
  "Accessibility checklist for forms" => %w[accessibility],
  "Video uploads: limits and formats" => %w[rails video],
  "Pagination: offset vs. cursor" => %w[api rails]
}

topics.each_with_index do |(title, tags), i|
  post = Post.find_or_initialize_by(title: title)
  post.user = users[i % users.size]
  post.body = "Notes on #{title.downcase}.\n\n" + ("This is sample body text for the starter app. " * 6).strip
  # Last 3 are drafts so you can see filtering by status.
  post.status = i >= topics.size - 3 ? :draft : :published
  post.published_at = post.published? ? (topics.size - i).days.ago : nil
  post.tag_list = tags.join(", ")
  post.save!

  next if post.draft? || post.comments.exists?
  users.rotate(i).first(i % 3 + 1).each do |u|
    post.comments.create!(user: u, body: "Nice write-up on #{title}!")
    post.likes.find_or_create_by!(user: u)
  end
end

puts "Seeded #{User.count} users, #{Post.count} posts (#{Post.published.count} published), #{Tag.count} tags, #{Comment.count} comments."

# One post with a cover image and a short video, so the media features show up.
# Inline jobs so Active Storage analyzes the files before the seed process exits.
media_post = Post.find_by!(title: "Active Storage direct uploads")
files = Rails.root.join("db/seed_files")
ActiveJob::Base.queue_adapter = :inline
media_post.cover.attach(io: files.join("cover.jpg").open, filename: "cover.jpg", content_type: "image/jpeg") unless media_post.cover.attached?
media_post.video.attach(io: files.join("sample.mp4").open, filename: "sample.mp4", content_type: "video/mp4") unless media_post.video.attached?
