defmodule BezgelorPortalWeb.InstanceBannerTest do
  @moduledoc """
  The admin pages say which server instance they act on (docs/design/instances.md): the label,
  the realm id and the name players see, production in red.
  """
  # Changes the realm configuration in application env: not async.
  use ExUnit.Case, async: false
  @moduletag :no_client_data

  import Phoenix.LiveViewTest, only: [render_component: 2]

  alias BezgelorPortalWeb.Layouts

  setup do
    instance = Application.get_env(:bezgelor_world, :instance)
    realm_id = Application.get_env(:bezgelor_realm, :realm_id)

    on_exit(fn ->
      if instance,
        do: Application.put_env(:bezgelor_world, :instance, instance),
        else: Application.delete_env(:bezgelor_world, :instance)

      if realm_id,
        do: Application.put_env(:bezgelor_realm, :realm_id, realm_id),
        else: Application.delete_env(:bezgelor_realm, :realm_id)
    end)
  end

  test "the testing instance: its label, realm id and the name in the realm list" do
    Application.put_env(:bezgelor_world, :instance, name: "testing")
    Application.put_env(:bezgelor_realm, :realm_id, 2)
    html = render_component(&Layouts.instance_banner/1, %{})

    assert html =~ ~s(id="admin-instance")
    assert html =~ "Testing"
    assert html =~ "realm 2"
    assert html =~ "#{BezgelorCore.Realm.name()} - Testing"
    assert html =~ "badge-warning"
  end

  test "production is red; a server without a label names its realm" do
    Application.put_env(:bezgelor_world, :instance, name: "production")
    assert render_component(&Layouts.instance_banner/1, %{}) =~ "badge-error"

    Application.delete_env(:bezgelor_world, :instance)
    Application.put_env(:bezgelor_realm, :realm_id, 1)
    html = render_component(&Layouts.instance_banner/1, %{})
    assert html =~ "Realm 1"
    assert html =~ "badge-ghost"
  end
end
