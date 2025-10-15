# frozen_string_literal: true
require 'instagram'

# Configure the Instagram client
Instagram.configure do |config|
  config.client_id     = ENV['INSTAGRAM_CLIENT_ID']
  config.client_secret = ENV['INSTAGRAM_CLIENT_SECRET']
  config.access_token  = ENV['INSTAGRAM_ACCESS_TOKEN']
end

# Initialize client
client = Instagram.client(access_token: ENV['INSTAGRAM_ACCESS_TOKEN'])

# Fetch basic user info
user = client.user
puts "Logged in as: #{user.username} (#{user.full_name})"

# Fetch recent media
puts "\nRecent posts:"
media_items = client.user_recent_media(count: 5)
media_items.each do |media|
  puts "- #{media.caption&.text || '(no caption)'}"
  puts "  Image: #{media.images.standard_resolution.url}"
  puts "  Likes: #{media.likes['count']}"
  puts "  Link:  #{media.link}"
  puts
end

# Search for media by tag
tag_name = 'nature'
puts "\nTop posts with ##{tag_name}:"
tagged_media = client.tag_recent_media(tag_name, count: 3)
tagged_media.each do |m|
  puts "- #{m.link}"
end
