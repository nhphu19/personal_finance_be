module V1
  module Users
    class Login
      prepend ::SimpleCommand

      attr_reader :email, :password

      def initialize(params)
        @email = params[:email]
        @password = params[:password]
      end

      def call
        unless user.present?
          errors.add(:base, 'Invalid email or password')
          return
        end

        unless user.authenticate(password)
          errors.add(:base, 'Invalid email or password')
          return
        end

        { token: generate_token }
      end

      private

      def user
        @user ||= ::User.find_by(email:)
      end

      def generate_token
        payload = { user_id: user.id, exp: 24.hours.from_now.to_i }
        ::JwtToken.encode(payload)
      end
    end
  end
end
