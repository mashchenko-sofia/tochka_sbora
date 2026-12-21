puts "Создание категорий..."

categories_list = [
  "Языки и знакомства",
  "Волонтёрство",
  "Карьера и бизнес",
  "Кино и театр",
  "Хобби и увлечения",
  "Семья и дети",
  "Спорт и движ"
]

categories_list.each_with_index do |name, index|
  category = Category.find_or_initialize_by(name: name)
  category.position = index + 1 if category.respond_to?(:position=)
  category.save!
end

puts "Категорий в базе: #{Category.count}"
