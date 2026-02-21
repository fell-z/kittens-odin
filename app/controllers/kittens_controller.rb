class KittensController < ApplicationController
  before_action :set_kitten, except: %i[ index new create ]

  def index
    @kittens = Kitten.all
  end

  def new
    @kitten = Kitten.new
  end

  def create
    @kitten = Kitten.new(kitten_params)

    if @kitten.save
      flash[:success] = "Your kitten was successfully added."
      redirect_to @kitten
    else
      flash.now[:error] = "Your kitten couldn't be added..."
      render :new, status: :unprocessable_entity
    end
  end

  def show
  end

  def edit
  end

  def update
    if @kitten.update(kitten_params)
      flash[:success] = "Your kitten was successfully updated."
      redirect_to @kitten
    else
      flash.now[:error] = "Your kitten couldn't be updated..."
      render :edit
    end
  end

  def destroy
    @kitten.destroy

    redirect_to root_path, status: :see_other
  end

  private

  def set_kitten
    @kitten = Kitten.find(params[:id])
  end
end
