Rails.application.routes.draw do
  get "/colleges" => "colleges#index"
  get "/colleges/:id" => "colleges#show"
  post "/colleges" => "colleges#create"
  patch "/colleges/:id" => "colleges#update"
  delete "/colleges/:id" => "colleges#destroy"
end