class Order < ApplicationRecord
  belongs_to :user
  has_many :order_items, dependent: :destroy

  enum :status, {
    pending: 0,
    processing: 1,
    shipped: 2,
    delivered: 3,
    cancelled: 4
  }

  scope :paid, -> { where.not(paid_at: nil) }
  scope :recent_first, -> { order(created_at: :desc) }

  validates :customer_name, :customer_email, presence: true
  validates :total_cents, numericality: { greater_than: 0 }

  def items_count
    order_items.sum(&:quantity)
  end

  def total
    total_cents / 100.0
  end

  def reference_code
    "CMD-#{id.to_s.rjust(3, '0')}"
  end

  def status_label
    {
      "pending" => "En attente",
      "processing" => "En traitement",
      "shipped" => "Expédiée",
      "delivered" => "Livrée",
      "cancelled" => "Annulée"
    }.fetch(status, status.humanize)
  end

  def advance_status!
    return if delivered? || cancelled?

    update!(status: self.class.statuses.keys[self.class.statuses[status] + 1])
  end
end
