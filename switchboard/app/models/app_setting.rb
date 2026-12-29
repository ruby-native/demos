class AppSetting < ApplicationRecord
  STACKS = %w[turbo plain inertia_react inertia_vue].freeze
  FUTURE_STACKS = %w[htmx].freeze

  validates :stack, inclusion: { in: STACKS }

  def self.current
    first_or_create!(stack: "turbo")
  end
end
