class PhotographsController < ApplicationController
  before_action :_set_photograph, only: %i[ show edit update destroy ]

  def index
    @photographs = Photograph.all
  end

  def show
  end

  def new
    @photograph = Photograph.new
  end

  def edit
  end

  def create
    @photograph = Photograph.new(_photograph_params)
    @photograph.user = current_user

    if @photograph.save
      redirect_to @photograph, notice: "Photograph was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @photograph.update(_photograph_params)
      redirect_to @photograph, notice: "Photograph was successfully updated.", status: :see_other
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @photograph.destroy!

    redirect_to photographs_path, notice: "Photograph was successfully destroyed.", status: :see_other
  end

  private
    def _set_photograph
      @photograph = Photograph.find(params[:id])
    end

    def _photograph_params
      params.require(:photograph).permit(:title, :photograph)
    end
end
