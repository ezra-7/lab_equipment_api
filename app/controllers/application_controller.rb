class ApplicationController < ActionController::API
  rescue_from ActiveRecord::RecordNotFound, with: :not_found

  private

  def not_found
    resource_name = controller_name.classify
    render json: { error: "#{resource_name} not found" }, status: :not_found
  end
end
