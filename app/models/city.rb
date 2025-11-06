class City < ApplicationRecord
  has_many :restaurants, dependent: :destroy

  validates :name, presence: true, uniqueness: { scope: :province }
  validates :province, presence: true
  validates :population, numericality: { greater_than: 0 }, allow_nil: true
end
