class Order < ApplicationRecord
  belongs_to :user
  belongs_to :restaurant
  has_many :order_items, dependent: :destroy
  
  validates :status, presence: true
  validates :total_amount, presence: true, numericality: { greater_than_or_equal_to: 0 }
  validates :delivery_address, presence: true
  validates :payment_method, presence: true
  
  scope :pending, -> { where(status: 'placed') }
  scope :in_progress, -> { where(status: ['accepted', 'preparing', 'on_the_way']) }
  scope :completed, -> { where(status: 'delivered') }
  
  def update_status(new_status)
    update(status: new_status)
    # Broadcast status update via ActionCable
    ActionCable.server.broadcast("order_#{id}", { status: new_status })
  end
end
