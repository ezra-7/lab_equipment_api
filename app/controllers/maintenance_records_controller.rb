class MaintenanceRecordsController < ApplicationController
  before_action :find_maintenance_record, only: [:show, :update, :destroy]

  # GET /maintenance_records
  def index
    records = MaintenanceRecord.includes(:equipment).order(performed_at: :desc)
    records = records.where(equipment_id: params[:equipment_id]) if params[:equipment_id].present?
    render json: records.as_json(
      include: { equipment: { only: :name } },
      except: [:equipment_id]
    )
  end

  # GET /maintenance_records/:id
  def show
    render json: @maintenance_record.as_json(
      include: { equipment: { only: :name } },
      except: [:equipment_id]
    )
  end

  # POST /maintenance_records
  def create
    record = MaintenanceRecord.new(maintenance_record_params)
    if record.save
      render json: record.as_json(
        include: { equipment: { only: :name } },
        except: [:equipment_id]
      ), status: :created
    else
      render json: { errors: record.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /maintenance_records/:id
  def update
    if @maintenance_record.update(maintenance_record_params)
      render json: @maintenance_record.as_json(
        include: { equipment: { only: :name } },
        except: [:equipment_id]
      )
    else
      render json: { errors: @maintenance_record.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # DELETE /maintenance_records/:id
  def destroy
    @maintenance_record.destroy
    head :no_content
  end

  private

  def find_maintenance_record
    @maintenance_record = MaintenanceRecord.find(params[:id])
  end

  def maintenance_record_params
    params.require(:maintenance_record).permit(:description, :performed_at, :equipment_id)
  end
end
