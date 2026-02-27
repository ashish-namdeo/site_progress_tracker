Rails.application.routes.draw do
  devise_for :users
  
  authenticated :user, ->(u) { u.admin? } do
    root to: 'dashboards#admin', as: :admin_root
  end

  authenticated :user, ->(u) { u.supervisor? } do
    root to: 'dashboards#supervisor', as: :supervisor_root
  end

  devise_scope :user do
    get '/admin/login', to: 'devise/sessions#new'
    get '/user/login', to: 'devise/sessions#new'
  end

  # Fallback for unauthenticated users
  root to: redirect('/user/login')

  # Admin Namespace
  namespace :admin do
    resources :sites do
      resources :instructions, only: [:create]
      get 'report', on: :member
    end
    resources :supervisors, except: [:show] do
      patch :toggle_active, on: :member
    end
    get 'weekly_summary', to: 'site_reports#weekly_summary'
  end

  # Supervisor/General Space
  resources :sites, only: [:index, :show] do
    resources :daily_progresses
    get 'report', on: :member
  end

  get 'dashboard', to: 'dashboards#index'
end
