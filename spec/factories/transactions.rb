FactoryBot.define do
  factory :transaction do
    holding { nil }
    transaction_type { "MyString" }
    quantity { "9.99" }
    price { "9.99" }
    transaction_date { "2025-12-13" }
    notes { "MyText" }
  end
end
