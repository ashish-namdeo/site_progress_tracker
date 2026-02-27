# Seed Users
admin = User.find_or_create_by!(email: 'admin@example.com') do |user|
  user.name = 'Admin User'
  user.password = 'password123'
  user.password_confirmation = 'password123'
  user.role = :admin
end

supervisor = User.find_or_create_by!(email: 'supervisor@example.com') do |user|
  user.name = 'Supervisor One'
  user.password = 'password123'
  user.password_confirmation = 'password123'
  user.role = :supervisor
end

# Seed Sites
site = Site.find_or_create_by!(name: 'Skyline Heights') do |s|
  s.location = 'Mumbai, MH'
  s.client_name = 'Adani Realty'
  s.start_date = Date.today - 30.days
  s.end_date = Date.today + 180.days
  s.contract_value = 5000000
  s.target_quantity = 1000
  s.unit = 'sq ft'
  s.supervisor = supervisor
  s.payment_received = 1200000
end

# Seed Daily Progress
5.times do |i|
  qty = [20, 30, 0, 15, 25][i]
  delay = qty.zero? ? 'Rain' : nil
  
  dp = DailyProgress.new(
    site: site,
    date: Date.today - (5 - i).days,
    work_type: ['Excavation', 'Foundation', 'RCC', 'Masonry', 'RCC'][i],
    description: "Daily work log for day #{i+1}",
    quantity_completed: qty,
    labor_count: rand(5..20),
    machine_hours: rand(1..8),
    weather: ['Sunny', 'Rainy', 'Cloudy', 'Sunny', 'Sunny'][i],
    labor_cost: rand(1000..5000),
    machine_cost: rand(2000..8000),
    material_cost: rand(5000..15000),
    other_cost: rand(100..1000),
    delay_reason: delay
  )
  
  # For seeds, bypass photo validation if needed or add a dummy attachment
  # Model validates photo on :create.
  dp.save(validate: false) 
end

puts "Seed completed for PRD (Revised) schema!"
