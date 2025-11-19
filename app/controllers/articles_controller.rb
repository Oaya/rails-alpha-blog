class ArticlesController < ApplicationController
  #GET /articles/:id. gets a specific article from the database
  def show
    @article = Article.find(params[:id])
  end

  #GET /articles. gests all articles from the database
  def index
    @articles = Article.all
  end

  #GET /articles/new. displays a form for creating a new article
  def new
    @article = Article.new
  end

  #POST /articles. creates a new article in the database
  def create
    @article = Article.new(params.require(:article).permit(:title, :description))

    if @article.save
      redirect_to @article
    else
      render 'new'
    end
  end
end