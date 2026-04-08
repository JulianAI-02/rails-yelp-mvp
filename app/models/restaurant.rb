class Restaurant < ApplicationRecord
  CATEGORIES = [ "chinese", "italian", "japanese", "french", "belgian" ]

  # Validierungen
  validates :name, presence: true
  validates :address, presence: true
  validates :category, presence: true, inclusion: { in: CATEGORIES }

  # Ein Restaurant hat viele Reviews. Mitlöschen, wenn Resto gelöscht wird
  has_many :reviews, dependent: :destroy
end
