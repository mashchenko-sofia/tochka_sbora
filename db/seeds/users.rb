puts "Создание пользователей..."

users_data = [
  { email_address: "anya@tochka-sbora.ru", name: "Аня Смирнова", phone: "+7 900 800 10 20", city: "Москва" },
  { email_address: "ivan@tochka-sbora.ru", name: "Иван Петров", phone: "+7 900 800 10 21", city: "Москва" },
  { email_address: "elena@tochka-sbora.ru", name: "Елена Соколова", phone: "+7 900 800 10 22", city: "Москва" },
  { email_address: "max@tochka-sbora.ru", name: "Максим Волков", phone: "+7 900 800 10 23", city: "Москва" }
]

users_data.each do |attrs|
  User.find_or_create_by!(email_address: attrs[:email_address]) do |user|
    user.password = "password123"
    user.password_confirmation = "password123"
    user.name = attrs[:name] if user.respond_to?(:name=)
    user.phone = attrs[:phone] if user.respond_to?(:phone=)
    user.city = attrs[:city] if user.respond_to?(:city=)
  end
end

puts "Пользователей в базе: #{User.count}"
