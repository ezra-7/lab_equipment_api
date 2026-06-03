class EquipmentController < ApplicationController
  before_action :find_equipment, only: [:show, :update, :destroy]

  # GET /equipment
  def index
    equipment = Equipment.includes(:category).order(:name)
    equipment = equipment.where(status: params[:status]) if params[:status].present?
    render json: equipment.as_json(
      include: { category: { only: :name } },
      except: [:category_id]
    )
  end

  # GET /equipment/:id
  def show
    render json: @equipment.as_json(
      include: [
        { category: { only: :name } },
        { maintenance_records: { order: { performed_at: :desc } } }
      ],
      except: [:category_id]
    )
  end

  # POST /equipment
  def create
    equipment = Equipment.new(equipment_params)
    if equipment.save
      render json: equipment.as_json(include: { category: { only: :name } }, except: [:category_id]), status: :created
    else
      render json: { errors: equipment.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /equipment/:id
  def update
    if @equipment.update(equipment_params)
      render json: @equipment.as_json(include: { category: { only: :name } }, except: [:category_id])
    else
      render json: { errors: @equipment.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # DELETE /equipment/:id
  def destroy
    @equipment.destroy
    head :no_content
  end

  private

  def find_equipment
    @equipment = Equipment.find(params[:id])
  end

  def equipment_params
    params.require(:equipment).permit(:name, :serial_number, :status, :category_id)
  end
end
