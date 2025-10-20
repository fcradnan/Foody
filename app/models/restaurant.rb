class Restaurant < ApplicationRecord
  belongs_to :user
  has_many :dishes, dependent: :destroy
  has_many :orders, dependent: :destroy
  has_many :reviews, dependent: :destroy
  has_one_attached :logo
  
  validates :name, presence: true
  validates :address, presence: true
  validates :category, presence: true
  
  scope :by_category, ->(category) { where(category: category) if category.present? }
  scope :search_by_name, ->(query) { where("name LIKE ?", "%#{query}%") if query.present? }
end
