def say_what?(message)
  print message
  STDIN.gets.chomp
end

def sluggize(str)
  str.downcase.gsub(/[^a-z0-9]+/, '-').gsub(/^-|-$/, '');
end

desc "Default task"
task :default do
  puts "Available tasks:"
  puts "  rake new    # Create a new post"
  puts "  rake draft  # Create a new draft"
end

desc "Create a new post"
task :new do
  title     = say_what?('Title of post: ')
  is_draft  = say_what?('Create post as draft (y/n): ')
  case is_draft
  when "Y"
    filename  = "_drafts/#{sluggize title}.md"
  else
    filename  = "_posts/#{Time.now.strftime('%Y-%m-%d')}-#{sluggize title}.md"
  end

  if File.exist? filename
    puts "Can't create new post: \e[33m#{filename}\e[0m"
    puts "  \e[31m- File already exists.\e[0m"
    exit 1
  end

  File.open(filename, "w") do | post |
    post.puts "---"
    post.puts "layout: post"
    post.puts "title: #{title}"
    post.puts "categories:"
    post.puts "tags: "
    post.puts "latest_posts: "
    post.puts "   enabled: true"
    post.puts "   limit: 10"
    post.puts "---"
    post.puts ""
    post.puts "You’ll find this post in your `_posts` directory"
  end
  puts "A new post was created for at:"
  puts "  \e[32m#{filename}\e[0m"
end

desc "Create a new draft"
task :draft do
  title     = say_what?('Title of draft: ')
  filename  = "_drafts/#{sluggize title}.md"

  if File.exist? filename
    puts "Can't create new draft: \e[33m#{filename}\e[0m"
    puts "  \e[31m- Path already exists.\e[0m"
    exit 1
  end

  File.open(filename, "w") do | post |
    post.puts "---"
    post.puts "layout: post"
    post.puts "title: #{title}"
    post.puts "categories:"
    post.puts "tags: "
    post.puts "latest_posts: "
    post.puts "   enabled: true"
    post.puts "   limit: 10"
    post.puts "---"
    post.puts ""
    post.puts "You’ll find this post in your `_posts` directory"
  end
  puts "A new draft was created for at:"
  puts "  \e[32m#{filename}\e[0m"
end