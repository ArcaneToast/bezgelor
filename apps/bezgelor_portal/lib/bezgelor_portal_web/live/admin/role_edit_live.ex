defmodule BezgelorPortalWeb.Admin.RoleEditLive do
  @moduledoc """
  Admin LiveView for editing a role (docs/design/roles-and-permissions.md).

  A role is a rule: the risk tiers it gets in every domain, the domains it gets at every tier, and
  keys included or excluded one by one. The page shows the rule and the permissions it gives, by
  domain; ticking a permission the tiers and domains already give excludes it when unticked, and
  ticking one they do not give includes it. Saving stores the rule and writes the role's
  permissions (`BezgelorDb.Authorization.Sync.apply_rules/1`).

  The built-in (protected) roles keep the rule the server gives them: their rule is shown, not
  edited. A role made before rules starts from its old list as the include list.
  """
  use BezgelorPortalWeb, :live_view

  alias BezgelorDb.Authorization
  alias BezgelorDb.Authorization.{Registry, Rules, Sync}

  @impl true
  def mount(%{"id" => id_str}, _session, socket) do
    case load_role(id_str) do
      {:ok, role, keys} ->
        rule =
          if role.rule,
            do: Rules.normalize(role.rule),
            else: Rules.normalize(%{"include" => keys})

        {:ok,
         socket
         |> assign(
           page_title: "Edit Role: #{role.name}",
           role: role,
           legacy: is_nil(role.rule),
           rule: rule,
           domains: Enum.group_by(Registry.all(), & &1.domain),
           form: %{"name" => role.name, "description" => role.description || ""},
           can_edit: "roles.edit" in account_keys(socket.assigns.current_account),
           has_changes: false
         )
         |> assign_effective(), layout: {BezgelorPortalWeb.Layouts, :admin}}

      {:error, :not_found} ->
        {:ok,
         socket
         |> put_flash(:error, "Role not found")
         |> push_navigate(to: ~p"/admin/roles"), layout: {BezgelorPortalWeb.Layouts, :admin}}
    end
  end

  defp assign_effective(socket) do
    assign(socket, effective: MapSet.new(Rules.effective(socket.assigns.rule)))
  end

  defp editable?(assigns), do: assigns.can_edit and not assigns.role.protected

  @impl true
  def render(assigns) do
    assigns = assign(assigns, :editable, editable?(assigns))

    ~H"""
    <div class="space-y-6">
      <div class="flex items-center justify-between">
        <div>
          <.link
            navigate={~p"/admin/roles"}
            class="text-sm text-base-content/70 hover:text-primary flex items-center gap-1"
          >
            <.icon name="hero-arrow-left" class="size-4" /> Back to Roles
          </.link>
          <h1 class="text-2xl font-bold mt-2 flex items-center gap-3">
            Edit Role: {@role.name}
            <span :if={@role.protected} class="badge badge-warning">Built-in</span>
          </h1>
        </div>
        <button
          :if={@can_edit}
          type="button"
          id="save-role"
          class={"btn btn-primary #{unless @has_changes, do: "btn-disabled"}"}
          phx-click="save"
          disabled={!@has_changes}
        >
          <.icon name="hero-check" class="size-4" /> Save Changes
        </button>
      </div>

      <div class="card bg-base-100 shadow">
        <div class="card-body">
          <h2 class="card-title">Role Information</h2>
          <div class="grid grid-cols-1 md:grid-cols-2 gap-4 mt-2">
            <div class="form-control">
              <label class="label"><span class="label-text">Name</span></label>
              <input
                type="text"
                value={@form["name"]}
                class="input input-bordered"
                phx-blur="update_name"
                disabled={@role.protected or not @can_edit}
              />
            </div>
            <div class="form-control">
              <label class="label"><span class="label-text">Description</span></label>
              <input
                type="text"
                value={@form["description"]}
                class="input input-bordered"
                phx-blur="update_description"
                disabled={not @can_edit}
              />
            </div>
          </div>
        </div>
      </div>

      <div class="card bg-base-100 shadow" id="role-rule">
        <div class="card-body space-y-4">
          <h2 class="card-title">Rule</h2>
          <p class="text-sm text-base-content/70">
            Gives: <span class="font-medium" id="rule-summary">{Rules.describe(@rule)}</span>
            ({MapSet.size(@effective)} permissions). A new permission reaches this role on its own when its tier or domain is ticked here.
          </p>
          <div :if={@role.protected} class="alert alert-info text-sm">
            Built-in roles keep the rule the server gives them. To grant something else, create a role and give it a rule of its own.
          </div>
          <div :if={@legacy and not @role.protected} class="alert alert-warning text-sm">
            This role was made before roles had rules. Its permissions are shown as included one by one; saving keeps them that way, and you can tick tiers or domains instead.
          </div>

          <div>
            <h3 class="font-semibold mb-2">Risk tiers, in every domain</h3>
            <div class="flex flex-wrap gap-4">
              <label :for={tier <- Registry.tiers()} class="flex items-center gap-2 cursor-pointer">
                <input
                  type="checkbox"
                  class="checkbox checkbox-primary"
                  checked={tier in Map.get(@rule, "tiers", []) or @rule["all"] == true}
                  disabled={not @editable or @rule["all"] == true}
                  phx-click="toggle_tier"
                  phx-value-tier={tier}
                  id={"tier-#{tier}"}
                />
                <span>{tier}</span>
              </label>
            </div>
          </div>

          <div>
            <h3 class="font-semibold mb-2">Domains, at every tier</h3>
            <div class="flex flex-wrap gap-4">
              <label
                :for={domain <- Registry.domains()}
                class="flex items-center gap-2 cursor-pointer"
              >
                <input
                  type="checkbox"
                  class="checkbox checkbox-primary"
                  checked={domain in Map.get(@rule, "domains", []) or @rule["all"] == true}
                  disabled={not @editable or @rule["all"] == true}
                  phx-click="toggle_domain"
                  phx-value-domain={domain}
                  id={"domain-#{domain}"}
                />
                <span>{domain}</span>
              </label>
            </div>
          </div>
        </div>
      </div>

      <div class="card bg-base-100 shadow">
        <div class="card-body">
          <h2 class="card-title mb-2">Permissions</h2>
          <div class="space-y-6">
            <div :for={domain <- Registry.domains()} :if={@domains[domain]}>
              <h3 class="font-semibold text-lg mb-3 capitalize">{domain}</h3>
              <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-2">
                <label
                  :for={perm <- @domains[domain]}
                  class="flex items-start gap-3 p-3 rounded-lg hover:bg-base-200 cursor-pointer"
                >
                  <input
                    type="checkbox"
                    class="checkbox checkbox-primary mt-0.5"
                    checked={MapSet.member?(@effective, perm.key)}
                    disabled={not @editable}
                    phx-click="toggle_permission"
                    phx-value-key={perm.key}
                    id={"perm-#{perm.key}"}
                  />
                  <div>
                    <div class="font-medium text-sm flex flex-wrap items-center gap-1">
                      {perm.key}
                      <span class="badge badge-ghost badge-xs">{perm.tier}</span>
                      <span :if={perm.restricted == :super_admin} class="badge badge-warning badge-xs">
                        super admin
                      </span>
                      <span
                        :if={perm.key in Map.get(@rule, "include", [])}
                        class="badge badge-info badge-xs"
                      >
                        included
                      </span>
                      <span
                        :if={perm.key in Map.get(@rule, "exclude", [])}
                        class="badge badge-error badge-xs"
                      >
                        excluded
                      </span>
                    </div>
                    <div class="text-xs text-base-content/60">{perm.description}</div>
                  </div>
                </label>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
    """
  end

  @impl true
  def handle_event(event, params, socket)
      when event in ["toggle_tier", "toggle_domain", "toggle_permission"] do
    if editable?(socket.assigns) do
      rule = toggle(event, params, socket.assigns.rule)
      {:noreply, socket |> assign(rule: rule, has_changes: true) |> assign_effective()}
    else
      {:noreply, socket}
    end
  end

  def handle_event("update_name", %{"value" => name}, socket) do
    form = Map.put(socket.assigns.form, "name", name)
    {:noreply, assign(socket, form: form, has_changes: true)}
  end

  def handle_event("update_description", %{"value" => desc}, socket) do
    form = Map.put(socket.assigns.form, "description", desc)
    {:noreply, assign(socket, form: form, has_changes: true)}
  end

  def handle_event("save", _, %{assigns: %{can_edit: false}} = socket) do
    {:noreply, put_flash(socket, :error, "You don't have the roles.edit permission.")}
  end

  def handle_event("save", _, socket) do
    %{role: role, form: form, rule: rule} = socket.assigns
    admin = socket.assigns.current_account

    attrs =
      if role.protected,
        do: %{description: form["description"]},
        else: %{name: form["name"], description: form["description"], rule: rule}

    with {:ok, role} <- Authorization.update_role(role, attrs) do
      [{_, count}] = Sync.apply_rules([role])

      Authorization.log_action(admin, "role.update", "role", role.id, %{
        name: role.name,
        rule: role.rule,
        permission_count: count
      })

      {:noreply,
       socket
       |> put_flash(:info, "Role \"#{role.name}\" updated: #{count} permissions")
       |> assign(role: role, legacy: is_nil(role.rule), has_changes: false)}
    else
      {:error, _} -> {:noreply, put_flash(socket, :error, "Failed to update the role")}
    end
  end

  # -- the rule ---------------------------------------------------------------

  defp toggle("toggle_tier", %{"tier" => tier}, rule), do: flip(rule, "tiers", tier)
  defp toggle("toggle_domain", %{"domain" => domain}, rule), do: flip(rule, "domains", domain)

  # A permission the tiers and domains give is excluded (or no longer excluded); any other is
  # included (or no longer included).
  defp toggle("toggle_permission", %{"key" => key}, rule) do
    case Registry.get(key) do
      nil ->
        rule

      permission ->
        if Rules.base_match?(rule, permission),
          do: flip(rule, "exclude", key),
          else: flip(rule, "include", key)
    end
  end

  defp flip(rule, field, value) do
    values = Map.get(rule, field, [])
    values = if value in values, do: List.delete(values, value), else: [value | values]
    Rules.normalize(Map.put(rule, field, values))
  end

  defp load_role(id_str) do
    with {id, ""} <- Integer.parse(id_str),
         {:ok, role} <- Authorization.get_role(id) do
      {:ok, role, Enum.map(role.permissions, & &1.key)}
    else
      _ -> {:error, :not_found}
    end
  end

  defp account_keys(account),
    do: account |> Authorization.get_account_permissions() |> Enum.map(& &1.key)
end
