class ArticlesController < ApplicationController
  # GET /articles/:id. gets a specific article from the database
  def show
    @article = Article.find(params[:id])
  end

  # GET /articles. gests all articles from the database
  def index
    @articles = Article.all
  end

  # GET /articles/new. displays a form for creating a new article
  def new
    @article = Article.new
  end

  # GET /articles/:id/edit. displays a form for editing an existing article
  def edit
    @article = Article.find(params[:id])
  end

  # POST /articles. creates a new article in the database
  def create
    @article = Article.new(params.require(:article).permit(:title, :description))

    if @article.save
      flash[:notice] = "Article was successfully created"
      redirect_to @article
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    @article = Article.find(params[:id])
    if @article.update(params.require(:article).permit(:title, :description))
      flash[:notice] = "Article was successfully updated"
      redirect_to @article
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @article = Article.find(params[:id])
    if @article.destroy
      redirect_to articles_path
    end
  end
end
