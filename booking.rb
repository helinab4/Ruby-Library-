class Booking
  attr_reader :user, :resource, :status, :created_at

  def initialize(user:, resource:)
    raise BookingError, "Resource is not available" unless resource.available?
    @user = user
    @resource = resource
    @status = "active"
    @created_at = Time.now
    resource.assign_booking(self)
  end

  def cancel!
    return unless @status == "active"
    @status = "cancelled"
    @resource.clear_booking
  end
end

#BOOKINGS