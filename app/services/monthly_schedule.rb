class MonthlySchedule
  def self.monthly_calc_day?(date)
    date == monday_of_week_of_third_wednesday(date)
  end

  def self.monday_of_week_of_third_wednesday(date)
    third_wed = third_wednesday(date.year, date.month)
    third_wed.beginning_of_week(:monday).to_date
  end

  def self.third_wednesday(year, month)
    first_day = Date.new(year, month, 1)
    first_wed = first_day + ((3 - first_day.wday) % 7) # Wed = 3
    first_wed + 14
  end
end
