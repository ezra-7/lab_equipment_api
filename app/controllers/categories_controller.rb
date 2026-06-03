class CategoriesController < ApplicationController
  before_action :find_category, only: [:show, :update, :destroy]

  # GET /categories
  def index
    categories = Category.order(:name)
    render json: categories
  end

  # GET /categories/:id
  def show
    render json: @category.as_json.merge(equipment_count: @category.equipment.count)
  end

  # POST /categories
  def create
    category = Category.new(category_params)
    if category.save
      render json: category, status: :created
    else
      render json: { errors: category.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /categories/:id
  def update
    if @category.update(category_params)
      render json: @category
    else
      render json: { errors: @category.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # DELETE /categories/:id
  def destroy
    if @category.equipment.any?
      render json: {
        error: "Cannot delete category. #{@category.equipment.count} equipment items still belong to it."
      }, status: :conflict
    else
      @category.destroy
      head :no_content
    end
  end

  private

  def find_category
    @category = Category.find(params[:id])
  end

  def category_params
    params.require(:category).permit(:name)
  end
end
