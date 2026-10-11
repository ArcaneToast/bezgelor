defmodule BezgelorDb.Repo.Migrations.CreateSocialSystems do
  use Ecto.Migration

  # Friends, rivals, ignores, account friends and chat channels as NexusForever
  # keeps them (Database.Friendship and Database.Chat), plus the moderation
  # tables the portal needs (chat log, mutes). The earlier invented friends and
  # ignores tables were dropped by 20261011000000.
  #
  # Differences from NexusForever, which runs these in separate servers with a
  # realm column on every character key: one realm, so no realm columns; the
  # many-to-many helper tables (character_friend, character_friend_inverse,
  # *_invite_pending) are queries here; the account columns NexusForever keeps
  # in its Friendship database live in account_social.
  def change do
    # NexusForever friendship: the character's own list, one row per entry
    # (it is not symmetric: accepting an invite adds the inviter's row only,
    # "mutual" adds the invitee's too).
    create table(:friendships) do
      add :character_id, references(:characters, on_delete: :delete_all), null: false
      add :friend_character_id, references(:characters, on_delete: :delete_all), null: false
      add :note, :string, size: 255
      # FriendshipType: 0 friend, 1 ignore, 3 rival, 4 friend and rival
      add :type, :smallint, null: false, default: 0

      timestamps(type: :utc_datetime)
    end

    create unique_index(:friendships, [:character_id, :friend_character_id])
    create index(:friendships, [:friend_character_id])

    # NexusForever friendship_invite
    create table(:friendship_invites) do
      add :inviter_character_id, references(:characters, on_delete: :delete_all), null: false
      add :invitee_character_id, references(:characters, on_delete: :delete_all), null: false
      add :seen, :boolean, null: false, default: false
      add :note, :string, size: 255
      add :expires_at, :utc_datetime, null: false

      timestamps(type: :utc_datetime)
    end

    create unique_index(:friendship_invites, [:inviter_character_id, :invitee_character_id],
             name: :friendship_invites_pair_index
           )
    create index(:friendship_invites, [:invitee_character_id])

    # The account columns of NexusForever's Friendship database
    create table(:account_social, primary_key: false) do
      add :account_id, references(:accounts, on_delete: :delete_all), primary_key: true
      add :nickname, :string, size: 64
      add :public_note, :string, size: 255
      # AccountPresenceState: 0 available, 1 away, 2 busy, 3 invisible
      add :presence, :smallint, null: false, default: 0
      add :block_friend_requests, :boolean, null: false, default: false
      add :ignore_strangers, :boolean, null: false, default: false
      add :away_message, :string, size: 255
      add :busy_message, :string, size: 255
      add :invite_privileges_suspended, :boolean, null: false, default: false

      timestamps(type: :utc_datetime)
    end

    create unique_index(:account_social, ["lower(nickname)"], name: :account_social_nickname_index)

    # NexusForever friendship_account: one row per account friendship (it is
    # mutual); each side keeps its own private note on the other.
    create table(:friendship_accounts) do
      add :inviter_account_id, references(:accounts, on_delete: :delete_all), null: false
      add :invitee_account_id, references(:accounts, on_delete: :delete_all), null: false
      add :inviter_note, :string, size: 255
      add :invitee_note, :string, size: 255

      timestamps(type: :utc_datetime)
    end

    create unique_index(:friendship_accounts, [:inviter_account_id, :invitee_account_id],
             name: :friendship_accounts_pair_index
           )
    create index(:friendship_accounts, [:invitee_account_id])

    create table(:friendship_account_invites) do
      add :inviter_account_id, references(:accounts, on_delete: :delete_all), null: false
      add :invitee_account_id, references(:accounts, on_delete: :delete_all), null: false
      add :seen, :boolean, null: false, default: false
      add :note, :string, size: 255
      add :expires_at, :utc_datetime, null: false

      timestamps(type: :utc_datetime)
    end

    create unique_index(:friendship_account_invites, [:inviter_account_id, :invitee_account_id],
             name: :friendship_account_invites_pair_index
           )
    create index(:friendship_account_invites, [:invitee_account_id])

    # NexusForever chat_channel / chat_channel_member / chat_channel_owner
    create table(:chat_channels) do
      # ChatChannelType: 18 custom, 11 trade, 33 nexus...
      add :type, :smallint, null: false
      add :name, :string, size: 64, null: false
      add :password, :string, size: 64
      # ChatChannelReferenceType: 0 realm, 1 group, 2 guild
      add :reference_type, :smallint
      add :reference_value, :bigint
      add :owner_character_id, references(:characters, on_delete: :nilify_all)

      timestamps(type: :utc_datetime)
    end

    create unique_index(:chat_channels, [:type, "lower(name)"], name: :chat_channels_type_name_index)

    create table(:chat_channel_members) do
      add :chat_channel_id, references(:chat_channels, on_delete: :delete_all), null: false
      add :character_id, references(:characters, on_delete: :delete_all), null: false
      # ChatChannelMemberFlags: 1 owner, 2 moderator, 4 muted
      add :flags, :smallint, null: false, default: 0
      # The channel number the player gave it (ClientChatJoin order)
      add :position, :integer, null: false, default: 0

      timestamps(type: :utc_datetime)
    end

    create unique_index(:chat_channel_members, [:chat_channel_id, :character_id],
             name: :chat_channel_members_pair_index
           )
    create index(:chat_channel_members, [:character_id])

    # Moderation (designed): what players said, kept for `chat_log_retention_days`
    create table(:chat_logs) do
      add :channel_type, :smallint, null: false
      add :chat_id, :bigint
      add :channel_name, :string, size: 64
      add :sender_character_id, :bigint
      add :sender_account_id, :bigint
      add :sender_name, :string, size: 64
      add :recipient_character_id, :bigint
      add :recipient_name, :string, size: 64
      add :text, :text, null: false
      add :gm, :boolean, null: false, default: false

      add :inserted_at, :utc_datetime_usec, null: false, default: fragment("now()")
    end

    create index(:chat_logs, [:inserted_at])
    create index(:chat_logs, [:sender_character_id, :inserted_at])
    create index(:chat_logs, [:recipient_character_id, :inserted_at])
    create index(:chat_logs, [:channel_type, :inserted_at])

    create table(:chat_mutes) do
      add :character_id, references(:characters, on_delete: :delete_all), null: false
      add :account_id, :bigint
      # also silence the account's other characters
      add :account_wide, :boolean, null: false, default: false
      add :reason, :string, size: 255
      add :muted_by_account_id, references(:accounts, on_delete: :nilify_all)
      add :expires_at, :utc_datetime
      add :lifted_at, :utc_datetime
      add :lifted_by_account_id, references(:accounts, on_delete: :nilify_all)

      timestamps(type: :utc_datetime)
    end

    create index(:chat_mutes, [:character_id])
    create index(:chat_mutes, [:account_id])
    create index(:chat_mutes, [:expires_at])
  end
end
