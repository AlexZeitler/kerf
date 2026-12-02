# frozen_string_literal: true

module Kerf
  # Rack entry point for a Kerf application.
  class App
    def call(_env)
      [200, { "content-type" => "text/plain" }, ["Hello from Kerf"]]
    end
  end
end
