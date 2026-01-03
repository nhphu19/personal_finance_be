class ApplicationController < ::ActionController::API
  protected

  def render_success(data, status: :ok)
    render(json: { data: data }, status: status)
  end

  def render_error(message, status: :unprocessable_entity, errors: nil)
    response = { error: message }
    response[:errors] = errors if errors.present?
    render(json: response, status: status)
  end
end
