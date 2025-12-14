FactoryBot.define do
  factory :holding do
    portfolio { nil }
    ticker { "MyString" }
    name { "MyString" }
    quantity { "9.99" }
    purchase_price { "9.99" }
    current_price { "9.99" }
    asset_class { "MyString" }
  end
end
