puts "Cleaning existing data..."
OrderItem.destroy_all
Order.destroy_all
Sku.destroy_all
Product.destroy_all
User.destroy_all
Distributor.destroy_all

puts "Creating Admin User..."
User.create!(
  email: 'admin@unionswiss.com',
  password: 'admin123',
  password_confirmation: 'admin123',
  user_type: 'admin'
)

puts "\nCreating Distributors..."
american_beauty = Distributor.create!(
  name: 'American Beauty Distributors',
  currency: 'USD'
)

wellness = Distributor.create!(
  name: 'Wellness ZA',
  currency: 'ZAR'
)

# Distributor Users
puts "\nCreating Distributor Users..."
User.create!(
  email: 'orders@america.com',
  password: 'america123',
  password_confirmation: 'america123',
  user_type: 'distributor',
  distributor: american_beauty
)

User.create!(
  email: 'purchasing@wellnessza.com',
  password: 'wellness123',
  password_confirmation: 'wellness123',
  user_type: 'distributor',
  distributor: wellness
)

puts "\nCreating Products..."
bio_oil_60 = Product.create!(
  name: 'Bio-Oil Skincare Oil 60ml',
  description: 'Specialist skincare product that helps improve the appearance of scars, stretch marks and uneven skin tone.'
)

bio_oil_125 = Product.create!(
  name: 'Bio-Oil Skincare Oil 125ml',
  description: 'Specialist skincare oil in larger format. Helps improve the appearance of scars, stretch marks and uneven skin tone.'
)

bio_oil_200 = Product.create!(
  name: 'Bio-Oil Skincare Oil 200ml',
  description: 'Economy size Bio-Oil for long-term skincare treatment. Clinically proven to improve skin appearance.'
)

puts "\nCreating SKUs (Product + Distributor intersection)..."

# SKUs for American Beauty Distributors
Sku.create!(
  product: bio_oil_60,
  distributor: american_beauty,
  name: bio_oil_60.name,
  sku_code: 'CAP-BIO-60',
  currency: 'ZAR',
  price: 150.00
)

Sku.create!(
  product: bio_oil_125,
  distributor: american_beauty,
  name: bio_oil_125.name,
  sku_code: 'CAP-BIO-125',
  currency: 'ZAR',
  price: 250.00
)

Sku.create!(
  product: bio_oil_200,
  distributor: american_beauty,
  name: bio_oil_200.name,
  sku_code: 'CAP-BIO-200',
  currency: 'ZAR',
  price: 350.00
)

# SKUs for Wellness ZA
Sku.create!(
  product: bio_oil_60,
  distributor: wellness,
  name: bio_oil_60.name,
  sku_code: 'WEL-BIO-60',
  currency: 'ZAR',
  price: 145.00
)

Sku.create!(
  product: bio_oil_125,
  distributor: wellness,
  name: bio_oil_125.name,
  sku_code: 'WEL-BIO-125',
  currency: 'ZAR',
  price: 245.00
)

Sku.create!(
  product: bio_oil_200,
  distributor: wellness,
  name: bio_oil_200.name,
  sku_code: 'WEL-BIO-200',
  currency: 'ZAR',
  price: 340.00
)

puts "\n✅ Seed data created successfully!"
puts "-----------------------------------"
puts "📦 Products: #{Product.count}"
puts "🏢 Distributors: #{Distributor.count}"
puts "🏷️  SKUs: #{Sku.count}"
puts "👤 Users: #{User.count}"
puts "   - Admin: #{User.where(user_type: 'admin').count}"
puts "   - Distributors: #{User.where(user_type: 'distributor').count}"
puts "-----------------------------------"
puts "\n🔑 Login Credentials:"
puts "Admin: admin@unionswiss.com / admin123"
puts "Distributor 1: orders@america.com / america123"
puts "Distributor 2: purchasing@wellnessza.com / wellness123"
