class Equipment < ApplicationRecord
  belongs_to :category
  has_many :maintenance_records, dependent: :destroy

  VALID_STATUSES = %w[available in_use maintenance].freeze
  SERIAL_REGEX = /\A[A-Z]{3}-\d{3}\z/

  validates :name, presence: true
  validates :name, length: { minimum: 3 }
  validates :serial_number, presence: true
  validates :serial_number, uniqueness: true
  validates :serial_number, format: { with: SERIAL_REGEX, message: "must be in format XXX-NNN (e.g., LAP-001)" }
  validates :status, presence: true
  validates :status, inclusion: { in: VALID_STATUSES, message: "%{value} is not a valid status" }
  validates :category_id, presence: true

  validate :category_must_exist
  validate :name_must_contain_letter

  private

  def category_must_exist
    return unless category_id.present?
    errors.add(:category, "must exist") unless Category.exists?(category_id)
  end

  def name_must_contain_letter
    return unless name.present?
    unless name.match?(/[a-zA-Z]/)
      errors.add(:name, "must contain at least one letter")
    end
  end
end
