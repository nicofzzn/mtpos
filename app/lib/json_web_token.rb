class JsonWebToken
  SECRET_KEY = Rails.application.credentials.secret_key_base.to_s
  ALGORITHM = "HS256".freeze
  ISSUER = "pos_api".freeze
  AUDIENCE = "pos_client".freeze

  def self.encode(payload, exp = 15.minutes.from_now)
    payload[:exp] = exp.to_i
    payload[:iat] = Time.now.to_i
    payload[:iss] = ISSUER
    payload[:aud] = AUDIENCE
    payload[:jti] = SecureRandom.uuid

    JWT.encode(payload, SECRET_KEY, ALGORITHM)
  end

  def self.decode(token)
    decoded = JWT.decode(token, SECRET_KEY, true, {
      algorithm: ALGORITHM,
      verify_iss: true,
      verify_aud: true,
      verify_iat: true
    })[0]
    HashWithIndifferentAccess.new(decoded)
  rescue JWT::ExpiredSignature => e
    Rails.logger.warn("JWT Security: Token expired - #{e.message}")
    nil
  rescue JWT::InvalidIssuerError, JWT::InvalidAudError => e
    Rails.logger.warn("JWT Security: Invalid Issuer/Audience - #{e.message}")
    nil
  rescue JWT::DecodeError => e
    # This catches malformed tokens or bad signatures (tampering)
    Rails.logger.warn("JWT Security: Decode failed or tampered token - #{e.message}")
    nil
  end
end
