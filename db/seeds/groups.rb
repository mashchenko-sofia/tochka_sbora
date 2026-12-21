puts "Создание групп (компаний)..."

organizers = User.all.to_a
fallback_category = Category.first

groups_data = [
  {
    title: "Группа любителей настольных игр",
    description: "Собираемся каждую неделю играть в Каркассон, Бункер, Колонизаторов и сложные стратегии.",
    city: "Москва",
    rating: 4.8,
    members_count: 530,
    category_name: "Хобби и увлечения"
  },
  {
    title: "English & Coffee Moscow",
    description: "Практикуем разговорный английский за утренним кофе в уютных кофейнях центра Москвы.",
    city: "Москва",
    rating: 4.9,
    members_count: 340,
    category_name: "Языки и знакомства"
  },
  {
    title: "Беговой клуб на набережной",
    description: "Утренние и вечерние пробежки для любого уровня подготовки. Готовимся к забегам вместе.",
    city: "Москва",
    rating: 4.7,
    members_count: 415,
    category_name: "Спорт и движ"
  },
  {
    title: "Киноклуб на Покровке",
    description: "Смотрим авторское кино, классику мирового кинематографа и обсуждаем фильмы после сеанса.",
    city: "Москва",
    rating: 4.9,
    members_count: 280,
    category_name: "Кино и театр"
  },
  {
    title: "IT-завтраки и нетворкинг",
    description: "Встречи разработчиков, дизайнеров и продакт-менеджеров. Обмен опытом и поиск партнёров.",
    city: "Москва",
    rating: 4.8,
    members_count: 610,
    category_name: "Карьера и бизнес"
  },
  {
    title: "Доброе дело: помощь приютам",
    description: "Регулярные выезды в приюты для животных, помощь с выгулом и сбором кормов.",
    city: "Москва",
    rating: 5.0,
    members_count: 195,
    category_name: "Волонтёрство"
  },
  {
    title: "Активные выходные с детьми",
    description: "Совместные прогулки, квесты в парках и творческие мастер-классы для родителей с детьми.",
    city: "Москва",
    rating: 4.8,
    members_count: 240,
    category_name: "Семья и дети"
  },
  {
    title: "Книжный клуб «Между строк»",
    description: "Читаем одну книгу в месяц и встречаемся обсудить сюжет и героев за чашкой чая.",
    city: "Санкт-Петербург",
    rating: 4.9,
    members_count: 170,
    category_name: "Хобби и увлечения"
  },
  {
    title: "Походы выходного дня по Подмосковью",
    description: "Однодневные маршруты на 15–20 км по красивым местам области для любителей природы.",
    city: "Москва",
    rating: 4.7,
    members_count: 390,
    category_name: "Спорт и движ"
  }
]

groups_data.each_with_index do |attrs, idx|
  lookup_field = Group.column_names.include?("title") ? :title : :name
  category = Category.find_by(name: attrs[:category_name]) || fallback_category

  Group.find_or_create_by!(lookup_field => attrs[:title]) do |group|
    group.description = attrs[:description] if group.respond_to?(:description=)
    group.city = attrs[:city] if group.respond_to?(:city=)
    group.rating = attrs[:rating] if group.respond_to?(:rating=)
    group.members_count = attrs[:members_count] if group.respond_to?(:members_count=)
    group.category = category if category && group.respond_to?(:category=)

    if organizers.any?
      group.organizer = organizers[idx % organizers.size] if group.respond_to?(:organizer=)
    end
  end
end

puts "Групп в базе: #{Group.count}"