class Task < ApplicationRecord
  validates :title, presence: true

  scope :active, -> { where(completed: false).order(created_at: :desc) }
  scope :archived, -> { where(completed: true).order(updated_at: :desc) }
end
