module Api
  module V1
    class UsersController < ApplicationController
      include ::Authenticable

      skip_before_action :authenticate_request, only: %i[login register]

      def login
        cmd = ::V1::Users::Login.new(login_params).call

        if cmd.success?
          render_success(cmd.result)
        else
          render_error(cmd.errors.full_messages.join(', '))
        end
      end

      def register
        cmd = ::V1::Users::Register.new(register_params).call

        if cmd.success?
          render_success(cmd.result)
        else
          render_error(cmd.errors.full_messages.join(', '))
        end
      end

      def detail
        render_success(
          {
            id: current_user.id,
            email: current_user.email,
            name: current_user.name,
            created_at: current_user.created_at
          }
        )
      end

      private

      def login_params
        params.permit(:email, :password)
      end

      def register_params
        params.permit(:name, :email, :password)
      end
    end
  end
end
