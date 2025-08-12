class PetsController < ApplicationController
  before_action :set_pet, only: [ :show, :edit, :update ]
  def index
    @pets = Pet.all
  end
  
  def show; end

  def new
    @pet = Pet.new
  end

  def create
    @pet = Pet.new(pet_params)

    if @pet.save
      redirect_to pet_path(@pet)
    end
  end

  def edit
    @action = params[:action]
  end

  def update
    if @pet.update(pet_params)
      redirect_to pet_path(@pet)
    end
  end

  private

  def set_pet
    @pet = Pet.find(params[:id])
  end

  def pet_params
    params.require(:pet).permit(:name, :species, :address, :date_found, :is_returned)
  end
end
