# frozen_string_literal: true

require "minitest/autorun"
require "skiporb"

class SkipoRBTest < Minitest::Test
  def test_skiporb_parity
    app = SkipoRB::SkipoApp.new(SkipoRB::SkipoAppContract.new(id: "app1", name: "Kone"))
    app.providers.register("supabase", "db", region: "us-east-1")
    assert_equal "db", app.providers.get("supabase")[:kind]
    app.floks.ui.mount_panel("main", "Dashboard")
    app.agent.register_tool("echo") { |x| "echo:#{x}" }
    assert_equal "echo:ok", app.agent.run_task("echo", "ok")
    assert_equal ["call:echo"], app.agent.traces
    assert_equal({ app: "Kone", valid: true, layers: 6, panels: 1 }, app.status)
  end
end
