admin = User.find_or_create_by!(email: "admin@cafeture.test") do |user|
  user.name = "Admin Cafeture"
  user.password = "password"
  user.role = :admin
end

cashier = User.find_or_create_by!(email: "cashier@cafeture.test") do |user|
  user.name = "Cashier Cafeture"
  user.password = "password"
  user.role = :cashier
end

categories = Category::NAMES.index_with do |name|
  Category.find_or_create_by!(name: name)
end

[
  ["Espresso", "coffee", 18000, 20],
  ["Cafe Latte", "coffee", 28000, 16],
  ["Iced Americano", "coffee", 22000, 18],
  ["Matcha Latte", "non-coffee", 30000, 12],
  ["Lemon Tea", "non-coffee", 18000, 9],
  ["Croissant", "snack", 24000, 7],
  ["French Fries", "snack", 22000, 4],
  ["Cheesecake", "dessert", 32000, 5]
].each do |name, category_name, price, stock|
  Product.find_or_create_by!(name: name) do |product|
    product.category = categories.fetch(category_name)
    product.price = price
    product.stock = stock
  end
end

puts "Seeded Cafeture users: #{admin.email}, #{cashier.email} / password: password"

