class ListsController < ApplicationController
  def index
    @lists = List.all
  end

  def show
    @list = List.find(params[:id])
  end

  def new
    @list = List.new
  end

  def create
    @list = List.new(list_params)
    if @list.save
      redirect_to list_path(@list), notice: "List got created and looks perfect, bro"
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  # Strong Params only name
  def list_params
    params.require(:list).permit(:name)
  end
end
