Rails.application.routes.draw do
  # 7 RESTful routes:
    # get index, 
    # get show, 
    # get new, 
    # post create, 
    # get edit, 
    # patch update, 
    # delete destroy
  
  resources "companies"
  resources "contacts"
  resources "activities"
  resources "tasks"
  resources "users"
  
  resources "sessions"
  get("/login", {:controller => "sessions", :action => "new"})
  get("/logout", {:controller => "sessions", :action => "destroy"})
  
  # Landing page (aka root route)
  get("/", {:controller => "sessions", :action => "new"})
end
