class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :access_logs, dependent: :destroy
  validate :password_complexity

  private
  def password_complexity
    return if password.blank?

    unless password =~ /[A-Z]/
      errors.add :password, "must contain at least 1 uppercase letter"
    end

    unless password =~ /[a-z]/
      errors.add :password, "must contain at least 1 lowercase letter"
    end

    unless password =~ /\d/
      errors.add :password, "must contain at least 1 digit"
    end

    unless password =~ /[^A-Za-z0-9]/
      errors.add :password, "must contain at least 1 special character"
    end
  end
end
