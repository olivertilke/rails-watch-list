class BookmarksController < ApplicationController
  def new
    # find list for bookmark
    @list = List.find(params[:list_id])
    @bookmark = Bookmark.new
  end

  def create
    @list = List.find(params[:list_id])
    @bookmark = Bookmark.new(bookmark_params)
    # connect bookmark with list
    @bookmark.list = @list

    if @bookmark.save
      redirect_to list_path(@list), notice: "Film added to list, brooo!"
    else
      # if error, :new page reload and keep @list
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    @bookmark = Bookmark.find(params[:id])
    # remember list prior to nuking
    list = @bookmark.list
    @bookmark.destroy
    redirect_to list_path(list), status: :see_other, notice: "Nuked the movie out of the DB!"
  end

  private

  def bookmark_params
    # comment and movie id
    params.require(:bookmark).permit(:comment, :movie_id)
  end
end
