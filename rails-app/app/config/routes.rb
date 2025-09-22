Rails.application.routes.draw do
  root "hello#index"
  get "*path", to: "hello#index"
end
