class Transaction < ApplicationRecord
  belongs_to :holding
  
  TRANSACTION_TYPES = ['buy', 'sell'].freeze
  
  validates :transaction_type, inclusion: { in: TRANSACTION_TYPES }
  validates :quantity, numericality: { greater_than: 0 }
  validates :price, numericality: { greater_than: 0 }
  validates :transaction_date, presence: true
  
  scope :recent, -> { order(transaction_date: :desc) }
  scope :buys, -> { where(transaction_type: 'buy') }
  scope :sells, -> { where(transaction_type: 'sell') }
end