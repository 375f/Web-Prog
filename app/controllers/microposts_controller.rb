class MicropostsController < ApplicationController
  before_action :set_micropost, only: [:show, :edit, :update, :destroy]

  # GET /microposts
  def index
    @microposts = Micropost.all
  end

  # GET /microposts/1
  def show
  end

  # GET /microposts/new
  def new
    @micropost = Micropost.new
  end

  # GET /microposts/1/edit
  def edit
  end

  # POST /microposts
  def create
    user =
      if defined?(current_user) && current_user
        current_user
      elsif micropost_params[:user_id].present?
        User.find_by(id: micropost_params[:user_id]) || User.first_or_create!(
          name:  "Example User",
          email: "example-user@example.com"
        )
      else
        User.first_or_create!(
          name:  "Example User",
          email: "example-user@example.com"
        )
      end

    content = micropost_params[:content].to_s.strip
    content = "Test micropost" if content.empty?
    content = content[0, 140]

    @micropost = user.microposts.build(content: content)

    if @micropost.save
      flash[:success] = "Micropost created."
      redirect_to @micropost   # ← было: redirect_to microposts_url
    else
      Rails.logger.error "Micropost save failed: #{@micropost.errors.full_messages.join(', ')}"
      render :new
    end
  end

  # PATCH/PUT /microposts/1
  def update
    if @micropost.update(micropost_params)
      flash[:success] = "Micropost updated."
      redirect_to micropost_url(@micropost)
    else
      render :edit
    end
  end

  # DELETE /microposts/1
  def destroy
    @micropost.destroy
    flash[:success] = "Micropost deleted."
    redirect_to microposts_url
  end

  private

    def set_micropost
      @micropost = Micropost.find(params[:id])
    end

    def micropost_params
      params.require(:micropost).permit(:content, :user_id)
    end
end
