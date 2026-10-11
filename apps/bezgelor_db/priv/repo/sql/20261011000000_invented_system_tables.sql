-- Schema of the 49 tables dropped by 20261011000000_drop_invented_system_tables
-- (pg_dump --schema-only of a database migrated from scratch before the drop).
-- Only the migration's down/0 reads this, to recreate them exactly.
CREATE TABLE public.account_currencies (
    id bigint NOT NULL,
    account_id bigint NOT NULL,
    premium_currency integer DEFAULT 0,
    bonus_currency integer DEFAULT 0,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.account_currencies_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.account_currencies_id_seq OWNED BY public.account_currencies.id;
CREATE TABLE public.account_titles (
    id bigint NOT NULL,
    account_id bigint NOT NULL,
    title_id integer NOT NULL,
    unlocked_at timestamp(0) without time zone NOT NULL,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.account_titles_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.account_titles_id_seq OWNED BY public.account_titles.id;
CREATE TABLE public.active_mounts (
    id bigint NOT NULL,
    character_id bigint NOT NULL,
    mount_id integer NOT NULL,
    customization jsonb DEFAULT '{}'::jsonb,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.active_mounts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.active_mounts_id_seq OWNED BY public.active_mounts.id;
CREATE TABLE public.active_pets (
    id bigint NOT NULL,
    character_id bigint NOT NULL,
    pet_id integer NOT NULL,
    level integer DEFAULT 1,
    xp integer DEFAULT 0,
    nickname character varying(255),
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.active_pets_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.active_pets_id_seq OWNED BY public.active_pets.id;
CREATE TABLE public.arena_team_members (
    id bigint NOT NULL,
    team_id bigint NOT NULL,
    character_id bigint NOT NULL,
    personal_rating integer DEFAULT 0 NOT NULL,
    games_played integer DEFAULT 0 NOT NULL,
    games_won integer DEFAULT 0 NOT NULL,
    season_games integer DEFAULT 0 NOT NULL,
    season_wins integer DEFAULT 0 NOT NULL,
    joined_at timestamp(0) without time zone NOT NULL,
    role character varying(255) DEFAULT 'member'::character varying NOT NULL,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.arena_team_members_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.arena_team_members_id_seq OWNED BY public.arena_team_members.id;
CREATE TABLE public.arena_teams (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    bracket character varying(255) NOT NULL,
    rating integer DEFAULT 0 NOT NULL,
    season_high integer DEFAULT 0 NOT NULL,
    games_played integer DEFAULT 0 NOT NULL,
    games_won integer DEFAULT 0 NOT NULL,
    captain_id integer NOT NULL,
    faction_id integer NOT NULL,
    created_at timestamp(0) without time zone NOT NULL,
    disbanded_at timestamp(0) without time zone,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.arena_teams_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.arena_teams_id_seq OWNED BY public.arena_teams.id;
CREATE TABLE public.battleground_queue (
    id bigint NOT NULL,
    character_id bigint NOT NULL,
    account_id bigint NOT NULL,
    queue_type character varying(255) NOT NULL,
    battleground_id integer,
    is_rated boolean DEFAULT false NOT NULL,
    group_id character varying(255),
    group_size integer DEFAULT 1 NOT NULL,
    role character varying(255) DEFAULT 'any'::character varying NOT NULL,
    mmr integer DEFAULT 1500 NOT NULL,
    queued_at timestamp(0) without time zone NOT NULL,
    estimated_wait_seconds integer,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.battleground_queue_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.battleground_queue_id_seq OWNED BY public.battleground_queue.id;
CREATE TABLE public.character_tradeskills (
    id bigint NOT NULL,
    character_id bigint NOT NULL,
    profession_id integer NOT NULL,
    profession_type public.profession_type NOT NULL,
    skill_level integer DEFAULT 0 NOT NULL,
    skill_xp integer DEFAULT 0 NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.character_tradeskills_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.character_tradeskills_id_seq OWNED BY public.character_tradeskills.id;
CREATE TABLE public.daily_deals (
    id bigint NOT NULL,
    store_item_id bigint NOT NULL,
    discount_percent integer NOT NULL,
    active_date date NOT NULL,
    quantity_limit integer,
    quantity_sold integer DEFAULT 0,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.daily_deals_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.daily_deals_id_seq OWNED BY public.daily_deals.id;
CREATE TABLE public.event_completions (
    id bigint NOT NULL,
    character_id bigint NOT NULL,
    event_id integer NOT NULL,
    completion_count integer DEFAULT 1 NOT NULL,
    gold_count integer DEFAULT 0 NOT NULL,
    silver_count integer DEFAULT 0 NOT NULL,
    bronze_count integer DEFAULT 0 NOT NULL,
    best_contribution integer DEFAULT 0 NOT NULL,
    fastest_completion_ms integer,
    last_completed_at timestamp(0) without time zone,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.event_completions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.event_completions_id_seq OWNED BY public.event_completions.id;
CREATE TABLE public.event_instances (
    id bigint NOT NULL,
    event_id integer NOT NULL,
    zone_id integer NOT NULL,
    instance_id integer DEFAULT 1 NOT NULL,
    state character varying(255) DEFAULT 'pending'::character varying NOT NULL,
    current_phase integer DEFAULT 0 NOT NULL,
    current_wave integer DEFAULT 0 NOT NULL,
    phase_progress jsonb DEFAULT '{}'::jsonb,
    participant_count integer DEFAULT 0 NOT NULL,
    difficulty_multiplier double precision DEFAULT 1.0 NOT NULL,
    started_at timestamp(0) without time zone,
    ends_at timestamp(0) without time zone,
    completed_at timestamp(0) without time zone,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.event_instances_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.event_instances_id_seq OWNED BY public.event_instances.id;
CREATE TABLE public.event_participations (
    id bigint NOT NULL,
    event_instance_id bigint NOT NULL,
    character_id bigint NOT NULL,
    contribution_score integer DEFAULT 0 NOT NULL,
    kills integer DEFAULT 0 NOT NULL,
    damage_dealt integer DEFAULT 0 NOT NULL,
    healing_done integer DEFAULT 0 NOT NULL,
    objectives_completed integer[] DEFAULT ARRAY[]::integer[],
    reward_tier character varying(255),
    rewards_claimed boolean DEFAULT false,
    joined_at timestamp(0) without time zone,
    last_activity_at timestamp(0) without time zone,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.event_participations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.event_participations_id_seq OWNED BY public.event_participations.id;
CREATE TABLE public.event_schedules (
    id bigint NOT NULL,
    event_id integer NOT NULL,
    zone_id integer NOT NULL,
    enabled boolean DEFAULT true,
    trigger_type character varying(255) NOT NULL,
    trigger_config jsonb DEFAULT '{}'::jsonb,
    last_triggered_at timestamp(0) without time zone,
    next_trigger_at timestamp(0) without time zone,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.event_schedules_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.event_schedules_id_seq OWNED BY public.event_schedules.id;
CREATE TABLE public.friends (
    id bigint NOT NULL,
    character_id bigint NOT NULL,
    friend_character_id bigint NOT NULL,
    note character varying(256) DEFAULT ''::character varying,
    group_name character varying(64) DEFAULT 'Friends'::character varying,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.friends_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.friends_id_seq OWNED BY public.friends.id;
CREATE TABLE public.group_finder_groups (
    id bigint NOT NULL,
    group_guid bytea NOT NULL,
    instance_definition_id integer NOT NULL,
    difficulty character varying(255) NOT NULL,
    member_ids integer[] NOT NULL,
    roles jsonb NOT NULL,
    status character varying(255) DEFAULT 'forming'::character varying,
    ready_check jsonb DEFAULT '{}'::jsonb,
    expires_at timestamp(0) without time zone,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.group_finder_groups_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.group_finder_groups_id_seq OWNED BY public.group_finder_groups.id;
CREATE TABLE public.group_finder_queue (
    id bigint NOT NULL,
    character_id bigint NOT NULL,
    account_id bigint NOT NULL,
    instance_type character varying(255) NOT NULL,
    instance_ids integer[] NOT NULL,
    difficulty character varying(255) NOT NULL,
    role character varying(255) NOT NULL,
    gear_score integer DEFAULT 0,
    completion_rate double precision DEFAULT 1.0,
    preferences jsonb DEFAULT '{}'::jsonb,
    queued_at timestamp(0) without time zone NOT NULL,
    estimated_wait_seconds integer,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.group_finder_queue_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.group_finder_queue_id_seq OWNED BY public.group_finder_queue.id;
CREATE TABLE public.guild_bank_items (
    id bigint NOT NULL,
    guild_id bigint NOT NULL,
    tab_index integer NOT NULL,
    slot_index integer NOT NULL,
    item_id integer NOT NULL,
    stack_count integer DEFAULT 1,
    item_data jsonb DEFAULT '{}'::jsonb,
    depositor_id integer,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.guild_bank_items_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.guild_bank_items_id_seq OWNED BY public.guild_bank_items.id;
CREATE TABLE public.guild_members (
    id bigint NOT NULL,
    guild_id bigint NOT NULL,
    character_id bigint NOT NULL,
    rank_index integer DEFAULT 4,
    officer_note character varying(255) DEFAULT ''::character varying,
    public_note character varying(255) DEFAULT ''::character varying,
    total_influence integer DEFAULT 0,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.guild_members_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.guild_members_id_seq OWNED BY public.guild_members.id;
CREATE TABLE public.guild_ranks (
    id bigint NOT NULL,
    guild_id bigint NOT NULL,
    rank_index integer NOT NULL,
    name character varying(255) NOT NULL,
    permissions integer DEFAULT 0,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.guild_ranks_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.guild_ranks_id_seq OWNED BY public.guild_ranks.id;
CREATE TABLE public.guilds (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    tag character varying(4) NOT NULL,
    motd text DEFAULT ''::text,
    influence integer DEFAULT 0,
    leader_id integer NOT NULL,
    bank_tabs_unlocked integer DEFAULT 1,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.guilds_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.guilds_id_seq OWNED BY public.guilds.id;
CREATE TABLE public.housing_decor (
    id bigint NOT NULL,
    plot_id bigint NOT NULL,
    decor_id integer NOT NULL,
    pos_x double precision DEFAULT 0.0 NOT NULL,
    pos_y double precision DEFAULT 0.0 NOT NULL,
    pos_z double precision DEFAULT 0.0 NOT NULL,
    rot_pitch double precision DEFAULT 0.0 NOT NULL,
    rot_yaw double precision DEFAULT 0.0 NOT NULL,
    rot_roll double precision DEFAULT 0.0 NOT NULL,
    scale double precision DEFAULT 1.0 NOT NULL,
    is_exterior boolean DEFAULT false NOT NULL,
    placed_at timestamp(0) without time zone DEFAULT now() NOT NULL
);
CREATE SEQUENCE public.housing_decor_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.housing_decor_id_seq OWNED BY public.housing_decor.id;
CREATE TABLE public.housing_fabkits (
    id bigint NOT NULL,
    plot_id bigint NOT NULL,
    socket_index integer NOT NULL,
    fabkit_id integer NOT NULL,
    state jsonb DEFAULT '{}'::jsonb NOT NULL,
    installed_at timestamp(0) without time zone DEFAULT now() NOT NULL
);
CREATE SEQUENCE public.housing_fabkits_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.housing_fabkits_id_seq OWNED BY public.housing_fabkits.id;
CREATE TABLE public.housing_neighbors (
    id bigint NOT NULL,
    plot_id bigint NOT NULL,
    character_id bigint NOT NULL,
    is_roommate boolean DEFAULT false NOT NULL,
    added_at timestamp(0) without time zone DEFAULT now() NOT NULL
);
CREATE SEQUENCE public.housing_neighbors_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.housing_neighbors_id_seq OWNED BY public.housing_neighbors.id;
CREATE TABLE public.housing_plots (
    id bigint NOT NULL,
    character_id bigint NOT NULL,
    house_type_id integer DEFAULT 1 NOT NULL,
    permission_level public.housing_permission DEFAULT 'private'::public.housing_permission NOT NULL,
    sky_id integer DEFAULT 1 NOT NULL,
    ground_id integer DEFAULT 1 NOT NULL,
    music_id integer DEFAULT 1 NOT NULL,
    plot_name character varying(64),
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.housing_plots_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.housing_plots_id_seq OWNED BY public.housing_plots.id;
CREATE TABLE public.ignores (
    id bigint NOT NULL,
    character_id bigint NOT NULL,
    ignored_character_id bigint NOT NULL,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.ignores_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.ignores_id_seq OWNED BY public.ignores.id;
CREATE TABLE public.instance_completions (
    id bigint NOT NULL,
    character_id bigint NOT NULL,
    instance_definition_id integer NOT NULL,
    instance_type character varying(255) NOT NULL,
    difficulty character varying(255) NOT NULL,
    completed_at timestamp(0) without time zone NOT NULL,
    duration_seconds integer,
    deaths integer DEFAULT 0,
    damage_done bigint DEFAULT 0,
    healing_done bigint DEFAULT 0,
    mythic_level integer,
    timed boolean,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.instance_completions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.instance_completions_id_seq OWNED BY public.instance_completions.id;
CREATE TABLE public.instance_lockouts (
    id bigint NOT NULL,
    character_id bigint NOT NULL,
    instance_type character varying(255) NOT NULL,
    instance_definition_id integer NOT NULL,
    difficulty character varying(255) NOT NULL,
    instance_guid bytea,
    boss_kills integer[] DEFAULT ARRAY[]::integer[],
    loot_received_at timestamp(0) without time zone,
    loot_eligible boolean DEFAULT true,
    completion_count integer DEFAULT 0,
    diminishing_factor double precision DEFAULT 1.0,
    extended boolean DEFAULT false,
    expires_at timestamp(0) without time zone NOT NULL,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.instance_lockouts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.instance_lockouts_id_seq OWNED BY public.instance_lockouts.id;
CREATE TABLE public.instance_saves (
    id bigint NOT NULL,
    instance_guid bytea NOT NULL,
    instance_definition_id integer NOT NULL,
    difficulty character varying(255) NOT NULL,
    boss_kills integer[] DEFAULT ARRAY[]::integer[],
    trash_cleared character varying(255)[] DEFAULT ARRAY[]::character varying[],
    created_at timestamp(0) without time zone NOT NULL,
    expires_at timestamp(0) without time zone NOT NULL,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.instance_saves_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.instance_saves_id_seq OWNED BY public.instance_saves.id;
CREATE TABLE public.loot_history (
    id bigint NOT NULL,
    instance_guid bytea,
    character_id bigint,
    item_id integer NOT NULL,
    item_quality character varying(255),
    source_type character varying(255),
    source_id integer,
    distribution_method character varying(255),
    roll_value integer,
    awarded_at timestamp(0) without time zone NOT NULL,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.loot_history_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.loot_history_id_seq OWNED BY public.loot_history.id;
CREATE TABLE public.mail_attachments (
    id bigint NOT NULL,
    mail_id bigint NOT NULL,
    slot_index integer NOT NULL,
    item_id integer NOT NULL,
    stack_count integer DEFAULT 1,
    item_data jsonb DEFAULT '{}'::jsonb,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.mail_attachments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.mail_attachments_id_seq OWNED BY public.mail_attachments.id;
CREATE TABLE public.mails (
    id bigint NOT NULL,
    sender_id integer,
    sender_name character varying(255),
    recipient_id bigint NOT NULL,
    subject character varying(255) NOT NULL,
    body text DEFAULT ''::text,
    state character varying(255) DEFAULT 'unread'::character varying,
    gold_attached integer DEFAULT 0,
    cod_amount integer DEFAULT 0,
    is_system_mail boolean DEFAULT false,
    has_attachments boolean DEFAULT false,
    expires_at timestamp(0) without time zone,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.mails_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.mails_id_seq OWNED BY public.mails.id;
CREATE TABLE public.mythic_keystones (
    id bigint NOT NULL,
    character_id bigint NOT NULL,
    instance_definition_id integer NOT NULL,
    level integer DEFAULT 1 NOT NULL,
    affixes character varying(255)[] DEFAULT ARRAY[]::character varying[],
    obtained_at timestamp(0) without time zone NOT NULL,
    depleted boolean DEFAULT false,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.mythic_keystones_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.mythic_keystones_id_seq OWNED BY public.mythic_keystones.id;
CREATE TABLE public.mythic_runs (
    id bigint NOT NULL,
    instance_definition_id integer NOT NULL,
    level integer NOT NULL,
    affixes character varying(255)[] NOT NULL,
    duration_seconds integer NOT NULL,
    timed boolean NOT NULL,
    completed_at timestamp(0) without time zone NOT NULL,
    member_ids integer[] NOT NULL,
    member_names character varying(255)[] NOT NULL,
    member_classes character varying(255)[] NOT NULL,
    season integer DEFAULT 1,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.mythic_runs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.mythic_runs_id_seq OWNED BY public.mythic_runs.id;
CREATE TABLE public.promo_codes (
    id bigint NOT NULL,
    code character varying(255) NOT NULL,
    description text,
    code_type character varying(255) NOT NULL,
    discount_percent integer,
    discount_amount integer,
    granted_item_id integer,
    granted_currency_amount integer,
    granted_currency_type character varying(255),
    max_uses integer,
    uses_per_account integer DEFAULT 1,
    current_uses integer DEFAULT 0,
    starts_at timestamp(0) without time zone,
    ends_at timestamp(0) without time zone,
    is_active boolean DEFAULT true,
    min_purchase_amount integer,
    applies_to jsonb DEFAULT '{}'::jsonb,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.promo_codes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.promo_codes_id_seq OWNED BY public.promo_codes.id;
CREATE TABLE public.promo_redemptions (
    id bigint NOT NULL,
    promo_code_id bigint NOT NULL,
    account_id bigint NOT NULL,
    purchase_id bigint,
    redeemed_at timestamp(0) without time zone NOT NULL,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.promo_redemptions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.promo_redemptions_id_seq OWNED BY public.promo_redemptions.id;
CREATE TABLE public.pvp_ratings (
    id bigint NOT NULL,
    character_id bigint NOT NULL,
    bracket character varying(255) NOT NULL,
    rating integer DEFAULT 0 NOT NULL,
    season_high integer DEFAULT 0 NOT NULL,
    games_played integer DEFAULT 0 NOT NULL,
    games_won integer DEFAULT 0 NOT NULL,
    win_streak integer DEFAULT 0 NOT NULL,
    loss_streak integer DEFAULT 0 NOT NULL,
    mmr integer DEFAULT 1500 NOT NULL,
    last_game_at timestamp(0) without time zone,
    last_decay_at timestamp(0) without time zone,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.pvp_ratings_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.pvp_ratings_id_seq OWNED BY public.pvp_ratings.id;
CREATE TABLE public.pvp_seasons (
    id bigint NOT NULL,
    season_number integer NOT NULL,
    name character varying(255) NOT NULL,
    starts_at timestamp(0) without time zone NOT NULL,
    ends_at timestamp(0) without time zone NOT NULL,
    is_active boolean DEFAULT false NOT NULL,
    gladiator_cutoff integer DEFAULT 2400 NOT NULL,
    duelist_cutoff integer DEFAULT 2100 NOT NULL,
    rival_cutoff integer DEFAULT 1800 NOT NULL,
    challenger_cutoff integer DEFAULT 1500 NOT NULL,
    gladiator_title_id integer,
    gladiator_mount_id integer,
    duelist_title_id integer,
    rival_title_id integer,
    challenger_title_id integer,
    conquest_cap integer DEFAULT 1800 NOT NULL,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.pvp_seasons_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.pvp_seasons_id_seq OWNED BY public.pvp_seasons.id;
CREATE TABLE public.pvp_stats (
    id bigint NOT NULL,
    character_id bigint NOT NULL,
    honorable_kills integer DEFAULT 0 NOT NULL,
    deaths integer DEFAULT 0 NOT NULL,
    killing_blows integer DEFAULT 0 NOT NULL,
    assists integer DEFAULT 0 NOT NULL,
    damage_done bigint DEFAULT 0 NOT NULL,
    healing_done bigint DEFAULT 0 NOT NULL,
    battlegrounds_played integer DEFAULT 0 NOT NULL,
    battlegrounds_won integer DEFAULT 0 NOT NULL,
    arenas_played integer DEFAULT 0 NOT NULL,
    arenas_won integer DEFAULT 0 NOT NULL,
    duels_won integer DEFAULT 0 NOT NULL,
    duels_lost integer DEFAULT 0 NOT NULL,
    warplots_played integer DEFAULT 0 NOT NULL,
    warplots_won integer DEFAULT 0 NOT NULL,
    highest_arena_2v2 integer DEFAULT 0 NOT NULL,
    highest_arena_3v3 integer DEFAULT 0 NOT NULL,
    highest_arena_5v5 integer DEFAULT 0 NOT NULL,
    highest_rbg_rating integer DEFAULT 0 NOT NULL,
    conquest_earned_total integer DEFAULT 0 NOT NULL,
    honor_earned_total integer DEFAULT 0 NOT NULL,
    conquest_this_week integer DEFAULT 0 NOT NULL,
    honor_this_week integer DEFAULT 0 NOT NULL,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.pvp_stats_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.pvp_stats_id_seq OWNED BY public.pvp_stats.id;
CREATE TABLE public.reputations (
    id bigint NOT NULL,
    character_id bigint NOT NULL,
    faction_id integer NOT NULL,
    standing integer DEFAULT 0,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.reputations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.reputations_id_seq OWNED BY public.reputations.id;
CREATE TABLE public.schematic_discoveries (
    id bigint NOT NULL,
    character_id bigint,
    account_id integer,
    schematic_id integer NOT NULL,
    variant_id integer DEFAULT 0 NOT NULL,
    discovered_at timestamp(0) without time zone DEFAULT now() NOT NULL,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.schematic_discoveries_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.schematic_discoveries_id_seq OWNED BY public.schematic_discoveries.id;
CREATE TABLE public.store_categories (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    slug character varying(255) NOT NULL,
    description text,
    parent_id bigint,
    sort_order integer DEFAULT 0,
    icon character varying(255),
    is_active boolean DEFAULT true,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.store_categories_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.store_categories_id_seq OWNED BY public.store_categories.id;
CREATE TABLE public.store_items (
    id bigint NOT NULL,
    item_type character varying(255) NOT NULL,
    item_id integer NOT NULL,
    name character varying(255) NOT NULL,
    description text,
    premium_price integer,
    bonus_price integer,
    gold_price bigint,
    category character varying(255),
    featured boolean DEFAULT false,
    limited_time boolean DEFAULT false,
    available_from timestamp(0) without time zone,
    available_until timestamp(0) without time zone,
    active boolean DEFAULT true,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL,
    category_id bigint,
    sort_order integer DEFAULT 0,
    new_until timestamp(0) without time zone,
    sale_price integer,
    sale_ends_at timestamp(0) without time zone,
    metadata jsonb DEFAULT '{}'::jsonb
);
CREATE SEQUENCE public.store_items_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.store_items_id_seq OWNED BY public.store_items.id;
CREATE TABLE public.store_promotions (
    id bigint NOT NULL,
    name character varying(255) NOT NULL,
    description text,
    promotion_type character varying(255) NOT NULL,
    discount_percent integer,
    discount_amount integer,
    bonus_amount integer,
    starts_at timestamp(0) without time zone NOT NULL,
    ends_at timestamp(0) without time zone NOT NULL,
    is_active boolean DEFAULT true,
    banner_image character varying(255),
    applies_to jsonb DEFAULT '{}'::jsonb,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.store_promotions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.store_promotions_id_seq OWNED BY public.store_promotions.id;
CREATE TABLE public.store_purchases (
    id bigint NOT NULL,
    account_id bigint NOT NULL,
    store_item_id bigint NOT NULL,
    currency_type character varying(255) NOT NULL,
    amount_paid bigint NOT NULL,
    character_id integer,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL,
    promo_code_id bigint,
    original_price integer,
    discount_applied integer DEFAULT 0,
    promotion_id bigint,
    daily_deal_id bigint,
    metadata jsonb DEFAULT '{}'::jsonb
);
CREATE SEQUENCE public.store_purchases_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.store_purchases_id_seq OWNED BY public.store_purchases.id;
CREATE TABLE public.tradeskill_talents (
    id bigint NOT NULL,
    character_id bigint NOT NULL,
    profession_id integer NOT NULL,
    talent_id integer NOT NULL,
    points_spent integer DEFAULT 1 NOT NULL,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.tradeskill_talents_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.tradeskill_talents_id_seq OWNED BY public.tradeskill_talents.id;
CREATE TABLE public.warplot_plugs (
    id bigint NOT NULL,
    warplot_id bigint NOT NULL,
    plug_id integer NOT NULL,
    socket_id integer NOT NULL,
    tier integer DEFAULT 1 NOT NULL,
    health_percent integer DEFAULT 100 NOT NULL,
    installed_at timestamp(0) without time zone NOT NULL,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.warplot_plugs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.warplot_plugs_id_seq OWNED BY public.warplot_plugs.id;
CREATE TABLE public.warplots (
    id bigint NOT NULL,
    guild_id bigint NOT NULL,
    name character varying(255) NOT NULL,
    war_coins integer DEFAULT 0 NOT NULL,
    rating integer DEFAULT 0 NOT NULL,
    season_high integer DEFAULT 0 NOT NULL,
    battles_played integer DEFAULT 0 NOT NULL,
    battles_won integer DEFAULT 0 NOT NULL,
    energy integer DEFAULT 500 NOT NULL,
    max_energy integer DEFAULT 1000 NOT NULL,
    layout_id integer DEFAULT 1 NOT NULL,
    created_at timestamp(0) without time zone NOT NULL,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.warplots_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.warplots_id_seq OWNED BY public.warplots.id;
CREATE TABLE public.work_orders (
    id bigint NOT NULL,
    character_id bigint NOT NULL,
    work_order_id integer NOT NULL,
    profession_id integer NOT NULL,
    quantity_required integer NOT NULL,
    quantity_completed integer DEFAULT 0 NOT NULL,
    status public.work_order_status DEFAULT 'active'::public.work_order_status NOT NULL,
    expires_at timestamp(0) without time zone NOT NULL,
    accepted_at timestamp(0) without time zone DEFAULT now() NOT NULL,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.work_orders_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.work_orders_id_seq OWNED BY public.work_orders.id;
CREATE TABLE public.world_boss_spawns (
    id bigint NOT NULL,
    boss_id integer NOT NULL,
    zone_id integer NOT NULL,
    state character varying(255) DEFAULT 'waiting'::character varying NOT NULL,
    spawn_window_start timestamp(0) without time zone,
    spawn_window_end timestamp(0) without time zone,
    spawned_at timestamp(0) without time zone,
    killed_at timestamp(0) without time zone,
    next_spawn_after timestamp(0) without time zone,
    inserted_at timestamp(0) without time zone NOT NULL,
    updated_at timestamp(0) without time zone NOT NULL
);
CREATE SEQUENCE public.world_boss_spawns_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;
ALTER SEQUENCE public.world_boss_spawns_id_seq OWNED BY public.world_boss_spawns.id;
ALTER TABLE ONLY public.account_currencies ALTER COLUMN id SET DEFAULT nextval('public.account_currencies_id_seq'::regclass);
ALTER TABLE ONLY public.account_titles ALTER COLUMN id SET DEFAULT nextval('public.account_titles_id_seq'::regclass);
ALTER TABLE ONLY public.active_mounts ALTER COLUMN id SET DEFAULT nextval('public.active_mounts_id_seq'::regclass);
ALTER TABLE ONLY public.active_pets ALTER COLUMN id SET DEFAULT nextval('public.active_pets_id_seq'::regclass);
ALTER TABLE ONLY public.arena_team_members ALTER COLUMN id SET DEFAULT nextval('public.arena_team_members_id_seq'::regclass);
ALTER TABLE ONLY public.arena_teams ALTER COLUMN id SET DEFAULT nextval('public.arena_teams_id_seq'::regclass);
ALTER TABLE ONLY public.battleground_queue ALTER COLUMN id SET DEFAULT nextval('public.battleground_queue_id_seq'::regclass);
ALTER TABLE ONLY public.character_tradeskills ALTER COLUMN id SET DEFAULT nextval('public.character_tradeskills_id_seq'::regclass);
ALTER TABLE ONLY public.daily_deals ALTER COLUMN id SET DEFAULT nextval('public.daily_deals_id_seq'::regclass);
ALTER TABLE ONLY public.event_completions ALTER COLUMN id SET DEFAULT nextval('public.event_completions_id_seq'::regclass);
ALTER TABLE ONLY public.event_instances ALTER COLUMN id SET DEFAULT nextval('public.event_instances_id_seq'::regclass);
ALTER TABLE ONLY public.event_participations ALTER COLUMN id SET DEFAULT nextval('public.event_participations_id_seq'::regclass);
ALTER TABLE ONLY public.event_schedules ALTER COLUMN id SET DEFAULT nextval('public.event_schedules_id_seq'::regclass);
ALTER TABLE ONLY public.friends ALTER COLUMN id SET DEFAULT nextval('public.friends_id_seq'::regclass);
ALTER TABLE ONLY public.group_finder_groups ALTER COLUMN id SET DEFAULT nextval('public.group_finder_groups_id_seq'::regclass);
ALTER TABLE ONLY public.group_finder_queue ALTER COLUMN id SET DEFAULT nextval('public.group_finder_queue_id_seq'::regclass);
ALTER TABLE ONLY public.guild_bank_items ALTER COLUMN id SET DEFAULT nextval('public.guild_bank_items_id_seq'::regclass);
ALTER TABLE ONLY public.guild_members ALTER COLUMN id SET DEFAULT nextval('public.guild_members_id_seq'::regclass);
ALTER TABLE ONLY public.guild_ranks ALTER COLUMN id SET DEFAULT nextval('public.guild_ranks_id_seq'::regclass);
ALTER TABLE ONLY public.guilds ALTER COLUMN id SET DEFAULT nextval('public.guilds_id_seq'::regclass);
ALTER TABLE ONLY public.housing_decor ALTER COLUMN id SET DEFAULT nextval('public.housing_decor_id_seq'::regclass);
ALTER TABLE ONLY public.housing_fabkits ALTER COLUMN id SET DEFAULT nextval('public.housing_fabkits_id_seq'::regclass);
ALTER TABLE ONLY public.housing_neighbors ALTER COLUMN id SET DEFAULT nextval('public.housing_neighbors_id_seq'::regclass);
ALTER TABLE ONLY public.housing_plots ALTER COLUMN id SET DEFAULT nextval('public.housing_plots_id_seq'::regclass);
ALTER TABLE ONLY public.ignores ALTER COLUMN id SET DEFAULT nextval('public.ignores_id_seq'::regclass);
ALTER TABLE ONLY public.instance_completions ALTER COLUMN id SET DEFAULT nextval('public.instance_completions_id_seq'::regclass);
ALTER TABLE ONLY public.instance_lockouts ALTER COLUMN id SET DEFAULT nextval('public.instance_lockouts_id_seq'::regclass);
ALTER TABLE ONLY public.instance_saves ALTER COLUMN id SET DEFAULT nextval('public.instance_saves_id_seq'::regclass);
ALTER TABLE ONLY public.loot_history ALTER COLUMN id SET DEFAULT nextval('public.loot_history_id_seq'::regclass);
ALTER TABLE ONLY public.mail_attachments ALTER COLUMN id SET DEFAULT nextval('public.mail_attachments_id_seq'::regclass);
ALTER TABLE ONLY public.mails ALTER COLUMN id SET DEFAULT nextval('public.mails_id_seq'::regclass);
ALTER TABLE ONLY public.mythic_keystones ALTER COLUMN id SET DEFAULT nextval('public.mythic_keystones_id_seq'::regclass);
ALTER TABLE ONLY public.mythic_runs ALTER COLUMN id SET DEFAULT nextval('public.mythic_runs_id_seq'::regclass);
ALTER TABLE ONLY public.promo_codes ALTER COLUMN id SET DEFAULT nextval('public.promo_codes_id_seq'::regclass);
ALTER TABLE ONLY public.promo_redemptions ALTER COLUMN id SET DEFAULT nextval('public.promo_redemptions_id_seq'::regclass);
ALTER TABLE ONLY public.pvp_ratings ALTER COLUMN id SET DEFAULT nextval('public.pvp_ratings_id_seq'::regclass);
ALTER TABLE ONLY public.pvp_seasons ALTER COLUMN id SET DEFAULT nextval('public.pvp_seasons_id_seq'::regclass);
ALTER TABLE ONLY public.pvp_stats ALTER COLUMN id SET DEFAULT nextval('public.pvp_stats_id_seq'::regclass);
ALTER TABLE ONLY public.reputations ALTER COLUMN id SET DEFAULT nextval('public.reputations_id_seq'::regclass);
ALTER TABLE ONLY public.schematic_discoveries ALTER COLUMN id SET DEFAULT nextval('public.schematic_discoveries_id_seq'::regclass);
ALTER TABLE ONLY public.store_categories ALTER COLUMN id SET DEFAULT nextval('public.store_categories_id_seq'::regclass);
ALTER TABLE ONLY public.store_items ALTER COLUMN id SET DEFAULT nextval('public.store_items_id_seq'::regclass);
ALTER TABLE ONLY public.store_promotions ALTER COLUMN id SET DEFAULT nextval('public.store_promotions_id_seq'::regclass);
ALTER TABLE ONLY public.store_purchases ALTER COLUMN id SET DEFAULT nextval('public.store_purchases_id_seq'::regclass);
ALTER TABLE ONLY public.tradeskill_talents ALTER COLUMN id SET DEFAULT nextval('public.tradeskill_talents_id_seq'::regclass);
ALTER TABLE ONLY public.warplot_plugs ALTER COLUMN id SET DEFAULT nextval('public.warplot_plugs_id_seq'::regclass);
ALTER TABLE ONLY public.warplots ALTER COLUMN id SET DEFAULT nextval('public.warplots_id_seq'::regclass);
ALTER TABLE ONLY public.work_orders ALTER COLUMN id SET DEFAULT nextval('public.work_orders_id_seq'::regclass);
ALTER TABLE ONLY public.world_boss_spawns ALTER COLUMN id SET DEFAULT nextval('public.world_boss_spawns_id_seq'::regclass);
ALTER TABLE ONLY public.account_currencies
    ADD CONSTRAINT account_currencies_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.account_titles
    ADD CONSTRAINT account_titles_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.active_mounts
    ADD CONSTRAINT active_mounts_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.active_pets
    ADD CONSTRAINT active_pets_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.arena_team_members
    ADD CONSTRAINT arena_team_members_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.arena_teams
    ADD CONSTRAINT arena_teams_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.battleground_queue
    ADD CONSTRAINT battleground_queue_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.character_tradeskills
    ADD CONSTRAINT character_tradeskills_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.daily_deals
    ADD CONSTRAINT daily_deals_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.event_completions
    ADD CONSTRAINT event_completions_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.event_instances
    ADD CONSTRAINT event_instances_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.event_participations
    ADD CONSTRAINT event_participations_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.event_schedules
    ADD CONSTRAINT event_schedules_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.friends
    ADD CONSTRAINT friends_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.group_finder_groups
    ADD CONSTRAINT group_finder_groups_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.group_finder_queue
    ADD CONSTRAINT group_finder_queue_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.guild_bank_items
    ADD CONSTRAINT guild_bank_items_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.guild_members
    ADD CONSTRAINT guild_members_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.guild_ranks
    ADD CONSTRAINT guild_ranks_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.guilds
    ADD CONSTRAINT guilds_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.housing_decor
    ADD CONSTRAINT housing_decor_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.housing_fabkits
    ADD CONSTRAINT housing_fabkits_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.housing_neighbors
    ADD CONSTRAINT housing_neighbors_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.housing_plots
    ADD CONSTRAINT housing_plots_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.ignores
    ADD CONSTRAINT ignores_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.instance_completions
    ADD CONSTRAINT instance_completions_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.instance_lockouts
    ADD CONSTRAINT instance_lockouts_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.instance_saves
    ADD CONSTRAINT instance_saves_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.loot_history
    ADD CONSTRAINT loot_history_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.mail_attachments
    ADD CONSTRAINT mail_attachments_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.mails
    ADD CONSTRAINT mails_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.mythic_keystones
    ADD CONSTRAINT mythic_keystones_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.mythic_runs
    ADD CONSTRAINT mythic_runs_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.promo_codes
    ADD CONSTRAINT promo_codes_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.promo_redemptions
    ADD CONSTRAINT promo_redemptions_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.pvp_ratings
    ADD CONSTRAINT pvp_ratings_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.pvp_seasons
    ADD CONSTRAINT pvp_seasons_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.pvp_stats
    ADD CONSTRAINT pvp_stats_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.reputations
    ADD CONSTRAINT reputations_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.schematic_discoveries
    ADD CONSTRAINT schematic_discoveries_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.store_categories
    ADD CONSTRAINT store_categories_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.store_items
    ADD CONSTRAINT store_items_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.store_promotions
    ADD CONSTRAINT store_promotions_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.store_purchases
    ADD CONSTRAINT store_purchases_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.tradeskill_talents
    ADD CONSTRAINT tradeskill_talents_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.warplot_plugs
    ADD CONSTRAINT warplot_plugs_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.warplots
    ADD CONSTRAINT warplots_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.work_orders
    ADD CONSTRAINT work_orders_pkey PRIMARY KEY (id);
ALTER TABLE ONLY public.world_boss_spawns
    ADD CONSTRAINT world_boss_spawns_pkey PRIMARY KEY (id);
CREATE UNIQUE INDEX account_currencies_account_id_index ON public.account_currencies USING btree (account_id);
CREATE INDEX account_titles_account_id_index ON public.account_titles USING btree (account_id);
CREATE UNIQUE INDEX account_titles_account_id_title_id_index ON public.account_titles USING btree (account_id, title_id);
CREATE UNIQUE INDEX active_mounts_character_id_index ON public.active_mounts USING btree (character_id);
CREATE UNIQUE INDEX active_pets_character_id_index ON public.active_pets USING btree (character_id);
CREATE INDEX arena_team_members_character_id_index ON public.arena_team_members USING btree (character_id);
CREATE UNIQUE INDEX arena_team_members_team_id_character_id_index ON public.arena_team_members USING btree (team_id, character_id);
CREATE INDEX arena_teams_bracket_rating_index ON public.arena_teams USING btree (bracket, rating);
CREATE INDEX arena_teams_faction_id_index ON public.arena_teams USING btree (faction_id);
CREATE UNIQUE INDEX arena_teams_name_index ON public.arena_teams USING btree (name);
CREATE UNIQUE INDEX battleground_queue_character_id_index ON public.battleground_queue USING btree (character_id);
CREATE INDEX battleground_queue_group_id_index ON public.battleground_queue USING btree (group_id);
CREATE INDEX battleground_queue_queue_type_queued_at_index ON public.battleground_queue USING btree (queue_type, queued_at);
CREATE INDEX character_tradeskills_character_id_index ON public.character_tradeskills USING btree (character_id);
CREATE UNIQUE INDEX character_tradeskills_character_id_profession_id_index ON public.character_tradeskills USING btree (character_id, profession_id);
CREATE INDEX daily_deals_active_date_idx ON public.daily_deals USING btree (active_date);
CREATE INDEX daily_deals_active_date_index ON public.daily_deals USING btree (active_date);
CREATE UNIQUE INDEX daily_deals_active_date_store_item_id_index ON public.daily_deals USING btree (active_date, store_item_id);
CREATE UNIQUE INDEX event_completions_character_id_event_id_index ON public.event_completions USING btree (character_id, event_id);
CREATE INDEX event_completions_character_id_index ON public.event_completions USING btree (character_id);
CREATE INDEX event_instances_event_id_state_index ON public.event_instances USING btree (event_id, state);
CREATE INDEX event_instances_state_index ON public.event_instances USING btree (state);
CREATE INDEX event_instances_zone_id_instance_id_index ON public.event_instances USING btree (zone_id, instance_id);
CREATE INDEX event_participations_character_id_index ON public.event_participations USING btree (character_id);
CREATE UNIQUE INDEX event_participations_event_instance_id_character_id_index ON public.event_participations USING btree (event_instance_id, character_id);
CREATE INDEX event_schedules_enabled_next_trigger_at_index ON public.event_schedules USING btree (enabled, next_trigger_at);
CREATE INDEX event_schedules_zone_id_index ON public.event_schedules USING btree (zone_id);
CREATE UNIQUE INDEX friends_character_id_friend_character_id_index ON public.friends USING btree (character_id, friend_character_id);
CREATE INDEX friends_friend_character_id_index ON public.friends USING btree (friend_character_id);
CREATE UNIQUE INDEX group_finder_groups_group_guid_index ON public.group_finder_groups USING btree (group_guid);
CREATE INDEX group_finder_groups_status_index ON public.group_finder_groups USING btree (status);
CREATE UNIQUE INDEX group_finder_queue_character_id_index ON public.group_finder_queue USING btree (character_id);
CREATE INDEX group_finder_queue_instance_type_difficulty_role_index ON public.group_finder_queue USING btree (instance_type, difficulty, role);
CREATE INDEX group_finder_queue_queued_at_index ON public.group_finder_queue USING btree (queued_at);
CREATE INDEX guild_bank_items_guild_id_tab_index_index ON public.guild_bank_items USING btree (guild_id, tab_index);
CREATE UNIQUE INDEX guild_bank_items_guild_id_tab_index_slot_index_index ON public.guild_bank_items USING btree (guild_id, tab_index, slot_index);
CREATE UNIQUE INDEX guild_members_character_id_index ON public.guild_members USING btree (character_id);
CREATE INDEX guild_members_guild_id_index ON public.guild_members USING btree (guild_id);
CREATE UNIQUE INDEX guild_ranks_guild_id_rank_index_index ON public.guild_ranks USING btree (guild_id, rank_index);
CREATE INDEX guilds_leader_id_index ON public.guilds USING btree (leader_id);
CREATE UNIQUE INDEX guilds_name_index ON public.guilds USING btree (name);
CREATE UNIQUE INDEX guilds_tag_index ON public.guilds USING btree (tag);
CREATE INDEX housing_decor_plot_id_index ON public.housing_decor USING btree (plot_id);
CREATE UNIQUE INDEX housing_fabkits_plot_id_socket_index_index ON public.housing_fabkits USING btree (plot_id, socket_index);
CREATE INDEX housing_neighbors_character_id_index ON public.housing_neighbors USING btree (character_id);
CREATE UNIQUE INDEX housing_neighbors_plot_id_character_id_index ON public.housing_neighbors USING btree (plot_id, character_id);
CREATE UNIQUE INDEX housing_plots_character_id_index ON public.housing_plots USING btree (character_id);
CREATE UNIQUE INDEX ignores_character_id_ignored_character_id_index ON public.ignores USING btree (character_id, ignored_character_id);
CREATE INDEX instance_completions_character_id_index ON public.instance_completions USING btree (character_id);
CREATE INDEX instance_completions_instance_definition_id_difficulty_index ON public.instance_completions USING btree (instance_definition_id, difficulty);
CREATE INDEX instance_lockouts_character_id_index ON public.instance_lockouts USING btree (character_id);
CREATE INDEX instance_lockouts_character_id_instance_definition_id_difficult ON public.instance_lockouts USING btree (character_id, instance_definition_id, difficulty);
CREATE INDEX instance_lockouts_expires_at_index ON public.instance_lockouts USING btree (expires_at);
CREATE INDEX instance_saves_expires_at_index ON public.instance_saves USING btree (expires_at);
CREATE UNIQUE INDEX instance_saves_instance_guid_index ON public.instance_saves USING btree (instance_guid);
CREATE INDEX loot_history_awarded_at_index ON public.loot_history USING btree (awarded_at);
CREATE INDEX loot_history_character_id_index ON public.loot_history USING btree (character_id);
CREATE INDEX loot_history_instance_guid_index ON public.loot_history USING btree (instance_guid);
CREATE INDEX mail_attachments_mail_id_index ON public.mail_attachments USING btree (mail_id);
CREATE UNIQUE INDEX mail_attachments_mail_id_slot_index_index ON public.mail_attachments USING btree (mail_id, slot_index);
CREATE INDEX mails_expires_at_index ON public.mails USING btree (expires_at);
CREATE INDEX mails_recipient_id_index ON public.mails USING btree (recipient_id);
CREATE INDEX mails_sender_id_index ON public.mails USING btree (sender_id);
CREATE INDEX mails_state_index ON public.mails USING btree (state);
CREATE INDEX mythic_keystones_character_id_index ON public.mythic_keystones USING btree (character_id);
CREATE INDEX mythic_runs_instance_definition_id_level_index ON public.mythic_runs USING btree (instance_definition_id, level);
CREATE INDEX mythic_runs_season_instance_definition_id_duration_seconds_inde ON public.mythic_runs USING btree (season, instance_definition_id, duration_seconds);
CREATE UNIQUE INDEX promo_codes_code_index ON public.promo_codes USING btree (code);
CREATE INDEX promo_codes_code_type_index ON public.promo_codes USING btree (code_type);
CREATE INDEX promo_codes_is_active_index ON public.promo_codes USING btree (is_active);
CREATE INDEX promo_redemptions_account_id_index ON public.promo_redemptions USING btree (account_id);
CREATE INDEX promo_redemptions_code_account_idx ON public.promo_redemptions USING btree (promo_code_id, account_id);
CREATE UNIQUE INDEX promo_redemptions_promo_code_id_account_id_redeemed_at_index ON public.promo_redemptions USING btree (promo_code_id, account_id, redeemed_at);
CREATE INDEX promo_redemptions_promo_code_id_index ON public.promo_redemptions USING btree (promo_code_id);
CREATE INDEX pvp_ratings_bracket_rating_index ON public.pvp_ratings USING btree (bracket, rating);
CREATE UNIQUE INDEX pvp_ratings_character_id_bracket_index ON public.pvp_ratings USING btree (character_id, bracket);
CREATE INDEX pvp_seasons_is_active_index ON public.pvp_seasons USING btree (is_active);
CREATE UNIQUE INDEX pvp_seasons_season_number_index ON public.pvp_seasons USING btree (season_number);
CREATE UNIQUE INDEX pvp_stats_character_id_index ON public.pvp_stats USING btree (character_id);
CREATE UNIQUE INDEX reputations_character_id_faction_id_index ON public.reputations USING btree (character_id, faction_id);
CREATE INDEX reputations_faction_id_index ON public.reputations USING btree (faction_id);
CREATE INDEX schematic_discoveries_account_id_index ON public.schematic_discoveries USING btree (account_id);
CREATE UNIQUE INDEX schematic_discoveries_account_unique ON public.schematic_discoveries USING btree (account_id, schematic_id, variant_id) WHERE (account_id IS NOT NULL);
CREATE INDEX schematic_discoveries_character_id_index ON public.schematic_discoveries USING btree (character_id);
CREATE UNIQUE INDEX schematic_discoveries_character_unique ON public.schematic_discoveries USING btree (character_id, schematic_id, variant_id) WHERE (character_id IS NOT NULL);
CREATE INDEX schematic_discoveries_schematic_idx ON public.schematic_discoveries USING btree (schematic_id);
CREATE INDEX store_categories_is_active_index ON public.store_categories USING btree (is_active);
CREATE INDEX store_categories_parent_id_index ON public.store_categories USING btree (parent_id);
CREATE UNIQUE INDEX store_categories_slug_index ON public.store_categories USING btree (slug);
CREATE INDEX store_items_active_index ON public.store_items USING btree (active);
CREATE INDEX store_items_category_active_idx ON public.store_items USING btree (category_id, active);
CREATE INDEX store_items_category_id_index ON public.store_items USING btree (category_id);
CREATE INDEX store_items_category_index ON public.store_items USING btree (category);
CREATE INDEX store_items_item_type_index ON public.store_items USING btree (item_type);
CREATE UNIQUE INDEX store_items_item_type_item_id_index ON public.store_items USING btree (item_type, item_id);
CREATE INDEX store_promotions_active_dates_idx ON public.store_promotions USING btree (is_active, starts_at, ends_at);
CREATE INDEX store_promotions_is_active_index ON public.store_promotions USING btree (is_active);
CREATE INDEX store_promotions_promotion_type_index ON public.store_promotions USING btree (promotion_type);
CREATE INDEX store_promotions_starts_at_ends_at_index ON public.store_promotions USING btree (starts_at, ends_at);
CREATE INDEX store_purchases_account_id_index ON public.store_purchases USING btree (account_id);
CREATE INDEX store_purchases_promo_code_id_index ON public.store_purchases USING btree (promo_code_id);
CREATE INDEX store_purchases_promotion_id_index ON public.store_purchases USING btree (promotion_id);
CREATE INDEX store_purchases_store_item_id_index ON public.store_purchases USING btree (store_item_id);
CREATE INDEX tradeskill_talents_character_id_index ON public.tradeskill_talents USING btree (character_id);
CREATE UNIQUE INDEX tradeskill_talents_character_id_profession_id_talent_id_index ON public.tradeskill_talents USING btree (character_id, profession_id, talent_id);
CREATE UNIQUE INDEX warplot_plugs_warplot_id_socket_id_index ON public.warplot_plugs USING btree (warplot_id, socket_id);
CREATE UNIQUE INDEX warplots_guild_id_index ON public.warplots USING btree (guild_id);
CREATE INDEX warplots_rating_index ON public.warplots USING btree (rating);
CREATE INDEX work_orders_character_id_index ON public.work_orders USING btree (character_id);
CREATE INDEX work_orders_character_id_status_index ON public.work_orders USING btree (character_id, status);
CREATE INDEX work_orders_status_expires_idx ON public.work_orders USING btree (status, expires_at);
CREATE UNIQUE INDEX world_boss_spawns_boss_id_index ON public.world_boss_spawns USING btree (boss_id);
CREATE INDEX world_boss_spawns_state_index ON public.world_boss_spawns USING btree (state);
CREATE INDEX world_boss_spawns_zone_id_index ON public.world_boss_spawns USING btree (zone_id);
ALTER TABLE ONLY public.account_currencies
    ADD CONSTRAINT account_currencies_account_id_fkey FOREIGN KEY (account_id) REFERENCES public.accounts(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.account_titles
    ADD CONSTRAINT account_titles_account_id_fkey FOREIGN KEY (account_id) REFERENCES public.accounts(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.active_mounts
    ADD CONSTRAINT active_mounts_character_id_fkey FOREIGN KEY (character_id) REFERENCES public.characters(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.active_pets
    ADD CONSTRAINT active_pets_character_id_fkey FOREIGN KEY (character_id) REFERENCES public.characters(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.arena_team_members
    ADD CONSTRAINT arena_team_members_character_id_fkey FOREIGN KEY (character_id) REFERENCES public.characters(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.arena_team_members
    ADD CONSTRAINT arena_team_members_team_id_fkey FOREIGN KEY (team_id) REFERENCES public.arena_teams(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.battleground_queue
    ADD CONSTRAINT battleground_queue_account_id_fkey FOREIGN KEY (account_id) REFERENCES public.accounts(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.battleground_queue
    ADD CONSTRAINT battleground_queue_character_id_fkey FOREIGN KEY (character_id) REFERENCES public.characters(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.character_tradeskills
    ADD CONSTRAINT character_tradeskills_character_id_fkey FOREIGN KEY (character_id) REFERENCES public.characters(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.daily_deals
    ADD CONSTRAINT daily_deals_store_item_id_fkey FOREIGN KEY (store_item_id) REFERENCES public.store_items(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.event_completions
    ADD CONSTRAINT event_completions_character_id_fkey FOREIGN KEY (character_id) REFERENCES public.characters(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.event_participations
    ADD CONSTRAINT event_participations_character_id_fkey FOREIGN KEY (character_id) REFERENCES public.characters(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.event_participations
    ADD CONSTRAINT event_participations_event_instance_id_fkey FOREIGN KEY (event_instance_id) REFERENCES public.event_instances(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.friends
    ADD CONSTRAINT friends_character_id_fkey FOREIGN KEY (character_id) REFERENCES public.characters(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.friends
    ADD CONSTRAINT friends_friend_character_id_fkey FOREIGN KEY (friend_character_id) REFERENCES public.characters(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.group_finder_queue
    ADD CONSTRAINT group_finder_queue_account_id_fkey FOREIGN KEY (account_id) REFERENCES public.accounts(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.group_finder_queue
    ADD CONSTRAINT group_finder_queue_character_id_fkey FOREIGN KEY (character_id) REFERENCES public.characters(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.guild_bank_items
    ADD CONSTRAINT guild_bank_items_guild_id_fkey FOREIGN KEY (guild_id) REFERENCES public.guilds(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.guild_members
    ADD CONSTRAINT guild_members_character_id_fkey FOREIGN KEY (character_id) REFERENCES public.characters(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.guild_members
    ADD CONSTRAINT guild_members_guild_id_fkey FOREIGN KEY (guild_id) REFERENCES public.guilds(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.guild_ranks
    ADD CONSTRAINT guild_ranks_guild_id_fkey FOREIGN KEY (guild_id) REFERENCES public.guilds(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.housing_decor
    ADD CONSTRAINT housing_decor_plot_id_fkey FOREIGN KEY (plot_id) REFERENCES public.housing_plots(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.housing_fabkits
    ADD CONSTRAINT housing_fabkits_plot_id_fkey FOREIGN KEY (plot_id) REFERENCES public.housing_plots(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.housing_neighbors
    ADD CONSTRAINT housing_neighbors_character_id_fkey FOREIGN KEY (character_id) REFERENCES public.characters(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.housing_neighbors
    ADD CONSTRAINT housing_neighbors_plot_id_fkey FOREIGN KEY (plot_id) REFERENCES public.housing_plots(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.housing_plots
    ADD CONSTRAINT housing_plots_character_id_fkey FOREIGN KEY (character_id) REFERENCES public.characters(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.ignores
    ADD CONSTRAINT ignores_character_id_fkey FOREIGN KEY (character_id) REFERENCES public.characters(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.ignores
    ADD CONSTRAINT ignores_ignored_character_id_fkey FOREIGN KEY (ignored_character_id) REFERENCES public.characters(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.instance_completions
    ADD CONSTRAINT instance_completions_character_id_fkey FOREIGN KEY (character_id) REFERENCES public.characters(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.instance_lockouts
    ADD CONSTRAINT instance_lockouts_character_id_fkey FOREIGN KEY (character_id) REFERENCES public.characters(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.loot_history
    ADD CONSTRAINT loot_history_character_id_fkey FOREIGN KEY (character_id) REFERENCES public.characters(id) ON DELETE SET NULL;
ALTER TABLE ONLY public.mail_attachments
    ADD CONSTRAINT mail_attachments_mail_id_fkey FOREIGN KEY (mail_id) REFERENCES public.mails(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.mails
    ADD CONSTRAINT mails_recipient_id_fkey FOREIGN KEY (recipient_id) REFERENCES public.characters(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.mythic_keystones
    ADD CONSTRAINT mythic_keystones_character_id_fkey FOREIGN KEY (character_id) REFERENCES public.characters(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.promo_redemptions
    ADD CONSTRAINT promo_redemptions_account_id_fkey FOREIGN KEY (account_id) REFERENCES public.accounts(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.promo_redemptions
    ADD CONSTRAINT promo_redemptions_promo_code_id_fkey FOREIGN KEY (promo_code_id) REFERENCES public.promo_codes(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.promo_redemptions
    ADD CONSTRAINT promo_redemptions_purchase_id_fkey FOREIGN KEY (purchase_id) REFERENCES public.store_purchases(id) ON DELETE SET NULL;
ALTER TABLE ONLY public.pvp_ratings
    ADD CONSTRAINT pvp_ratings_character_id_fkey FOREIGN KEY (character_id) REFERENCES public.characters(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.pvp_stats
    ADD CONSTRAINT pvp_stats_character_id_fkey FOREIGN KEY (character_id) REFERENCES public.characters(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.reputations
    ADD CONSTRAINT reputations_character_id_fkey FOREIGN KEY (character_id) REFERENCES public.characters(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.schematic_discoveries
    ADD CONSTRAINT schematic_discoveries_character_id_fkey FOREIGN KEY (character_id) REFERENCES public.characters(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.store_categories
    ADD CONSTRAINT store_categories_parent_id_fkey FOREIGN KEY (parent_id) REFERENCES public.store_categories(id) ON DELETE SET NULL;
ALTER TABLE ONLY public.store_items
    ADD CONSTRAINT store_items_category_id_fkey FOREIGN KEY (category_id) REFERENCES public.store_categories(id) ON DELETE SET NULL;
ALTER TABLE ONLY public.store_purchases
    ADD CONSTRAINT store_purchases_account_id_fkey FOREIGN KEY (account_id) REFERENCES public.accounts(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.store_purchases
    ADD CONSTRAINT store_purchases_daily_deal_id_fkey FOREIGN KEY (daily_deal_id) REFERENCES public.daily_deals(id) ON DELETE SET NULL;
ALTER TABLE ONLY public.store_purchases
    ADD CONSTRAINT store_purchases_promo_code_id_fkey FOREIGN KEY (promo_code_id) REFERENCES public.promo_codes(id) ON DELETE SET NULL;
ALTER TABLE ONLY public.store_purchases
    ADD CONSTRAINT store_purchases_promotion_id_fkey FOREIGN KEY (promotion_id) REFERENCES public.store_promotions(id) ON DELETE SET NULL;
ALTER TABLE ONLY public.store_purchases
    ADD CONSTRAINT store_purchases_store_item_id_fkey FOREIGN KEY (store_item_id) REFERENCES public.store_items(id) ON DELETE RESTRICT;
ALTER TABLE ONLY public.tradeskill_talents
    ADD CONSTRAINT tradeskill_talents_character_id_fkey FOREIGN KEY (character_id) REFERENCES public.characters(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.warplot_plugs
    ADD CONSTRAINT warplot_plugs_warplot_id_fkey FOREIGN KEY (warplot_id) REFERENCES public.warplots(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.warplots
    ADD CONSTRAINT warplots_guild_id_fkey FOREIGN KEY (guild_id) REFERENCES public.guilds(id) ON DELETE CASCADE;
ALTER TABLE ONLY public.work_orders
    ADD CONSTRAINT work_orders_character_id_fkey FOREIGN KEY (character_id) REFERENCES public.characters(id) ON DELETE CASCADE;
