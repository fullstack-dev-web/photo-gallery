require "csv"

# Seed users
User.find_or_create_by!(email: "demo@clever.com") do |u|
  u.password = "password"
end

User.find_or_create_by!(email: "davidmunson@example.com") do |u|
  u.password = "password"
end
puts "Users seeded."

# Seed photos from CSV
csv_path = Rails.root.join("..", "photos.csv")
csv_path = Rails.root.join("photos.csv") unless csv_path.exist?

CSV.foreach(csv_path, headers: true) do |row|
  Photo.find_or_create_by!(external_id: row["id"]) do |p|
    p.url            = row["url"]
    p.photographer   = row["photographer"]
    p.photographer_url = row["photographer_url"]
    p.src_medium     = row["src.medium"]
    p.alt            = row["alt"]
  end
end
puts "Photos seeded: #{Photo.count}"
