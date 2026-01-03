::Rails.application.routes.draw do
  namespace :api do
    namespace :v1 do
      resources :users do
        collection do
          post :login
          post :register
          get :detail
        end
      end

      resources :categories
      resources :transactions
      resources :budgets
    end
  end
end
