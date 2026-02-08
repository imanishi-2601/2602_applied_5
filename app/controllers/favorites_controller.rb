class FavoritesController < ApplicationController
  before_action :set_book

  def create
    Current.session.user.favorites.find_or_create_by!(book: @book)
    respond_to do |format|
      format.turbo_stream
      format.html { redirect_back fallback_location: books_path }
    end
  end

  def destroy
    favorite = Current.session.user.favorites.find_by(book: @book)
    favorite&.destroy
    respond_to do |format|
      format.turbo_stream
      format.html { redirect_back fallback_location: books_path }
    end
  end

  private

  def set_book
    @book = Book.find(params[:book_id])
  end
end