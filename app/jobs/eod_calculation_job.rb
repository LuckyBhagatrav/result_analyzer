class EodCalculationJob < ApplicationJob
  queue_as :default

  def perform(date = Time.zone.today)
    DailyResultStatsCalculator.call(date: date)
    if MonthlySchedule.monthly_calc_day?(date)
      MonthlyAverageResultsCalculator.call(run_date: date)
    end
  end
end
