# frozen_string_literal: true

require "gutrb"
require "krnlrb"
require "frnlrb"
require "kloksrb"
require "floksrb"

module SkipoRB
  VERSION = "0.1.0"

  class ApplicationComposer
    def initialize(name:)
      @name = GutRB.normalize_slug(name)
      GutRB.invariant(!@name.empty?, "Application name is required")
      @kernel = KrnlRB::KernelRegistry.new
      @store = FrnlRB::StateStore.new
      @capabilities = KloksRB::CapabilityRegistry.new(kernel: @kernel)
      @components = FloksRB::ComponentRegistry.new(store: @store, capabilities: @capabilities)
      @modules = []
    end

    attr_reader :name, :kernel, :store, :capabilities, :components, :modules

    def mount(module_name)
      slug = GutRB.normalize_slug(module_name)
      @modules << slug unless @modules.include?(slug)
      self
    end

    def manifest
      GutRB.deep_freeze(
        name: @name,
        version: VERSION,
        modules: @modules.dup,
        intents: @kernel.registered_intents,
        capabilities: @capabilities.list,
        components: @components.list
      )
    end
  end
end
