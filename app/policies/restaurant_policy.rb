class RestaurantPolicy < ApplicationPolicy
  class Scope < Scope
    def resolve
      # Everyone can see all restaurants
      scope.all
    end
  end

  # Anyone logged in or not can see list
  def index?
    true
  end

  # Anyone can view details
  def show?
    true
  end

  # Only restaurant owners can create
  def create?
    user.present? && user.restaurant_owner?
  end

  def new?
    create?
  end

  # Only the restaurant's owner or admin can update
  def update?
    user.present? && (user.admin? || record.user == user)
  end

  def edit?
    update?
  end

  # Only the restaurant's owner or admin can delete
  def destroy?
    user.present? && (user.admin? || record.user == user)
  end
end
