class OrderPolicy < ApplicationPolicy
  def show?
    user.admin? || record.user_id == user.id || 
    user.restaurant_owner? && record.order_items.joins(:dish).where(dishes: { restaurant_id: user.restaurants.pluck(:id) }).exists? ||
    user.rider?
  end
end