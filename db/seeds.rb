puts "Seeding accounts and users..."

5.times do |i|
  account = Account.create!(
    name: "Business #{i + 1}",
    subdomain: "business#{i + 1}"
  )

  User.create!(
    account: account,
    name: "Admin #{i + 1}",
    email: "admin#{i + 1}@example.com",
    password: "password123",
    role: "admin"
  )
end

puts "Created #{Account.count} accounts and #{User.count} users."
