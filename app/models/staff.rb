# frozen_string_literal: true

# A user that is helping to run a tournament and has elevated privileges.
class Staff < ApplicationRecord
  self.table_name = 'staff'

  enum :role, { organizer: 0, administrator: 1, assistant: 2 }

  attribute :created_at, :datetime
  attribute :updated_at, :datetime

  belongs_to :user
  belongs_to :tournament
end
