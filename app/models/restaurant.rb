class Restaurant < ApplicationRecord
  belongs_to :city
  has_many :reviews, dependent: :destroy

  validates :name, presence: true
  validates :cuisine, presence: true
  validates :rating, numericality: { greater_than_or_equal_to: 0, less_than_or_equal_to: 5 }, allow_nil: true
end
