class ArticlesController < ApplicationController
  #GET /articles/:id. gets a specific article from the database
  def show
    @article = Article.find(params[:id])
  end

  #GET /articles. gests all articles from the database
  def index
    @articles = Article.all
  end
end