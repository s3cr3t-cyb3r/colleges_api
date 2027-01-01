class College < ApplicationRecord
    validates :name, presence: true, uniqueness: true
    validates :location,  presence: true
    validates :acceptance_rate, numericality: { greater_than: 1.9 }
end
