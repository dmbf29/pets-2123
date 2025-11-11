class PetsController < ApplicationController

  # /pets
  def index
    @pets = Pet.all
  end

  # /pets/1
  def show
    @pet = Pet.find(params[:id])
  end

  # /pets/new
  def new
    @pet = Pet.new
  end

  def create
    @pet = Pet.new(pet_params)
    if @pet.save
      redirect_to pet_path(@pet)
    else
      # show the form again if it doesnt save
      render :new, status: :unprocessable_entity
    end
  end

  # click a link on the show page
  def destroy
    @pet = Pet.find(params[:id])
    @pet.destroy
    redirect_to pets_path, status: :see_other
  end

  private

  def pet_params
    params.require(:pet).permit(:name, :address, :found_on, :species)
  end
end
