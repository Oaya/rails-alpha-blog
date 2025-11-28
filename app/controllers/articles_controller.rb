class ArticlesController < ApplicationController
  before_action :set_article, only: [ :show, :edit, :update, :destroy ]
  before_action :require_user, except: [ :index, :show ]
  before_action :require_same_user, only: [ :edit, :update, :destroy ]


  # GET /articles/:id. gets a specific article from the database
  def show
  end

  # GET /articles. gests all articles from the database
  def index
    @articles = Article.paginate(page: params[:page], per_page: 2)
  end

  # GET /articles/new. displays a form for creating a new article
  def new
    @categories = Category.all
    @article = Article.new
  end

  # GET /articles/:id/edit. displays a form for editing an existing article
  def edit
  end

  # POST /articles. creates a new article in the database
  def create
    @article = Article.new(article_params)
    @article.user = current_user

    if @article.save
      flash[:notice] = "Article was successfully created"
      redirect_to @article
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @article.update(article_params)
      flash[:notice] = "Article was successfully updated"
      redirect_to @article
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    if @article.destroy
      redirect_to articles_path
    end
  end

  private

  def set_article
    @article = Article.find(params[:id])
  end

  def article_params
    params.require(:article).permit(:title, :description, category_ids: [])
  end

  def require_same_user
    if current_user != @article.user && !current_user.admin?
      flash[:alert] = "You can only delete or edit your own article"
      redirect_to @article
    end
  end
end
