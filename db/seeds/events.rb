puts "Создание событий..."

organizers = User.all.to_a
raise "Сначала нужно создать пользователей!" if organizers.empty?

events_by_category = {
  "Языки и знакомства" => [
    { title: "English Speaking Club за утренним кофе", address: "Кофейня на Маросейке", online: false, capacity: 10, starts_at: Time.current.change(hour: 19, min: 0) },
    { title: "Испанский разговорный клуб для начинающих", address: "Онлайн в Zoom", online: true, capacity: 15, starts_at: 1.day.from_now.change(hour: 20, min: 0) },
    { title: "Быстрые знакомства и настолки", address: "Антикафе на Чистых прудах", online: false, capacity: 25, starts_at: 5.days.from_now.change(hour: 18, min: 30) }
  ],
  "Волонтёрство" => [
    { title: "Помощь приюту для собак в Бирюлёво", address: "ул. Востряковский проезд, 10", online: false, capacity: 20, starts_at: 2.days.from_now.change(hour: 11, min: 0) },
    { title: "Сбор и сортировка вещей для благотворительного фонда", address: "Склад на Павелецкой", online: false, capacity: 12, starts_at: 4.days.from_now.change(hour: 14, min: 0) },
    { title: "Эко-субботник в Битцевском лесу", address: "Вход со стороны м. Новоясеневская", online: false, capacity: 50, starts_at: 6.days.from_now.change(hour: 10, min: 30) }
  ],
  "Карьера и бизнес" => [
    { title: "Завтрак предпринимателей и IT-специалистов", address: "Ресторан на Белорусской", online: false, capacity: 10, starts_at: 1.day.from_now.change(hour: 10, min: 0) },
    { title: "Разбор резюме и подготовка к собеседованиям", address: "Онлайн в Google Meet", online: true, capacity: 30, starts_at: 3.days.from_now.change(hour: 19, min: 30) },
    { title: "Нетворкинг для дизайнеров и продакт-менеджеров", address: "Коворкинг на Хлебозаводе", online: false, capacity: 45, starts_at: 5.days.from_now.change(hour: 19, min: 0) }
  ],
  "Кино и театр" => [
    { title: "Кинопоказ и обсуждение классики французской новой волны", address: "Киноклуб на Покровке", online: false, capacity: 18, starts_at: Time.current.change(hour: 20, min: 0) },
    { title: "Совместный поход в театр им. Вахтангова", address: "ул. Арбат, 26", online: false, capacity: 8, starts_at: 4.days.from_now.change(hour: 19, min: 0) },
    { title: "Онлайн-просмотр короткометражек с режиссёром", address: "Онлайн", online: true, capacity: 60, starts_at: 6.days.from_now.change(hour: 21, min: 0) }
  ],
  "Хобби и увлечения" => [
    { title: "Настолки на крыше: Бункер, Колонизаторы и Каркассон", address: "Лофт на Курской", online: false, capacity: 10, starts_at: 5.days.from_now.change(hour: 19, min: 0) },
    { title: "Мастер-класс по гончарному делу и лепке", address: "Студия на Бауманской", online: false, capacity: 8, starts_at: 2.days.from_now.change(hour: 18, min: 0) },
    { title: "Книжный клуб: обсуждаем современную прозу", address: "Онлайн", online: true, capacity: 15, starts_at: 3.days.from_now.change(hour: 19, min: 30) }
  ],
  "Семья и дети" => [
    { title: "Семейный квест в парке Сокольники", address: "Парк Сокольники, главный вход", online: false, capacity: 25, starts_at: 5.days.from_now.change(hour: 12, min: 0) },
    { title: "Творческая мастерская для родителей и детей 5+", address: "Центр на Фрунзенской", online: false, capacity: 12, starts_at: 6.days.from_now.change(hour: 11, min: 30) },
    { title: "Встреча мам в декрете: прогулка и кофе", address: "Парк Горького", online: false, capacity: 10, starts_at: 1.day.from_now.change(hour: 13, min: 0) }
  ],
  "Спорт и движ" => [
    { title: "Йога на Павелецкой. Для новичков и продвинутых", address: "Студия рядом с м. Павелецкая", online: false, capacity: 15, starts_at: 7.days.from_now.change(hour: 18, min: 0) },
    { title: "Утренняя пробежка на 5 км по набережной", address: "Лужнецкая набережная", online: false, capacity: 30, starts_at: 5.days.from_now.change(hour: 9, min: 30) },
    { title: "Утренняя онлайн-зарядка и растяжка", address: "Онлайн", online: true, capacity: 50, starts_at: 1.day.from_now.change(hour: 8, min: 30) }
  ]
}

events_by_category.each do |category_name, events|
  category = Category.find_by!(name: category_name)

  events.each_with_index do |attrs, idx|
    Event.find_or_create_by!(title: attrs[:title]) do |event|
      event.description = "Присоединяйтесь к нашей компании! Будем рады новым участникам."
      event.starts_at = attrs[:starts_at]
      event.ends_at = attrs[:starts_at] + 2.hours
      event.address = attrs[:address]
      event.online = attrs[:online]
      event.capacity = attrs[:capacity]
      event.category = category
      event.organizer = organizers[idx % organizers.size]
      event.status = :published
      event.visibility = 0
    end
  end
end

puts "Событий в базе: #{Event.count}"
