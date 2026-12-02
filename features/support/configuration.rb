require 'uri'

module Automation
  class Configuration
    attr_reader :app_host, :wait_time

    def initialize(environment = ENV)
      @app_host = environment.fetch('APP_HOST', 'https://www.saucedemo.com')
      uri = URI.parse(@app_host)
      unless %w[http https].include?(uri.scheme) && uri.host && !uri.host.empty?
        raise ArgumentError, 'APP_HOST must be an absolute HTTP or HTTPS URL'
      end
      @wait_time = Float(environment.fetch('WAIT_TIME', '15'))
      unless @wait_time.positive? && @wait_time.finite?
        raise ArgumentError, 'WAIT_TIME must be a positive, finite number'
      end
      mode = environment.fetch('HEADLESS', '0')
      raise ArgumentError, 'HEADLESS must be 0 or 1' unless %w[0 1].include?(mode)
      @headless = mode == '1'
    rescue URI::InvalidURIError
      raise ArgumentError, 'APP_HOST must be an absolute HTTP or HTTPS URL'
    end

    def headless?
      @headless
    end
  end
end
