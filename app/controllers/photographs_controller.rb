class PhotographsController < ApplicationController
  def index
    @photographs = Photograph.all
  end

  def new
    @photograph = Photograph.new
  end

  def create
    @photograph = Photograph.new(_photograph_params)
    @photograph.user = current_user

    if @photograph.save
      redirect_to photographs_path, notice: "Photograph was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  private
    def _photograph_params
      params.require(:photograph).permit(:title, :photograph)
    end
end
