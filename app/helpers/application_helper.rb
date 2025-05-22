module ApplicationHelper
    def time_based_greeting
      current_hour = Time.current.hour
    
      case current_hour
      when 6..11 
        "Good morning!"
      when 12..17 
        "Good afternoon!"
      when 18..20 
        "Good evening!"
      else # 9 PM to 4 AM
        "Good night!"
      end
    end
end
