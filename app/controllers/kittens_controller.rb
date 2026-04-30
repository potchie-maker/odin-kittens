class KittensController < ApplicationController
  before_action :set_kitten, only: [:show, :edit, :update, :destroy]

  def index
    @kittens = Kitten.all

    respond_to do |format|
      format.html
      format.json { render :json => @kittens }
    end
  end

  def show
    respond_to do |format|
      format.html
      format.json { render :json => @kitten }
    end
  end

  def new
    @kitten = Kitten.new
  end

  def edit
  end

  def create
    @kitten = Kitten.build(kitten_params)

    if @kitten.save
      redirect_to @kitten, notice: "You saved the kitten!"
    else
      flash.now[:alert] = "Stop playing. You really NEED to save this kitten, dude..."
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @kitten.update(kitten_params)
      redirect_to @kitten, notice: "You swapped the kitten for a new one! Idk how to feel about that."
    else
      flash.now[:alert] = "Some kittens just can't be changed."
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    @kitten.destroy!

    redirect_to root_path, notice: "You abandoned the kitten, smh."
  end

  private

    def set_kitten
      @kitten = Kitten.find(params.expect(:id))
    end

    def kitten_params
      params.expect(kitten: [:name, :age, :cuteness, :softness])
    end
end
