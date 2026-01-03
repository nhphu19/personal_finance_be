module V1
  module Users
    class Register
      prepend ::SimpleCommand

      attr_reader :name, :email, :password

      def initialize(params)
        @name = params[:name]
        @email = params[:email]
        @password = params[:password]
      end

      def call
        user = ::User.new(user_params)

        unless user.save
          user.errors.full_messages.each do |message|
            errors.add(:base, message)
          end
          return
        end

        { token: generate_token(user) }
      end

      private

      def user_params
        {
          name:,
          email:,
          password:
        }
      end

      def generate_token(user)
        payload = { user_id: user.id, exp: 24.hours.from_now.to_i }
        ::JwtToken.encode(payload)
      end
    end
  end
end
