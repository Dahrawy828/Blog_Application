require "sidekiq-scheduler"

class PostDeleteScheduler
  include Sidekiq::Worker
  sidekiq_options queue: "default"

  def perform
    posts = Post.where("(created_at + interval '24' hour) < ?", Time.current)
    posts.each do |post|
      post.destroy
    end
  end
end
