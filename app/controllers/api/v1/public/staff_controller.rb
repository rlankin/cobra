# frozen_string_literal: true

module Api
  module V1
    module Public
      # Controller for the Staff resource.
      class StaffController < PublicApiController
        def index
          params[:filter] ||= {}
          params[:filter][:tournament_id] = params[:tournament_id]
          add_total_stat(params)
          base_scope = staff_base_scope
          staff = StaffResource.all(params, base_scope)
          respond_with(staff)
        end

        def show
          base_scope = staff_base_scope.where(tournament_id: params[:tournament_id])
          staff = staffResource.find(params, base_scope)
          respond_with(staff)
        end

        private

        def staff_base_scope
          tournaments_scope = Tournament.public_tournaments
          if current_user.present?
            private_owned_scope = Tournament.where(private: true, user_id: current_user.id)
            tournaments_scope = tournaments_scope.or(private_owned_scope)
          end
          Staff.where(tournament: tournaments_scope).preload(tournament: :user)
        end
      end
    end
  end
end
