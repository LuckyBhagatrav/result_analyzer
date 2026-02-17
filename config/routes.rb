Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      resources :results, only: [:create]
      resources :daily_stats, only: [:index]
      resources :monthly_averages, only: [:index]
    end
  end
end
