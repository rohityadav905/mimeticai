class Event < ApplicationRecord
  belongs_to :user
  def as_json(options = {})
    zone = ActiveSupport::TimeZone.new("Mumbai")
    {
      :id       =>  self.id,
      :title    =>  ' ',
      # :start    =>  start_time.in_time_zone(zone).strftime('%Y-%m-%dT%H:%M:%S'),
      # :end      =>  end_time.in_time_zone(zone).strftime('%Y-%m-%dT%H:%M:%S'),
      # start_time.strftime('%H:%M-%p')
      :start    =>  start_time.strftime('%Y-%m-%dT%H:%M:%S'),
      :end      =>  end_time.strftime('%Y-%m-%dT%H:%M:%S'),
      :allDay   =>  false
    }
  end
end
