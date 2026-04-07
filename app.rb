require_relative 'user'
require_relative 'resource'
require_relative 'booking'
require_relative 'errors'


puts "Creating users..."
user1 = User.new(id: 1, name: "Alice", role: "student")
user2 = User.new(id: 2, name: "Bob", role: "student")

puts "Creating resources..."
res1 = Resource.new(id: 1, name: "Microscope", category: "lab")
res2 = Resource.new(id: 2, name: "Projector", category: "presentation")

puts "Creating valid booking..."
booking1 = Booking.new(user: user1, resource: res1)
puts "Booking1 status: #{booking1.status}"
puts "Res1 available? #{res1.available?}"

puts "\nTrying conflicting booking..."
begin
  booking_conflict = Booking.new(user: user2, resource: res1)
rescue BookingError => e
  puts "Conflict blocked: #{e.message}"
end

puts "\nCancelling first booking..."
booking1.cancel!
puts "Booking1 status: #{booking1.status}"
puts "Res1 available? #{res1.available?}"

puts "\nNow resource is available again!"

#APP