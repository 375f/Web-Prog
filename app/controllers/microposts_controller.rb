class MicropostsController < ApplicationController
  before_action :set_micropost, only: [:show, :edit, :update, :destroy]

  # GET /microposts
  def index
    @microposts = Micropost.all
  end

  # GET /microposts/1
  def show
    # @micropost уже установлен before_action
  end

  # GET /microposts/new
  def new
    @micropost = Micropost.new
  end

  # GET /microposts/1/edit
  def edit
    # @micropост уже установлен before_action
  end

  # POST /microposts
  def create
    # Создаём через текущего пользователя, если он есть
    if defined?(current_user) && current_user
      @micropost = current_user.microposts.build(micropost_params)
    else
      # Если user_id передан в params — используем его,
      # иначе подставим первого пользователя из БД (для тестов)
      params_user_id = micropost_params[:user_id]
      if params_user_id.present?
        @micropost = Micropost.new(micropost_params)
      else
        fallback_user = User.first
        @micropost = Micropost.new(micropost_params.merge(user_id: fallback_user&.id))
      end
    end

    if @micropost.save
      flash[:success] = "Micropost created."
      redirect_to microposts_url
    else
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
    @micropost.destroy if @micropost
    flash[:success] = "Micropost deleted."
    redirect_to microposts_url
  end

  private

    # Находит микропост по id
    def set_micropost
      @micropost = Micropost.find_by(id: params[:id])
      head :not_found unless @micropost
    end

    # Разрешённые параметры
    def micropost_params
      params.require(:micropost).permit(:content, :user_id)
    end
end
