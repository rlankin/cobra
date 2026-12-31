# frozen_string_literal: true

module Api
  module V1
    module Public
      # Controller for the User resource.
      class UsersController < PublicApiController
        def index
          add_total_stat(params)

          users = UserResource.all(params)
          respond_with(users)
        end

        def show
          user = UserResource.find(params)
          respond_with(user)
        end
      end
    end
  end
end
