class MaintenanceRecord < ApplicationRecord
  belongs_to :equipment

  validates :description, presence: true
  validates :performed_at, presence: true
  validates :equipment_id, presence: true

  validate :performed_at_cannot_be_in_the_future
  validate :equipment_must_exist

  private

  def performed_at_cannot_be_in_the_future
    return unless performed_at.present?
    if performed_at > Time.current
      errors.add(:performed_at, "cannot be in the future")
    end
  end

  def equipment_must_exist
    return unless equipment_id.present?
    errors.add(:equipment, "must exist") unless Equipment.exists?(equipment_id)
  end
end
