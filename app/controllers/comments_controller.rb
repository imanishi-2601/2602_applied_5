class CommentsController < ApplicationController
  def create
    @book = Book.find(params[:book_id])
    @comment = @book.comments.new(comment_params)
    @comment.user = Current.session.user

    respond_to do |format|
      if @comment.save
      #同期通信用
        #redirect_back fallback_location: book_path(@book), notice: "Comment created!"
      #else
        #redirect_back fallback_location: book_path(@book), alert: "Comment failed."
      #end

      #非同期通信用
        format.turbo_stream
        format.html { redirect_back fallback_location: book_path(@book), notice: "Comment created!" }
      else
        format.turbo_stream   # ← 画面差し替え枠を返す（成功時と同じ枠）
        format.html { redirect_back fallback_location: book_path(@book), alert: "Comment failed." }
      end #if用
    end #respond_to用
  end #create用

  def destroy
    @book = Book.find(params[:book_id])
    @comment = @book.comments.find(params[:id])
    @comment.destroy
    @comments = @book.comments.includes(:user).order(created_at: :desc)
    @comment = Comment.new

    respond_to do |format|
      format.turbo_stream
        format.html { redirect_back fallback_location: book_path(@book), notice: "Comment destroyed!" }
    end
  end #destroy用

  private

  def comment_params
    params.require(:comment).permit(:body)
  end
end