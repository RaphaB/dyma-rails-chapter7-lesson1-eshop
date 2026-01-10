categories = []
time = DateTime.current

10.times do
  name = Faker::Commerce.department
  categories << {
    name: name,
    slug: name.gsub(/[^A-z]+/, "_").downcase,
    description: Faker::Lorem.paragraph,
    created_at: time,
    updated_at: time
  }
end

Category.insert_all categories

products = []

Category.all.each do |category|
  rand(5..10).times do
    products << {
      name: Faker::Commerce.product_name,
      price: rand(1..2000),
      description: Faker::Lorem.paragraph,
      stock_quantity: rand(1..10),
      caracteristics: Faker::Lorem.sentences(number: rand(0..5)),
      category_id: category.id,
      created_at: time,
      updated_at: time
    }
  end
end

Product.insert_all products
