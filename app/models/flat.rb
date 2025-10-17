class Flat < ApplicationRecord
  scope :search, ->(term) {
    next all if term.blank?
    adapter = ActiveRecord::Base.connection.adapter_name.downcase
    if adapter.include?("postgres")
      where("name ILIKE :q OR address ILIKE :q", q: "%#{term}%")
    else
      where("LOWER(name) LIKE :q OR LOWER(address) LIKE :q", q: "%#{term.downcase}%")
    end
  }

  validates :name, presence: true
  validates :address, presence: true
  validates :description, presence: true
  validates :price_per_night,
            presence: true,
            numericality: { only_integer: true, greater_than_or_equal_to: 0 }
  validates :number_of_guests,
            presence: true,
            numericality: { only_integer: true, greater_than: 0 }

  validates :picture_url,
            format: { with: URI::DEFAULT_PARSER.make_regexp(%w[http https]) },
            allow_blank: true
end
