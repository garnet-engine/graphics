module Garnet::Graphics
  # Base class for errors raised by `garnet-graphics` and the renderer
  # backends (`garnet-renderer-gl`, `-metal`, `-vulkan`).
  #
  # Raised directly for misuse of renderer state, such as rendering from
  # another thread or changing a budget while a frame is being rendered.
  # Invalid arguments still raise `ArgumentError`.
  class Error < Garnet::Error
  end

  # Raised when a renderer, device or presentation host is used after `#close`.
  class ClosedError < Error
  end

  # Raised when the native graphics API fails or the device lacks a required
  # capability (API version, extension, format, memory type or surface).
  class BackendError < Error
  end

  # Raised when a texture or other resource belongs to another device, or a
  # source has no import path into this device.
  class IncompatibleDevice < Error
  end

  # Raised when transient render targets would exceed their active byte limit.
  class TransientBudgetExceeded < Error
  end
end
