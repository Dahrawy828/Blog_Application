class PostsController < ApplicationController
  before_action :set_post, only: %i[ show edit update destroy ]
  before_action :authorized
  before_action :authorize_edit, only: %i[edit update]

  # GET /posts or /posts.json
  def index
    @posts = Post.all.order(created_at: :desc)
  end

  # GET /posts/1 or /posts/1.json
  def show
    @comments = @post.comments.order(created_at: :desc)
  end

  # GET /posts/new
  def new
    @post = Post.new
  end

  # GET /posts/1/edit
  def edit
  end

  # POST /posts or /posts.json
  def create
    @post = Post.new(post_params.except(:tag_names))
    @post.user = Current.user
    @post.tags = extract_tags(params[:post][:tag_names])

    respond_to do |format|
      if @post.save
        format.html { redirect_to @post, notice: "Post was successfully created." }
        format.json { render :show, status: :created, location: @post }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @post.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /posts/1 or /posts/1.json
  def update
    respond_to do |format|
      @post.tags = extract_tags(params[:post][:tag_names])
      if @post.update(post_params.except(:tag_names))
        format.html { redirect_to @post, notice: "Post was successfully updated." }
        format.json { render :show, status: :ok, location: @post }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @post.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /posts/1 or /posts/1.json
  def destroy
    @post.destroy!

    respond_to do |format|
      format.html { redirect_to posts_path, status: :see_other, notice: "Post was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private

    def set_post
      begin
        @post = Post.find(params.expect(:id))
      rescue ActiveRecord::RecordNotFound => e
        redirect_to posts_path
      end
    end

    def authorize_edit
      if Current.user != @post.user
        redirect_to posts_path, notice: "Cannot edit except your posts"
      end
    end

    def post_params
      params.require(:post).permit(:title, :body, tag_names: [])
    end

    def find_or_create_tags(names)
      names.reject(&:blank?).map { |name| Tag.find_or_create_by(name: name.strip.downcase) }
    end

    def extract_tags(ar)
      return [] if ar.blank?

      ar.split(",").map(&:strip).uniq.map do |tag|
        Tag.find_or_create_by(name: tag.downcase)
      end
    end
end
