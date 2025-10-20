class Dish < ApplicationRecord
  belongs_to :restaurant
  has_many :order_items, dependent: :destroy
  has_many :reviews, dependent: :destroy
  has_one_attached :image
  
  validates :name, presence: true
  validates :price, presence: true, numericality: { greater_than: 0 }
  validates :category, presence: true
  
  scope :available, -> { where(available: true) }
  scope :by_category, ->(category) { where(category: category) if category.present? }
  scope :search_by_name, ->(query) { where("name LIKE ?", "%#{query}%") if query.present? }
end
