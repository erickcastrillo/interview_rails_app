json.extract! user, :id, :name, :is_cool, :reason_for_cool, :created_at, :updated_at
json.url user_url(user, format: :json)
