# frozen_string_literal: true

# Public resource for Staff objects.
class StaffResource < ApplicationResource
  primary_endpoint '/tournaments/:tournament_id/staff', %i[index show]
  self.validate_endpoints = false

  self.type = 'staff'

  attribute :id, :integer
  attribute :user_id, :integer
  attribute :tournament_id, :integer
  attribute :role, :string

  belongs_to :user
  belongs_to :tournament
end
