# db/seeds.rb
# ==============================

puts "Clearing existing data..."
OrderItem.destroy_all
Order.destroy_all
Dish.destroy_all
Restaurant.destroy_all
Review.destroy_all
User.destroy_all

# ==============================
# USERS
# ==============================
puts "Creating users..."

admin = User.create!(
  email: 'admin@foodapp.pk',
  password: 'password',
  name: 'Admin User',
  role: 'admin',
  phone: '0300-1234567',
  address: 'Main Boulevard, Lahore'
)

restaurant_owner1 = User.create!(
  email: 'owner1@foodapp.pk',
  password: 'password',
  name: 'Restaurant Owner 1',
  role: 'restaurant_owner',
  phone: '0301-2345678',
  address: 'Model Town, Lahore'
)

restaurant_owner2 = User.create!(
  email: 'owner2@foodapp.pk',
  password: 'password',
  name: 'Restaurant Owner 2',
  role: 'restaurant_owner',
  phone: '0302-3456789',
  address: 'DHA Phase 5, Karachi'
)

rider = User.create!(
  email: 'rider@foodapp.pk',
  password: 'password',
  name: 'Delivery Rider',
  role: 'rider',
  phone: '0303-4567890',
  address: 'Shahrah-e-Faisal, Karachi'
)

customer1 = User.create!(
  email: 'customer1@foodapp.pk',
  password: 'password',
  name: 'Ali Khan',
  role: 'customer',
  phone: '0304-5678901',
  address: 'Gulberg, Lahore'
)

customer2 = User.create!(
  email: 'customer2@foodapp.pk',
  password: 'password',
  name: 'Sara Ahmed',
  role: 'customer',
  phone: '0305-6789012',
  address: 'Clifton, Karachi'
)

# ==============================
# RESTAURANTS
# ==============================
puts "Creating Pakistani restaurants..."

lahore_restaurant = Restaurant.create!(
  name: 'Butt Karahi',
  description: 'Famous for its traditional Lahori karahi cooked in desi ghee and served with fresh naan.',
  address: 'Lakshmi Chowk, Lahore',
  category: 'Desi',
  user: restaurant_owner1
)
lahore_restaurant.logo.attach(io: File.open(Rails.root.join('app/assets/images/seed/buttkarahi.jpg')), filename: 'buttkarahi.jpg', content_type: 'image/jpg')

karachi_restaurant = Restaurant.create!(
  name: 'Kolachi Restaurant',
  description: 'Enjoy authentic Pakistani and BBQ cuisine with a scenic view of the sea.',
  address: 'Do Darya, Karachi',
  category: 'BBQ',
  user: restaurant_owner2
)
karachi_restaurant.logo.attach(io: File.open(Rails.root.join('app/assets/images/seed/kolachi_restaurant.jpg')), filename: 'kolachi_restaurant.jpg', content_type: 'image/jpeg')

islamabad_restaurant = Restaurant.create!(
  name: 'Monal Islamabad',
  description: 'Fine dining experience offering a mix of Pakistani and continental dishes with panoramic views.',
  address: 'Pir Sohawa, Islamabad',
  category: 'Fine Dining',
  user: restaurant_owner2
)
islamabad_restaurant.logo.attach(io: File.open(Rails.root.join('app/assets/images/seed/monal_islamabad.jpg')), filename: 'monal_islamabad.jpg', content_type: 'image/jpeg')

# ==============================
# DISHES
# ==============================
puts "Creating dishes..."

# Butt Karahi dishes
karahi = Dish.create!(
  name: 'Chicken Karahi',
  description: 'Signature Lahori-style chicken karahi cooked with tomatoes, ginger, and green chilies.',
  price: 1200,
  available: true,
  category: 'Karahi',
  restaurant: lahore_restaurant
)
karahi.image.attach(io: File.open(Rails.root.join('app/assets/images/seed/karahi.jpg')), filename: 'karahi.jpg', content_type: 'image/jpeg')

naan = Dish.create!(
  name: 'Tandoori Naan',
  description: 'Soft tandoori naan served hot from the clay oven.',
  price: 50,
  available: true,
  category: 'Bread',
  restaurant: lahore_restaurant
)
naan.image.attach(io: File.open(Rails.root.join('app/assets/images/seed/naan.jpg')), filename: 'naan.jpg', content_type: 'image/jpeg')

lassi = Dish.create!(
  name: 'Sweet Lassi',
  description: 'Refreshing yogurt drink served chilled, a perfect match for spicy food.',
  price: 150,
  available: true,
  category: 'Beverage',
  restaurant: lahore_restaurant
)
lassi.image.attach(io: File.open(Rails.root.join('app/assets/images/seed/lassi.jpg')), filename: 'lassi.jpg', content_type: 'image/jpeg')

# Kolachi Restaurant dishes
seekh_kabab = Dish.create!(
  name: 'Beef Seekh Kabab',
  description: 'Juicy grilled kebabs made from spiced minced beef.',
  price: 900,
  available: true,
  category: 'BBQ',
  restaurant: karachi_restaurant
)
seekh_kabab.image.attach(io: File.open(Rails.root.join('app/assets/images/seed/seekh_kabab.jpg')), filename: 'seekh_kabab.jpg', content_type: 'image/jpeg')

malai_boti = Dish.create!(
  name: 'Chicken Malai Boti',
  description: 'Tender chicken pieces marinated in creamy sauce, grilled to perfection.',
  price: 850,
  available: true,
  category: 'BBQ',
  restaurant: karachi_restaurant
)
malai_boti.image.attach(io: File.open(Rails.root.join('app/assets/images/seed/malai_boti.jpg')), filename: 'malai_boti.jpg', content_type: 'image/jpeg')

kulfi = Dish.create!(
  name: 'Pista Kulfi',
  description: 'Traditional Pakistani ice cream made with pistachios and milk.',
  price: 250,
  available: true,
  category: 'Dessert',
  restaurant: karachi_restaurant
)
kulfi.image.attach(io: File.open(Rails.root.join('app/assets/images/seed/kulfi.jpg')), filename: 'kulfi.jpg', content_type: 'image/jpeg')

# Monal Islamabad dishes
biryani = Dish.create!(
  name: 'Chicken Biryani',
  description: 'Fragrant rice cooked with spiced chicken and herbs.',
  price: 750,
  available: true,
  category: 'Rice',
  restaurant: islamabad_restaurant
)
biryani.image.attach(io: File.open(Rails.root.join('app/assets/images/seed/biryani.jpg')), filename: 'biryani.jpg', content_type: 'image/jpeg')

haleem = Dish.create!(
  name: 'Beef Haleem',
  description: 'Slow-cooked stew made with wheat, lentils, and spiced minced beef.',
  price: 600,
  available: true,
  category: 'Main Course',
  restaurant: islamabad_restaurant
)
haleem.image.attach(io: File.open(Rails.root.join('app/assets/images/seed/haleem.jpg')), filename: 'haleem.jpg', content_type: 'image/jpeg')

chai = Dish.create!(
  name: 'Karak Chai',
  description: 'Strong, sweet tea brewed with milk and cardamom.',
  price: 120,
  available: true,
  category: 'Beverage',
  restaurant: islamabad_restaurant
)
chai.image.attach(io: File.open(Rails.root.join('app/assets/images/seed/chai.jpg')), filename: 'chai.jpg', content_type: 'image/jpeg')

# ==============================
# ORDERS
# ==============================
puts "Creating orders..."

order1 = Order.create!(
  user: customer1,
  restaurant: lahore_restaurant,
  status: 'completed',
  total_amount: 1400,
  delivery_address: customer1.address,
  payment_method: 'credit_card'
)
OrderItem.create!(order: order1, dish: karahi, quantity: 1, price: karahi.price)
OrderItem.create!(order: order1, dish: naan, quantity: 4, price: naan.price)
OrderItem.create!(order: order1, dish: lassi, quantity: 2, price: lassi.price)

order2 = Order.create!(
  user: customer2,
  restaurant: karachi_restaurant,
  status: 'in_progress',
  total_amount: 1000,
  delivery_address: customer2.address,
  payment_method: 'cash'
)
OrderItem.create!(order: order2, dish: seekh_kabab, quantity: 1, price: seekh_kabab.price)
OrderItem.create!(order: order2, dish: kulfi, quantity: 1, price: kulfi.price)

order3 = Order.create!(
  user: customer1,
  restaurant: islamabad_restaurant,
  status: 'pending',
  total_amount: 870,
  delivery_address: customer1.address,
  payment_method: 'credit_card'
)
OrderItem.create!(order: order3, dish: biryani, quantity: 1, price: biryani.price)
OrderItem.create!(order: order3, dish: chai, quantity: 1, price: chai.price)

# ==============================
# REVIEWS
# ==============================
puts "Creating reviews..."

Review.create!(
  user: customer1,
  restaurant: lahore_restaurant,
  dish: karahi,
  rating: 5,
  comment: 'Best karahi in Lahore! So flavorful and authentic.'
)

Review.create!(
  user: customer2,
  restaurant: karachi_restaurant,
  dish: malai_boti,
  rating: 4,
  comment: 'Perfectly grilled and juicy BBQ — loved it!'
)

Review.create!(
  user: customer1,
  restaurant: islamabad_restaurant,
  dish: biryani,
  rating: 5,
  comment: 'Tastes just like home! Excellent quality and spices.'
)

puts "Pakistani seed data created successfully!"
