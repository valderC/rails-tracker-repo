class Portfolio < ApplicationRecord
  has_many :holdings, dependent: :destroy
  has_many :transactions, through: :holdings
  
  validates :name, presence: true
  validates :initial_investment, numericality: { greater_than_or_equal_to: 0 }
  
  # Calculate total current value
  def current_value
    holdings.sum { |h| h.quantity * h.current_price }
  end
  
  # Calculate total gain/loss
  def total_gain_loss
    current_value - total_invested
  end
  
  # Calculate percentage gain/loss
  def percentage_return
    return 0 if total_invested.zero?
    ((current_value - total_invested) / total_invested) * 100
  end
  
  # Total amount invested
  def total_invested
    holdings.sum { |h| h.quantity * h.purchase_price }
  end
  
  # Asset allocation breakdown
  def asset_allocation
    total = current_value
    return {} if total.zero?
    
    holdings.group_by(&:asset_class).transform_values do |holdings_group|
      value = holdings_group.sum { |h| h.quantity * h.current_price }
      {
        value: value,
        percentage: (value / total * 100).round(2)
      }
    end
  end
end