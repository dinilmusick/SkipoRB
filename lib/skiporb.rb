# frozen_string_literal: true

require "gutrb"
require "krnlrb"
require "frnlrb"
require "kloksrb"
require "floksrb"

module SkipoRB
  VERSION = "0.1.0"

  SkipoAppContract = Struct.new(:id, :name, :version, keyword_init: true) do
    def initialize(id:, name:, version: "0.1.0")
      super
    end

    def valid?
      !GutRB::StringConcepts.blank?(id) && !GutRB::StringConcepts.blank?(name)
    end
  end

  class LibraryCatalog
    attr_reader :layers

    def initialize
      @layers = %w[GutRB KrnlRB FrnlRB KloksRB FloksRB SkipoRB]
    end

    def count
      @layers.length
    end
  end

  class ProviderRegistry
    def initialize
      @providers = {}
    end

    def register(name, kind, config = {})
      @providers[name] = { name: name, kind: kind, config: config.dup }
    end

    def get(name)
      @providers[name]
    end
  end

  class SkipoAgentRuntime
    attr_reader :traces

    def initialize
      @tools = {}
      @traces = []
    end

    def register_tool(name, &block)
      @tools[name] = block
    end

    def run_task(tool_name, *args)
      @traces << "call:#{tool_name}"
      @tools.fetch(tool_name).call(*args)
    end
  end

  class SkipoApp
    attr_reader :contract, :floks, :libraries, :providers, :agent

    def initialize(contract, floks = FloksRB::FloksRuntime.new)
      @contract = contract
      @floks = floks
      @libraries = LibraryCatalog.new
      @providers = ProviderRegistry.new
      @agent = SkipoAgentRuntime.new
    end

    def status
      {
        app: @contract.name,
        valid: @contract.valid?,
        layers: @libraries.count,
        panels: @floks.ui.panels.length
      }
    end
  end
end
