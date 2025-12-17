# encoding: UTF-8

module CssRewrite
  class Railtie < ::Rails::Railtie
    config.assets.configure do |env|
      # Modern Sprockets (3 & 4) support register_postprocessor
      if env.respond_to?(:register_postprocessor)
        # Register for the mime type directly
        env.register_postprocessor 'text/css', CssRewrite::Postprocessor
      end

      # Legacy fallback for older Sprockets or specific extension handling
      # Guard against running on Sprockets 4 where register_engine might be removed or deprecated
      if env.respond_to?(:register_engine) && Sprockets::VERSION.to_i < 4
        args = ['.css', CssRewrite::Postprocessor]

        if Sprockets::VERSION.start_with?('3')
          args << { mime_type: 'text/css', silence_deprecation: true }
        end

        env.register_engine(*args)
      end
    end
  end
end
