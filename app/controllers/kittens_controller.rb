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
      flash[:success] = "The kitten was successfully added. :D"
      redirect_to @kitten
    else
      flash.now[:error] = "The kitten couldn't be added... :("
      render :new, status: :unprocessable_entity
    end
  end

  def show
  end

  def edit
  end

  def update
    if @kitten.update(kitten_params)
      flash[:success] = "The kitten was successfully updated. :D"
      redirect_to @kitten
    else
      flash.now[:error] = "The kitten couldn't be updated... :("
      render :edit
    end
  end

  def destroy
    @kitten.destroy

    flash[:success] = "The kitten was successfully deleted. :("

    redirect_to root_path, status: :see_other
  end

  private

  def set_kitten
    @kitten = Kitten.find(params[:id])
  end

  def kitten_params
    params.expect(kitten: [ :name, :age, :cuteness, :softness ])
  end
end
