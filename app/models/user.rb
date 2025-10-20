class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
         
  has_one_attached :profile_picture
  has_many :restaurants, dependent: :destroy
  has_many :orders, dependent: :destroy
  has_many :reviews, dependent: :destroy
  
  validates :role, presence: true, inclusion: { in: %w[customer restaurant_owner rider admin] }
  validates :name, presence: true
  
  def customer?
    role == 'customer'
  end
  
  def restaurant_owner?
    role == 'restaurant_owner'
  end
  
  def rider?
    role == 'rider'
  end
  
  def admin?
    role == 'admin'
  end
end
