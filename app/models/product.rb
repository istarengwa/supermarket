class Product < ApplicationRecord
  enum :category, {
    arbre_chat: 0,
    flipper: 1,
    cartes: 2,
    lampe: 3
  }

  CATEGORY_LABELS = {
    "arbre_chat" => "Arbre à Chat",
    "flipper" => "Flipper",
    "cartes" => "Cartes à Collectionner",
    "lampe" => "Lampe à Huile"
  }.freeze

  scope :active, -> { where(active: true) }
  scope :ordered, -> { order(:position, :name) }

  validates :name, :description, :emoji, presence: true
  validates :price_cents, numericality: { greater_than: 0 }
  validates :position, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true

  def price
    price_cents / 100.0
  end

  def category_label
    CATEGORY_LABELS.fetch(category, category.humanize)
  end
end
