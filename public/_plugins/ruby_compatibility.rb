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

# Pathutil Ruby 3 compatibility patch for Jekyll 3.9
begin
  require "pathutil"

  class Pathutil
    def read(*args, **kwd)
      kwd[:encoding] ||= encoding
      if normalize[:read]
        File.read(self, *args, **kwd).encode({
          :universal_newline => true
        })
      else
        File.read(self, *args, **kwd)
      end
    end

    def binread(*args, **kwd)
      kwd[:encoding] ||= encoding
      if normalize[:read]
        File.binread(self, *args, **kwd).encode({
          :universal_newline => true
        })
      else
        File.binread(self, *args, **kwd)
      end
    end

    def readlines(*args, **kwd)
      kwd[:encoding] ||= encoding
      if normalize[:read]
        File.readlines(self, *args, **kwd).encode({
          :universal_newline => true
        })
      else
        File.readlines(self, *args, **kwd)
      end
    end

    def write(data, *args, **kwd)
      kwd[:encoding] ||= encoding
      if normalize[:write]
        File.write(self, data.encode(
          :crlf_newline => true
        ), *args, **kwd)
      else
        File.write(self, data, *args, **kwd)
      end
    end

    def binwrite(data, *args, **kwd)
      kwd[:encoding] ||= encoding
      if normalize[:write]
        File.binwrite(self, data.encode(
          :crlf_newline => true
        ), *args, **kwd)
      else
        File.binwrite(self, data, *args, **kwd)
      end
    end
  end
rescue LoadError
  # Do nothing if pathutil is not installed
end
