class Holding < ApplicationRecord
  belongs_to :portfolio
  has_many :transactions, dependent: :destroy
  
  ASSET_CLASSES = ['Stocks', 'Bonds', 'ETF', 'Mutual Fund', 'Real Estate', 'Cryptocurrency', 'Cash'].freeze
  
  validates :ticker, presence: true, uniqueness: { scope: :portfolio_id }
  validates :name, presence: true
  validates :quantity, numericality: { greater_than: 0 }
  validates :purchase_price, numericality: { greater_than: 0 }
  validates :current_price, numericality: { greater_than_or_equal_to: 0 }
  validates :asset_class, inclusion: { in: ASSET_CLASSES }
  
  # Current market value
  def market_value
    quantity * current_price
  end
  
  # Total cost basis
  def cost_basis
    quantity * purchase_price
  end
  
  # Gain or loss in dollars
  def gain_loss
    market_value - cost_basis
  end
  
  # Gain or loss percentage
  def gain_loss_percentage
    return 0 if cost_basis.zero?
    ((gain_loss / cost_basis) * 100).round(2)
  end
end