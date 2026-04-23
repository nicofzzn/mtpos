puts "🧹 Cleaning up database..."
# Delete in reverse order of dependencies to avoid foreign key constraints
InventoryTransaction.destroy_all
Product.destroy_all
User.destroy_all
Account.destroy_all

puts "🌱 Seeding Accounts and Users..."

# ---------------------------------------------------------
# 1. THE MAIN DEVELOPMENT ACCOUNT
# ---------------------------------------------------------
main_account = Account.create!(name: "nicofz", subdomain: "nicofz")

# Wrap the creation in the acts_as_tenant block so the gem knows
# which account ID to attach to these users.
ActsAsTenant.with_tenant(main_account) do
  # Predictable Admin Account
  admin = User.create!(
    name: "admin",
    email: "admin@example.com",
    password: "123123",
    password_confirmation: "123123",
    role: "admin"
  )
  puts "Created Admin: admin@example.com / 123132"

  # Random Cashiers for the main account
  3.times do
    User.create!(
      name: Faker::Name.name,
      email: Faker::Internet.unique.email,
      password: "123123",
      password_confirmation: "123123",
      role: "cashier"
    )
  end

  puts "☕ Brewing up Products for #{main_account.name}..."

  20.times do
    # Generate a realistic IDR price (e.g., 15000, 24000)
    idr_price = Faker::Number.between(from: 15, to: 45) * 1000

    product = Product.create!(
      name: "#{Faker::Coffee.blend_name} #{Faker::Coffee.variety}",
      sku: Faker::Barcode.unique.ean,
      price: idr_price
    )

    # Immediately log the initial stock movement, tied to the Admin!
    product.inventory_transactions.create!(
      transaction_type: :initial_stock,
      quantity: rand(20..100),
      user: admin,
      notes: "Initial seed stock"
    )
  end
end

# ---------------------------------------------------------
# 2. RANDOM TENANT ACCOUNTS (To test data isolation)
# ---------------------------------------------------------
2.times do
  tenant_name = Faker::Company.name
  tenant_account = Account.create!(name: tenant_name, subdomain: tenant_name.parameterize)

  ActsAsTenant.with_tenant(tenant_account) do
    # Admin for the random shop
    tenant_admin = User.create!(
      name: Faker::Name.name,
      email: Faker::Internet.unique.email,
      password: "123123",
      password_confirmation: "123123",
      role: "admin"
    )

    # Cashiers for the random shop
    2.times do
      User.create!(
        name: Faker::Name.name,
        email: Faker::Internet.unique.email,
        password: "123123",
        password_confirmation: "123123",
        role: "cashier"
      )
    end

    puts "🛒 Stocking shelves for #{tenant_account.name}..."

    10.times do
      product = Product.create!(
        name: Faker::Food.dish, # Let's make the other shops sell food
        sku: Faker::Barcode.unique.ean,
        price: Faker::Number.between(from: 10, to: 80) * 1000
      )

      product.inventory_transactions.create!(
        transaction_type: :initial_stock,
        quantity: rand(10..50),
        user: tenant_admin,
        notes: "Opening inventory"
      )
    end
  end
end

puts "✅ Seed finished successfully!"
puts "📊 Database Status:"
puts "- Accounts: #{Account.count}"
puts "- Users: #{User.count}"
puts "- Products: #{Product.count}"
puts "- Transactions: #{InventoryTransaction.count}"
