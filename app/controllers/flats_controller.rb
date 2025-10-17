class FlatsController < ApplicationController
  before_action :set_flat, only: %i[show edit update destroy]

  def index
    if params[:query].present?
      query = params[:query].to_s.strip
      adapter = ActiveRecord::Base.connection.adapter_name.downcase

      if adapter.include?("postgres")
        @flats = Flat.where("name ILIKE :q OR address ILIKE :q", q: "%#{query}%")
      else
        @flats = Flat.where("LOWER(name) LIKE :q OR LOWER(address) LIKE :q", q: "%#{query.downcase}%")
      end
    else
      @flats = Flat.all
    end
  end

  def show; end

  def new
    @flat = Flat.new
  end

  def create
    @flat = Flat.new(flat_params)
    if @flat.save
      redirect_to @flat, notice: "Flat creado correctamente."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @flat.update(flat_params)
      redirect_to @flat, notice: "Flat actualizado."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @flat.destroy
    redirect_to flats_path, notice: "Flat eliminado.", status: :see_other
  end

  private

  def set_flat
    @flat = Flat.find(params[:id])
  end

  def flat_params
    params.require(:flat).permit(:name, :address, :description, :price_per_night, :number_of_guests, :picture_url) # picture_url es opcional #9
  end
end
