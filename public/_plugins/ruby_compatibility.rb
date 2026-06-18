# frozen_string_literal: true

# Liquid 4 expects Object#tainted? on Ruby versions where the method was removed.
class Object
  def tainted?
    false
  end unless method_defined?(:tainted?)
end

class String
  def tainted?
    false
  end unless method_defined?(:tainted?)
end
