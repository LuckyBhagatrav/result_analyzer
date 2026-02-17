namespace :eod do
  desc "Run EOD calculations"
  task run: :environment do
    EodCalculationJob.perform_now(Time.zone.today)
  end
end
