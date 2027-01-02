--
-- PostgreSQL database dump
--

\restrict lPBcp29qcGoTgBAeo1AjLoo3sGxdJYfO3oNeXd8BiMkD9lF5E2FNMsB6JSaPB6n

-- Dumped from database version 16.16 (Debian 16.16-1.pgdg13+1)
-- Dumped by pg_dump version 16.16 (Debian 16.16-1.pgdg13+1)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- Name: citext; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS citext WITH SCHEMA public;


--
-- Name: EXTENSION citext; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION citext IS 'data type for case-insensitive character strings';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: action; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.action (
    id integer NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    type text NOT NULL,
    model_id integer,
    name character varying(254) NOT NULL,
    description text,
    parameters text,
    parameter_mappings text,
    visualization_settings text,
    public_uuid character varying(254),
    made_public_by_id integer,
    creator_id integer,
    archived boolean DEFAULT false NOT NULL,
    entity_id character(21) NOT NULL COLLATE pg_catalog."C",
    public_uuid_prefix character varying(36),
    collection_id integer,
    archived_directly boolean DEFAULT false NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE action; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.action IS 'An action is something you can do, such as run a readwrite query';


--
-- Name: COLUMN action.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.action.created_at IS 'The timestamp of when the action was created';


--
-- Name: COLUMN action.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.action.updated_at IS 'The timestamp of when the action was updated';


--
-- Name: COLUMN action.type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.action.type IS 'Type of action';


--
-- Name: COLUMN action.model_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.action.model_id IS 'The associated model';


--
-- Name: COLUMN action.name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.action.name IS 'The name of the action';


--
-- Name: COLUMN action.description; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.action.description IS 'The description of the action';


--
-- Name: COLUMN action.parameters; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.action.parameters IS 'The saved parameters for this action';


--
-- Name: COLUMN action.parameter_mappings; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.action.parameter_mappings IS 'The saved parameter mappings for this action';


--
-- Name: COLUMN action.visualization_settings; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.action.visualization_settings IS 'The UI visualization_settings for this action';


--
-- Name: COLUMN action.public_uuid; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.action.public_uuid IS 'Unique UUID used to in publically-accessible links to this Action.';


--
-- Name: COLUMN action.made_public_by_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.action.made_public_by_id IS 'The ID of the User who first publically shared this Action.';


--
-- Name: COLUMN action.creator_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.action.creator_id IS 'The user who created the action';


--
-- Name: COLUMN action.archived; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.action.archived IS 'Whether or not the action has been archived';


--
-- Name: COLUMN action.entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.action.entity_id IS 'Random NanoID tag for unique identity.';


--
-- Name: COLUMN action.public_uuid_prefix; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.action.public_uuid_prefix IS 'Plaintext leading characters of public_uuid, used as an indexed narrowing key for public-link lookups.';


--
-- Name: COLUMN action.collection_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.action.collection_id IS 'The Collection this Action is in; the model''s Collection when the Action has a model';


--
-- Name: COLUMN action.archived_directly; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.action.archived_directly IS 'Whether the Action was archived directly, rather than along with its model or collection';


--
-- Name: action_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.action ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.action_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: action_test; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.action_test (
    id integer NOT NULL,
    entity_id character(21) NOT NULL COLLATE pg_catalog."C",
    worktree_id integer DEFAULT 1 NOT NULL,
    action_id integer NOT NULL,
    creator_id integer NOT NULL,
    name text NOT NULL,
    description text,
    parameters text,
    inputs text NOT NULL,
    expectations text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: TABLE action_test; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.action_test IS 'A test of an action, with fixture inputs, parameter values, and expectations on the tables after it runs';


--
-- Name: COLUMN action_test.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.action_test.id IS 'Unique ID';


--
-- Name: COLUMN action_test.entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.action_test.entity_id IS 'NanoID for serdes, unique in each worktree';


--
-- Name: COLUMN action_test.worktree_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.action_test.worktree_id IS 'The worktree of the test, the default one (1) for the main app';


--
-- Name: COLUMN action_test.action_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.action_test.action_id IS 'The action under test';


--
-- Name: COLUMN action_test.creator_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.action_test.creator_id IS 'The user who created the test';


--
-- Name: COLUMN action_test.name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.action_test.name IS 'The name of the test';


--
-- Name: COLUMN action_test.description; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.action_test.description IS 'A description of the test';


--
-- Name: COLUMN action_test.parameters; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.action_test.parameters IS 'JSON object of the value of each parameter of the action, by parameter id or slug';


--
-- Name: COLUMN action_test.inputs; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.action_test.inputs IS 'JSON array of the input tables replaced with fixture data';


--
-- Name: COLUMN action_test.expectations; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.action_test.expectations IS 'JSON array of the expectations checked against the tables after the action runs';


--
-- Name: COLUMN action_test.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.action_test.created_at IS 'The timestamp this test was created';


--
-- Name: COLUMN action_test.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.action_test.updated_at IS 'The timestamp this test was last updated';


--
-- Name: action_test_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.action_test ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.action_test_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: agent_api_call_log; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.agent_api_call_log (
    id bigint NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    user_id integer,
    tenant_id integer,
    client_name character varying(255),
    operation character varying(255),
    status character varying(20),
    duration_ms integer,
    ip_address character varying(45),
    error_message text
);


--
-- Name: TABLE agent_api_call_log; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.agent_api_call_log IS 'One row per direct Agent API HTTP call; client identity + PII captured on the row so the view needs no session join (modeled on mcp_tool_call_log)';


--
-- Name: COLUMN agent_api_call_log.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.agent_api_call_log.id IS 'Autoincrement primary key';


--
-- Name: COLUMN agent_api_call_log.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.agent_api_call_log.created_at IS 'When the Agent API call was made';


--
-- Name: COLUMN agent_api_call_log.user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.agent_api_call_log.user_id IS 'Metabase user behind the call; NULL for unauthenticated calls. Non-PII, always recorded.';


--
-- Name: COLUMN agent_api_call_log.tenant_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.agent_api_call_log.tenant_id IS 'Snapshot of the calling user''s tenant at call time; NULL for non-tenant users. Non-PII.';


--
-- Name: COLUMN agent_api_call_log.client_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.agent_api_call_log.client_name IS 'Canonical client key classified from the User-Agent (metabase-cli/other). Self-reported, analytics-only, never gated on. Non-PII.';


--
-- Name: COLUMN agent_api_call_log.operation; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.agent_api_call_log.operation IS 'HTTP method + request URI of the Agent API call, e.g. "POST /api/agent/v1/query".';


--
-- Name: COLUMN agent_api_call_log.status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.agent_api_call_log.status IS 'Outcome of the call, success or error (derived from the HTTP status code).';


--
-- Name: COLUMN agent_api_call_log.duration_ms; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.agent_api_call_log.duration_ms IS 'Wall-clock duration of the call in milliseconds';


--
-- Name: COLUMN agent_api_call_log.ip_address; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.agent_api_call_log.ip_address IS 'Client IP captured at call time, PII (gated by analytics-pii-retention-enabled).';


--
-- Name: COLUMN agent_api_call_log.error_message; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.agent_api_call_log.error_message IS 'Error message for a failed call, PII (gated by analytics-pii-retention-enabled, truncated); NULL on success or when gating is off.';


--
-- Name: agent_api_call_log_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.agent_api_call_log ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.agent_api_call_log_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: ai_usage_log; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ai_usage_log (
    id bigint NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    source character varying(100) NOT NULL,
    model character varying(255) NOT NULL,
    prompt_tokens integer NOT NULL,
    completion_tokens integer NOT NULL,
    total_tokens integer NOT NULL,
    user_id integer,
    tenant_id integer,
    conversation_id character varying(36),
    profile_id character varying(100),
    request_id character varying(36),
    ai_proxied boolean,
    cache_creation_tokens integer,
    cache_read_tokens integer,
    provider character varying(100),
    model_name character varying(255)
);


--
-- Name: TABLE ai_usage_log; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.ai_usage_log IS 'Universal ledger for all LLM API call usage tracking';


--
-- Name: COLUMN ai_usage_log.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.ai_usage_log.created_at IS 'When the LLM call was made';


--
-- Name: COLUMN ai_usage_log.source; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.ai_usage_log.source IS 'Origin of the LLM call, e.g. agent, slackbot, document-gen, intent-classification, example-question-gen, oss-sql-gen, semantic-search-embedding';


--
-- Name: COLUMN ai_usage_log.model; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.ai_usage_log.model IS 'Full model identifier, e.g. anthropic/claude-sonnet-4-20250514';


--
-- Name: COLUMN ai_usage_log.prompt_tokens; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.ai_usage_log.prompt_tokens IS 'Number of input/prompt tokens';


--
-- Name: COLUMN ai_usage_log.completion_tokens; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.ai_usage_log.completion_tokens IS 'Number of output/completion tokens';


--
-- Name: COLUMN ai_usage_log.total_tokens; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.ai_usage_log.total_tokens IS 'Sum of prompt_tokens + completion_tokens';


--
-- Name: COLUMN ai_usage_log.user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.ai_usage_log.user_id IS 'Metabase user who triggered the call. NULL for system/background calls.';


--
-- Name: COLUMN ai_usage_log.tenant_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.ai_usage_log.tenant_id IS 'Snapshot of user tenant at request time. NULL for non-tenant users.';


--
-- Name: COLUMN ai_usage_log.conversation_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.ai_usage_log.conversation_id IS 'Reference to metabot_conversation. NULL for non-conversational calls.';


--
-- Name: COLUMN ai_usage_log.profile_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.ai_usage_log.profile_id IS 'AI profile used, e.g. nlq, sql, slackbot';


--
-- Name: COLUMN ai_usage_log.request_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.ai_usage_log.request_id IS 'UUID for correlating with Snowplow events';


--
-- Name: COLUMN ai_usage_log.ai_proxied; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.ai_usage_log.ai_proxied IS 'Whether this call was routed through the Metabase Cloud AI proxy (true) or directly via BYOK keys (false). Null for rows created before this migration.';


--
-- Name: COLUMN ai_usage_log.cache_creation_tokens; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.ai_usage_log.cache_creation_tokens IS 'Number of input tokens written to the provider prompt cache (Anthropic cache_creation_input_tokens).';


--
-- Name: COLUMN ai_usage_log.cache_read_tokens; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.ai_usage_log.cache_read_tokens IS 'Number of input tokens served from the provider prompt cache (Anthropic cache_read_input_tokens).';


--
-- Name: COLUMN ai_usage_log.provider; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.ai_usage_log.provider IS 'Provider type that served the call, e.g. openrouter. A managed-proxy call records the wire family it was served as, so it reads anthropic and is told apart by ai_proxied';


--
-- Name: COLUMN ai_usage_log.model_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.ai_usage_log.model_name IS 'Model as the provider names it, without the connection key, e.g. anthropic/claude-haiku-4.5';


--
-- Name: ai_usage_log_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.ai_usage_log ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.ai_usage_log_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: analysis_finding; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.analysis_finding (
    id integer NOT NULL,
    entity_type character varying(254) NOT NULL,
    entity_id integer NOT NULL,
    analyzed_at timestamp with time zone DEFAULT now() NOT NULL,
    result boolean NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE analysis_finding; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.analysis_finding IS 'Findings from analysis of cards, transforms, dashboards, etc.';


--
-- Name: COLUMN analysis_finding.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.analysis_finding.id IS 'Unique ID';


--
-- Name: COLUMN analysis_finding.entity_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.analysis_finding.entity_type IS 'The type of the analyzed entity';


--
-- Name: COLUMN analysis_finding.entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.analysis_finding.entity_id IS 'The ID of the analyzed entity';


--
-- Name: COLUMN analysis_finding.analyzed_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.analysis_finding.analyzed_at IS 'The timestamp of when the analysis was performed';


--
-- Name: COLUMN analysis_finding.result; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.analysis_finding.result IS 'The result of the analysis - true for passed, false for failed';


--
-- Name: analysis_finding_error; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.analysis_finding_error (
    id integer NOT NULL,
    analyzed_entity_type character varying(254) NOT NULL,
    analyzed_entity_id integer NOT NULL,
    error_type character varying(254) NOT NULL,
    error_detail character varying(254),
    source_entity_type character varying(254),
    source_entity_id integer,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE analysis_finding_error; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.analysis_finding_error IS 'Individual validation errors from analysis with source entity information';


--
-- Name: COLUMN analysis_finding_error.analyzed_entity_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.analysis_finding_error.analyzed_entity_type IS 'The type of the analyzed entity (card, transform, segment, etc.)';


--
-- Name: COLUMN analysis_finding_error.analyzed_entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.analysis_finding_error.analyzed_entity_id IS 'The ID of the analyzed entity';


--
-- Name: COLUMN analysis_finding_error.error_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.analysis_finding_error.error_type IS 'The type of error (missing-column, missing-table-alias, duplicate-column, syntax-error, validation-exception-error)';


--
-- Name: COLUMN analysis_finding_error.error_detail; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.analysis_finding_error.error_detail IS 'Additional error details (e.g., column name, alias name, error message)';


--
-- Name: COLUMN analysis_finding_error.source_entity_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.analysis_finding_error.source_entity_type IS 'The type of the source entity causing the error (table, card, etc.)';


--
-- Name: COLUMN analysis_finding_error.source_entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.analysis_finding_error.source_entity_id IS 'The ID of the source entity causing the error';


--
-- Name: analysis_finding_error_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.analysis_finding_error ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.analysis_finding_error_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: analysis_finding_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.analysis_finding ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.analysis_finding_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: analysis_finding_status; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.analysis_finding_status (
    id integer NOT NULL,
    entity_type character varying(254) NOT NULL,
    entity_id integer NOT NULL,
    stale integer DEFAULT 0 NOT NULL,
    fail_count integer DEFAULT 0 NOT NULL,
    terminal boolean DEFAULT false NOT NULL,
    analysis_version integer NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE analysis_finding_status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.analysis_finding_status IS 'Whether each analyzable entity is to be analyzed again';


--
-- Name: COLUMN analysis_finding_status.entity_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.analysis_finding_status.entity_type IS 'The type of the entity';


--
-- Name: COLUMN analysis_finding_status.entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.analysis_finding_status.entity_id IS 'The ID of the entity';


--
-- Name: COLUMN analysis_finding_status.stale; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.analysis_finding_status.stale IS 'How many writes changed what the job reads for the entity since the job last read it; the job processes it while above 0';


--
-- Name: COLUMN analysis_finding_status.fail_count; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.analysis_finding_status.fail_count IS 'How many times in a row the job failed to process the entity since a write changed it';


--
-- Name: COLUMN analysis_finding_status.terminal; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.analysis_finding_status.terminal IS 'True when the job gave up on the entity after its failures, until a write changes it';


--
-- Name: COLUMN analysis_finding_status.analysis_version; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.analysis_finding_status.analysis_version IS 'The version of the analysis that last processed the entity';


--
-- Name: analysis_finding_status_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.analysis_finding_status ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.analysis_finding_status_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_key; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.api_key (
    id integer NOT NULL,
    user_id integer,
    key character varying(254) NOT NULL,
    key_prefix character varying(7) NOT NULL,
    creator_id integer NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    name character varying(254) NOT NULL,
    updated_by_id integer NOT NULL,
    scope character varying(64),
    last_used_at timestamp with time zone
);


--
-- Name: TABLE api_key; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.api_key IS 'An API Key';


--
-- Name: COLUMN api_key.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_key.id IS 'The ID of the API Key itself';


--
-- Name: COLUMN api_key.user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_key.user_id IS 'The ID of the user who this API Key acts as';


--
-- Name: COLUMN api_key.key; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_key.key IS 'The hashed API key';


--
-- Name: COLUMN api_key.key_prefix; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_key.key_prefix IS 'The first 7 characters of the unhashed key';


--
-- Name: COLUMN api_key.creator_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_key.creator_id IS 'The ID of the user that created this API key';


--
-- Name: COLUMN api_key.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_key.created_at IS 'The timestamp when the key was created';


--
-- Name: COLUMN api_key.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_key.updated_at IS 'The timestamp when the key was last updated';


--
-- Name: COLUMN api_key.name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_key.name IS 'The user-defined name of the API key.';


--
-- Name: COLUMN api_key.updated_by_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_key.updated_by_id IS 'The ID of the user that last updated this API key';


--
-- Name: COLUMN api_key.scope; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_key.scope IS 'The scope of the API key, if applicable';


--
-- Name: COLUMN api_key.last_used_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_key.last_used_at IS 'When this API key was last used to authenticate a request; NULL until first use. Updated in place (throttled), not per request.';


--
-- Name: api_key_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.api_key ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_key_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: api_key_usage_log; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.api_key_usage_log (
    id bigint NOT NULL,
    api_key_id integer NOT NULL,
    user_id integer,
    created_by_id integer,
    route_template character varying(255) NOT NULL,
    http_method character varying(10) NOT NULL,
    status integer NOT NULL,
    duration_ms integer NOT NULL,
    occurred_at timestamp with time zone DEFAULT now() NOT NULL,
    ip_address character varying(45),
    user_agent character varying(512),
    client_name character varying(255) NOT NULL,
    embedding_client character varying(255),
    embedding_hostname character varying(512)
);


--
-- Name: TABLE api_key_usage_log; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.api_key_usage_log IS 'One row per API-key-authenticated request; user and key creator denormalized on so the view needs no api_key join (modeled on agent_api_call_log)';


--
-- Name: COLUMN api_key_usage_log.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_key_usage_log.id IS 'Autoincrement primary key';


--
-- Name: COLUMN api_key_usage_log.api_key_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_key_usage_log.api_key_id IS 'The API key that authenticated the request. Deliberately not a foreign key so deleting a key does not cascade away its usage history.';


--
-- Name: COLUMN api_key_usage_log.user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_key_usage_log.user_id IS 'The API key''s own synthetic service-account user, resolved at request time; NULL when the key has no user. Used for permission checks, not a real person. Not a foreign key, for the same reason as api_key_id. Non-PII.';


--
-- Name: COLUMN api_key_usage_log.created_by_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_key_usage_log.created_by_id IS 'The real human who created the API key, resolved from the same auth query as user_id; NULL when the key has no user. Not a foreign key, for the same reason as api_key_id. Non-PII.';


--
-- Name: COLUMN api_key_usage_log.route_template; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_key_usage_log.route_template IS 'Reconstructed route template of the request, e.g. /api/card/:id. Never the raw URI or query string. Non-PII.';


--
-- Name: COLUMN api_key_usage_log.http_method; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_key_usage_log.http_method IS 'HTTP method of the request, e.g. GET or POST. Non-PII.';


--
-- Name: COLUMN api_key_usage_log.status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_key_usage_log.status IS 'HTTP status code of the response. Non-PII. Streamed responses (for example query results) always store 202, because the real status is only known after the stream ends, so do not read 202 as an outcome.';


--
-- Name: COLUMN api_key_usage_log.duration_ms; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_key_usage_log.duration_ms IS 'Wall-clock duration of the request in milliseconds';


--
-- Name: COLUMN api_key_usage_log.occurred_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_key_usage_log.occurred_at IS 'When the request happened, captured on the request thread. The default is a fallback only — the recorder always sets this explicitly, since the row itself may not land in the table until a scheduled flush later.';


--
-- Name: COLUMN api_key_usage_log.ip_address; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_key_usage_log.ip_address IS 'Client IP captured at request time, PII (gated by analytics-pii-retention-enabled).';


--
-- Name: COLUMN api_key_usage_log.user_agent; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_key_usage_log.user_agent IS 'Raw User-Agent header captured at request time, PII (gated by analytics-pii-retention-enabled).';


--
-- Name: COLUMN api_key_usage_log.client_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_key_usage_log.client_name IS 'Caller classified from the raw User-Agent (metabase-cli, curl, postman, python-requests, r, node, or other). Non-PII, always recorded — distinct from the raw, PII-gated user_agent column.';


--
-- Name: COLUMN api_key_usage_log.embedding_client; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_key_usage_log.embedding_client IS 'Raw X-Metabase-Client header value, when present. Non-PII, same status as view_log/query_execution.embedding_client. Supplementary to client_name (the primary classification axis) — almost never set on API-key traffic, since the SDK/embed.js clients that send it authenticate via JWT/SSO, not API keys.';


--
-- Name: COLUMN api_key_usage_log.embedding_hostname; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_key_usage_log.embedding_hostname IS 'Hostname parsed from the embed referrer header, when present. Non-PII, same status as view_log/query_execution/metabot_conversation.embedding_hostname. Only meaningful alongside embedding_client.';


--
-- Name: api_key_usage_log_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.api_key_usage_log ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.api_key_usage_log_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: application_permissions_revision; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.application_permissions_revision (
    id integer NOT NULL,
    before text NOT NULL,
    after text NOT NULL,
    user_id integer NOT NULL,
    created_at timestamp with time zone NOT NULL,
    remark text
);


--
-- Name: application_permissions_revision_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.application_permissions_revision ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.application_permissions_revision_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: audit_log; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.audit_log (
    id integer NOT NULL,
    topic character varying(32) NOT NULL,
    "timestamp" timestamp with time zone NOT NULL,
    end_timestamp timestamp with time zone,
    user_id integer,
    model character varying(32),
    model_id integer,
    details text NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE audit_log; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.audit_log IS 'Used to store application events for auditing use cases';


--
-- Name: COLUMN audit_log.topic; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.audit_log.topic IS 'The topic of a given audit event';


--
-- Name: COLUMN audit_log."timestamp"; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.audit_log."timestamp" IS 'The time an event was recorded';


--
-- Name: COLUMN audit_log.end_timestamp; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.audit_log.end_timestamp IS 'The time an event ended, if applicable';


--
-- Name: COLUMN audit_log.user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.audit_log.user_id IS 'The user who performed an action or triggered an event';


--
-- Name: COLUMN audit_log.model; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.audit_log.model IS 'The name of the model this event applies to (e.g. Card, Dashboard), if applicable';


--
-- Name: COLUMN audit_log.model_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.audit_log.model_id IS 'The ID of the model this event applies to, if applicable';


--
-- Name: COLUMN audit_log.details; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.audit_log.details IS 'A JSON map with metadata about the event';


--
-- Name: audit_log_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.audit_log ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.audit_log_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: auth_identity; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.auth_identity (
    id integer NOT NULL,
    user_id integer NOT NULL,
    provider character varying(50) NOT NULL,
    credentials text,
    metadata text,
    provider_id character varying(255),
    last_used_at timestamp with time zone,
    expires_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    confirmed_at timestamp with time zone
);


--
-- Name: TABLE auth_identity; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.auth_identity IS 'Stores authentication credentials for users. A user can have multiple auth identities.';


--
-- Name: COLUMN auth_identity.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.auth_identity.id IS 'Integer primary key';


--
-- Name: COLUMN auth_identity.user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.auth_identity.user_id IS 'Foreign key to core_user';


--
-- Name: COLUMN auth_identity.provider; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.auth_identity.provider IS 'Authentication provider type (password, google, ldap, saml, jwt, support)';


--
-- Name: COLUMN auth_identity.credentials; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.auth_identity.credentials IS 'JSON object containing provider-specific credentials';


--
-- Name: COLUMN auth_identity.metadata; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.auth_identity.metadata IS 'JSON object containing provider-specific metadata';


--
-- Name: COLUMN auth_identity.provider_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.auth_identity.provider_id IS 'Provider-specific identifier (email for password/Google, DN for LDAP, subject for SAML/JWT)';


--
-- Name: COLUMN auth_identity.last_used_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.auth_identity.last_used_at IS 'Timestamp of last successful authentication';


--
-- Name: COLUMN auth_identity.expires_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.auth_identity.expires_at IS 'Timestamp when this authentication method expires (null = never expires)';


--
-- Name: COLUMN auth_identity.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.auth_identity.created_at IS 'Timestamp when this identity was created';


--
-- Name: COLUMN auth_identity.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.auth_identity.updated_at IS 'Timestamp when this identity was last updated';


--
-- Name: COLUMN auth_identity.confirmed_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.auth_identity.confirmed_at IS 'When this identity was confirmed (e.g. MFA enrollment completed). Null = unconfirmed.';


--
-- Name: auth_identity_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.auth_identity ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.auth_identity_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: bookmark_ordering; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.bookmark_ordering (
    id integer NOT NULL,
    user_id integer NOT NULL,
    type character varying(255) NOT NULL,
    item_id integer NOT NULL,
    ordering integer NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: bookmark_ordering_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.bookmark_ordering ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.bookmark_ordering_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: cache_config; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cache_config (
    id integer NOT NULL,
    model character varying(32) NOT NULL,
    model_id integer NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    strategy text NOT NULL,
    config text NOT NULL,
    state text,
    invalidated_at timestamp with time zone,
    next_run_at timestamp with time zone,
    refresh_automatically boolean DEFAULT false,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE cache_config; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.cache_config IS 'Cache Configuration';


--
-- Name: COLUMN cache_config.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.cache_config.id IS 'Unique ID';


--
-- Name: COLUMN cache_config.model; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.cache_config.model IS 'Name of an entity model';


--
-- Name: COLUMN cache_config.model_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.cache_config.model_id IS 'ID of the said entity';


--
-- Name: COLUMN cache_config.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.cache_config.created_at IS 'Timestamp when the config was inserted';


--
-- Name: COLUMN cache_config.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.cache_config.updated_at IS 'Timestamp when the config was updated';


--
-- Name: COLUMN cache_config.strategy; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.cache_config.strategy IS 'caching strategy name';


--
-- Name: COLUMN cache_config.config; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.cache_config.config IS 'caching strategy configuration';


--
-- Name: COLUMN cache_config.state; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.cache_config.state IS 'state for strategies needing to keep some data between runs';


--
-- Name: COLUMN cache_config.invalidated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.cache_config.invalidated_at IS 'indicates when a cache was invalidated last time for schedule-based strategies';


--
-- Name: COLUMN cache_config.next_run_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.cache_config.next_run_at IS 'keeps next time to run for schedule-based strategies';


--
-- Name: COLUMN cache_config.refresh_automatically; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.cache_config.refresh_automatically IS 'Whether or not we should automatically refresh cache results when a cache expires';


--
-- Name: cache_config_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.cache_config ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.cache_config_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: card_bookmark; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.card_bookmark (
    id integer NOT NULL,
    user_id integer NOT NULL,
    card_id integer NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: card_bookmark_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.card_bookmark ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.card_bookmark_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: card_label; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.card_label (
    id integer NOT NULL,
    card_id integer NOT NULL,
    label_id integer NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: card_label_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.card_label ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.card_label_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: card_test; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.card_test (
    id integer NOT NULL,
    entity_id character(21) NOT NULL COLLATE pg_catalog."C",
    card_id integer NOT NULL,
    creator_id integer NOT NULL,
    name text NOT NULL,
    description text,
    inputs text NOT NULL,
    expectations text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    now timestamp with time zone,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE card_test; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.card_test IS 'A test of a card, with fixture inputs and expectations on its result set';


--
-- Name: COLUMN card_test.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.card_test.id IS 'Unique ID';


--
-- Name: COLUMN card_test.entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.card_test.entity_id IS 'NanoID for serdes';


--
-- Name: COLUMN card_test.card_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.card_test.card_id IS 'The card under test';


--
-- Name: COLUMN card_test.creator_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.card_test.creator_id IS 'The user who created the test';


--
-- Name: COLUMN card_test.name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.card_test.name IS 'The name of the test';


--
-- Name: COLUMN card_test.description; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.card_test.description IS 'A description of the test';


--
-- Name: COLUMN card_test.inputs; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.card_test.inputs IS 'JSON array of the input tables replaced with fixture data';


--
-- Name: COLUMN card_test.expectations; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.card_test.expectations IS 'JSON array of the expectations checked against the card''s result set';


--
-- Name: COLUMN card_test.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.card_test.created_at IS 'The timestamp this test was created';


--
-- Name: COLUMN card_test.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.card_test.updated_at IS 'The timestamp this test was last updated';


--
-- Name: COLUMN card_test.now; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.card_test.now IS 'The moment the card reads as the current time when the test compiles it, or null for the real clock';


--
-- Name: card_test_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.card_test ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.card_test_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: change_log; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.change_log (
    id bigint NOT NULL,
    table_name character varying(64) NOT NULL,
    row_id bigint NOT NULL,
    action character varying(16) NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    "position" bigint,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE change_log; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.change_log IS 'The inserts, updates and deletes of the models that derive :hook/change-log';


--
-- Name: COLUMN change_log.table_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.change_log.table_name IS 'The table of the changed row';


--
-- Name: COLUMN change_log.row_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.change_log.row_id IS 'The primary key of the changed row';


--
-- Name: COLUMN change_log.action; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.change_log.action IS 'insert, update or delete';


--
-- Name: COLUMN change_log.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.change_log.created_at IS 'When the change was logged';


--
-- Name: COLUMN change_log."position"; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.change_log."position" IS 'The order in which readers follow the entries, set after the change commits';


--
-- Name: change_log_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.change_log ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.change_log_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: channel; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.channel (
    id integer NOT NULL,
    name character varying(254) NOT NULL,
    description text,
    type character varying(32) NOT NULL,
    details text NOT NULL,
    active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL
);


--
-- Name: TABLE channel; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.channel IS 'Channel configurations';


--
-- Name: COLUMN channel.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.channel.id IS 'Unique ID';


--
-- Name: COLUMN channel.name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.channel.name IS 'channel name';


--
-- Name: COLUMN channel.description; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.channel.description IS 'channel description';


--
-- Name: COLUMN channel.type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.channel.type IS 'Channel type';


--
-- Name: COLUMN channel.details; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.channel.details IS 'Channel details, used to store authentication information or channel-specific settings';


--
-- Name: COLUMN channel.active; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.channel.active IS 'whether the channel is active';


--
-- Name: COLUMN channel.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.channel.created_at IS 'Timestamp when the channel was inserted';


--
-- Name: COLUMN channel.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.channel.updated_at IS 'Timestamp when the channel was updated';


--
-- Name: channel_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.channel ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.channel_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: channel_template; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.channel_template (
    id integer NOT NULL,
    name character varying(64) NOT NULL,
    channel_type character varying(64) NOT NULL,
    details text,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL
);


--
-- Name: TABLE channel_template; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.channel_template IS 'custom template for the channel';


--
-- Name: COLUMN channel_template.name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.channel_template.name IS 'the name of the template';


--
-- Name: COLUMN channel_template.channel_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.channel_template.channel_type IS 'the channel type of the template';


--
-- Name: COLUMN channel_template.details; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.channel_template.details IS 'the details of the template';


--
-- Name: COLUMN channel_template.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.channel_template.created_at IS 'The timestamp of when the template was created';


--
-- Name: COLUMN channel_template.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.channel_template.updated_at IS 'The timestamp of when the template was last updated';


--
-- Name: channel_template_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.channel_template ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.channel_template_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: cloud_migration; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.cloud_migration (
    id integer NOT NULL,
    external_id text NOT NULL,
    upload_url text NOT NULL,
    state character varying(32) DEFAULT 'init'::character varying NOT NULL,
    progress integer DEFAULT 0 NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL
);


--
-- Name: TABLE cloud_migration; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.cloud_migration IS 'Migrate to cloud directly from Metabase';


--
-- Name: COLUMN cloud_migration.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.cloud_migration.id IS 'Unique ID';


--
-- Name: COLUMN cloud_migration.external_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.cloud_migration.external_id IS 'Matching ID in Cloud for this migration';


--
-- Name: COLUMN cloud_migration.upload_url; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.cloud_migration.upload_url IS 'URL where the backup will be uploaded to';


--
-- Name: COLUMN cloud_migration.state; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.cloud_migration.state IS 'Current state of the migration: init, setup, dump, upload, done, error, cancelled';


--
-- Name: COLUMN cloud_migration.progress; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.cloud_migration.progress IS 'Number between 0 to 100 representing progress as a percentage';


--
-- Name: COLUMN cloud_migration.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.cloud_migration.created_at IS 'Timestamp when the config was inserted';


--
-- Name: COLUMN cloud_migration.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.cloud_migration.updated_at IS 'Timestamp when the config was updated';


--
-- Name: cloud_migration_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.cloud_migration ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.cloud_migration_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: collection; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.collection (
    id integer NOT NULL,
    name text NOT NULL,
    description text,
    archived boolean DEFAULT false NOT NULL,
    location character varying(254) DEFAULT '/'::character varying NOT NULL,
    personal_owner_id integer,
    slug character varying(510) NOT NULL,
    namespace character varying(254),
    authority_level character varying(255),
    entity_id character(21) NOT NULL COLLATE pg_catalog."C",
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    type character varying(256),
    is_sample boolean DEFAULT false NOT NULL,
    archive_operation_id character(36),
    archived_directly boolean,
    is_remote_synced boolean DEFAULT false,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: COLUMN collection.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.collection.created_at IS 'Timestamp of when this Collection was created.';


--
-- Name: COLUMN collection.type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.collection.type IS 'This is used to differentiate instance-analytics collections from all other collections.';


--
-- Name: COLUMN collection.is_sample; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.collection.is_sample IS 'Is the collection part of the sample content?';


--
-- Name: COLUMN collection.archive_operation_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.collection.archive_operation_id IS 'The UUID of the trash operation. Each time you trash a collection subtree, you get a unique ID.';


--
-- Name: COLUMN collection.archived_directly; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.collection.archived_directly IS 'Whether the item was trashed independently or as a subcollection';


--
-- Name: COLUMN collection.is_remote_synced; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.collection.is_remote_synced IS 'Indicates if this collection is synced from a remote source';


--
-- Name: collection_bookmark; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.collection_bookmark (
    id integer NOT NULL,
    user_id integer NOT NULL,
    collection_id integer NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: collection_bookmark_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.collection_bookmark ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.collection_bookmark_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: collection_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.collection ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.collection_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: collection_permission_graph_revision; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.collection_permission_graph_revision (
    id integer NOT NULL,
    before text NOT NULL,
    after text NOT NULL,
    user_id integer NOT NULL,
    created_at timestamp with time zone NOT NULL,
    remark text
);


--
-- Name: collection_permission_graph_revision_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.collection_permission_graph_revision ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.collection_permission_graph_revision_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: comment; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.comment (
    id integer NOT NULL,
    parent_comment_id integer,
    target_type character varying(50) DEFAULT 'document'::character varying NOT NULL,
    target_id integer NOT NULL,
    child_target_id text,
    creator_id integer NOT NULL,
    content text NOT NULL,
    is_resolved boolean DEFAULT false NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    deleted_at timestamp with time zone,
    content_html text,
    context text,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE comment; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.comment IS 'Comments on various entities (documents, dashboards, etc.)';


--
-- Name: COLUMN comment.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.comment.id IS 'Primary key for comment table';


--
-- Name: COLUMN comment.parent_comment_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.comment.parent_comment_id IS 'ID of the parent comment for threading (null for root comments)';


--
-- Name: COLUMN comment.target_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.comment.target_type IS 'Type of entity being commented on';


--
-- Name: COLUMN comment.target_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.comment.target_id IS 'ID of the entity being commented on';


--
-- Name: COLUMN comment.child_target_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.comment.child_target_id IS 'Sub-entity ID (e.g., document block node ID)';


--
-- Name: COLUMN comment.creator_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.comment.creator_id IS 'User who created this comment';


--
-- Name: COLUMN comment.content; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.comment.content IS 'The comment content';


--
-- Name: COLUMN comment.is_resolved; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.comment.is_resolved IS 'Whether this comment thread is resolved';


--
-- Name: COLUMN comment.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.comment.created_at IS 'Timestamp when comment was created';


--
-- Name: COLUMN comment.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.comment.updated_at IS 'Timestamp when comment was last updated';


--
-- Name: COLUMN comment.deleted_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.comment.deleted_at IS 'Soft delete timestamp (null if not deleted)';


--
-- Name: COLUMN comment.content_html; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.comment.content_html IS 'HTML-rendered version of the comment content';


--
-- Name: COLUMN comment.context; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.comment.context IS 'Optional context metadata about the comment (e.g., active timeline for exploration comments)';


--
-- Name: comment_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.comment ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.comment_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: comment_reaction; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.comment_reaction (
    id integer NOT NULL,
    comment_id integer NOT NULL,
    user_id integer NOT NULL,
    emoji character varying(10) NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE comment_reaction; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.comment_reaction IS 'Store reactions (emojis) on comments';


--
-- Name: COLUMN comment_reaction.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.comment_reaction.id IS 'Primary key for comment_reaction table';


--
-- Name: COLUMN comment_reaction.comment_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.comment_reaction.comment_id IS 'ID of the comment being reacted to';


--
-- Name: COLUMN comment_reaction.user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.comment_reaction.user_id IS 'User who added this reaction';


--
-- Name: COLUMN comment_reaction.emoji; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.comment_reaction.emoji IS 'Unicode emoji (supports compound emojis)';


--
-- Name: COLUMN comment_reaction.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.comment_reaction.created_at IS 'Timestamp when reaction was added';


--
-- Name: comment_reaction_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.comment_reaction ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.comment_reaction_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: connection_impersonations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.connection_impersonations (
    id integer NOT NULL,
    db_id integer NOT NULL,
    group_id integer NOT NULL,
    attribute text
);


--
-- Name: TABLE connection_impersonations; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.connection_impersonations IS 'Table for holding connection impersonation policies';


--
-- Name: COLUMN connection_impersonations.db_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.connection_impersonations.db_id IS 'ID of the database this connection impersonation policy affects';


--
-- Name: COLUMN connection_impersonations.group_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.connection_impersonations.group_id IS 'ID of the permissions group this connection impersonation policy affects';


--
-- Name: COLUMN connection_impersonations.attribute; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.connection_impersonations.attribute IS 'User attribute associated with the database role to use for this connection impersonation policy';


--
-- Name: connection_impersonations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.connection_impersonations ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.connection_impersonations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: content_diagnostics_finding; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.content_diagnostics_finding (
    id integer NOT NULL,
    scan_id character varying(36) NOT NULL,
    entity_type character varying(32) NOT NULL,
    entity_id integer NOT NULL,
    finding_type character varying(32) NOT NULL,
    scope_collection_id integer,
    details text,
    detected_at timestamp with time zone DEFAULT now() NOT NULL,
    invalidated_at timestamp with time zone,
    last_active_at timestamp with time zone,
    entity_name text,
    entity_created_at timestamp with time zone,
    entity_creator_id integer,
    entity_creator_name text,
    duration_ms bigint,
    content_count bigint,
    duplicate_count bigint,
    card_type character varying(32),
    entity_collection_name text,
    entity_kind character varying(32),
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE content_diagnostics_finding; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.content_diagnostics_finding IS 'One detected problem for one entity, from one scan run.';


--
-- Name: COLUMN content_diagnostics_finding.scan_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.content_diagnostics_finding.scan_id IS 'Groups all rows from one scan run (UUID). API serves the newest scan.';


--
-- Name: COLUMN content_diagnostics_finding.entity_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.content_diagnostics_finding.entity_type IS 'Polymorphic — card/dashboard/document/collection/transform. No FK.';


--
-- Name: COLUMN content_diagnostics_finding.entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.content_diagnostics_finding.entity_id IS 'Polymorphic id of the flagged entity (no FK; paired with entity_type).';


--
-- Name: COLUMN content_diagnostics_finding.finding_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.content_diagnostics_finding.finding_type IS 'stale/duplicated/empty/crowded/sparse/slow/trash-not-emptied';


--
-- Name: COLUMN content_diagnostics_finding.scope_collection_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.content_diagnostics_finding.scope_collection_id IS 'collection the entity lived in at scan time (filter/sort); no FK';


--
-- Name: COLUMN content_diagnostics_finding.details; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.content_diagnostics_finding.details IS 'JSON evidence — e.g. {threshold_days, last_active_at}';


--
-- Name: COLUMN content_diagnostics_finding.detected_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.content_diagnostics_finding.detected_at IS 'When this finding was detected (per-finding freshness signal).';


--
-- Name: COLUMN content_diagnostics_finding.invalidated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.content_diagnostics_finding.invalidated_at IS 'stamped when invalidated/superseded; null = active (drives the served-set filter)';


--
-- Name: COLUMN content_diagnostics_finding.last_active_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.content_diagnostics_finding.last_active_at IS 'Entity''s last activity at scan time (card last_used_at / dashboard last_viewed_at); null = never used/ran. Frozen verdict evidence; powers the threshold-days serve filter.';


--
-- Name: COLUMN content_diagnostics_finding.entity_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.content_diagnostics_finding.entity_name IS 'Entity''s name at scan time; served as entity_display_name and used as the sort/search key. text because upstream names are unbounded.';


--
-- Name: COLUMN content_diagnostics_finding.entity_created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.content_diagnostics_finding.entity_created_at IS 'Entity''s created_at (immutable). Denormalized for sort + display.';


--
-- Name: COLUMN content_diagnostics_finding.entity_creator_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.content_diagnostics_finding.entity_creator_id IS 'Entity''s creator_id at scan time; no FK (polymorphic, mirrors entity_id). Sort key (groups by creator).';


--
-- Name: COLUMN content_diagnostics_finding.entity_creator_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.content_diagnostics_finding.entity_creator_name IS 'Creator''s common_name at scan time (resolved from creator_id). Sort key for created-by, served in details.creator. text because common_name can be an email, which is unbounded on Postgres.';


--
-- Name: COLUMN content_diagnostics_finding.duration_ms; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.content_diagnostics_finding.duration_ms IS 'Verdict magnitude for slow findings - median query ms (card) / last-run ms (transform) / slowest-child ms (dashboard/document roll-up); null on all other finding types (per-type named magnitude column). bigint, not int - a pathological run duration can exceed 2^31-1 ms.';


--
-- Name: COLUMN content_diagnostics_finding.content_count; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.content_diagnostics_finding.content_count IS 'Verdict magnitude for imbalanced (empty/sparse/crowded) findings - items (collection) / dashcards or tabs (dashboard) / cards (document) / rows (card, transform); 0 on every empty finding, null on all other finding types (per-type named magnitude column). bigint - house choice for magnitude columns.';


--
-- Name: COLUMN content_diagnostics_finding.duplicate_count; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.content_diagnostics_finding.duplicate_count IS 'Verdict magnitude for duplicated findings - the number of other same-type entities sharing the normalized name (cluster size minus 1); null on all other finding types (per-type named magnitude column).';


--
-- Name: COLUMN content_diagnostics_finding.card_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.content_diagnostics_finding.card_type IS 'report_card.type (question/model/metric) at scan time, card findings only; null on all other entity types. Denormalized filter key for the card sub-kind values of the entity-types param (mutable upstream - drift until the next scan, like entity_name).';


--
-- Name: COLUMN content_diagnostics_finding.entity_collection_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.content_diagnostics_finding.entity_collection_name IS 'Scan-time name of the scope_collection_id collection (root rows store the root label); sort/display value for the collection column.';


--
-- Name: COLUMN content_diagnostics_finding.entity_kind; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.content_diagnostics_finding.entity_kind IS 'Flat entity kind at scan time - card_type for cards, else entity_type; serves the entity-types filter and entity-type sort.';


--
-- Name: content_diagnostics_finding_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.content_diagnostics_finding ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.content_diagnostics_finding_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: content_translation; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.content_translation (
    id integer NOT NULL,
    locale character varying(5) NOT NULL,
    msgid text NOT NULL,
    msgstr text NOT NULL
);


--
-- Name: TABLE content_translation; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.content_translation IS 'Content translations';


--
-- Name: COLUMN content_translation.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.content_translation.id IS 'Unique ID';


--
-- Name: COLUMN content_translation.locale; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.content_translation.locale IS 'Locale';


--
-- Name: COLUMN content_translation.msgid; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.content_translation.msgid IS 'The raw string';


--
-- Name: COLUMN content_translation.msgstr; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.content_translation.msgstr IS 'The translation';


--
-- Name: content_translation_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.content_translation ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.content_translation_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: core_session; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.core_session (
    id character varying(254) NOT NULL,
    user_id integer NOT NULL,
    created_at timestamp with time zone NOT NULL,
    anti_csrf_token text,
    key_hashed character varying(254),
    auth_identity_id integer,
    expires_at timestamp with time zone,
    last_active_at timestamp with time zone,
    saml_session_index character varying(254),
    saml_name_id character varying(254),
    saml_name_id_format character varying(254),
    mfa_auth_identity_id integer,
    ended_at timestamp with time zone,
    end_reason character varying(32),
    ended_by_user_id integer
);


--
-- Name: COLUMN core_session.key_hashed; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.core_session.key_hashed IS 'Hashed version of the session key';


--
-- Name: COLUMN core_session.auth_identity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.core_session.auth_identity_id IS 'Foreign key to auth_identity - tracks which auth method was used for login';


--
-- Name: COLUMN core_session.expires_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.core_session.expires_at IS 'Timestamp when this session expires (from auth_identity or calculated)';


--
-- Name: COLUMN core_session.last_active_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.core_session.last_active_at IS 'Tracks when the session was last used, for inactivity timeout enforcement';


--
-- Name: COLUMN core_session.saml_session_index; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.core_session.saml_session_index IS 'SessionIndex from the SAML login assertion, sent back in the SLO LogoutRequest to identify this session. NULL for non-SAML sessions and for sessions created before this column existed.';


--
-- Name: COLUMN core_session.saml_name_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.core_session.saml_name_id IS 'NameID from the SAML login assertion. Sent back in the SLO LogoutRequest, since the IdP identifies the subject by this and not by email. NULL for non-SAML sessions.';


--
-- Name: COLUMN core_session.saml_name_id_format; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.core_session.saml_name_id_format IS 'Format attribute of the SAML NameID. Echoed back in the LogoutRequest because some IdPs compare it literally. NULL when the IdP sent none.';


--
-- Name: COLUMN core_session.mfa_auth_identity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.core_session.mfa_auth_identity_id IS 'Foreign key to auth_identity method used for MFA';


--
-- Name: COLUMN core_session.ended_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.core_session.ended_at IS 'When the session ended (revoked, expired, timed out, or its user or tenant deactivated); null while live';


--
-- Name: COLUMN core_session.end_reason; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.core_session.end_reason IS 'Why the session ended, e.g. admin, logout, password-change, expired; null while live';


--
-- Name: COLUMN core_session.ended_by_user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.core_session.ended_by_user_id IS 'The user who ended the session, when a person did';


--
-- Name: core_user; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.core_user (
    id integer NOT NULL,
    email public.citext NOT NULL,
    first_name character varying(254),
    last_name character varying(254),
    password character varying(254),
    password_salt character varying(254) DEFAULT 'default'::character varying,
    date_joined timestamp with time zone NOT NULL,
    last_login timestamp with time zone,
    is_superuser boolean DEFAULT false NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    reset_token character varying(254),
    reset_triggered bigint,
    is_qbnewb boolean DEFAULT true NOT NULL,
    login_attributes text,
    updated_at timestamp with time zone,
    sso_source character varying(254),
    locale character varying(5),
    is_datasetnewb boolean DEFAULT true NOT NULL,
    settings text,
    type character varying(64) DEFAULT 'personal'::character varying NOT NULL,
    entity_id character(21) NOT NULL COLLATE pg_catalog."C",
    deactivated_at timestamp with time zone,
    tenant_id integer,
    jwt_attributes text,
    deactivated_with_tenant boolean,
    is_data_analyst boolean DEFAULT false NOT NULL
);


--
-- Name: COLUMN core_user.type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.core_user.type IS 'The type of user';


--
-- Name: COLUMN core_user.entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.core_user.entity_id IS 'NanoID tag for each user';


--
-- Name: COLUMN core_user.deactivated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.core_user.deactivated_at IS 'The timestamp at which a user was deactivated';


--
-- Name: COLUMN core_user.tenant_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.core_user.tenant_id IS 'The ID of the tenant for this user';


--
-- Name: COLUMN core_user.jwt_attributes; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.core_user.jwt_attributes IS 'JSON object containing attributes set through jwt';


--
-- Name: COLUMN core_user.deactivated_with_tenant; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.core_user.deactivated_with_tenant IS 'if this user and its tenant are both deactivated, represents whether the user was deactivated
*with* the tenant (in which case it should be reactivated when the tenant is reactivated)
or was deactivated independently.';


--
-- Name: COLUMN core_user.is_data_analyst; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.core_user.is_data_analyst IS 'Indicates if the user has data analyst privileges for Data Studio';


--
-- Name: core_user_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.core_user ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.core_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: custom_viz_plugin; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.custom_viz_plugin (
    id integer NOT NULL,
    identifier character varying(254) NOT NULL,
    display_name character varying(254) NOT NULL,
    status character varying(32) NOT NULL,
    error_message text,
    bundle bytea,
    bundle_hash character varying(64),
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    enabled boolean DEFAULT true NOT NULL,
    icon character varying(254),
    manifest text,
    metabase_version character varying(254),
    dev_bundle_url character varying(1024)
);


--
-- Name: TABLE custom_viz_plugin; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.custom_viz_plugin IS 'Stores registered custom visualization plugins uploaded as zip bundles';


--
-- Name: COLUMN custom_viz_plugin.identifier; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.custom_viz_plugin.identifier IS 'Unique identifier used as visualization display type. Comes from the manifest "name" field.';


--
-- Name: COLUMN custom_viz_plugin.display_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.custom_viz_plugin.display_name IS 'Human-readable name from the plugin manifest';


--
-- Name: COLUMN custom_viz_plugin.status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.custom_viz_plugin.status IS 'Plugin status - active or error';


--
-- Name: COLUMN custom_viz_plugin.error_message; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.custom_viz_plugin.error_message IS 'Last error message if status is error';


--
-- Name: COLUMN custom_viz_plugin.bundle; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.custom_viz_plugin.bundle IS 'Raw bytes of the uploaded zip bundle. Null for dev-only plugins served from a dev server.';


--
-- Name: COLUMN custom_viz_plugin.bundle_hash; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.custom_viz_plugin.bundle_hash IS 'SHA-256 hex of the uploaded bundle, used as the on-disk cache key and HTTP ETag. Null for dev-only plugins.';


--
-- Name: COLUMN custom_viz_plugin.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.custom_viz_plugin.created_at IS 'Timestamp when the plugin was registered';


--
-- Name: COLUMN custom_viz_plugin.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.custom_viz_plugin.updated_at IS 'Timestamp when the plugin was last updated';


--
-- Name: COLUMN custom_viz_plugin.enabled; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.custom_viz_plugin.enabled IS 'Whether the plugin is enabled for use in dashboards and questions';


--
-- Name: COLUMN custom_viz_plugin.icon; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.custom_viz_plugin.icon IS 'Icon from plugin manifest - asset path resolved to a URL';


--
-- Name: COLUMN custom_viz_plugin.manifest; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.custom_viz_plugin.manifest IS 'JSON manifest from metabase-plugin.json in the uploaded bundle';


--
-- Name: COLUMN custom_viz_plugin.metabase_version; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.custom_viz_plugin.metabase_version IS 'Metabase version range requirement from manifest (e.g. ">=1.59 <1.62")';


--
-- Name: COLUMN custom_viz_plugin.dev_bundle_url; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.custom_viz_plugin.dev_bundle_url IS 'Dev server URL for hot-reload development (e.g. http://localhost:5174)';


--
-- Name: custom_viz_plugin_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.custom_viz_plugin ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.custom_viz_plugin_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: dashboard_bookmark; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.dashboard_bookmark (
    id integer NOT NULL,
    user_id integer NOT NULL,
    dashboard_id integer NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: dashboard_bookmark_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.dashboard_bookmark ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.dashboard_bookmark_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: dashboard_favorite; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.dashboard_favorite (
    id integer NOT NULL,
    user_id integer NOT NULL,
    dashboard_id integer NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: dashboard_favorite_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.dashboard_favorite ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.dashboard_favorite_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: dashboard_tab; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.dashboard_tab (
    id integer NOT NULL,
    dashboard_id integer NOT NULL,
    name text NOT NULL,
    "position" integer NOT NULL,
    entity_id character(21) NOT NULL COLLATE pg_catalog."C",
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE dashboard_tab; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.dashboard_tab IS 'Join table connecting dashboard to dashboardcards';


--
-- Name: COLUMN dashboard_tab.dashboard_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.dashboard_tab.dashboard_id IS 'The dashboard that a tab is on';


--
-- Name: COLUMN dashboard_tab.name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.dashboard_tab.name IS 'Displayed name of the tab';


--
-- Name: COLUMN dashboard_tab."position"; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.dashboard_tab."position" IS 'Position of the tab with respect to others tabs in dashboard';


--
-- Name: COLUMN dashboard_tab.entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.dashboard_tab.entity_id IS 'Random NanoID tag for unique identity.';


--
-- Name: COLUMN dashboard_tab.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.dashboard_tab.created_at IS 'The timestamp at which the tab was created';


--
-- Name: COLUMN dashboard_tab.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.dashboard_tab.updated_at IS 'The timestamp at which the tab was last updated';


--
-- Name: dashboard_tab_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.dashboard_tab ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.dashboard_tab_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: dashboardcard_series; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.dashboardcard_series (
    id integer NOT NULL,
    dashboardcard_id integer NOT NULL,
    card_id integer NOT NULL,
    "position" integer NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: dashboardcard_series_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.dashboardcard_series ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.dashboardcard_series_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: data_app; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.data_app (
    id integer NOT NULL,
    slug character varying(254) NOT NULL,
    name character varying(254) NOT NULL,
    allowed_hosts text,
    bundle_path character varying(1024) NOT NULL,
    bundle bytea,
    bundle_hash character varying(64),
    enabled boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    description text,
    resource_collection_id integer,
    version integer DEFAULT 1 NOT NULL,
    entity_id character(21) NOT NULL COLLATE pg_catalog."C",
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE data_app; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.data_app IS 'Stores Git-synced data-app bundles, one row per data_apps/<dir> app.';


--
-- Name: COLUMN data_app.slug; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_app.slug IS 'Slug, used in the URL /apps/:name';


--
-- Name: COLUMN data_app.name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_app.name IS 'Human-readable name from the manifest, shown in the admin UI';


--
-- Name: COLUMN data_app.allowed_hosts; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_app.allowed_hosts IS 'JSON array of origins the sandboxed bundle may fetch/XHR. NULL when none configured.';


--
-- Name: COLUMN data_app.bundle_path; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_app.bundle_path IS 'Path within the repository to this app''s built bundle file';


--
-- Name: COLUMN data_app.bundle; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_app.bundle IS 'Cached raw bytes of the last successfully synced bundle. NULL until first sync.';


--
-- Name: COLUMN data_app.bundle_hash; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_app.bundle_hash IS 'SHA-256 hex of the cached bytes, used as HTTP ETag. NULL until first sync.';


--
-- Name: COLUMN data_app.enabled; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_app.enabled IS 'Admin toggle. When false the app is not served and is hidden from the data-app routes.';


--
-- Name: COLUMN data_app.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_app.created_at IS 'Timestamp when the data app was first synced';


--
-- Name: COLUMN data_app.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_app.updated_at IS 'Timestamp when the data app was last updated';


--
-- Name: COLUMN data_app.description; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_app.description IS 'Optional one-line description from the manifest, shown in the admin UI. NULL when the app declares none.';


--
-- Name: COLUMN data_app.resource_collection_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_app.resource_collection_id IS 'Server-owned collection containing the data app''s generated saved questions';


--
-- Name: COLUMN data_app.version; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_app.version IS 'Data app contract version from the manifest. 1 when the app declares none.';


--
-- Name: COLUMN data_app.entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_app.entity_id IS 'Random NanoID tag for unique identity.';


--
-- Name: data_app_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.data_app ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.data_app_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: data_complexity_score; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.data_complexity_score (
    id integer NOT NULL,
    fingerprint character varying(512) NOT NULL,
    score_data text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    source character varying(255) DEFAULT 'appdb'::character varying NOT NULL
);


--
-- Name: TABLE data_complexity_score; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.data_complexity_score IS 'Append-only snapshots of the computed Data Complexity Score shown in the Metabot overview UI';


--
-- Name: COLUMN data_complexity_score.fingerprint; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_complexity_score.fingerprint IS 'Fingerprint of the scoring inputs (formula version, synonym threshold, embedding model)';


--
-- Name: COLUMN data_complexity_score.score_data; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_complexity_score.score_data IS 'JSON-serialized complexity score response returned by the data-complexity-score endpoint';


--
-- Name: COLUMN data_complexity_score.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_complexity_score.created_at IS 'When this score snapshot was computed and stored';


--
-- Name: COLUMN data_complexity_score.source; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_complexity_score.source IS 'Provenance — "appdb" for cron/API/CLI-from-appdb, or "representation:<digest>" for CLI runs that scored a representation directory.';


--
-- Name: data_complexity_score_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.data_complexity_score ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.data_complexity_score_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: data_edit_undo_chain; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.data_edit_undo_chain (
    id integer NOT NULL,
    batch_num integer NOT NULL,
    table_id integer NOT NULL,
    row_pk text NOT NULL,
    user_id integer NOT NULL,
    scope text NOT NULL,
    undoable boolean DEFAULT true NOT NULL,
    raw_before text,
    raw_after text,
    undone boolean DEFAULT false NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: TABLE data_edit_undo_chain; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.data_edit_undo_chain IS 'Store the state necessary to power undo / redo.';


--
-- Name: COLUMN data_edit_undo_chain.batch_num; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_edit_undo_chain.batch_num IS 'Batch number for grouped changes (global increment)';


--
-- Name: COLUMN data_edit_undo_chain.table_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_edit_undo_chain.table_id IS 'Reference to the table being modified';


--
-- Name: COLUMN data_edit_undo_chain.row_pk; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_edit_undo_chain.row_pk IS 'PK of the row being modified, potentially composite. Stored as a sorted JSON map.';


--
-- Name: COLUMN data_edit_undo_chain.user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_edit_undo_chain.user_id IS 'ID of the user who made the change';


--
-- Name: COLUMN data_edit_undo_chain.scope; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_edit_undo_chain.scope IS 'Identifies where the changes were made from';


--
-- Name: COLUMN data_edit_undo_chain.undoable; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_edit_undo_chain.undoable IS 'Identifies whether a change can be undo';


--
-- Name: COLUMN data_edit_undo_chain.raw_before; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_edit_undo_chain.raw_before IS 'Value of the field before the change';


--
-- Name: COLUMN data_edit_undo_chain.raw_after; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_edit_undo_chain.raw_after IS 'Value of the field after the change';


--
-- Name: COLUMN data_edit_undo_chain.undone; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_edit_undo_chain.undone IS 'Whether this change has been undone';


--
-- Name: COLUMN data_edit_undo_chain.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_edit_undo_chain.created_at IS 'The timestamp of when the change was created';


--
-- Name: COLUMN data_edit_undo_chain.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_edit_undo_chain.updated_at IS 'The timestamp of when the change was updated';


--
-- Name: data_edit_undo_chain_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.data_edit_undo_chain ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.data_edit_undo_chain_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: data_permissions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.data_permissions (
    id integer NOT NULL,
    group_id integer NOT NULL,
    perm_type character varying(64) NOT NULL,
    db_id integer NOT NULL,
    schema_name character varying(254),
    table_id integer,
    perm_value character varying(64) NOT NULL,
    unique_perms_helper integer GENERATED ALWAYS AS (COALESCE(table_id, '-1'::integer)) STORED
);


--
-- Name: TABLE data_permissions; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.data_permissions IS 'A table to store database and table permissions';


--
-- Name: COLUMN data_permissions.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_permissions.id IS 'The ID of the permission';


--
-- Name: COLUMN data_permissions.group_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_permissions.group_id IS 'The ID of the associated permission group';


--
-- Name: COLUMN data_permissions.perm_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_permissions.perm_type IS 'The type of the permission (e.g. "data", "collection", "download"...)';


--
-- Name: COLUMN data_permissions.db_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_permissions.db_id IS 'A database ID, for DB and table-level permissions';


--
-- Name: COLUMN data_permissions.schema_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_permissions.schema_name IS 'A schema name, for table-level permissions';


--
-- Name: COLUMN data_permissions.table_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_permissions.table_id IS 'A table ID';


--
-- Name: COLUMN data_permissions.perm_value; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_permissions.perm_value IS 'The value this permission is set to.';


--
-- Name: data_permissions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.data_permissions ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.data_permissions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: data_test_run; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.data_test_run (
    id integer NOT NULL,
    test_id integer,
    initiated_by integer,
    start_time timestamp with time zone DEFAULT now() NOT NULL,
    end_time timestamp with time zone,
    status character varying(50) NOT NULL,
    last_heartbeat timestamp with time zone DEFAULT now() NOT NULL,
    test_type character varying(50) NOT NULL,
    result text,
    database_id integer,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE data_test_run; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.data_test_run IS 'A run of a test and its outcome';


--
-- Name: COLUMN data_test_run.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_test_run.id IS 'Unique ID';


--
-- Name: COLUMN data_test_run.test_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_test_run.test_id IS 'The test that was run, in the table of its test_type; set to null when the test is deleted through its model, and left naming no test by a delete that skips model hooks';


--
-- Name: COLUMN data_test_run.initiated_by; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_test_run.initiated_by IS 'ID of the user who initiated the transform test run';


--
-- Name: COLUMN data_test_run.start_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_test_run.start_time IS 'When the transform test run started';


--
-- Name: COLUMN data_test_run.end_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_test_run.end_time IS 'When the transform test run completed; null while it is running';


--
-- Name: COLUMN data_test_run.status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_test_run.status IS 'Current status of the transform test run (started, passed, failed, error, or timeout)';


--
-- Name: COLUMN data_test_run.last_heartbeat; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_test_run.last_heartbeat IS 'Heartbeat stamped while the run executes; a stale value means the owning process died';


--
-- Name: COLUMN data_test_run.test_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_test_run.test_type IS 'The kind of test that was run, which selects the table test_id points into';


--
-- Name: COLUMN data_test_run.result; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_test_run.result IS 'JSON of what the run reported, the result of its expectations or the refusal that ended it, or null when none was stored';


--
-- Name: COLUMN data_test_run.database_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.data_test_run.database_id IS 'The Database the run read; null when not recorded';


--
-- Name: data_test_run_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.data_test_run ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.data_test_run_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: databasechangelog; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.databasechangelog (
    id character varying(255) NOT NULL,
    author character varying(255) NOT NULL,
    filename character varying(255) NOT NULL,
    dateexecuted timestamp without time zone NOT NULL,
    orderexecuted integer NOT NULL,
    exectype character varying(10) NOT NULL,
    md5sum character varying(35),
    description character varying(255),
    comments character varying(255),
    tag character varying(255),
    liquibase character varying(20),
    contexts character varying(255),
    labels character varying(255),
    deployment_id character varying(10)
);


--
-- Name: databasechangelog_first_run; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.databasechangelog_first_run (
    changeset_id character varying(255) NOT NULL,
    author character varying(255) NOT NULL,
    filename character varying(255) NOT NULL,
    deployment_id character varying(10),
    dateexecuted timestamp without time zone NOT NULL,
    orderexecuted integer NOT NULL
);


--
-- Name: databasechangelog_version; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.databasechangelog_version (
    id bigint NOT NULL,
    deployment_id character varying(10) NOT NULL,
    metabase_version character varying(255) NOT NULL,
    ran_migrations boolean NOT NULL,
    deployed_at timestamp with time zone NOT NULL
);


--
-- Name: databasechangelog_version_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.databasechangelog_version ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.databasechangelog_version_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: db_router; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.db_router (
    id integer NOT NULL,
    database_id integer NOT NULL,
    user_attribute character varying(254) NOT NULL,
    anonymous_access_granted boolean DEFAULT false NOT NULL
);


--
-- Name: TABLE db_router; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.db_router IS 'Configuration for Database Routers. Currently just holds which user attribute each
configured router database should use to choose a mirror database to route to.';


--
-- Name: COLUMN db_router.database_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.db_router.database_id IS 'The ID of the database this is for.';


--
-- Name: COLUMN db_router.user_attribute; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.db_router.user_attribute IS 'The user attribute used to redirect users to a different database.';


--
-- Name: COLUMN db_router.anonymous_access_granted; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.db_router.anonymous_access_granted IS 'Whether an admin has granted anonymous traffic permission to query this router database';


--
-- Name: db_router_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.db_router ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.db_router_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: dependency; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.dependency (
    id integer NOT NULL,
    from_entity_type character varying(20) NOT NULL,
    from_entity_id integer NOT NULL,
    to_entity_type character varying(20) NOT NULL,
    to_entity_id integer NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE dependency; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.dependency IS 'A table to track dependencies between Metabase entities';


--
-- Name: COLUMN dependency.from_entity_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.dependency.from_entity_type IS 'The type of the dependent entity';


--
-- Name: COLUMN dependency.from_entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.dependency.from_entity_id IS 'The ID of the dependent entity';


--
-- Name: COLUMN dependency.to_entity_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.dependency.to_entity_type IS 'The type of the entity depended on';


--
-- Name: COLUMN dependency.to_entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.dependency.to_entity_id IS 'The ID of the entity depended on';


--
-- Name: dependency_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.dependency ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.dependency_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: dependency_status; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.dependency_status (
    id integer NOT NULL,
    entity_type character varying(254) NOT NULL,
    entity_id integer NOT NULL,
    analysis_version smallint DEFAULT 0 NOT NULL,
    fail_count integer DEFAULT 0 NOT NULL,
    terminal boolean DEFAULT false NOT NULL,
    stale integer DEFAULT 0 NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE dependency_status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.dependency_status IS 'Tracks dependency calculation status for entities, analogous to analysis_finding';


--
-- Name: COLUMN dependency_status.entity_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.dependency_status.entity_type IS 'The type of the entity (card, transform, snippet, etc.)';


--
-- Name: COLUMN dependency_status.entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.dependency_status.entity_id IS 'The ID of the entity';


--
-- Name: COLUMN dependency_status.analysis_version; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.dependency_status.analysis_version IS 'Version of the dependency analysis that was performed';


--
-- Name: COLUMN dependency_status.fail_count; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.dependency_status.fail_count IS 'Number of consecutive failed dependency calculation attempts';


--
-- Name: COLUMN dependency_status.terminal; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.dependency_status.terminal IS 'True when the entity has exceeded max retries and should not be retried until modified';


--
-- Name: COLUMN dependency_status.stale; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.dependency_status.stale IS 'How many writes changed what the job reads for the entity since the job last read it';


--
-- Name: dependency_status_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.dependency_status ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.dependency_status_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: dimension; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.dimension (
    id integer NOT NULL,
    field_id integer NOT NULL,
    name character varying(254) NOT NULL,
    type character varying(254) NOT NULL,
    human_readable_field_id integer,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    entity_id character(21) NOT NULL COLLATE pg_catalog."C",
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: dimension_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.dimension ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.dimension_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: document; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.document (
    id integer NOT NULL,
    name text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    document text,
    content_type text NOT NULL,
    creator_id integer NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    collection_id integer,
    archived boolean DEFAULT false NOT NULL,
    archived_directly boolean DEFAULT false,
    entity_id character(21) NOT NULL COLLATE pg_catalog."C",
    last_viewed_at timestamp with time zone DEFAULT now() NOT NULL,
    view_count integer DEFAULT 0 NOT NULL,
    collection_position integer,
    public_uuid character varying(254),
    made_public_by_id integer,
    public_uuid_prefix character varying(36),
    exploration_id integer,
    is_placeholder boolean DEFAULT false NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE document; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.document IS 'Documents table';


--
-- Name: COLUMN document.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.document.id IS 'Unique ID';


--
-- Name: COLUMN document.name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.document.name IS 'Document name';


--
-- Name: COLUMN document.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.document.created_at IS 'The timestamp of when the document was created';


--
-- Name: COLUMN document.document; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.document.document IS 'content of the document';


--
-- Name: COLUMN document.content_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.document.content_type IS 'the content_type of the document column';


--
-- Name: COLUMN document.creator_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.document.creator_id IS 'User who created this document';


--
-- Name: COLUMN document.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.document.updated_at IS 'The timestamp of when the document was updated';


--
-- Name: COLUMN document.collection_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.document.collection_id IS 'What collection I live in. Null if it''s Our Analytics.';


--
-- Name: COLUMN document.archived; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.document.archived IS 'Has this document been archived?';


--
-- Name: COLUMN document.archived_directly; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.document.archived_directly IS 'Was this thing trashed directly';


--
-- Name: COLUMN document.entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.document.entity_id IS 'Random NanoID tag for unique identity';


--
-- Name: COLUMN document.last_viewed_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.document.last_viewed_at IS 'Timestamp of when this document was last viewed';


--
-- Name: COLUMN document.view_count; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.document.view_count IS 'Keeps a running count of document views';


--
-- Name: COLUMN document.collection_position; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.document.collection_position IS 'Collection position used for pinning documents. Higher numbers = pinned, null = not pinned.';


--
-- Name: COLUMN document.public_uuid; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.document.public_uuid IS 'UUID for publicly-accessible version of this document';


--
-- Name: COLUMN document.made_public_by_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.document.made_public_by_id IS 'ID of the user who made this document public';


--
-- Name: COLUMN document.public_uuid_prefix; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.document.public_uuid_prefix IS 'Plaintext leading characters of public_uuid, used as an indexed narrowing key for public-link lookups.';


--
-- Name: COLUMN document.exploration_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.document.exploration_id IS 'Optional owning exploration. When set, this document is the exploration''s Summary and is not first-class content (hidden from search, collections, recents).';


--
-- Name: COLUMN document.is_placeholder; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.document.is_placeholder IS 'True while the document is still an untouched auto-created placeholder (exploration Summary). Cleared on the first body save or chart append.';


--
-- Name: document_bookmark; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.document_bookmark (
    id integer NOT NULL,
    user_id integer NOT NULL,
    document_id integer NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE document_bookmark; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.document_bookmark IS 'Store user bookmarks for documents';


--
-- Name: COLUMN document_bookmark.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.document_bookmark.id IS 'Unique ID';


--
-- Name: COLUMN document_bookmark.user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.document_bookmark.user_id IS 'User who bookmarked the document';


--
-- Name: COLUMN document_bookmark.document_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.document_bookmark.document_id IS 'The document that was bookmarked';


--
-- Name: COLUMN document_bookmark.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.document_bookmark.created_at IS 'The timestamp when the bookmark was created';


--
-- Name: document_bookmark_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.document_bookmark ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.document_bookmark_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: document_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.document ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.document_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: embedding_sdk_react_18_host; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.embedding_sdk_react_18_host (
    id integer NOT NULL,
    host character varying(512) NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    last_seen_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: TABLE embedding_sdk_react_18_host; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.embedding_sdk_react_18_host IS 'Host apps that used the React embedding SDK with React 18';


--
-- Name: COLUMN embedding_sdk_react_18_host.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.embedding_sdk_react_18_host.id IS 'Unique ID';


--
-- Name: COLUMN embedding_sdk_react_18_host.host; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.embedding_sdk_react_18_host.host IS 'Hostname of the host app page, or an empty string when the page URL has no hostname';


--
-- Name: COLUMN embedding_sdk_react_18_host.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.embedding_sdk_react_18_host.created_at IS 'When the host was first recorded';


--
-- Name: COLUMN embedding_sdk_react_18_host.last_seen_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.embedding_sdk_react_18_host.last_seen_at IS 'When the host was last recorded';


--
-- Name: embedding_sdk_react_18_host_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.embedding_sdk_react_18_host ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.embedding_sdk_react_18_host_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: embedding_theme; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.embedding_theme (
    id integer NOT NULL,
    entity_id character(21) NOT NULL COLLATE pg_catalog."C",
    name character varying(255) NOT NULL,
    settings text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    is_default boolean DEFAULT false NOT NULL
);


--
-- Name: TABLE embedding_theme; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.embedding_theme IS 'Stores themes created via the embedding theme editor';


--
-- Name: COLUMN embedding_theme.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.embedding_theme.id IS 'Unique ID';


--
-- Name: COLUMN embedding_theme.entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.embedding_theme.entity_id IS 'Random NanoID tag for unique identity';


--
-- Name: COLUMN embedding_theme.name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.embedding_theme.name IS 'Name of the embed theme';


--
-- Name: COLUMN embedding_theme.settings; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.embedding_theme.settings IS 'JSON object of theme settings';


--
-- Name: COLUMN embedding_theme.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.embedding_theme.created_at IS 'Timestamp when the theme was created';


--
-- Name: COLUMN embedding_theme.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.embedding_theme.updated_at IS 'Timestamp when the theme was last updated';


--
-- Name: COLUMN embedding_theme.is_default; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.embedding_theme.is_default IS 'True for the Light/Dark themes Metabase seeds on first visit to the themes page. Nothing else can tell them apart - names are stored translated, and seeding is lazy so ids are not ordered. Existing rows are deliberately left false, so instances that already have themes count them as user-created.';


--
-- Name: embedding_theme_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.embedding_theme ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.embedding_theme_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: exploration; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.exploration (
    id integer NOT NULL,
    name text NOT NULL,
    description text,
    creator_id integer NOT NULL,
    collection_id integer,
    archived boolean DEFAULT false NOT NULL,
    archived_directly boolean DEFAULT false NOT NULL,
    collection_position integer,
    entity_id character(21) COLLATE pg_catalog."C",
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE exploration; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.exploration IS 'A user-created data investigation, e.g. "why is revenue down".';


--
-- Name: COLUMN exploration.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration.id IS 'Primary key';


--
-- Name: COLUMN exploration.name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration.name IS 'Human-readable name for the exploration';


--
-- Name: COLUMN exploration.description; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration.description IS 'Optional longer description of what is being investigated';


--
-- Name: COLUMN exploration.creator_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration.creator_id IS 'User who created the exploration; owns it for permissions';


--
-- Name: COLUMN exploration.collection_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration.collection_id IS 'Collection this exploration lives in. NULL means the root collection ("Our Analytics"). The API stores whatever collection_id the caller supplies (the frontend pre-selects the creator''s Personal Collection when creating a new exploration).';


--
-- Name: COLUMN exploration.archived; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration.archived IS 'Whether the exploration has been archived';


--
-- Name: COLUMN exploration.archived_directly; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration.archived_directly IS 'True when the user archived this exploration itself; false when it became archived because a parent collection was archived';


--
-- Name: COLUMN exploration.collection_position; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration.collection_position IS 'Ordering of pinned items within a collection; null = not pinned';


--
-- Name: COLUMN exploration.entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration.entity_id IS 'NanoID for serdes';


--
-- Name: COLUMN exploration.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration.created_at IS 'When the exploration was created';


--
-- Name: COLUMN exploration.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration.updated_at IS 'When the exploration was last updated';


--
-- Name: exploration_block; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.exploration_block (
    id integer NOT NULL,
    exploration_thread_id integer NOT NULL,
    metrics text,
    dimensions text,
    "position" integer DEFAULT 0 NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE exploration_block; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.exploration_block IS 'One Research-plan block selected on a thread — a set of metrics crossed with a set of dimensions. Immutable after create.';


--
-- Name: COLUMN exploration_block.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_block.id IS 'Primary key — surfaced to the FE as the block id';


--
-- Name: COLUMN exploration_block.exploration_thread_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_block.exploration_thread_id IS 'The thread this block belongs to';


--
-- Name: COLUMN exploration_block.metrics; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_block.metrics IS 'JSON array of selected metrics ({card_id, dimension_mappings}) for this block';


--
-- Name: COLUMN exploration_block.dimensions; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_block.dimensions IS 'JSON array of selected dimensions ({dimension_id, display_name, effective_type, semantic_type}) for this block';


--
-- Name: COLUMN exploration_block."position"; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_block."position" IS 'Authoring order of the block within a thread';


--
-- Name: COLUMN exploration_block.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_block.created_at IS 'When the block was created';


--
-- Name: COLUMN exploration_block.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_block.updated_at IS 'When the block was last updated';


--
-- Name: exploration_block_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.exploration_block ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.exploration_block_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: exploration_bookmark; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.exploration_bookmark (
    id integer NOT NULL,
    user_id integer NOT NULL,
    exploration_id integer NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE exploration_bookmark; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.exploration_bookmark IS 'Store user bookmarks for explorations';


--
-- Name: COLUMN exploration_bookmark.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_bookmark.id IS 'Unique ID';


--
-- Name: COLUMN exploration_bookmark.user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_bookmark.user_id IS 'User who bookmarked the exploration';


--
-- Name: COLUMN exploration_bookmark.exploration_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_bookmark.exploration_id IS 'The exploration that was bookmarked';


--
-- Name: COLUMN exploration_bookmark.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_bookmark.created_at IS 'The timestamp when the bookmark was created';


--
-- Name: exploration_bookmark_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.exploration_bookmark ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.exploration_bookmark_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: exploration_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.exploration ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.exploration_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: exploration_page; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.exploration_page (
    id integer NOT NULL,
    entity_id character(21) COLLATE pg_catalog."C",
    exploration_block_id integer NOT NULL,
    card_id integer NOT NULL,
    dimension_id text NOT NULL,
    query_type character varying(32) DEFAULT 'default'::character varying NOT NULL,
    "position" integer DEFAULT 0 NOT NULL,
    starred boolean DEFAULT false NOT NULL,
    hidden boolean DEFAULT false NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE exploration_page; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.exploration_page IS 'A page within a block — the queries for one (card, dimension, query_type), bundled under a stable id so comments/stars can anchor to it across reruns.';


--
-- Name: COLUMN exploration_page.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_page.id IS 'Primary key — the page''s stable identity, surfaced to the FE';


--
-- Name: COLUMN exploration_page.entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_page.entity_id IS 'NanoID for serdes';


--
-- Name: COLUMN exploration_page.exploration_block_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_page.exploration_block_id IS 'The block this page belongs to. Mutable parent — a future re-grouping can move a page between blocks without changing its id.';


--
-- Name: COLUMN exploration_page.card_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_page.card_id IS 'Metric Card — part of the page''s grouping/reconciliation key';


--
-- Name: COLUMN exploration_page.dimension_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_page.dimension_id IS 'Virtual dimension ID — part of the page''s grouping/reconciliation key';


--
-- Name: COLUMN exploration_page.query_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_page.query_type IS 'Generator variant — part of the page''s grouping/reconciliation key';


--
-- Name: COLUMN exploration_page."position"; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_page."position" IS 'First-seen authoring order of the page within its block';


--
-- Name: COLUMN exploration_page.starred; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_page.starred IS 'True if the page is starred';


--
-- Name: COLUMN exploration_page.hidden; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_page.hidden IS 'True if the page is hidden from the sidebar';


--
-- Name: COLUMN exploration_page.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_page.created_at IS 'When the page was created';


--
-- Name: COLUMN exploration_page.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_page.updated_at IS 'When the page was last updated';


--
-- Name: exploration_page_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.exploration_page ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.exploration_page_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: exploration_query; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.exploration_query (
    id integer NOT NULL,
    exploration_thread_id integer NOT NULL,
    page_id integer NOT NULL,
    name text,
    card_id integer NOT NULL,
    database_id integer NOT NULL,
    segment_id integer,
    dimension_id text NOT NULL,
    query_type character varying(32) DEFAULT 'default'::character varying NOT NULL,
    display character varying(64),
    visualization_settings text,
    dataset_query text,
    params text,
    "position" integer DEFAULT 0 NOT NULL,
    status character varying(32) DEFAULT 'pending'::character varying NOT NULL,
    error_message text,
    started_at timestamp with time zone,
    finished_at timestamp with time zone,
    entity_id character(21) COLLATE pg_catalog."C",
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    data_access_token text,
    resolved_source_ids text,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE exploration_query; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.exploration_query IS 'A chart definition produced when "Start exploration" is run on a thread.';


--
-- Name: COLUMN exploration_query.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_query.id IS 'Primary key';


--
-- Name: COLUMN exploration_query.exploration_thread_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_query.exploration_thread_id IS 'The thread this query belongs to';


--
-- Name: COLUMN exploration_query.page_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_query.page_id IS 'The exploration_page this query is reconciled under. The reconciler stamps it on every query, so it''s required from the start.';


--
-- Name: COLUMN exploration_query.name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_query.name IS 'Optional display name for the chart';


--
-- Name: COLUMN exploration_query.card_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_query.card_id IS 'The metric Card this chart is for';


--
-- Name: COLUMN exploration_query.database_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_query.database_id IS 'Database the snapshot MBQL runs against, frozen alongside `dataset_query` at plan time. Lets the worker build the metadata provider and the data-permission gate read the database without parsing `dataset_query` or joining to the Card.';


--
-- Name: COLUMN exploration_query.segment_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_query.segment_id IS 'Optional segment applied as a filter on top of (card, dimension); null for the unsegmented base query';


--
-- Name: COLUMN exploration_query.dimension_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_query.dimension_id IS 'Virtual dimension ID used as the breakout for this chart';


--
-- Name: COLUMN exploration_query.query_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_query.query_type IS 'Generator variant — one of default, temporal-pattern-day, temporal-pattern-hour, time-facet, top-n-other, per-value-time-series, filtered-subset';


--
-- Name: COLUMN exploration_query.display; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_query.display IS 'Chart display type (line, bar, etc.)';


--
-- Name: COLUMN exploration_query.visualization_settings; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_query.visualization_settings IS 'JSON visualization settings for this chart';


--
-- Name: COLUMN exploration_query.dataset_query; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_query.dataset_query IS 'Snapshot MBQL produced at "Start" time; null until the runner lazily builds it at execution time';


--
-- Name: COLUMN exploration_query.params; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_query.params IS 'JSON-encoded variant params consumed by the runner when finalizing the chart MBQL just before execution. Shape depends on variant — top-n-other carries a k; filtered-subset carries filter_values; per-value-time-series carries k plus value_index plus optional temporal_dimension_id.';


--
-- Name: COLUMN exploration_query."position"; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_query."position" IS 'Ordering of queries within a thread';


--
-- Name: COLUMN exploration_query.status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_query.status IS 'Worker state machine; one of pending, running, done, error';


--
-- Name: COLUMN exploration_query.error_message; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_query.error_message IS 'Error message captured when the worker fails to execute the query';


--
-- Name: COLUMN exploration_query.started_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_query.started_at IS 'When the worker started executing this query';


--
-- Name: COLUMN exploration_query.finished_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_query.finished_at IS 'When the worker finished executing this query (success or error)';


--
-- Name: COLUMN exploration_query.entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_query.entity_id IS 'NanoID for serdes; nullable so serdes drop-entity-ids! can NULL it';


--
-- Name: COLUMN exploration_query.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_query.created_at IS 'When the query was created';


--
-- Name: COLUMN exploration_query.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_query.updated_at IS 'When the query was last updated';


--
-- Name: COLUMN exploration_query.data_access_token; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_query.data_access_token IS 'EDN sandbox/impersonation/routing fingerprint of the creator''s lens when this row was finalized; null until then';


--
-- Name: COLUMN exploration_query.resolved_source_ids; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_query.resolved_source_ids IS 'JSON-encoded tables and cards the query reads, resolved when its data_access_token was stamped. NULL means resolve it from dataset_query.';


--
-- Name: exploration_query_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.exploration_query ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.exploration_query_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: exploration_query_result; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.exploration_query_result (
    id integer NOT NULL,
    exploration_query_id integer NOT NULL,
    stored_result_id integer NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    interestingness_score double precision,
    contextual_interestingness_score double precision,
    chart_stats text,
    metric_description text,
    chart_description text,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE exploration_query_result; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.exploration_query_result IS 'Per-exploration_query record pointing at the cached snapshot in stored_result plus the exploration-specific scoring metadata. Keyed 1:1 to exploration_query.';


--
-- Name: COLUMN exploration_query_result.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_query_result.id IS 'Primary key';


--
-- Name: COLUMN exploration_query_result.exploration_query_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_query_result.exploration_query_id IS 'The exploration_query this result belongs to';


--
-- Name: COLUMN exploration_query_result.stored_result_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_query_result.stored_result_id IS 'FK to the cached snapshot in stored_result';


--
-- Name: COLUMN exploration_query_result.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_query_result.created_at IS 'When the result was written';


--
-- Name: COLUMN exploration_query_result.interestingness_score; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_query_result.interestingness_score IS 'Chart interestingness score in [0.0, 1.0]; null when the result can''t be meaningfully scored (e.g. empty rows, no numeric measure).';


--
-- Name: COLUMN exploration_query_result.contextual_interestingness_score; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_query_result.contextual_interestingness_score IS 'LLM-backed relevance score in [0.0, 1.0] for the chart vs. the thread prompt; null when the LLM is unconfigured, the prompt is blank, or the call failed.';


--
-- Name: COLUMN exploration_query_result.chart_stats; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_query_result.chart_stats IS 'JSON-encoded raw stats on the chart';


--
-- Name: COLUMN exploration_query_result.metric_description; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_query_result.metric_description IS 'Description of the underlying metric in business terms';


--
-- Name: COLUMN exploration_query_result.chart_description; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_query_result.chart_description IS 'Description of the metric+dimension combination';


--
-- Name: exploration_query_result_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.exploration_query_result ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.exploration_query_result_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: exploration_thread; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.exploration_thread (
    id integer NOT NULL,
    exploration_id integer NOT NULL,
    name text,
    prompt text,
    "position" integer DEFAULT 0 NOT NULL,
    source_page_id integer,
    started_at timestamp with time zone,
    entity_id character(21) COLLATE pg_catalog."C",
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    completed_at timestamp with time zone,
    analysis_started_at timestamp with time zone,
    query_plan_started_at timestamp with time zone,
    query_plan_transcript text,
    canceled_at timestamp with time zone,
    data_access_token text,
    resolved_source_ids text,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE exploration_thread; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.exploration_thread IS 'A hypothesis / iteration within an exploration.';


--
-- Name: COLUMN exploration_thread.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_thread.id IS 'Primary key';


--
-- Name: COLUMN exploration_thread.exploration_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_thread.exploration_id IS 'The exploration this thread belongs to';


--
-- Name: COLUMN exploration_thread.name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_thread.name IS 'Optional name for the thread / hypothesis';


--
-- Name: COLUMN exploration_thread.prompt; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_thread.prompt IS 'Natural-language prompt the user typed for this thread';


--
-- Name: COLUMN exploration_thread."position"; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_thread."position" IS 'Ordering of threads within an exploration';


--
-- Name: COLUMN exploration_thread.source_page_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_thread.source_page_id IS 'Page (chart) this thread was drilled from via explore-further; null for top-level threads';


--
-- Name: COLUMN exploration_thread.started_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_thread.started_at IS 'Set when the user clicks "Start exploration"; null means draft';


--
-- Name: COLUMN exploration_thread.entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_thread.entity_id IS 'NanoID for serdes';


--
-- Name: COLUMN exploration_thread.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_thread.created_at IS 'When the thread was created';


--
-- Name: COLUMN exploration_thread.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_thread.updated_at IS 'When the thread was last updated';


--
-- Name: COLUMN exploration_thread.completed_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_thread.completed_at IS 'Set once when every query in the thread has reached a terminal status (done or error). Used as a CAS gate so completion handlers fire exactly once.';


--
-- Name: COLUMN exploration_thread.analysis_started_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_thread.analysis_started_at IS 'Set once when every query in the thread has reached a terminal status. CAS gate that ensures the auto-insights handler fires exactly once per thread. completed_at is set later, when the handler finishes.';


--
-- Name: COLUMN exploration_thread.query_plan_started_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_thread.query_plan_started_at IS 'CAS-claim marker for the background query-planning step. Set by the planning worker the moment it begins; subsequent workers skip threads whose marker is already set so planning runs exactly once per thread.';


--
-- Name: COLUMN exploration_thread.query_plan_transcript; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_thread.query_plan_transcript IS 'JSON-encoded transcript of the planning run (planner, outcome, validation errors, final plan) used to materialize this thread''s exploration_query rows. Debug-only — not surfaced to the user.';


--
-- Name: COLUMN exploration_thread.canceled_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_thread.canceled_at IS 'Set when the user stops a running thread via the cancel endpoint. Set together with `completed_at` so existing terminal-state predicates keep working; `canceled_at IS NOT NULL` is the cause marker that distinguishes a cancel from a natural completion.';


--
-- Name: COLUMN exploration_thread.data_access_token; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_thread.data_access_token IS 'EDN sandbox/impersonation/routing fingerprint of the lens this thread was derived under.';


--
-- Name: COLUMN exploration_thread.resolved_source_ids; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_thread.resolved_source_ids IS 'JSON-encoded tables and cards the thread''s metric card reads, resolved when its data_access_token was stamped. NULL means resolve it from the card.';


--
-- Name: exploration_thread_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.exploration_thread ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.exploration_thread_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: exploration_thread_timeline; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.exploration_thread_timeline (
    id integer NOT NULL,
    exploration_thread_id integer NOT NULL,
    timeline_id integer NOT NULL,
    "position" integer DEFAULT 0 NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE exploration_thread_timeline; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.exploration_thread_timeline IS 'Timelines associated with a thread.';


--
-- Name: COLUMN exploration_thread_timeline.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_thread_timeline.id IS 'Primary key';


--
-- Name: COLUMN exploration_thread_timeline.exploration_thread_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_thread_timeline.exploration_thread_id IS 'The thread this timeline belongs to';


--
-- Name: COLUMN exploration_thread_timeline.timeline_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_thread_timeline.timeline_id IS 'The associated timeline';


--
-- Name: COLUMN exploration_thread_timeline."position"; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_thread_timeline."position" IS 'Ordering of timelines within a thread';


--
-- Name: COLUMN exploration_thread_timeline.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_thread_timeline.created_at IS 'When the selection was created';


--
-- Name: COLUMN exploration_thread_timeline.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.exploration_thread_timeline.updated_at IS 'When the selection was last updated';


--
-- Name: exploration_thread_timeline_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.exploration_thread_timeline ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.exploration_thread_timeline_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: glossary; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.glossary (
    id integer NOT NULL,
    term character varying(255) NOT NULL,
    definition text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    creator_id integer DEFAULT 13371338 NOT NULL,
    entity_id character(21) NOT NULL COLLATE pg_catalog."C",
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE glossary; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.glossary IS 'Table to store glossary terms and their definitions';


--
-- Name: COLUMN glossary.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.glossary.id IS 'Primary key identifier for glossary entries';


--
-- Name: COLUMN glossary.term; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.glossary.term IS 'The glossary term or phrase being defined';


--
-- Name: COLUMN glossary.definition; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.glossary.definition IS 'The detailed definition or explanation of the term';


--
-- Name: COLUMN glossary.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.glossary.created_at IS 'Timestamp when comment was created';


--
-- Name: COLUMN glossary.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.glossary.updated_at IS 'Timestamp when comment was last updated';


--
-- Name: COLUMN glossary.creator_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.glossary.creator_id IS 'User who created this glossary entry';


--
-- Name: COLUMN glossary.entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.glossary.entity_id IS 'Random NanoID tag for unique identity.';


--
-- Name: glossary_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.glossary ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.glossary_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: sandboxes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sandboxes (
    id integer NOT NULL,
    group_id integer NOT NULL,
    table_id integer NOT NULL,
    card_id integer,
    attribute_remappings text
);


--
-- Name: group_table_access_policy_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.sandboxes ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.group_table_access_policy_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: health_inspector_runs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.health_inspector_runs (
    id integer NOT NULL,
    message text,
    check_name character varying(254) NOT NULL,
    run_at timestamp with time zone DEFAULT now() NOT NULL,
    health integer NOT NULL
);


--
-- Name: TABLE health_inspector_runs; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.health_inspector_runs IS 'Records status of health inspector runs over time';


--
-- Name: COLUMN health_inspector_runs.message; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.health_inspector_runs.message IS 'A message to show to the instance admin.';


--
-- Name: COLUMN health_inspector_runs.check_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.health_inspector_runs.check_name IS 'The name of the check';


--
-- Name: COLUMN health_inspector_runs.run_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.health_inspector_runs.run_at IS 'When it was run';


--
-- Name: COLUMN health_inspector_runs.health; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.health_inspector_runs.health IS 'Health as a percentage out of 100';


--
-- Name: health_inspector_runs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.health_inspector_runs ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.health_inspector_runs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: impersonation_query_cache; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.impersonation_query_cache (
    id integer NOT NULL,
    input_version character varying(255) NOT NULL,
    input_engine character varying(254) NOT NULL,
    input_allow_write boolean NOT NULL,
    input_admin boolean NOT NULL,
    input_query_hash character varying(64) NOT NULL,
    input_query text NOT NULL,
    result character varying(32) NOT NULL,
    result_query text,
    result_reason character varying(64),
    created_at timestamp with time zone NOT NULL
);


--
-- Name: TABLE impersonation_query_cache; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.impersonation_query_cache IS 'Cached validation results of native query stages run on impersonated databases';


--
-- Name: COLUMN impersonation_query_cache.input_version; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.impersonation_query_cache.input_version IS 'Metabase version that validated the query; rows from other versions are never read';


--
-- Name: COLUMN impersonation_query_cache.input_engine; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.impersonation_query_cache.input_engine IS 'Driver that validated the query';


--
-- Name: COLUMN impersonation_query_cache.input_allow_write; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.impersonation_query_cache.input_allow_write IS 'Whether the query was validated as a write statement rather than a select';


--
-- Name: COLUMN impersonation_query_cache.input_admin; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.impersonation_query_cache.input_admin IS 'Whether the query was validated for an admin, who is allowed more than other users';


--
-- Name: COLUMN impersonation_query_cache.input_query_hash; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.impersonation_query_cache.input_query_hash IS 'SHA-256 hex of input_query, used to look the row up';


--
-- Name: COLUMN impersonation_query_cache.input_query; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.impersonation_query_cache.input_query IS 'Native SQL of the stage after parameter substitution';


--
-- Name: COLUMN impersonation_query_cache.result; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.impersonation_query_cache.result IS 'Validation outcome: valid, unparseable, unvalidatable or invalid';


--
-- Name: COLUMN impersonation_query_cache.result_query; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.impersonation_query_cache.result_query IS 'Validated SQL to run in place of input_query, set only when result is valid';


--
-- Name: COLUMN impersonation_query_cache.result_reason; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.impersonation_query_cache.result_reason IS 'Why the validator could not check the query, when it says';


--
-- Name: COLUMN impersonation_query_cache.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.impersonation_query_cache.created_at IS 'Timestamp when the result was cached';


--
-- Name: impersonation_query_cache_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.impersonation_query_cache ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.impersonation_query_cache_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: implicit_action; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.implicit_action (
    action_id integer NOT NULL,
    kind text NOT NULL,
    table_id integer,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE implicit_action; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.implicit_action IS 'An action with dynamic parameters based on the underlying model';


--
-- Name: COLUMN implicit_action.action_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.implicit_action.action_id IS 'The associated action';


--
-- Name: COLUMN implicit_action.kind; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.implicit_action.kind IS 'The kind of implicit action create/update/delete';


--
-- Name: COLUMN implicit_action.table_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.implicit_action.table_id IS 'The table the implicit action writes to';


--
-- Name: label; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.label (
    id integer NOT NULL,
    name character varying(254) NOT NULL,
    slug character varying(254) NOT NULL,
    icon character varying(128)
);


--
-- Name: label_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.label ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.label_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: login_history; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.login_history (
    id integer NOT NULL,
    "timestamp" timestamp with time zone DEFAULT now() NOT NULL,
    user_id integer NOT NULL,
    session_id character varying(254),
    device_id character(36) NOT NULL,
    device_description text NOT NULL,
    ip_address text NOT NULL
);


--
-- Name: login_history_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.login_history ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.login_history_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: mcp_feedback; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.mcp_feedback (
    id integer NOT NULL,
    user_id integer NOT NULL,
    positive boolean NOT NULL,
    issue_type character varying(64),
    freeform_feedback text,
    prompt text,
    query text,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: TABLE mcp_feedback; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.mcp_feedback IS 'User feedback on MCP Apps visualizations - positive/negative w/ optional reason + comment';


--
-- Name: COLUMN mcp_feedback.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_feedback.id IS 'Surrogate PK';


--
-- Name: COLUMN mcp_feedback.user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_feedback.user_id IS 'The Metabase user who submitted the feedback. Unconstrained int (matches metabot_feedback precedent) so rows survive user deletion.';


--
-- Name: COLUMN mcp_feedback.positive; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_feedback.positive IS 'true = thumbs up, false = thumbs down';


--
-- Name: COLUMN mcp_feedback.issue_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_feedback.issue_type IS 'Optional structured issue category (e.g. "wrong-visualization")';


--
-- Name: COLUMN mcp_feedback.freeform_feedback; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_feedback.freeform_feedback IS 'Optional freeform comment';


--
-- Name: COLUMN mcp_feedback.prompt; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_feedback.prompt IS 'User prompt that produced the visualization, when available';


--
-- Name: COLUMN mcp_feedback.query; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_feedback.query IS 'Encoded ad-hoc query that was being shown, when available';


--
-- Name: COLUMN mcp_feedback.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_feedback.created_at IS 'When the feedback was submitted';


--
-- Name: mcp_feedback_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.mcp_feedback ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.mcp_feedback_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: mcp_group_permission; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.mcp_group_permission (
    id integer NOT NULL,
    group_id integer NOT NULL,
    mcp_enabled boolean NOT NULL,
    tool_access text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: TABLE mcp_group_permission; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.mcp_group_permission IS 'MCP access and per-tool overrides per permissions group';


--
-- Name: COLUMN mcp_group_permission.group_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_group_permission.group_id IS 'The ID of the associated permissions group';


--
-- Name: COLUMN mcp_group_permission.mcp_enabled; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_group_permission.mcp_enabled IS 'Whether members of the group may connect to the MCP server';


--
-- Name: COLUMN mcp_group_permission.tool_access; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_group_permission.tool_access IS 'JSON object from MCP tool name to yes or no; an absent tool takes the author''s default';


--
-- Name: COLUMN mcp_group_permission.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_group_permission.created_at IS 'The timestamp this row was created';


--
-- Name: COLUMN mcp_group_permission.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_group_permission.updated_at IS 'The timestamp this row was last updated';


--
-- Name: mcp_group_permission_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.mcp_group_permission ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.mcp_group_permission_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: mcp_query_handle; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.mcp_query_handle (
    id character varying(36) NOT NULL,
    mcp_session_id character varying(254) NOT NULL,
    core_session_id character varying(254),
    encoded_query text NOT NULL,
    created_at timestamp with time zone NOT NULL,
    prompt text
);


--
-- Name: TABLE mcp_query_handle; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.mcp_query_handle IS 'Server-side store for encoded MBQL query payloads referenced by MCP tool calls';


--
-- Name: COLUMN mcp_query_handle.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_query_handle.id IS 'Handle UUID; returned to the iframe and threaded through to the MCP tool call';


--
-- Name: COLUMN mcp_query_handle.mcp_session_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_query_handle.mcp_session_id IS 'MCP session that owns this handle; used for explicit DELETE /api/mcp cleanup';


--
-- Name: COLUMN mcp_query_handle.core_session_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_query_handle.core_session_id IS 'core_session.id when one has been materialized; cascade-deletes with the session';


--
-- Name: COLUMN mcp_query_handle.encoded_query; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_query_handle.encoded_query IS 'Base64-encoded MBQL query payload';


--
-- Name: COLUMN mcp_query_handle.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_query_handle.created_at IS 'When this handle was stored; useful for debugging and future TTL cleanup';


--
-- Name: COLUMN mcp_query_handle.prompt; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_query_handle.prompt IS 'The user''s original prompt used to construct the query; nullable for drill-through handles';


--
-- Name: mcp_session_log; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.mcp_session_log (
    id character varying(254) NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    ended_at timestamp with time zone,
    user_id integer,
    tenant_id integer,
    client_name character varying(255),
    client_version character varying(255),
    ip_address character varying(45),
    user_agent character varying(512)
);


--
-- Name: TABLE mcp_session_log; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.mcp_session_log IS 'One row per MCP session; client identity + PII captured once at the initialize handshake (modeled on metabot_conversation)';


--
-- Name: COLUMN mcp_session_log.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_session_log.id IS 'MCP session id (primary key)';


--
-- Name: COLUMN mcp_session_log.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_session_log.created_at IS 'When the session was opened (initialize handshake)';


--
-- Name: COLUMN mcp_session_log.ended_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_session_log.ended_at IS 'When the session was torn down (DELETE); NULL when the client never sent a clean teardown';


--
-- Name: COLUMN mcp_session_log.user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_session_log.user_id IS 'Metabase user behind the session; NULL for system/unauthenticated. Non-PII, always recorded.';


--
-- Name: COLUMN mcp_session_log.tenant_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_session_log.tenant_id IS 'Snapshot of the user''s tenant at session time; NULL for non-tenant users. Non-PII, always recorded.';


--
-- Name: COLUMN mcp_session_log.client_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_session_log.client_name IS 'Client name from the initialize handshake clientInfo (e.g. claude, chatgpt, cursor-vscode). Non-PII.';


--
-- Name: COLUMN mcp_session_log.client_version; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_session_log.client_version IS 'Client version from the initialize handshake clientInfo. Non-PII.';


--
-- Name: COLUMN mcp_session_log.ip_address; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_session_log.ip_address IS 'Client IP captured at initialize, PII (gated by analytics-pii-retention-enabled).';


--
-- Name: COLUMN mcp_session_log.user_agent; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_session_log.user_agent IS 'Raw User-Agent header captured at initialize, PII (gated).';


--
-- Name: mcp_tool_call_log; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.mcp_tool_call_log (
    id bigint NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    user_id integer,
    tool_name character varying(255) NOT NULL,
    status character varying(20),
    duration_ms integer,
    error_code integer,
    error_message text,
    client_name character varying(255),
    client_version character varying(255),
    tenant_id integer,
    ip_address character varying(45),
    user_agent character varying(512),
    sanitized_user_agent character varying(512)
);


--
-- Name: TABLE mcp_tool_call_log; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.mcp_tool_call_log IS 'One row per MCP tools/call; client identity + PII denormalized on so the view needs no session join (modeled on ai_usage_log)';


--
-- Name: COLUMN mcp_tool_call_log.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_tool_call_log.id IS 'Autoincrement primary key';


--
-- Name: COLUMN mcp_tool_call_log.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_tool_call_log.created_at IS 'When the tool call was made';


--
-- Name: COLUMN mcp_tool_call_log.user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_tool_call_log.user_id IS 'Metabase user who triggered the call; duplicated here for group-by convenience (mirrors ai_usage_log.user_id). Non-PII.';


--
-- Name: COLUMN mcp_tool_call_log.tool_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_tool_call_log.tool_name IS 'Name of the MCP tool that was invoked';


--
-- Name: COLUMN mcp_tool_call_log.status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_tool_call_log.status IS 'Outcome of the call, e.g. success or error';


--
-- Name: COLUMN mcp_tool_call_log.duration_ms; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_tool_call_log.duration_ms IS 'Wall-clock duration of the tool call in milliseconds';


--
-- Name: COLUMN mcp_tool_call_log.error_code; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_tool_call_log.error_code IS 'JSON-RPC error code for a failed tool call (e.g. -32602, -32603); NULL on success. Non-PII, always recorded.';


--
-- Name: COLUMN mcp_tool_call_log.error_message; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_tool_call_log.error_message IS 'JSON-RPC error message for a failed tool call, PII (gated by analytics-pii-retention-enabled, truncated); NULL on success or when gating is off.';


--
-- Name: COLUMN mcp_tool_call_log.client_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_tool_call_log.client_name IS 'Canonical MCP client key (claude/chatgpt/cursor-vscode/vscode/zed/other), resolved at call time from _meta clientInfo or the session''s stored identity. Non-PII.';


--
-- Name: COLUMN mcp_tool_call_log.client_version; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_tool_call_log.client_version IS 'MCP client version, resolved at call time. Non-PII.';


--
-- Name: COLUMN mcp_tool_call_log.tenant_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_tool_call_log.tenant_id IS 'Snapshot of the calling user''s tenant at call time; NULL for non-tenant users. Non-PII.';


--
-- Name: COLUMN mcp_tool_call_log.ip_address; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_tool_call_log.ip_address IS 'Client IP captured at call time, PII (gated by analytics-pii-retention-enabled).';


--
-- Name: COLUMN mcp_tool_call_log.user_agent; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_tool_call_log.user_agent IS 'Raw User-Agent captured at call time, PII (gated).';


--
-- Name: COLUMN mcp_tool_call_log.sanitized_user_agent; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.mcp_tool_call_log.sanitized_user_agent IS 'Sanitized (browser/OS) User-Agent descriptor, PII (gated).';


--
-- Name: mcp_tool_call_log_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.mcp_tool_call_log ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.mcp_tool_call_log_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: measure; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.measure (
    id integer NOT NULL,
    table_id integer NOT NULL,
    creator_id integer NOT NULL,
    name character varying(254) NOT NULL,
    description text,
    archived boolean DEFAULT false NOT NULL,
    definition text NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    entity_id character(21) NOT NULL COLLATE pg_catalog."C",
    dimensions text,
    dimension_mappings text,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE measure; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.measure IS 'Stores saved aggregation expressions tied to tables';


--
-- Name: COLUMN measure.table_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.measure.table_id IS 'Foreign key to metabase_table';


--
-- Name: COLUMN measure.creator_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.measure.creator_id IS 'Foreign key to core_user who created this measure';


--
-- Name: COLUMN measure.name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.measure.name IS 'Name of the measure';


--
-- Name: COLUMN measure.description; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.measure.description IS 'Optional description of the measure';


--
-- Name: COLUMN measure.archived; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.measure.archived IS 'Whether the measure has been archived';


--
-- Name: COLUMN measure.definition; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.measure.definition IS 'JSON MBQL query containing the aggregation definition';


--
-- Name: COLUMN measure.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.measure.created_at IS 'Timestamp when this measure was created';


--
-- Name: COLUMN measure.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.measure.updated_at IS 'Timestamp when this measure was last updated';


--
-- Name: COLUMN measure.entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.measure.entity_id IS 'Random NanoID tag for unique identity';


--
-- Name: COLUMN measure.dimensions; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.measure.dimensions IS 'JSON array of persisted dimension definitions (id, display-name, types)';


--
-- Name: COLUMN measure.dimension_mappings; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.measure.dimension_mappings IS 'JSON array of dimension-to-field mappings (dimension-id, target, table-id)';


--
-- Name: measure_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.measure ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.measure_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: measure_test; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.measure_test (
    id integer NOT NULL,
    entity_id character(21) NOT NULL COLLATE pg_catalog."C",
    measure_id integer NOT NULL,
    creator_id integer NOT NULL,
    name text NOT NULL,
    description text,
    now timestamp with time zone,
    inputs text NOT NULL,
    expectations text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE measure_test; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.measure_test IS 'A test of a measure, with fixture inputs and expectations on the value it aggregates';


--
-- Name: COLUMN measure_test.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.measure_test.id IS 'Unique ID';


--
-- Name: COLUMN measure_test.entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.measure_test.entity_id IS 'NanoID for serdes';


--
-- Name: COLUMN measure_test.measure_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.measure_test.measure_id IS 'The measure under test';


--
-- Name: COLUMN measure_test.creator_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.measure_test.creator_id IS 'The user who created the test';


--
-- Name: COLUMN measure_test.name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.measure_test.name IS 'The name of the test';


--
-- Name: COLUMN measure_test.description; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.measure_test.description IS 'A description of the test';


--
-- Name: COLUMN measure_test.now; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.measure_test.now IS 'The moment the measure reads as the current time when the test compiles it, or null for the real clock';


--
-- Name: COLUMN measure_test.inputs; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.measure_test.inputs IS 'JSON array of the input tables replaced with fixture data';


--
-- Name: COLUMN measure_test.expectations; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.measure_test.expectations IS 'JSON array of the expectations checked against the value the measure aggregates';


--
-- Name: COLUMN measure_test.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.measure_test.created_at IS 'The timestamp this test was created';


--
-- Name: COLUMN measure_test.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.measure_test.updated_at IS 'The timestamp this test was last updated';


--
-- Name: COLUMN measure_test.worktree_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.measure_test.worktree_id IS 'The remote sync worktree of the row, the default one (1) for the main app';


--
-- Name: measure_test_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.measure_test ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.measure_test_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: metabase_cluster_lock; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.metabase_cluster_lock (
    lock_name character varying(254) NOT NULL
);


--
-- Name: TABLE metabase_cluster_lock; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.metabase_cluster_lock IS 'A table to allow metabase instances to take locks across a cluster';


--
-- Name: COLUMN metabase_cluster_lock.lock_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_cluster_lock.lock_name IS 'a single column that can be used to a lock across a cluster';


--
-- Name: metabase_database; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.metabase_database (
    id integer NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    name character varying(254) NOT NULL,
    description text,
    details text NOT NULL,
    engine character varying(254) NOT NULL,
    is_sample boolean DEFAULT false NOT NULL,
    is_full_sync boolean DEFAULT true NOT NULL,
    points_of_interest text,
    caveats text,
    metadata_sync_schedule character varying(254) DEFAULT '0 50 * * * ? *'::character varying NOT NULL,
    cache_field_values_schedule character varying(254) DEFAULT NULL::character varying,
    timezone character varying(254),
    is_on_demand boolean DEFAULT false NOT NULL,
    auto_run_queries boolean DEFAULT true NOT NULL,
    refingerprint boolean,
    cache_ttl integer,
    initial_sync_status character varying(32) DEFAULT 'complete'::character varying NOT NULL,
    creator_id integer,
    settings text,
    dbms_version text,
    is_audit boolean DEFAULT false NOT NULL,
    uploads_enabled boolean DEFAULT false NOT NULL,
    uploads_schema_name text,
    uploads_table_prefix text,
    is_attached_dwh boolean DEFAULT false NOT NULL,
    router_database_id integer,
    provider_name character varying(100),
    write_data_details text,
    is_stub boolean DEFAULT false NOT NULL,
    default_schema character varying(254),
    initial_sync_error text,
    admin_details text
);


--
-- Name: COLUMN metabase_database.dbms_version; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_database.dbms_version IS 'A JSON object describing the flavor and version of the DBMS.';


--
-- Name: COLUMN metabase_database.is_audit; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_database.is_audit IS 'Only the app db, visible to admins via auditing should have this set true.';


--
-- Name: COLUMN metabase_database.uploads_enabled; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_database.uploads_enabled IS 'Whether uploads are enabled for this database';


--
-- Name: COLUMN metabase_database.uploads_schema_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_database.uploads_schema_name IS 'The schema name for uploads';


--
-- Name: COLUMN metabase_database.uploads_table_prefix; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_database.uploads_table_prefix IS 'The prefix for upload table names';


--
-- Name: COLUMN metabase_database.is_attached_dwh; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_database.is_attached_dwh IS 'This is an attached data warehouse, do not serialize it and hide its details from the UI';


--
-- Name: COLUMN metabase_database.router_database_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_database.router_database_id IS 'The ID of the primary database for this mirror database.';


--
-- Name: COLUMN metabase_database.provider_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_database.provider_name IS 'The name of the hosting provider for the database (e.g., AWS RDS, Azure).';


--
-- Name: COLUMN metabase_database.write_data_details; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_database.write_data_details IS 'Encrypted JSON containing connection details for write operations (transforms, etc.)';


--
-- Name: COLUMN metabase_database.is_stub; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_database.is_stub IS 'Placeholder database created during deserialization; cleared when real details are supplied and the connection test passes';


--
-- Name: COLUMN metabase_database.default_schema; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_database.default_schema IS 'Schema used to resolve unqualified table references; null for databases without schemas';


--
-- Name: COLUMN metabase_database.initial_sync_error; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_database.initial_sync_error IS 'Message of the error that aborted the initial sync; null unless initial_sync_status is aborted';


--
-- Name: COLUMN metabase_database.admin_details; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_database.admin_details IS 'Encrypted JSON containing connection details for admin (highest-privilege) operations such as DDL and ownership changes';


--
-- Name: metabase_database_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.metabase_database ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.metabase_database_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: metabase_field; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.metabase_field (
    id integer NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    name character varying(254) NOT NULL,
    base_type character varying(255) NOT NULL,
    semantic_type character varying(255),
    active boolean DEFAULT true NOT NULL,
    description text,
    preview_display boolean DEFAULT true NOT NULL,
    "position" integer DEFAULT 0 NOT NULL,
    table_id integer NOT NULL,
    parent_id integer,
    display_name character varying(254),
    visibility_type character varying(32) DEFAULT 'normal'::character varying NOT NULL,
    fk_target_field_id integer,
    last_analyzed timestamp with time zone,
    points_of_interest text,
    caveats text,
    fingerprint text,
    fingerprint_version integer DEFAULT 0 NOT NULL,
    database_type text NOT NULL,
    has_field_values text,
    settings text,
    database_position integer DEFAULT 0 NOT NULL,
    custom_position integer DEFAULT 0 NOT NULL,
    effective_type character varying(255),
    coercion_strategy character varying(255),
    nfc_path character varying(254),
    database_required boolean DEFAULT false NOT NULL,
    json_unfolding boolean DEFAULT false NOT NULL,
    database_is_auto_increment boolean DEFAULT false NOT NULL,
    database_indexed boolean,
    database_partitioned boolean,
    is_defective_duplicate boolean DEFAULT false NOT NULL,
    unique_field_helper integer GENERATED ALWAYS AS (
CASE
    WHEN (is_defective_duplicate = true) THEN NULL::integer
    ELSE
    CASE
        WHEN (parent_id IS NULL) THEN 0
        ELSE parent_id
    END
END) STORED,
    database_is_pk boolean,
    database_is_nullable boolean,
    database_is_generated boolean,
    database_default text,
    dimension_interestingness double precision,
    data_sensitivity character varying(32)
);


--
-- Name: COLUMN metabase_field.json_unfolding; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_field.json_unfolding IS 'Enable/disable JSON unfolding for a field';


--
-- Name: COLUMN metabase_field.database_is_auto_increment; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_field.database_is_auto_increment IS 'Indicates this field is auto incremented';


--
-- Name: COLUMN metabase_field.database_indexed; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_field.database_indexed IS 'If the database supports indexing, this column indicate whether or not a field is indexed, or is the 1st column in a composite index';


--
-- Name: COLUMN metabase_field.database_partitioned; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_field.database_partitioned IS 'Whether the table is partitioned by this field';


--
-- Name: COLUMN metabase_field.is_defective_duplicate; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_field.is_defective_duplicate IS 'Indicates whether column is a defective duplicate field that should never have been created.';


--
-- Name: COLUMN metabase_field.database_is_pk; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_field.database_is_pk IS 'Whether or not the field is part of the primary key (not user editable like semantic_type)';


--
-- Name: COLUMN metabase_field.database_is_nullable; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_field.database_is_nullable IS 'Whether or not the field will accept nulls';


--
-- Name: COLUMN metabase_field.database_is_generated; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_field.database_is_generated IS 'Whether or not the column is computed and will not accept writes';


--
-- Name: COLUMN metabase_field.database_default; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_field.database_default IS 'The dialect specific column default expression';


--
-- Name: COLUMN metabase_field.dimension_interestingness; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_field.dimension_interestingness IS 'Interestingness score (0.0-1.0) for this field when treated as a dimension in a metric.';


--
-- Name: COLUMN metabase_field.data_sensitivity; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_field.data_sensitivity IS 'Data sensitivity classification of the field. One of PII, SEC_KEY, PHI, PCI_FIN, BIO_GEN, SENS_PERS, CORP_IP, SYS_TELEMETRY, BIZ_CONF, PUBLIC.';


--
-- Name: metabase_field_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.metabase_field ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.metabase_field_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: metabase_field_user_settings; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.metabase_field_user_settings (
    field_id integer NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    semantic_type character varying(254),
    description text,
    display_name character varying(254),
    visibility_type character varying(32),
    fk_target_field_id integer,
    has_field_values text,
    effective_type character varying(255),
    coercion_strategy character varying(255),
    caveats text,
    points_of_interest text,
    nfc_path character varying(254),
    json_unfolding boolean,
    settings text,
    data_sensitivity character varying(32),
    description_set boolean DEFAULT false NOT NULL,
    semantic_type_set boolean DEFAULT false NOT NULL,
    fk_target_field_id_set boolean DEFAULT false NOT NULL,
    custom_position integer,
    id integer NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE metabase_field_user_settings; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.metabase_field_user_settings IS 'Mirror table of metabase_field to keep track of user-set values (only settable fields are mirrored)';


--
-- Name: COLUMN metabase_field_user_settings.field_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_field_user_settings.field_id IS 'The related Field';


--
-- Name: COLUMN metabase_field_user_settings.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_field_user_settings.created_at IS 'The timestamp of when the user setting was created';


--
-- Name: COLUMN metabase_field_user_settings.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_field_user_settings.updated_at IS 'The timestamp of when the user setting was updated';


--
-- Name: COLUMN metabase_field_user_settings.semantic_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_field_user_settings.semantic_type IS 'User-set semantic_type for the Field';


--
-- Name: COLUMN metabase_field_user_settings.description; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_field_user_settings.description IS 'User-set description for the Field';


--
-- Name: COLUMN metabase_field_user_settings.display_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_field_user_settings.display_name IS 'User-set display_name for the Field';


--
-- Name: COLUMN metabase_field_user_settings.visibility_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_field_user_settings.visibility_type IS 'User-set visibility_type for the Field';


--
-- Name: COLUMN metabase_field_user_settings.fk_target_field_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_field_user_settings.fk_target_field_id IS 'User-set fk_target_field_id for the Field';


--
-- Name: COLUMN metabase_field_user_settings.has_field_values; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_field_user_settings.has_field_values IS 'User-set has_field_values for the Field';


--
-- Name: COLUMN metabase_field_user_settings.effective_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_field_user_settings.effective_type IS 'User-set effective_type for the Field';


--
-- Name: COLUMN metabase_field_user_settings.coercion_strategy; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_field_user_settings.coercion_strategy IS 'User-set coercion_strategy for the Field';


--
-- Name: COLUMN metabase_field_user_settings.caveats; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_field_user_settings.caveats IS 'User-set caveats for the Field';


--
-- Name: COLUMN metabase_field_user_settings.points_of_interest; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_field_user_settings.points_of_interest IS 'User-set points_of_interest for the Field';


--
-- Name: COLUMN metabase_field_user_settings.nfc_path; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_field_user_settings.nfc_path IS 'User-set nfc_path for the Field';


--
-- Name: COLUMN metabase_field_user_settings.json_unfolding; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_field_user_settings.json_unfolding IS 'User-set json_unfolding for the Field';


--
-- Name: COLUMN metabase_field_user_settings.settings; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_field_user_settings.settings IS 'User-set settings for the Field';


--
-- Name: COLUMN metabase_field_user_settings.data_sensitivity; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_field_user_settings.data_sensitivity IS 'User-set data_sensitivity for the Field. A non-NULL value here overrides any value an automated writer puts in metabase_field.data_sensitivity.';


--
-- Name: COLUMN metabase_field_user_settings.description_set; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_field_user_settings.description_set IS 'Whether the user set description, so a NULL description overrides the sync value.';


--
-- Name: COLUMN metabase_field_user_settings.semantic_type_set; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_field_user_settings.semantic_type_set IS 'Whether the user set semantic_type, so a NULL semantic_type overrides the sync value.';


--
-- Name: COLUMN metabase_field_user_settings.fk_target_field_id_set; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_field_user_settings.fk_target_field_id_set IS 'Whether the user set fk_target_field_id, so a NULL fk_target_field_id overrides the sync value.';


--
-- Name: COLUMN metabase_field_user_settings.custom_position; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_field_user_settings.custom_position IS 'User-set custom_position for the Field';


--
-- Name: COLUMN metabase_field_user_settings.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_field_user_settings.id IS 'The primary key of the settings';


--
-- Name: metabase_field_user_settings_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.metabase_field_user_settings ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.metabase_field_user_settings_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: metabase_fieldvalues; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.metabase_fieldvalues (
    id integer NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    "values" text,
    human_readable_values text,
    field_id integer NOT NULL,
    has_more_values boolean DEFAULT false,
    type character varying(32) DEFAULT 'full'::character varying NOT NULL,
    hash_key text,
    last_used_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: COLUMN metabase_fieldvalues.last_used_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_fieldvalues.last_used_at IS 'Timestamp of when these FieldValues were last used.';


--
-- Name: metabase_fieldvalues_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.metabase_fieldvalues ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.metabase_fieldvalues_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: metabase_table; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.metabase_table (
    id integer NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    name character varying(256) NOT NULL,
    description text,
    entity_type character varying(254),
    active boolean NOT NULL,
    db_id integer NOT NULL,
    display_name character varying(256),
    schema character varying(254),
    points_of_interest text,
    caveats text,
    show_in_getting_started boolean DEFAULT false NOT NULL,
    field_order character varying(254) DEFAULT 'database'::character varying NOT NULL,
    initial_sync_status character varying(32) DEFAULT 'complete'::character varying NOT NULL,
    is_upload boolean DEFAULT false NOT NULL,
    database_require_filter boolean,
    estimated_row_count bigint,
    view_count integer DEFAULT 0 NOT NULL,
    is_defective_duplicate boolean DEFAULT false NOT NULL,
    unique_table_helper character varying(254) GENERATED ALWAYS AS (
CASE
    WHEN (is_defective_duplicate = true) THEN NULL::character varying
    ELSE COALESCE(schema, ''::character varying)
END) STORED,
    deactivated_at timestamp with time zone,
    archived_at timestamp with time zone,
    is_writable boolean,
    data_authority character varying(20) DEFAULT 'unconfigured'::character varying NOT NULL,
    data_source character varying(254),
    data_layer character varying(254) DEFAULT 'internal'::character varying NOT NULL,
    owner_email text,
    owner_user_id integer,
    transform_target boolean DEFAULT false NOT NULL
);


--
-- Name: COLUMN metabase_table.is_upload; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table.is_upload IS 'Was the table created from user-uploaded (i.e., from a CSV) data?';


--
-- Name: COLUMN metabase_table.database_require_filter; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table.database_require_filter IS 'If true, the table requires a filter to be able to query it';


--
-- Name: COLUMN metabase_table.estimated_row_count; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table.estimated_row_count IS 'The estimated row count';


--
-- Name: COLUMN metabase_table.view_count; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table.view_count IS 'Keeps a running count of card views';


--
-- Name: COLUMN metabase_table.is_defective_duplicate; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table.is_defective_duplicate IS 'Indicates whether the table is a defective duplicate that should never have been created.';


--
-- Name: COLUMN metabase_table.deactivated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table.deactivated_at IS 'The timestamp when the table was deactivated (active changed from true to false)';


--
-- Name: COLUMN metabase_table.archived_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table.archived_at IS 'The timestamp when the table was marked for archiving';


--
-- Name: COLUMN metabase_table.is_writable; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table.is_writable IS 'true if current connection can insert, update and delete rows from this table';


--
-- Name: COLUMN metabase_table.data_authority; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table.data_authority IS 'Indicates the data authority status - unconfigured, authoritative, computed, or ingested';


--
-- Name: COLUMN metabase_table.data_source; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table.data_source IS 'The origin type of the data (e.g. metabase-transform)';


--
-- Name: COLUMN metabase_table.data_layer; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table.data_layer IS 'The (new) enum for visibility class';


--
-- Name: COLUMN metabase_table.owner_email; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table.owner_email IS 'An optional email address of the ''owner'' of this table, exclusive with owner_user_id.';


--
-- Name: COLUMN metabase_table.owner_user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table.owner_user_id IS 'An (metabase) user id of the ''owner'' of this table, exclusive with owner_email.';


--
-- Name: COLUMN metabase_table.transform_target; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table.transform_target IS 'Whether any transform is configured to target this table. Conservative: eagerly set to true when a transform targets this table (never stale in this direction), cleared asynchronously when no transforms reference it anymore (may have false positives, never false negatives).';


--
-- Name: metabase_table_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.metabase_table ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.metabase_table_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: metabase_table_indexes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.metabase_table_indexes (
    id integer NOT NULL,
    transform_id integer NOT NULL,
    index_name character varying(255) NOT NULL,
    structured text NOT NULL,
    status character varying(20) DEFAULT 'create-pending'::character varying NOT NULL,
    error_message text,
    created_by integer,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    last_executed_at timestamp with time zone,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE metabase_table_indexes; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.metabase_table_indexes IS 'Index/clustering hints declared on a transform target, reapplied on each full transform run';


--
-- Name: COLUMN metabase_table_indexes.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table_indexes.id IS 'Auto-incrementing primary key';


--
-- Name: COLUMN metabase_table_indexes.transform_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table_indexes.transform_id IS 'FK to the transform that owns this index request';


--
-- Name: COLUMN metabase_table_indexes.index_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table_indexes.index_name IS 'Physical index name, rendered verbatim into DDL';


--
-- Name: COLUMN metabase_table_indexes.structured; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table_indexes.structured IS 'JSON structured index definition (kind, columns, ...)';


--
-- Name: COLUMN metabase_table_indexes.status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table_indexes.status IS 'Lifecycle status: create-pending, update-pending, delete-pending, running, succeeded, or failed';


--
-- Name: COLUMN metabase_table_indexes.error_message; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table_indexes.error_message IS 'Error from the last failed apply, if any';


--
-- Name: COLUMN metabase_table_indexes.created_by; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table_indexes.created_by IS 'FK to core_user.id who created this request';


--
-- Name: COLUMN metabase_table_indexes.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table_indexes.created_at IS 'Timestamp when this request was created';


--
-- Name: COLUMN metabase_table_indexes.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table_indexes.updated_at IS 'Timestamp when this request was last updated';


--
-- Name: COLUMN metabase_table_indexes.last_executed_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table_indexes.last_executed_at IS 'Timestamp of the last apply attempt';


--
-- Name: metabase_table_indexes_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.metabase_table_indexes ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.metabase_table_indexes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: metabase_table_user_settings; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.metabase_table_user_settings (
    table_id integer NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    display_name character varying(256),
    description text,
    entity_type character varying(254),
    caveats text,
    points_of_interest text,
    data_layer character varying(254),
    data_source character varying(254),
    owner_email text,
    owner_user_id integer,
    field_order character varying(254),
    show_in_getting_started boolean,
    data_authority character varying(20),
    is_published boolean,
    collection_id integer,
    description_set boolean DEFAULT false NOT NULL,
    caveats_set boolean DEFAULT false NOT NULL,
    points_of_interest_set boolean DEFAULT false NOT NULL,
    data_layer_set boolean DEFAULT false NOT NULL,
    data_source_set boolean DEFAULT false NOT NULL,
    id integer NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE metabase_table_user_settings; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.metabase_table_user_settings IS 'The values a user set on a Table; metabase_table keeps the ones sync wrote';


--
-- Name: COLUMN metabase_table_user_settings.table_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table_user_settings.table_id IS 'The related Table';


--
-- Name: COLUMN metabase_table_user_settings.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table_user_settings.created_at IS 'The timestamp of when the user setting was created';


--
-- Name: COLUMN metabase_table_user_settings.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table_user_settings.updated_at IS 'The timestamp of when the user setting was updated';


--
-- Name: COLUMN metabase_table_user_settings.display_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table_user_settings.display_name IS 'User-set display_name for the Table';


--
-- Name: COLUMN metabase_table_user_settings.description; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table_user_settings.description IS 'User-set description for the Table';


--
-- Name: COLUMN metabase_table_user_settings.entity_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table_user_settings.entity_type IS 'User-set entity_type for the Table';


--
-- Name: COLUMN metabase_table_user_settings.caveats; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table_user_settings.caveats IS 'User-set caveats for the Table';


--
-- Name: COLUMN metabase_table_user_settings.points_of_interest; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table_user_settings.points_of_interest IS 'User-set points_of_interest for the Table';


--
-- Name: COLUMN metabase_table_user_settings.data_layer; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table_user_settings.data_layer IS 'User-set data_layer for the Table';


--
-- Name: COLUMN metabase_table_user_settings.data_source; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table_user_settings.data_source IS 'User-set data_source for the Table';


--
-- Name: COLUMN metabase_table_user_settings.owner_email; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table_user_settings.owner_email IS 'User-set owner_email for the Table';


--
-- Name: COLUMN metabase_table_user_settings.owner_user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table_user_settings.owner_user_id IS 'User-set owner_user_id for the Table';


--
-- Name: COLUMN metabase_table_user_settings.field_order; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table_user_settings.field_order IS 'User-set field_order for the Table; NOT NULL on metabase_table, so a NULL here means unset';


--
-- Name: COLUMN metabase_table_user_settings.show_in_getting_started; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table_user_settings.show_in_getting_started IS 'User-set show_in_getting_started for the Table; NOT NULL on metabase_table, so a NULL here means unset';


--
-- Name: COLUMN metabase_table_user_settings.data_authority; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table_user_settings.data_authority IS 'User-set data_authority for the Table; NOT NULL on metabase_table, so a NULL here means unset';


--
-- Name: COLUMN metabase_table_user_settings.is_published; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table_user_settings.is_published IS 'User-set is_published for the Table; NOT NULL on metabase_table, so a NULL here means unset';


--
-- Name: COLUMN metabase_table_user_settings.collection_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table_user_settings.collection_id IS 'User-set collection_id for the Table; set when is_published is, which answers for the pair';


--
-- Name: COLUMN metabase_table_user_settings.description_set; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table_user_settings.description_set IS 'Whether the user set description, so a NULL description overrides the sync value';


--
-- Name: COLUMN metabase_table_user_settings.caveats_set; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table_user_settings.caveats_set IS 'Whether the user set caveats, so a NULL caveats overrides the sync value';


--
-- Name: COLUMN metabase_table_user_settings.points_of_interest_set; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table_user_settings.points_of_interest_set IS 'Whether the user set points_of_interest, so a NULL points_of_interest overrides the sync value';


--
-- Name: COLUMN metabase_table_user_settings.data_layer_set; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table_user_settings.data_layer_set IS 'Whether the user set data_layer, so a NULL data_layer overrides the sync value';


--
-- Name: COLUMN metabase_table_user_settings.data_source_set; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table_user_settings.data_source_set IS 'Whether the user set data_source, so a NULL data_source overrides the sync value';


--
-- Name: COLUMN metabase_table_user_settings.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabase_table_user_settings.id IS 'The primary key of the settings';


--
-- Name: metabase_table_user_settings_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.metabase_table_user_settings ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.metabase_table_user_settings_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: metabot; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.metabot (
    id integer NOT NULL,
    name character varying(254) NOT NULL,
    description text,
    entity_id character(21) NOT NULL COLLATE pg_catalog."C",
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    use_verified_content boolean DEFAULT false,
    collection_id integer
);


--
-- Name: TABLE metabot; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.metabot IS 'Metabot configuration';


--
-- Name: COLUMN metabot.name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot.name IS 'The name of the metabot';


--
-- Name: COLUMN metabot.description; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot.description IS 'Description of the metabot';


--
-- Name: COLUMN metabot.entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot.entity_id IS 'Random NanoID tag for unique identity';


--
-- Name: COLUMN metabot.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot.created_at IS 'The timestamp of when the metabot was created';


--
-- Name: COLUMN metabot.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot.updated_at IS 'The timestamp of when the metabot was updated';


--
-- Name: COLUMN metabot.use_verified_content; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot.use_verified_content IS 'Whether this metabot should only use verified content';


--
-- Name: COLUMN metabot.collection_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot.collection_id IS 'ID of the collection this metabot can access';


--
-- Name: metabot_conversation; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.metabot_conversation (
    id character varying(36) NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    user_id integer NOT NULL,
    title text,
    ip_address character varying(45),
    slack_team_id character varying(255),
    slack_channel_id character varying(255),
    slack_thread_ts character varying(255),
    embedding_hostname character varying(512),
    embedding_path character varying(2048),
    user_agent character varying(512),
    sanitized_user_agent character varying(512),
    forked_from_conversation_id character varying(36)
);


--
-- Name: TABLE metabot_conversation; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.metabot_conversation IS 'Table to store metabot conversation messages';


--
-- Name: COLUMN metabot_conversation.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_conversation.id IS 'Conversation UUID';


--
-- Name: COLUMN metabot_conversation.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_conversation.created_at IS 'created_at';


--
-- Name: COLUMN metabot_conversation.user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_conversation.user_id IS 'Reference to user having the conversation';


--
-- Name: COLUMN metabot_conversation.title; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_conversation.title IS 'Auto-generated summary for the conversation';


--
-- Name: COLUMN metabot_conversation.ip_address; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_conversation.ip_address IS 'Client IP captured at conversation creation; NULL for Slack-originated conversations.';


--
-- Name: COLUMN metabot_conversation.slack_team_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_conversation.slack_team_id IS 'Slack workspace team ID for Slack-originated Metabot conversations';


--
-- Name: COLUMN metabot_conversation.slack_channel_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_conversation.slack_channel_id IS 'Slack channel ID for Slack-originated Metabot conversations';


--
-- Name: COLUMN metabot_conversation.slack_thread_ts; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_conversation.slack_thread_ts IS 'Slack root thread timestamp for Slack-originated Metabot conversations';


--
-- Name: COLUMN metabot_conversation.embedding_hostname; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_conversation.embedding_hostname IS 'Hostname extracted from the embed referrer header at conversation creation. Always populated when an embed referrer is present.';


--
-- Name: COLUMN metabot_conversation.embedding_path; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_conversation.embedding_path IS 'Path extracted from the embed referrer header at conversation creation, PII.';


--
-- Name: COLUMN metabot_conversation.user_agent; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_conversation.user_agent IS 'Raw User-Agent header captured at conversation creation, PII.';


--
-- Name: COLUMN metabot_conversation.sanitized_user_agent; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_conversation.sanitized_user_agent IS 'Sanitized User-Agent string (browser + OS family) at the originating conversation, for analytics display.';


--
-- Name: COLUMN metabot_conversation.forked_from_conversation_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_conversation.forked_from_conversation_id IS 'Conversation this one was forked from, or null when not a fork';


--
-- Name: metabot_feedback; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.metabot_feedback (
    message_id integer NOT NULL,
    positive boolean NOT NULL,
    issue_type character varying(64),
    freeform_feedback text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    id integer NOT NULL,
    user_id integer NOT NULL
);


--
-- Name: TABLE metabot_feedback; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.metabot_feedback IS 'User feedback - positive/negative w/ optional reason + comment';


--
-- Name: COLUMN metabot_feedback.message_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_feedback.message_id IS 'PK + FK to metabot_message.id — enforces 1:1';


--
-- Name: COLUMN metabot_feedback.positive; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_feedback.positive IS 'true = thumbs up, false = thumbs down';


--
-- Name: COLUMN metabot_feedback.issue_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_feedback.issue_type IS 'Optional structured issue category (e.g. "ui-bug", "not-factual")';


--
-- Name: COLUMN metabot_feedback.freeform_feedback; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_feedback.freeform_feedback IS 'Optional freeform comment';


--
-- Name: COLUMN metabot_feedback.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_feedback.created_at IS 'When the feedback was submitted';


--
-- Name: COLUMN metabot_feedback.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_feedback.updated_at IS 'When the feedback was last updated';


--
-- Name: COLUMN metabot_feedback.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_feedback.id IS 'Surrogate PK';


--
-- Name: COLUMN metabot_feedback.user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_feedback.user_id IS 'The Metabase user who submitted the feedback. Unconstrained int (matches metabot_message.user_id precedent) so audit rows survive user deletion.';


--
-- Name: metabot_feedback_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.metabot_feedback ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.metabot_feedback_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: metabot_group_limit; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.metabot_group_limit (
    id integer NOT NULL,
    group_id integer NOT NULL,
    max_usage integer NOT NULL
);


--
-- Name: TABLE metabot_group_limit; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.metabot_group_limit IS 'Metabot usage limits per group';


--
-- Name: COLUMN metabot_group_limit.group_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_group_limit.group_id IS 'The ID of the associated permissions group';


--
-- Name: COLUMN metabot_group_limit.max_usage; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_group_limit.max_usage IS 'The maximum usage value, interpreted according to the metabot-limit-unit setting';


--
-- Name: metabot_group_limit_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.metabot_group_limit ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.metabot_group_limit_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: metabot_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.metabot ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.metabot_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: metabot_instance_limit; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.metabot_instance_limit (
    id integer NOT NULL,
    tenant_id integer,
    max_usage integer
);


--
-- Name: TABLE metabot_instance_limit; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.metabot_instance_limit IS 'Metabot usage limits at the instance or tenant level';


--
-- Name: COLUMN metabot_instance_limit.tenant_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_instance_limit.tenant_id IS 'The tenant ID, or null for instance-wide limit';


--
-- Name: COLUMN metabot_instance_limit.max_usage; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_instance_limit.max_usage IS 'The maximum usage value, interpreted according to the metabot-limit-unit setting. Null is unlimited';


--
-- Name: metabot_instance_limit_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.metabot_instance_limit ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.metabot_instance_limit_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: metabot_llm_call; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.metabot_llm_call (
    id bigint NOT NULL,
    message_id integer,
    conversation_id character varying(36),
    user_id integer,
    request_id character varying(36),
    source character varying(255),
    profile_id character varying(100),
    provider character varying(255),
    model character varying(255),
    iteration integer,
    attempt integer NOT NULL,
    started_at timestamp with time zone NOT NULL,
    finished_at timestamp with time zone,
    status character varying(32) NOT NULL,
    error_class character varying(255),
    error_status integer,
    retry_delay_ms integer,
    finish_reason character varying(254),
    usage_log_id bigint
);


--
-- Name: TABLE metabot_llm_call; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.metabot_llm_call IS 'One row per attempt of an LLM call that Metabot made';


--
-- Name: COLUMN metabot_llm_call.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_llm_call.id IS 'Unique ID';


--
-- Name: COLUMN metabot_llm_call.message_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_llm_call.message_id IS 'The assistant metabot_message the call belongs to. NULL for a source with no assistant message.';


--
-- Name: COLUMN metabot_llm_call.conversation_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_llm_call.conversation_id IS 'The metabot_conversation the call belongs to. NULL for a call outside a conversation.';


--
-- Name: COLUMN metabot_llm_call.user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_llm_call.user_id IS 'The user the call was made for';


--
-- Name: COLUMN metabot_llm_call.request_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_llm_call.request_id IS 'UUID of the agent loop the call belongs to, as in ai_usage_log.request_id';


--
-- Name: COLUMN metabot_llm_call.source; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_llm_call.source IS 'The feature or workflow that made the call, as in ai_usage_log.source';


--
-- Name: COLUMN metabot_llm_call.profile_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_llm_call.profile_id IS 'The AI profile used, e.g. nlq, sql, slackbot';


--
-- Name: COLUMN metabot_llm_call.provider; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_llm_call.provider IS 'The type of the provider connection that served the call';


--
-- Name: COLUMN metabot_llm_call.model; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_llm_call.model IS 'The model reference, as in ai_usage_log.model';


--
-- Name: COLUMN metabot_llm_call.iteration; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_llm_call.iteration IS 'The step of the agent loop that made the call. NULL for a call outside an agent loop.';


--
-- Name: COLUMN metabot_llm_call.attempt; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_llm_call.attempt IS 'The number of the attempt within its call, from 1';


--
-- Name: COLUMN metabot_llm_call.started_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_llm_call.started_at IS 'When the attempt started, before the request to the provider';


--
-- Name: COLUMN metabot_llm_call.finished_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_llm_call.finished_at IS 'When the attempt ended. NULL while it runs.';


--
-- Name: COLUMN metabot_llm_call.status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_llm_call.status IS 'One of: running, ok, error, aborted';


--
-- Name: COLUMN metabot_llm_call.error_class; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_llm_call.error_class IS 'The class of the failure of a failed attempt';


--
-- Name: COLUMN metabot_llm_call.error_status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_llm_call.error_status IS 'The HTTP status of the failure of a failed attempt, when the provider sent one';


--
-- Name: COLUMN metabot_llm_call.retry_delay_ms; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_llm_call.retry_delay_ms IS 'How long Metabot waited after this failed attempt before the next one';


--
-- Name: COLUMN metabot_llm_call.finish_reason; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_llm_call.finish_reason IS 'Why the provider stopped generating';


--
-- Name: COLUMN metabot_llm_call.usage_log_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_llm_call.usage_log_id IS 'The ai_usage_log row with the tokens the provider reported for the attempt. NULL when it reported none.';


--
-- Name: metabot_llm_call_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.metabot_llm_call ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.metabot_llm_call_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: metabot_message; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.metabot_message (
    id integer NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    profile_id text NOT NULL,
    role character varying(20) NOT NULL,
    data text NOT NULL,
    usage text,
    total_tokens integer NOT NULL,
    conversation_id character varying(36) NOT NULL,
    slack_msg_id character varying(255),
    channel_id character varying(255),
    deleted_at timestamp with time zone,
    deleted_by_user_id integer,
    user_id integer,
    ai_proxied boolean,
    external_id character varying(36),
    finished boolean DEFAULT true,
    error text,
    data_version integer NOT NULL,
    state text,
    forked_from_message_id integer,
    context_tokens integer,
    finish_reason character varying(254),
    context_window_full boolean,
    finished_at timestamp with time zone
);


--
-- Name: TABLE metabot_message; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.metabot_message IS 'Table to store metabot conversation messages';


--
-- Name: COLUMN metabot_message.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_message.id IS 'Autoincrement PK';


--
-- Name: COLUMN metabot_message.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_message.created_at IS 'created_at';


--
-- Name: COLUMN metabot_message.profile_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_message.profile_id IS 'ai-service profile used to perform the conversation';


--
-- Name: COLUMN metabot_message.role; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_message.role IS 'Role of the sender';


--
-- Name: COLUMN metabot_message.data; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_message.data IS 'Full message content';


--
-- Name: COLUMN metabot_message.usage; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_message.usage IS 'Can be null for user messages; {"<model-name>": {"prompt": 1, "completion": 2}}';


--
-- Name: COLUMN metabot_message.total_tokens; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_message.total_tokens IS 'A sum of all prompt+completion from `usage`';


--
-- Name: COLUMN metabot_message.conversation_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_message.conversation_id IS 'Reference to a conversation';


--
-- Name: COLUMN metabot_message.slack_msg_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_message.slack_msg_id IS 'Slack message ID (ts) for correlating with Slack thread history';


--
-- Name: COLUMN metabot_message.channel_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_message.channel_id IS 'Slack channel ID for correlating Slack responses';


--
-- Name: COLUMN metabot_message.deleted_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_message.deleted_at IS 'Soft delete timestamp for removed Slack metabot responses';


--
-- Name: COLUMN metabot_message.deleted_by_user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_message.deleted_by_user_id IS 'Metabase user ID who removed the Slack metabot response';


--
-- Name: COLUMN metabot_message.user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_message.user_id IS 'Metabase user ID associated with this message';


--
-- Name: COLUMN metabot_message.ai_proxied; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_message.ai_proxied IS 'Whether this message was routed through the Metabase Cloud AI proxy (true) or directly via BYOK keys (false). Null for messages created before this migration.';


--
-- Name: COLUMN metabot_message.external_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_message.external_id IS 'Stable id shared with clients and used to resolve feedback submissions';


--
-- Name: COLUMN metabot_message.finished; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_message.finished IS 'NULL while in flight, true once completed, false if the client aborted mid-stream.';


--
-- Name: COLUMN metabot_message.error; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_message.error IS 'Error payload from the agent''s error stream part.';


--
-- Name: COLUMN metabot_message.data_version; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_message.data_version IS 'Version of the data format stored in this message';


--
-- Name: COLUMN metabot_message.state; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_message.state IS 'Partial conversation state produced by this assistant turn';


--
-- Name: COLUMN metabot_message.forked_from_message_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_message.forked_from_message_id IS 'Source message this row was copied from when forking, or null';


--
-- Name: COLUMN metabot_message.context_tokens; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_message.context_tokens IS 'Prompt + completion tokens of the turn''s final LLM call';


--
-- Name: COLUMN metabot_message.finish_reason; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_message.finish_reason IS 'Why a turn stopped early: length, content-filter or tool-calls. NULL when it ran to a normal stop.';


--
-- Name: COLUMN metabot_message.context_window_full; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_message.context_window_full IS 'True when the turn stopped at length with its context at or past the window of the model that ran it, so the next turn cannot fit. Metabase''s judgement at save time, not a provider value. NULL otherwise.';


--
-- Name: COLUMN metabot_message.finished_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_message.finished_at IS 'When the agent loop of an assistant message ended. NULL for a user message, a turn in flight, and a row from before this column.';


--
-- Name: metabot_message_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.metabot_message ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.metabot_message_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: metabot_permissions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.metabot_permissions (
    id integer NOT NULL,
    group_id integer NOT NULL,
    perm_type character varying(254) NOT NULL,
    perm_value character varying(254) NOT NULL
);


--
-- Name: TABLE metabot_permissions; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.metabot_permissions IS 'A table to store metabot permissions per permissions group';


--
-- Name: COLUMN metabot_permissions.group_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_permissions.group_id IS 'The ID of the associated permissions group';


--
-- Name: COLUMN metabot_permissions.perm_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_permissions.perm_type IS 'The type of permission';


--
-- Name: COLUMN metabot_permissions.perm_value; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_permissions.perm_value IS 'The value of the permission';


--
-- Name: metabot_permissions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.metabot_permissions ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.metabot_permissions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: metabot_prompt; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.metabot_prompt (
    id integer NOT NULL,
    model character varying(32) NOT NULL,
    card_id integer NOT NULL,
    entity_id character(21) NOT NULL COLLATE pg_catalog."C",
    prompt text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    metabot_id integer NOT NULL
);


--
-- Name: TABLE metabot_prompt; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.metabot_prompt IS 'Prompts of a metabot entity';


--
-- Name: COLUMN metabot_prompt.model; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_prompt.model IS 'The type of the entity this prompt is about';


--
-- Name: COLUMN metabot_prompt.card_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_prompt.card_id IS 'The ID of the model or metric this prompt is about';


--
-- Name: COLUMN metabot_prompt.entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_prompt.entity_id IS 'Random NanoID tag for unique identity';


--
-- Name: COLUMN metabot_prompt.prompt; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_prompt.prompt IS 'The text of the prompt';


--
-- Name: COLUMN metabot_prompt.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_prompt.created_at IS 'The timestamp of when the prompt was created';


--
-- Name: COLUMN metabot_prompt.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_prompt.updated_at IS 'The timestamp of when the prompt was updated';


--
-- Name: COLUMN metabot_prompt.metabot_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_prompt.metabot_id IS 'The metabot this prompt is associated with';


--
-- Name: metabot_prompt_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.metabot_prompt ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.metabot_prompt_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: metabot_source_feedback; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.metabot_source_feedback (
    id integer NOT NULL,
    message_id integer NOT NULL,
    user_id integer NOT NULL,
    source_id integer NOT NULL,
    source_type character varying(64) NOT NULL,
    positive boolean NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: TABLE metabot_source_feedback; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.metabot_source_feedback IS 'User feedback on sources used by Metabot responses';


--
-- Name: COLUMN metabot_source_feedback.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_source_feedback.id IS 'Auto-incrementing primary key';


--
-- Name: COLUMN metabot_source_feedback.message_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_source_feedback.message_id IS 'FK to the Metabot message whose source was rated';


--
-- Name: COLUMN metabot_source_feedback.user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_source_feedback.user_id IS 'The Metabase user who submitted the feedback. Unconstrained int so audit rows survive user deletion.';


--
-- Name: COLUMN metabot_source_feedback.source_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_source_feedback.source_id IS 'ID of the source object used by the response';


--
-- Name: COLUMN metabot_source_feedback.source_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_source_feedback.source_type IS 'Type of source object, e.g. table, card, or model';


--
-- Name: COLUMN metabot_source_feedback.positive; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_source_feedback.positive IS 'true = thumbs up, false = thumbs down';


--
-- Name: COLUMN metabot_source_feedback.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_source_feedback.created_at IS 'When the feedback was submitted';


--
-- Name: COLUMN metabot_source_feedback.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_source_feedback.updated_at IS 'When the feedback was last updated';


--
-- Name: metabot_source_feedback_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.metabot_source_feedback ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.metabot_source_feedback_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: metabot_tool_call; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.metabot_tool_call (
    id bigint NOT NULL,
    llm_call_id bigint,
    message_id integer,
    tool_call_id character varying(255) NOT NULL,
    tool_name character varying(255) NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    started_at timestamp with time zone,
    finished_at timestamp with time zone,
    status character varying(32) NOT NULL,
    error_class character varying(255),
    input text,
    output text
);


--
-- Name: TABLE metabot_tool_call; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.metabot_tool_call IS 'One row per tool call that Metabot ran or skipped';


--
-- Name: COLUMN metabot_tool_call.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_tool_call.id IS 'Unique ID';


--
-- Name: COLUMN metabot_tool_call.llm_call_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_tool_call.llm_call_id IS 'The metabot_llm_call attempt whose response made the call';


--
-- Name: COLUMN metabot_tool_call.message_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_tool_call.message_id IS 'The assistant metabot_message the call belongs to. NULL for a source with no assistant message.';


--
-- Name: COLUMN metabot_tool_call.tool_call_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_tool_call.tool_call_id IS 'The id the provider gave the call. It joins to the tool parts in metabot_message.data.';


--
-- Name: COLUMN metabot_tool_call.tool_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_tool_call.tool_name IS 'The name of the tool the model called';


--
-- Name: COLUMN metabot_tool_call.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_tool_call.created_at IS 'When the call was submitted to the tool executor';


--
-- Name: COLUMN metabot_tool_call.started_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_tool_call.started_at IS 'When the tool started to run. NULL while the call waits, and for a call that never ran.';


--
-- Name: COLUMN metabot_tool_call.finished_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_tool_call.finished_at IS 'When the call ended. NULL while it waits or runs.';


--
-- Name: COLUMN metabot_tool_call.status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_tool_call.status IS 'One of: running, ok, error, skipped, aborted';


--
-- Name: COLUMN metabot_tool_call.error_class; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_tool_call.error_class IS 'The class of the failure of a failed call';


--
-- Name: COLUMN metabot_tool_call.input; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_tool_call.input IS 'The arguments of the call, as JSON';


--
-- Name: COLUMN metabot_tool_call.output; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_tool_call.output IS 'The output of the call, as JSON, trimmed as in metabot_message.data';


--
-- Name: metabot_tool_call_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.metabot_tool_call ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.metabot_tool_call_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: metabot_used_table; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.metabot_used_table (
    id integer NOT NULL,
    message_id integer NOT NULL,
    table_id integer NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: TABLE metabot_used_table; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.metabot_used_table IS 'Record of which database tables Metabot referenced in generated a queries. Source cards, models, and metrics are recursively expanded to their underlying tables before insertion.';


--
-- Name: COLUMN metabot_used_table.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_used_table.id IS 'Auto-incrementing primary key';


--
-- Name: COLUMN metabot_used_table.message_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_used_table.message_id IS 'FK to the Metabot message whose query referenced this table';


--
-- Name: COLUMN metabot_used_table.table_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_used_table.table_id IS 'FK to the underlying database table the generated query references';


--
-- Name: COLUMN metabot_used_table.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.metabot_used_table.created_at IS 'When this reference was recorded';


--
-- Name: metabot_used_table_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.metabot_used_table ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.metabot_used_table_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: metric; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.metric (
    id integer NOT NULL,
    table_id integer NOT NULL,
    creator_id integer NOT NULL,
    name character varying(254) NOT NULL,
    description text,
    archived boolean DEFAULT false NOT NULL,
    definition text NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    points_of_interest text,
    caveats text,
    how_is_this_calculated text,
    show_in_getting_started boolean DEFAULT false NOT NULL,
    entity_id character(21) NOT NULL
);


--
-- Name: metric_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.metric ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.metric_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: metric_important_field; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.metric_important_field (
    id integer NOT NULL,
    metric_id integer NOT NULL,
    field_id integer NOT NULL
);


--
-- Name: metric_important_field_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.metric_important_field ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.metric_important_field_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: model_index; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.model_index (
    id integer NOT NULL,
    model_id integer,
    pk_ref text NOT NULL,
    value_ref text NOT NULL,
    schedule text NOT NULL,
    state text NOT NULL,
    indexed_at timestamp with time zone,
    error text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    creator_id integer NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE model_index; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.model_index IS 'Used to keep track of which models have indexed columns.';


--
-- Name: COLUMN model_index.model_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.model_index.model_id IS 'The ID of the indexed model.';


--
-- Name: COLUMN model_index.pk_ref; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.model_index.pk_ref IS 'Serialized JSON of the primary key field ref.';


--
-- Name: COLUMN model_index.value_ref; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.model_index.value_ref IS 'Serialized JSON of the label field ref.';


--
-- Name: COLUMN model_index.schedule; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.model_index.schedule IS 'The cron schedule for when value syncing should happen.';


--
-- Name: COLUMN model_index.state; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.model_index.state IS 'The status of the index: initializing, indexed, error, overflow.';


--
-- Name: COLUMN model_index.indexed_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.model_index.indexed_at IS 'When the status changed';


--
-- Name: COLUMN model_index.error; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.model_index.error IS 'The error message if the status is error.';


--
-- Name: COLUMN model_index.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.model_index.created_at IS 'The timestamp of when these changes were made.';


--
-- Name: COLUMN model_index.creator_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.model_index.creator_id IS 'ID of the user who created the event';


--
-- Name: model_index_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.model_index ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.model_index_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: model_index_value; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.model_index_value (
    model_index_id integer,
    model_pk bigint NOT NULL,
    name text NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE model_index_value; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.model_index_value IS 'Used to keep track of the values indexed in a model';


--
-- Name: COLUMN model_index_value.model_index_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.model_index_value.model_index_id IS 'The ID of the indexed model.';


--
-- Name: COLUMN model_index_value.model_pk; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.model_index_value.model_pk IS 'The primary key of the indexed value';


--
-- Name: COLUMN model_index_value.name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.model_index_value.name IS 'The label to display identifying the indexed value.';


--
-- Name: moderation_review; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.moderation_review (
    id integer NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    status character varying(255),
    text text,
    moderated_item_id integer NOT NULL,
    moderated_item_type character varying(255) NOT NULL,
    moderator_id integer NOT NULL,
    most_recent boolean NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: moderation_review_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.moderation_review ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.moderation_review_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: native_query_snippet; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.native_query_snippet (
    id integer NOT NULL,
    name character varying(254) NOT NULL,
    description text,
    content text NOT NULL,
    creator_id integer NOT NULL,
    archived boolean DEFAULT false NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    collection_id integer,
    entity_id character(21) NOT NULL COLLATE pg_catalog."C",
    template_tags text,
    archived_directly boolean DEFAULT false NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: COLUMN native_query_snippet.template_tags; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.native_query_snippet.template_tags IS 'Template tags for the snippet';


--
-- Name: COLUMN native_query_snippet.archived_directly; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.native_query_snippet.archived_directly IS 'Whether the NativeQuerySnippet was archived directly, rather than along with its collection';


--
-- Name: native_query_snippet_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.native_query_snippet ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.native_query_snippet_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: notification; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.notification (
    id integer NOT NULL,
    payload_type character varying(64) NOT NULL,
    active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    internal_id character varying(254),
    payload_id integer,
    creator_id integer,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE notification; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.notification IS 'join table that connect notification subscriptions and notification handlers';


--
-- Name: COLUMN notification.payload_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.notification.payload_type IS 'the type of the payload';


--
-- Name: COLUMN notification.active; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.notification.active IS 'whether the notification is active';


--
-- Name: COLUMN notification.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.notification.created_at IS 'The timestamp of when the notification was created';


--
-- Name: COLUMN notification.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.notification.updated_at IS 'The timestamp of when the notification was updated';


--
-- Name: COLUMN notification.internal_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.notification.internal_id IS 'the internal id of the notification';


--
-- Name: COLUMN notification.payload_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.notification.payload_id IS 'the internal id of the notification';


--
-- Name: COLUMN notification.creator_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.notification.creator_id IS 'the id of the creator';


--
-- Name: notification_card; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.notification_card (
    id integer NOT NULL,
    card_id integer,
    send_once boolean DEFAULT false NOT NULL,
    send_condition character varying(32) NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    disable_links boolean DEFAULT false,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE notification_card; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.notification_card IS 'Card related notifications';


--
-- Name: COLUMN notification_card.card_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.notification_card.card_id IS 'the card that the alert is connected to';


--
-- Name: COLUMN notification_card.send_once; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.notification_card.send_once IS 'whether the alert should only run once';


--
-- Name: COLUMN notification_card.send_condition; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.notification_card.send_condition IS 'the condition of the alert';


--
-- Name: COLUMN notification_card.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.notification_card.created_at IS 'The timestamp of when the recipient was created';


--
-- Name: COLUMN notification_card.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.notification_card.updated_at IS 'The timestamp of when the recipient was updated';


--
-- Name: COLUMN notification_card.disable_links; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.notification_card.disable_links IS 'Whether to disable alert email links';


--
-- Name: notification_card_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.notification_card ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.notification_card_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: notification_handler; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.notification_handler (
    id integer NOT NULL,
    channel_type character varying(64) NOT NULL,
    notification_id integer NOT NULL,
    channel_id integer,
    template_id integer,
    active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE notification_handler; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.notification_handler IS 'which channel to send the notification to';


--
-- Name: COLUMN notification_handler.channel_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.notification_handler.channel_type IS 'the type of the channel, like :channel/email, :channel/slack';


--
-- Name: COLUMN notification_handler.notification_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.notification_handler.notification_id IS 'the notification that the handler is connected to';


--
-- Name: COLUMN notification_handler.channel_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.notification_handler.channel_id IS 'the channel that the handler is connected to';


--
-- Name: COLUMN notification_handler.template_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.notification_handler.template_id IS 'the template that the handler is connected to';


--
-- Name: COLUMN notification_handler.active; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.notification_handler.active IS 'whether the handler is active';


--
-- Name: COLUMN notification_handler.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.notification_handler.created_at IS 'The timestamp of when the handler was created';


--
-- Name: COLUMN notification_handler.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.notification_handler.updated_at IS 'The timestamp of when the handler was updated';


--
-- Name: notification_handler_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.notification_handler ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.notification_handler_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: notification_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.notification ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.notification_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: notification_recipient; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.notification_recipient (
    id integer NOT NULL,
    notification_handler_id integer NOT NULL,
    type character varying(64) NOT NULL,
    user_id integer,
    permissions_group_id integer,
    details text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE notification_recipient; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.notification_recipient IS 'who should receive the notification';


--
-- Name: COLUMN notification_recipient.notification_handler_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.notification_recipient.notification_handler_id IS 'the handler that the recipient is connected to';


--
-- Name: COLUMN notification_recipient.type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.notification_recipient.type IS 'the type of the recipient';


--
-- Name: COLUMN notification_recipient.user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.notification_recipient.user_id IS 'a user if the recipient has type user';


--
-- Name: COLUMN notification_recipient.permissions_group_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.notification_recipient.permissions_group_id IS 'a permissions group if the recipient has type permissions_group';


--
-- Name: COLUMN notification_recipient.details; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.notification_recipient.details IS 'custom details for the recipient';


--
-- Name: COLUMN notification_recipient.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.notification_recipient.created_at IS 'The timestamp of when the recipient was created';


--
-- Name: COLUMN notification_recipient.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.notification_recipient.updated_at IS 'The timestamp of when the recipient was updated';


--
-- Name: notification_recipient_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.notification_recipient ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.notification_recipient_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: notification_subscription; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.notification_subscription (
    id integer NOT NULL,
    notification_id integer NOT NULL,
    type character varying(64) NOT NULL,
    event_name character varying(64),
    created_at timestamp with time zone NOT NULL,
    cron_schedule character varying(128),
    ui_display_type character varying(32),
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE notification_subscription; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.notification_subscription IS 'which type of trigger a notification is subscribed to';


--
-- Name: COLUMN notification_subscription.notification_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.notification_subscription.notification_id IS 'the notification that the subscription is connected to';


--
-- Name: COLUMN notification_subscription.type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.notification_subscription.type IS 'the type of the subscription';


--
-- Name: COLUMN notification_subscription.event_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.notification_subscription.event_name IS 'the event name of subscriptions with type :notification-subscription/system-event';


--
-- Name: COLUMN notification_subscription.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.notification_subscription.created_at IS 'The timestamp of when the subscription was created';


--
-- Name: COLUMN notification_subscription.cron_schedule; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.notification_subscription.cron_schedule IS 'the cron schedule for the subscription';


--
-- Name: COLUMN notification_subscription.ui_display_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.notification_subscription.ui_display_type IS 'the display of the subscription, used for the UI only';


--
-- Name: notification_subscription_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.notification_subscription ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.notification_subscription_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: oauth_access_token; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.oauth_access_token (
    id integer NOT NULL,
    token character varying(255) NOT NULL,
    user_id integer,
    client_id character varying(255) NOT NULL,
    scope text NOT NULL,
    expiry bigint NOT NULL,
    resource text,
    revoked_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: TABLE oauth_access_token; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.oauth_access_token IS 'Stores access tokens for the embedded OAuth provider';


--
-- Name: COLUMN oauth_access_token.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_access_token.id IS 'Auto-incrementing primary key';


--
-- Name: COLUMN oauth_access_token.token; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_access_token.token IS 'The access token string';


--
-- Name: COLUMN oauth_access_token.user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_access_token.user_id IS 'FK to core_user.id (null for client_credentials)';


--
-- Name: COLUMN oauth_access_token.client_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_access_token.client_id IS 'The OAuth client_id';


--
-- Name: COLUMN oauth_access_token.scope; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_access_token.scope IS 'JSON array of scopes';


--
-- Name: COLUMN oauth_access_token.expiry; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_access_token.expiry IS 'Milliseconds since epoch';


--
-- Name: COLUMN oauth_access_token.resource; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_access_token.resource IS 'JSON array of resource URIs';


--
-- Name: COLUMN oauth_access_token.revoked_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_access_token.revoked_at IS 'Null if active';


--
-- Name: COLUMN oauth_access_token.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_access_token.created_at IS 'Timestamp of token creation';


--
-- Name: oauth_access_token_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.oauth_access_token ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.oauth_access_token_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: oauth_authorization_code; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.oauth_authorization_code (
    id integer NOT NULL,
    code character varying(255) NOT NULL,
    user_id integer NOT NULL,
    client_id character varying(255) NOT NULL,
    redirect_uri text NOT NULL,
    scope text NOT NULL,
    nonce character varying(255),
    expiry bigint NOT NULL,
    code_challenge character varying(255),
    code_challenge_method character varying(10),
    resource text,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: TABLE oauth_authorization_code; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.oauth_authorization_code IS 'Stores authorization codes for the embedded OAuth provider';


--
-- Name: COLUMN oauth_authorization_code.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_authorization_code.id IS 'Auto-incrementing primary key';


--
-- Name: COLUMN oauth_authorization_code.code; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_authorization_code.code IS 'The authorization code string';


--
-- Name: COLUMN oauth_authorization_code.user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_authorization_code.user_id IS 'FK to core_user.id';


--
-- Name: COLUMN oauth_authorization_code.client_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_authorization_code.client_id IS 'The OAuth client_id';


--
-- Name: COLUMN oauth_authorization_code.redirect_uri; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_authorization_code.redirect_uri IS 'Redirect URI for this authorization';


--
-- Name: COLUMN oauth_authorization_code.scope; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_authorization_code.scope IS 'JSON array of scope strings';


--
-- Name: COLUMN oauth_authorization_code.nonce; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_authorization_code.nonce IS 'OIDC nonce value';


--
-- Name: COLUMN oauth_authorization_code.expiry; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_authorization_code.expiry IS 'Milliseconds since epoch';


--
-- Name: COLUMN oauth_authorization_code.code_challenge; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_authorization_code.code_challenge IS 'PKCE code challenge';


--
-- Name: COLUMN oauth_authorization_code.code_challenge_method; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_authorization_code.code_challenge_method IS 'PKCE code challenge method';


--
-- Name: COLUMN oauth_authorization_code.resource; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_authorization_code.resource IS 'JSON array of resource URIs (RFC 8707)';


--
-- Name: COLUMN oauth_authorization_code.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_authorization_code.created_at IS 'Timestamp of code creation';


--
-- Name: oauth_authorization_code_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.oauth_authorization_code ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.oauth_authorization_code_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: oauth_client; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.oauth_client (
    id integer NOT NULL,
    client_id character varying(255) NOT NULL,
    client_secret_hash text,
    redirect_uris text NOT NULL,
    grant_types text NOT NULL,
    response_types text NOT NULL,
    scopes text NOT NULL,
    token_endpoint_auth_method character varying(50),
    client_name character varying(255),
    client_uri text,
    logo_uri text,
    contacts text,
    registration_type character varying(50) NOT NULL,
    client_type character varying(50) DEFAULT 'confidential'::character varying NOT NULL,
    application_type character varying(50) DEFAULT 'web'::character varying,
    registration_access_token_hash text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: TABLE oauth_client; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.oauth_client IS 'Stores OAuth2/OIDC client registrations for the embedded provider';


--
-- Name: COLUMN oauth_client.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_client.id IS 'Auto-incrementing primary key';


--
-- Name: COLUMN oauth_client.client_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_client.client_id IS 'OAuth client_id (UUID)';


--
-- Name: COLUMN oauth_client.client_secret_hash; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_client.client_secret_hash IS 'PBKDF2 hash of client secret';


--
-- Name: COLUMN oauth_client.redirect_uris; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_client.redirect_uris IS 'JSON array of redirect URIs';


--
-- Name: COLUMN oauth_client.grant_types; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_client.grant_types IS 'JSON array of grant types';


--
-- Name: COLUMN oauth_client.response_types; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_client.response_types IS 'JSON array of response types';


--
-- Name: COLUMN oauth_client.scopes; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_client.scopes IS 'JSON array of scopes';


--
-- Name: COLUMN oauth_client.token_endpoint_auth_method; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_client.token_endpoint_auth_method IS 'OAuth token endpoint auth method (e.g. client_secret_basic)';


--
-- Name: COLUMN oauth_client.client_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_client.client_name IS 'Human-readable client name';


--
-- Name: COLUMN oauth_client.client_uri; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_client.client_uri IS 'URL of the client home page';


--
-- Name: COLUMN oauth_client.logo_uri; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_client.logo_uri IS 'URL of the client logo image';


--
-- Name: COLUMN oauth_client.contacts; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_client.contacts IS 'JSON array of contact strings';


--
-- Name: COLUMN oauth_client.registration_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_client.registration_type IS 'static or dynamic';


--
-- Name: COLUMN oauth_client.client_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_client.client_type IS 'confidential or public';


--
-- Name: COLUMN oauth_client.application_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_client.application_type IS 'OAuth application type (web or native), defaults to web';


--
-- Name: COLUMN oauth_client.registration_access_token_hash; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_client.registration_access_token_hash IS 'Hashed RFC 7592 registration access token';


--
-- Name: COLUMN oauth_client.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_client.created_at IS 'Timestamp of client registration';


--
-- Name: COLUMN oauth_client.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_client.updated_at IS 'Timestamp of last client update';


--
-- Name: oauth_client_event; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.oauth_client_event (
    id integer NOT NULL,
    oauth_client_id integer,
    user_id integer,
    event_type character varying(20) NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: TABLE oauth_client_event; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.oauth_client_event IS 'Append-only audit log of dynamic client registration and authorization events';


--
-- Name: COLUMN oauth_client_event.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_client_event.id IS 'Auto-incrementing primary key';


--
-- Name: COLUMN oauth_client_event.oauth_client_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_client_event.oauth_client_id IS 'FK to oauth_client.id; nulled out if the client is deleted';


--
-- Name: COLUMN oauth_client_event.user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_client_event.user_id IS 'FK to core_user.id of the user who made the decision; null for registration events';


--
-- Name: COLUMN oauth_client_event.event_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_client_event.event_type IS 'Event type: registered, approved, or denied';


--
-- Name: COLUMN oauth_client_event.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_client_event.created_at IS 'Timestamp when the event occurred';


--
-- Name: oauth_client_event_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.oauth_client_event ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.oauth_client_event_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: oauth_client_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.oauth_client ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.oauth_client_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: oauth_refresh_token; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.oauth_refresh_token (
    id integer NOT NULL,
    token character varying(255) NOT NULL,
    user_id integer,
    client_id character varying(255) NOT NULL,
    scope text NOT NULL,
    resource text,
    expiry bigint,
    revoked_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: TABLE oauth_refresh_token; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.oauth_refresh_token IS 'Stores refresh tokens for the embedded OAuth provider';


--
-- Name: COLUMN oauth_refresh_token.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_refresh_token.id IS 'Auto-incrementing primary key';


--
-- Name: COLUMN oauth_refresh_token.token; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_refresh_token.token IS 'The refresh token string';


--
-- Name: COLUMN oauth_refresh_token.user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_refresh_token.user_id IS 'FK to core_user.id';


--
-- Name: COLUMN oauth_refresh_token.client_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_refresh_token.client_id IS 'The OAuth client_id';


--
-- Name: COLUMN oauth_refresh_token.scope; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_refresh_token.scope IS 'JSON array of scopes';


--
-- Name: COLUMN oauth_refresh_token.resource; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_refresh_token.resource IS 'JSON array of resource URIs';


--
-- Name: COLUMN oauth_refresh_token.expiry; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_refresh_token.expiry IS 'Milliseconds since epoch (null means no expiry)';


--
-- Name: COLUMN oauth_refresh_token.revoked_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_refresh_token.revoked_at IS 'Null if active';


--
-- Name: COLUMN oauth_refresh_token.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.oauth_refresh_token.created_at IS 'Timestamp of token creation';


--
-- Name: oauth_refresh_token_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.oauth_refresh_token ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.oauth_refresh_token_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: osi_ai_context; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.osi_ai_context (
    entity_type character varying(32) NOT NULL,
    entity_local_id bigint NOT NULL,
    ai_context text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    entity_id character(21) NOT NULL COLLATE pg_catalog."C",
    id integer NOT NULL
);


--
-- Name: TABLE osi_ai_context; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.osi_ai_context IS 'OSI ai_context metadata for library entities, one row per entity';


--
-- Name: COLUMN osi_ai_context.entity_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.osi_ai_context.entity_type IS 'Type of entity this ai_context describes (table, card, measure, segment)';


--
-- Name: COLUMN osi_ai_context.entity_local_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.osi_ai_context.entity_local_id IS 'Local appdb id of the entity this ai_context describes';


--
-- Name: COLUMN osi_ai_context.ai_context; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.osi_ai_context.ai_context IS 'OSI ai_context JSON blob ({instructions, synonyms[], examples[]})';


--
-- Name: COLUMN osi_ai_context.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.osi_ai_context.created_at IS 'When the ai_context was created';


--
-- Name: COLUMN osi_ai_context.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.osi_ai_context.updated_at IS 'When the ai_context was last updated';


--
-- Name: COLUMN osi_ai_context.entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.osi_ai_context.entity_id IS 'Random NanoID tag for unique identity.';


--
-- Name: COLUMN osi_ai_context.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.osi_ai_context.id IS 'The primary key of the ai_context';


--
-- Name: osi_ai_context_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.osi_ai_context ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.osi_ai_context_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: parameter_card; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.parameter_card (
    id integer NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    card_id integer NOT NULL,
    parameterized_object_type character varying(32) NOT NULL,
    parameterized_object_id integer NOT NULL,
    parameter_id character varying(36) NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE parameter_card; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.parameter_card IS 'Join table connecting cards to entities (dashboards, other cards, etc.) that use the values generated by the card for filter values';


--
-- Name: COLUMN parameter_card.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.parameter_card.updated_at IS 'most recent modification time';


--
-- Name: COLUMN parameter_card.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.parameter_card.created_at IS 'creation time';


--
-- Name: COLUMN parameter_card.card_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.parameter_card.card_id IS 'ID of the card generating the values';


--
-- Name: COLUMN parameter_card.parameterized_object_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.parameter_card.parameterized_object_type IS 'Type of the entity consuming the values (dashboard, card, etc.)';


--
-- Name: COLUMN parameter_card.parameterized_object_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.parameter_card.parameterized_object_id IS 'ID of the entity consuming the values';


--
-- Name: COLUMN parameter_card.parameter_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.parameter_card.parameter_id IS 'The parameter ID';


--
-- Name: parameter_card_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.parameter_card ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.parameter_card_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: permissions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.permissions (
    id integer NOT NULL,
    object character varying(254) NOT NULL,
    group_id integer NOT NULL,
    perm_value character varying(64),
    perm_type character varying(64),
    collection_id integer
);


--
-- Name: COLUMN permissions.perm_value; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.permissions.perm_value IS 'The value of the permission';


--
-- Name: COLUMN permissions.perm_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.permissions.perm_type IS 'The type of the permission';


--
-- Name: COLUMN permissions.collection_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.permissions.collection_id IS 'The linked collection, if applicable';


--
-- Name: permissions_group; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.permissions_group (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    entity_id character(21) NOT NULL COLLATE pg_catalog."C",
    magic_group_type character varying(254),
    is_tenant_group boolean DEFAULT false NOT NULL
);


--
-- Name: COLUMN permissions_group.entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.permissions_group.entity_id IS 'NanoID tag for each user';


--
-- Name: COLUMN permissions_group.magic_group_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.permissions_group.magic_group_type IS 'The magic_group_type of the permissions_group';


--
-- Name: COLUMN permissions_group.is_tenant_group; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.permissions_group.is_tenant_group IS 'true iff this is a Tenant Group';


--
-- Name: permissions_group_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.permissions_group ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.permissions_group_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: permissions_group_membership; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.permissions_group_membership (
    id integer NOT NULL,
    user_id integer NOT NULL,
    group_id integer NOT NULL,
    is_group_manager boolean DEFAULT false NOT NULL
);


--
-- Name: permissions_group_membership_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.permissions_group_membership ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.permissions_group_membership_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: permissions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.permissions ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.permissions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: permissions_revision; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.permissions_revision (
    id integer NOT NULL,
    before text NOT NULL,
    after text NOT NULL,
    user_id integer NOT NULL,
    created_at timestamp with time zone NOT NULL,
    remark text
);


--
-- Name: permissions_revision_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.permissions_revision ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.permissions_revision_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: persisted_info; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.persisted_info (
    id integer NOT NULL,
    database_id integer NOT NULL,
    card_id integer,
    question_slug text NOT NULL,
    table_name text NOT NULL,
    definition text,
    query_hash text,
    active boolean DEFAULT false NOT NULL,
    state text NOT NULL,
    refresh_begin timestamp with time zone NOT NULL,
    refresh_end timestamp with time zone,
    state_change_at timestamp with time zone,
    error text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    creator_id integer,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: persisted_info_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.persisted_info ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.persisted_info_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: premium_features_token_cache; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.premium_features_token_cache (
    token_hash character varying(64) NOT NULL,
    token_status_hash character varying(64) NOT NULL,
    updated_at timestamp with time zone NOT NULL
);


--
-- Name: TABLE premium_features_token_cache; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.premium_features_token_cache IS 'Caches premium features token check results, shared across instances';


--
-- Name: COLUMN premium_features_token_cache.token_hash; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.premium_features_token_cache.token_hash IS 'SHA-256 hex hash of the premium token';


--
-- Name: COLUMN premium_features_token_cache.token_status_hash; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.premium_features_token_cache.token_status_hash IS 'SHA-256 hex hash of the JSON-encoded token status';


--
-- Name: COLUMN premium_features_token_cache.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.premium_features_token_cache.updated_at IS 'When this cache entry was last refreshed';


--
-- Name: pulse; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.pulse (
    id integer NOT NULL,
    creator_id integer NOT NULL,
    name character varying(254),
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    skip_if_empty boolean DEFAULT false NOT NULL,
    alert_condition character varying(254),
    alert_first_only boolean,
    alert_above_goal boolean,
    collection_id integer,
    collection_position smallint,
    archived boolean DEFAULT false,
    dashboard_id integer,
    parameters text NOT NULL,
    entity_id character(21) NOT NULL COLLATE pg_catalog."C",
    disable_links boolean DEFAULT false,
    archived_directly boolean DEFAULT false NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: COLUMN pulse.disable_links; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.pulse.disable_links IS 'Whether to disable email subscription links';


--
-- Name: COLUMN pulse.archived_directly; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.pulse.archived_directly IS 'Whether the Pulse was archived directly, rather than along with its collection';


--
-- Name: pulse_card; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.pulse_card (
    id integer NOT NULL,
    pulse_id integer NOT NULL,
    card_id integer NOT NULL,
    "position" integer NOT NULL,
    include_csv boolean DEFAULT false NOT NULL,
    include_xls boolean DEFAULT false NOT NULL,
    dashboard_card_id integer,
    entity_id character(21) NOT NULL COLLATE pg_catalog."C",
    format_rows boolean DEFAULT true,
    pivot_results boolean DEFAULT false,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: COLUMN pulse_card.format_rows; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.pulse_card.format_rows IS 'Whether or not to apply formatting to the rows of the export';


--
-- Name: COLUMN pulse_card.pivot_results; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.pulse_card.pivot_results IS 'Whether or not to apply pivot processing to the rows of the export';


--
-- Name: pulse_card_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.pulse_card ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.pulse_card_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: pulse_channel; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.pulse_channel (
    id integer NOT NULL,
    pulse_id integer NOT NULL,
    channel_type character varying(32) NOT NULL,
    details text NOT NULL,
    schedule_type character varying(32) NOT NULL,
    schedule_hour integer,
    schedule_day character varying(64),
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    schedule_frame character varying(32),
    enabled boolean DEFAULT true NOT NULL,
    entity_id character(21) NOT NULL COLLATE pg_catalog."C",
    channel_id integer,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: COLUMN pulse_channel.channel_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.pulse_channel.channel_id IS 'The channel ID';


--
-- Name: pulse_channel_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.pulse_channel ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.pulse_channel_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: pulse_channel_recipient; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.pulse_channel_recipient (
    id integer NOT NULL,
    pulse_channel_id integer NOT NULL,
    user_id integer NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: pulse_channel_recipient_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.pulse_channel_recipient ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.pulse_channel_recipient_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: pulse_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.pulse ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.pulse_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: python_library; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.python_library (
    id integer NOT NULL,
    path character varying(254) NOT NULL,
    source text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    entity_id character(21) NOT NULL COLLATE pg_catalog."C",
    is_default boolean DEFAULT false NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE python_library; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.python_library IS 'Store Python library code for user modules in transforms';


--
-- Name: COLUMN python_library.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.python_library.id IS 'Primary key for python_library';


--
-- Name: COLUMN python_library.path; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.python_library.path IS 'Path identifier for the library';


--
-- Name: COLUMN python_library.source; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.python_library.source IS 'Python source code for user modules';


--
-- Name: COLUMN python_library.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.python_library.created_at IS 'When the record was created';


--
-- Name: COLUMN python_library.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.python_library.updated_at IS 'When the record was last updated';


--
-- Name: COLUMN python_library.entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.python_library.entity_id IS 'Random NanoID tag for unique identity';


--
-- Name: COLUMN python_library.is_default; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.python_library.is_default IS 'Whether the library is the default one, as created, never edited';


--
-- Name: python_library_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.python_library ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.python_library_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: qrtz_blob_triggers; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.qrtz_blob_triggers (
    sched_name character varying(120) NOT NULL,
    trigger_name character varying(200) NOT NULL,
    trigger_group character varying(200) NOT NULL,
    blob_data bytea
);


--
-- Name: qrtz_calendars; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.qrtz_calendars (
    sched_name character varying(120) NOT NULL,
    calendar_name character varying(200) NOT NULL,
    calendar bytea NOT NULL
);


--
-- Name: qrtz_cron_triggers; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.qrtz_cron_triggers (
    sched_name character varying(120) NOT NULL,
    trigger_name character varying(200) NOT NULL,
    trigger_group character varying(200) NOT NULL,
    cron_expression character varying(120) NOT NULL,
    time_zone_id character varying(80)
);


--
-- Name: qrtz_fired_triggers; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.qrtz_fired_triggers (
    sched_name character varying(120) NOT NULL,
    entry_id character varying(95) NOT NULL,
    trigger_name character varying(200) NOT NULL,
    trigger_group character varying(200) NOT NULL,
    instance_name character varying(200) NOT NULL,
    fired_time bigint NOT NULL,
    sched_time bigint,
    priority integer NOT NULL,
    state character varying(16) NOT NULL,
    job_name character varying(200),
    job_group character varying(200),
    is_nonconcurrent boolean,
    requests_recovery boolean
);


--
-- Name: qrtz_job_details; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.qrtz_job_details (
    sched_name character varying(120) NOT NULL,
    job_name character varying(200) NOT NULL,
    job_group character varying(200) NOT NULL,
    description character varying(250),
    job_class_name character varying(250) NOT NULL,
    is_durable boolean NOT NULL,
    is_nonconcurrent boolean NOT NULL,
    is_update_data boolean NOT NULL,
    requests_recovery boolean NOT NULL,
    job_data bytea
);


--
-- Name: qrtz_locks; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.qrtz_locks (
    sched_name character varying(120) NOT NULL,
    lock_name character varying(40) NOT NULL
);


--
-- Name: qrtz_paused_trigger_grps; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.qrtz_paused_trigger_grps (
    sched_name character varying(120) NOT NULL,
    trigger_group character varying(200) NOT NULL
);


--
-- Name: qrtz_scheduler_state; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.qrtz_scheduler_state (
    sched_name character varying(120) NOT NULL,
    instance_name character varying(200) NOT NULL,
    last_checkin_time bigint NOT NULL,
    checkin_interval bigint NOT NULL
);


--
-- Name: qrtz_simple_triggers; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.qrtz_simple_triggers (
    sched_name character varying(120) NOT NULL,
    trigger_name character varying(200) NOT NULL,
    trigger_group character varying(200) NOT NULL,
    repeat_count bigint NOT NULL,
    repeat_interval bigint NOT NULL,
    times_triggered bigint NOT NULL
);


--
-- Name: qrtz_simprop_triggers; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.qrtz_simprop_triggers (
    sched_name character varying(120) NOT NULL,
    trigger_name character varying(200) NOT NULL,
    trigger_group character varying(200) NOT NULL,
    str_prop_1 character varying(512),
    str_prop_2 character varying(512),
    str_prop_3 character varying(512),
    int_prop_1 integer,
    int_prop_2 integer,
    long_prop_1 bigint,
    long_prop_2 bigint,
    dec_prop_1 numeric(13,4),
    dec_prop_2 numeric(13,4),
    bool_prop_1 boolean,
    bool_prop_2 boolean
);


--
-- Name: qrtz_triggers; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.qrtz_triggers (
    sched_name character varying(120) NOT NULL,
    trigger_name character varying(200) NOT NULL,
    trigger_group character varying(200) NOT NULL,
    job_name character varying(200) NOT NULL,
    job_group character varying(200) NOT NULL,
    description character varying(250),
    next_fire_time bigint,
    prev_fire_time bigint,
    priority integer,
    trigger_state character varying(16) NOT NULL,
    trigger_type character varying(8) NOT NULL,
    start_time bigint NOT NULL,
    end_time bigint,
    calendar_name character varying(200),
    misfire_instr smallint,
    job_data bytea
);


--
-- Name: query; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.query (
    query_hash bytea NOT NULL,
    average_execution_time integer NOT NULL,
    query text
);


--
-- Name: query_action; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.query_action (
    action_id integer NOT NULL,
    database_id integer NOT NULL,
    dataset_query text NOT NULL,
    legacy_query text,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE query_action; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.query_action IS 'A readwrite query type of action';


--
-- Name: COLUMN query_action.action_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_action.action_id IS 'The related action';


--
-- Name: COLUMN query_action.database_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_action.database_id IS 'The associated database';


--
-- Name: COLUMN query_action.dataset_query; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_action.dataset_query IS 'The MBQL writeback query';


--
-- Name: COLUMN query_action.legacy_query; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_action.legacy_query IS 'Legacy MBQL version of the query (serialized as JSON) for existing Query Actions created before v57, to support rollbacks to v56. This column should be removed in v58.';


--
-- Name: query_cache; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.query_cache (
    query_hash bytea NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    results bytea NOT NULL,
    refresh_started_at timestamp with time zone
);


--
-- Name: COLUMN query_cache.refresh_started_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_cache.refresh_started_at IS 'When a process claimed the lease to recompute this expired entry; NULL when no refresh is in progress. Used to elect a single refresher across processes so the others serve stale results.';


--
-- Name: query_execution; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.query_execution (
    id integer NOT NULL,
    hash bytea NOT NULL,
    started_at timestamp with time zone NOT NULL,
    running_time integer NOT NULL,
    result_rows integer NOT NULL,
    native boolean NOT NULL,
    context character varying(32),
    error text,
    executor_id integer,
    card_id integer,
    dashboard_id integer,
    pulse_id integer,
    database_id integer,
    cache_hit boolean,
    action_id integer,
    is_sandboxed boolean,
    cache_hash bytea,
    embedding_client character varying(254),
    embedding_sdk_version character varying(254),
    parameterized boolean,
    transform_id integer,
    lens_id character varying(254),
    lens_params text,
    auth_method character varying(32),
    tenant_id integer,
    is_impersonated boolean,
    is_db_routed boolean,
    parameters text,
    embedding_hostname character varying(512),
    embedding_path character varying(2048),
    user_agent character varying(512),
    ip_address character varying(45),
    sanitized_user_agent character varying(512),
    embedding_route character varying(64),
    metabase_version character varying(32),
    embedding_client_identifier character varying(254),
    sandbox_details text,
    worktree_id integer DEFAULT 1 NOT NULL
)
PARTITION BY RANGE (started_at);


--
-- Name: COLUMN query_execution.action_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution.action_id IS 'The ID of the action associated with this query execution, if any.';


--
-- Name: COLUMN query_execution.is_sandboxed; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution.is_sandboxed IS 'Is query from a sandboxed user';


--
-- Name: COLUMN query_execution.cache_hash; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution.cache_hash IS 'Hash of normalized query, calculated in middleware.cache';


--
-- Name: COLUMN query_execution.embedding_client; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution.embedding_client IS 'Used by the embedding team to track SDK usage';


--
-- Name: COLUMN query_execution.embedding_sdk_version; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution.embedding_sdk_version IS 'Used by the embedding team to track SDK version usage';


--
-- Name: COLUMN query_execution.parameterized; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution.parameterized IS 'Whether or not the query has parameters with non-nil values';


--
-- Name: COLUMN query_execution.transform_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution.transform_id IS 'The ID of the Transform associated with this query execution, if any.';


--
-- Name: COLUMN query_execution.lens_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution.lens_id IS 'The ID of the inspector lens associated with this query execution, if any.';


--
-- Name: COLUMN query_execution.lens_params; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution.lens_params IS 'JSON-encoded parameters of the inspector lens associated with this query execution, if any.';


--
-- Name: COLUMN query_execution.auth_method; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution.auth_method IS 'Authentication method used (e.g. jwt, saml, api-key, public, guest)';


--
-- Name: COLUMN query_execution.tenant_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution.tenant_id IS 'Tenant ID of the user who executed this query';


--
-- Name: COLUMN query_execution.is_impersonated; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution.is_impersonated IS 'Whether the query was executed with connection impersonation';


--
-- Name: COLUMN query_execution.is_db_routed; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution.is_db_routed IS 'Whether the query was routed to a destination database';


--
-- Name: COLUMN query_execution.parameters; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution.parameters IS 'JSON-encoded query parameters (filter values)';


--
-- Name: COLUMN query_execution.embedding_hostname; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution.embedding_hostname IS 'Hostname from Origin header, PII';


--
-- Name: COLUMN query_execution.embedding_path; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution.embedding_path IS 'Path from Referer header (query params stripped), PII';


--
-- Name: COLUMN query_execution.user_agent; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution.user_agent IS 'User-Agent header, PII';


--
-- Name: COLUMN query_execution.ip_address; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution.ip_address IS 'Client IP address, PII';


--
-- Name: COLUMN query_execution.sanitized_user_agent; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution.sanitized_user_agent IS 'Human-friendly parsed User-Agent (e.g. Browser (Chrome/Windows)), PII';


--
-- Name: COLUMN query_execution.embedding_route; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution.embedding_route IS 'API route surface (e.g. public, guest-embed, metabot, agent-api)';


--
-- Name: COLUMN query_execution.metabase_version; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution.metabase_version IS 'Metabase server version tag at time of insert';


--
-- Name: COLUMN query_execution.embedding_client_identifier; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution.embedding_client_identifier IS 'Identifier of the concrete embedding client (e.g. the data-app name) from the X-Metabase-Client-Identifier header';


--
-- Name: COLUMN query_execution.sandbox_details; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution.sandbox_details IS 'JSON array describing the sandboxes (row-level restrictions) applied to this execution';


--
-- Name: query_execution_2027_01; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.query_execution_2027_01 (
    id integer NOT NULL,
    hash bytea NOT NULL,
    started_at timestamp with time zone NOT NULL,
    running_time integer NOT NULL,
    result_rows integer NOT NULL,
    native boolean NOT NULL,
    context character varying(32),
    error text,
    executor_id integer,
    card_id integer,
    dashboard_id integer,
    pulse_id integer,
    database_id integer,
    cache_hit boolean,
    action_id integer,
    is_sandboxed boolean,
    cache_hash bytea,
    embedding_client character varying(254),
    embedding_sdk_version character varying(254),
    parameterized boolean,
    transform_id integer,
    lens_id character varying(254),
    lens_params text,
    auth_method character varying(32),
    tenant_id integer,
    is_impersonated boolean,
    is_db_routed boolean,
    parameters text,
    embedding_hostname character varying(512),
    embedding_path character varying(2048),
    user_agent character varying(512),
    ip_address character varying(45),
    sanitized_user_agent character varying(512),
    embedding_route character varying(64),
    metabase_version character varying(32),
    embedding_client_identifier character varying(254),
    sandbox_details text,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: COLUMN query_execution_2027_01.action_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution_2027_01.action_id IS 'The ID of the action associated with this query execution, if any.';


--
-- Name: COLUMN query_execution_2027_01.is_sandboxed; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution_2027_01.is_sandboxed IS 'Is query from a sandboxed user';


--
-- Name: COLUMN query_execution_2027_01.cache_hash; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution_2027_01.cache_hash IS 'Hash of normalized query, calculated in middleware.cache';


--
-- Name: COLUMN query_execution_2027_01.embedding_client; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution_2027_01.embedding_client IS 'Used by the embedding team to track SDK usage';


--
-- Name: COLUMN query_execution_2027_01.embedding_sdk_version; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution_2027_01.embedding_sdk_version IS 'Used by the embedding team to track SDK version usage';


--
-- Name: COLUMN query_execution_2027_01.parameterized; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution_2027_01.parameterized IS 'Whether or not the query has parameters with non-nil values';


--
-- Name: COLUMN query_execution_2027_01.transform_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution_2027_01.transform_id IS 'The ID of the Transform associated with this query execution, if any.';


--
-- Name: COLUMN query_execution_2027_01.lens_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution_2027_01.lens_id IS 'The ID of the inspector lens associated with this query execution, if any.';


--
-- Name: COLUMN query_execution_2027_01.lens_params; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution_2027_01.lens_params IS 'JSON-encoded parameters of the inspector lens associated with this query execution, if any.';


--
-- Name: COLUMN query_execution_2027_01.auth_method; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution_2027_01.auth_method IS 'Authentication method used (e.g. jwt, saml, api-key, public, guest)';


--
-- Name: COLUMN query_execution_2027_01.tenant_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution_2027_01.tenant_id IS 'Tenant ID of the user who executed this query';


--
-- Name: COLUMN query_execution_2027_01.is_impersonated; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution_2027_01.is_impersonated IS 'Whether the query was executed with connection impersonation';


--
-- Name: COLUMN query_execution_2027_01.is_db_routed; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution_2027_01.is_db_routed IS 'Whether the query was routed to a destination database';


--
-- Name: COLUMN query_execution_2027_01.parameters; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution_2027_01.parameters IS 'JSON-encoded query parameters (filter values)';


--
-- Name: COLUMN query_execution_2027_01.embedding_hostname; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution_2027_01.embedding_hostname IS 'Hostname from Origin header, PII';


--
-- Name: COLUMN query_execution_2027_01.embedding_path; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution_2027_01.embedding_path IS 'Path from Referer header (query params stripped), PII';


--
-- Name: COLUMN query_execution_2027_01.user_agent; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution_2027_01.user_agent IS 'User-Agent header, PII';


--
-- Name: COLUMN query_execution_2027_01.ip_address; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution_2027_01.ip_address IS 'Client IP address, PII';


--
-- Name: COLUMN query_execution_2027_01.sanitized_user_agent; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution_2027_01.sanitized_user_agent IS 'Human-friendly parsed User-Agent (e.g. Browser (Chrome/Windows)), PII';


--
-- Name: COLUMN query_execution_2027_01.embedding_route; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution_2027_01.embedding_route IS 'API route surface (e.g. public, guest-embed, metabot, agent-api)';


--
-- Name: COLUMN query_execution_2027_01.metabase_version; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution_2027_01.metabase_version IS 'Metabase server version tag at time of insert';


--
-- Name: COLUMN query_execution_2027_01.embedding_client_identifier; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_execution_2027_01.embedding_client_identifier IS 'Identifier of the concrete embedding client (e.g. the data-app name) from the X-Metabase-Client-Identifier header';


--
-- Name: query_execution_2027_02; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.query_execution_2027_02 (
    id integer NOT NULL,
    hash bytea NOT NULL,
    started_at timestamp with time zone NOT NULL,
    running_time integer NOT NULL,
    result_rows integer NOT NULL,
    native boolean NOT NULL,
    context character varying(32),
    error text,
    executor_id integer,
    card_id integer,
    dashboard_id integer,
    pulse_id integer,
    database_id integer,
    cache_hit boolean,
    action_id integer,
    is_sandboxed boolean,
    cache_hash bytea,
    embedding_client character varying(254),
    embedding_sdk_version character varying(254),
    parameterized boolean,
    transform_id integer,
    lens_id character varying(254),
    lens_params text,
    auth_method character varying(32),
    tenant_id integer,
    is_impersonated boolean,
    is_db_routed boolean,
    parameters text,
    embedding_hostname character varying(512),
    embedding_path character varying(2048),
    user_agent character varying(512),
    ip_address character varying(45),
    sanitized_user_agent character varying(512),
    embedding_route character varying(64),
    metabase_version character varying(32),
    embedding_client_identifier character varying(254),
    sandbox_details text,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: query_execution_id_seq1; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.query_execution ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.query_execution_id_seq1
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    MAXVALUE 2147483647
    CACHE 1
);


--
-- Name: query_field; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.query_field (
    id integer NOT NULL,
    card_id integer NOT NULL,
    field_id integer,
    explicit_reference boolean DEFAULT true NOT NULL,
    "column" character varying(254) NOT NULL,
    "table" character varying(254),
    table_id integer,
    schema character varying(254),
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE query_field; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.query_field IS 'Fields used by a card''s query';


--
-- Name: COLUMN query_field.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_field.id IS 'PK';


--
-- Name: COLUMN query_field.card_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_field.card_id IS 'referenced card';


--
-- Name: COLUMN query_field.field_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_field.field_id IS 'referenced field';


--
-- Name: COLUMN query_field.explicit_reference; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_field.explicit_reference IS 'Is the Field referenced directly or via a wildcard';


--
-- Name: COLUMN query_field."column"; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_field."column" IS 'name of the table or card being referenced';


--
-- Name: COLUMN query_field."table"; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_field."table" IS 'name of the table or card being referenced';


--
-- Name: COLUMN query_field.table_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_field.table_id IS 'track the table directly, in case the field does not exist';


--
-- Name: COLUMN query_field.schema; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_field.schema IS 'name of the schema of the table being referenced';


--
-- Name: query_field_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.query_field ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.query_field_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: query_table; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.query_table (
    id integer NOT NULL,
    card_id integer NOT NULL,
    table_id integer,
    schema character varying(254),
    "table" character varying(254) NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE query_table; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.query_table IS 'Tables used by a card''s query';


--
-- Name: COLUMN query_table.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_table.id IS 'PK';


--
-- Name: COLUMN query_table.card_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_table.card_id IS 'referenced card';


--
-- Name: COLUMN query_table.table_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_table.table_id IS 'referenced field';


--
-- Name: COLUMN query_table.schema; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_table.schema IS 'name of the schema of the table being referenced';


--
-- Name: COLUMN query_table."table"; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.query_table."table" IS 'name of the table or card being referenced';


--
-- Name: query_table_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.query_table ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.query_table_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: queue_message_outbox; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.queue_message_outbox (
    id bigint NOT NULL,
    queue_name character varying(254) NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    payload text NOT NULL,
    publish_attempts integer DEFAULT 0 NOT NULL,
    next_attempt_at timestamp with time zone
)
WITH (autovacuum_vacuum_scale_factor='0.0', autovacuum_vacuum_threshold='50', autovacuum_analyze_scale_factor='0.0', autovacuum_analyze_threshold='50');


--
-- Name: TABLE queue_message_outbox; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.queue_message_outbox IS 'Transactional outbox for queue publishes. Rows are inserted inside the business transaction (before-commit) and handed to the queue backend after it commits, so a message is published iff the transaction that produced it commits. A recovery job republishes any rows a crash left behind.';


--
-- Name: COLUMN queue_message_outbox.queue_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.queue_message_outbox.queue_name IS 'The name of the queue this batch will be published to';


--
-- Name: COLUMN queue_message_outbox.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.queue_message_outbox.created_at IS 'The timestamp of when the row was written to the outbox';


--
-- Name: COLUMN queue_message_outbox.payload; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.queue_message_outbox.payload IS 'JSON-encoded payload (one stored batch)';


--
-- Name: COLUMN queue_message_outbox.publish_attempts; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.queue_message_outbox.publish_attempts IS 'Number of consecutive times the recovery sweep has failed to publish this row. Drives the exponential backoff between recovery attempts; the row is never dropped (it is retried until it publishes).';


--
-- Name: COLUMN queue_message_outbox.next_attempt_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.queue_message_outbox.next_attempt_at IS 'Earliest time the recovery sweep may retry this row after a failed publish (now + exponential backoff). Null until the first failure; until then the sweep gates on created_at instead.';


--
-- Name: queue_message_outbox_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.queue_message_outbox ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.queue_message_outbox_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: recent_views; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.recent_views (
    id integer NOT NULL,
    user_id integer NOT NULL,
    model character varying(16) NOT NULL,
    model_id integer NOT NULL,
    "timestamp" timestamp with time zone NOT NULL,
    context character varying(256) DEFAULT 'view'::character varying NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE recent_views; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.recent_views IS 'Used to store recently viewed objects for each user';


--
-- Name: COLUMN recent_views.user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.recent_views.user_id IS 'The user associated with this view';


--
-- Name: COLUMN recent_views.model; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.recent_views.model IS 'The name of the model that was viewed';


--
-- Name: COLUMN recent_views.model_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.recent_views.model_id IS 'The ID of the model that was viewed';


--
-- Name: COLUMN recent_views."timestamp"; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.recent_views."timestamp" IS 'The time a view was recorded';


--
-- Name: COLUMN recent_views.context; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.recent_views.context IS 'The contextual action that netted a recent view.';


--
-- Name: recent_views_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.recent_views ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.recent_views_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: remote_sync_object; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.remote_sync_object (
    id integer NOT NULL,
    entity_type character varying(254) NOT NULL,
    entity_id integer NOT NULL,
    yaml text,
    resources text,
    resource_blob_ids text,
    blob_id character varying(40),
    version character varying(254),
    stale integer DEFAULT 0 NOT NULL,
    fail_count integer DEFAULT 0 NOT NULL,
    terminal boolean DEFAULT false NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE remote_sync_object; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.remote_sync_object IS 'The serialized YAML of each entity, re-exported by a job once a write marks it stale';


--
-- Name: COLUMN remote_sync_object.entity_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_object.entity_type IS 'The model of the entity';


--
-- Name: COLUMN remote_sync_object.entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_object.entity_id IS 'The ID of the entity';


--
-- Name: COLUMN remote_sync_object.yaml; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_object.yaml IS 'The YAML the entity serializes to, null until the job exports it';


--
-- Name: COLUMN remote_sync_object.resources; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_object.resources IS 'The content of the resource files of the entity by their path, as JSON, null when it has none';


--
-- Name: COLUMN remote_sync_object.resource_blob_ids; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_object.resource_blob_ids IS 'The git blob ids of the resource files of the entity by their path, as JSON, null when it has none';


--
-- Name: COLUMN remote_sync_object.blob_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_object.blob_id IS 'The git blob id of the YAML, null until the job exports it';


--
-- Name: COLUMN remote_sync_object.version; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_object.version IS 'The Metabase version that exported the YAML; another version exports it again';


--
-- Name: COLUMN remote_sync_object.stale; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_object.stale IS 'How many writes changed the YAML of the entity since the job last exported it; the job exports it while above 0';


--
-- Name: COLUMN remote_sync_object.fail_count; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_object.fail_count IS 'How many times in a row the job failed to export the entity since a write changed it';


--
-- Name: COLUMN remote_sync_object.terminal; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_object.terminal IS 'True when the job gave up on the entity after its failures, until a write changes it';


--
-- Name: COLUMN remote_sync_object.worktree_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_object.worktree_id IS 'The remote sync worktree of the row, the default one (1) for the main app';


--
-- Name: remote_sync_object_for_downgrade; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.remote_sync_object_for_downgrade (
    id integer NOT NULL,
    model_type character varying(32) NOT NULL,
    model_id integer NOT NULL,
    status character varying(32) NOT NULL,
    status_changed_at timestamp with time zone NOT NULL,
    model_name character varying(255) NOT NULL,
    model_collection_id integer,
    model_display character varying(50),
    model_table_id integer,
    model_table_name character varying(255),
    file_path text,
    content_hash text
);


--
-- Name: TABLE remote_sync_object_for_downgrade; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.remote_sync_object_for_downgrade IS 'Track remote sync objects';


--
-- Name: COLUMN remote_sync_object_for_downgrade.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_object_for_downgrade.id IS 'Primary key identifier for remote-sync objects';


--
-- Name: COLUMN remote_sync_object_for_downgrade.model_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_object_for_downgrade.model_type IS 'Type of model';


--
-- Name: COLUMN remote_sync_object_for_downgrade.model_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_object_for_downgrade.model_id IS 'ID of the model';


--
-- Name: COLUMN remote_sync_object_for_downgrade.status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_object_for_downgrade.status IS 'Status of the object';


--
-- Name: COLUMN remote_sync_object_for_downgrade.status_changed_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_object_for_downgrade.status_changed_at IS 'When the status changed';


--
-- Name: COLUMN remote_sync_object_for_downgrade.model_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_object_for_downgrade.model_name IS 'Copy of the name from the object being sync''ed';


--
-- Name: COLUMN remote_sync_object_for_downgrade.model_collection_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_object_for_downgrade.model_collection_id IS 'Copy of the collection from the object being sync''ed';


--
-- Name: COLUMN remote_sync_object_for_downgrade.model_display; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_object_for_downgrade.model_display IS 'Copy of the display field from the object being sync''ed';


--
-- Name: COLUMN remote_sync_object_for_downgrade.model_table_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_object_for_downgrade.model_table_id IS 'Parent table ID for Field/Segment/Table models';


--
-- Name: COLUMN remote_sync_object_for_downgrade.model_table_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_object_for_downgrade.model_table_name IS 'Parent table name for Field/Segment/Table models';


--
-- Name: COLUMN remote_sync_object_for_downgrade.file_path; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_object_for_downgrade.file_path IS 'Repo-relative path of this entity''s serialized file as of the last export; used to resolve old paths for incremental renames/deletes';


--
-- Name: COLUMN remote_sync_object_for_downgrade.content_hash; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_object_for_downgrade.content_hash IS 'SHA-256 (hex) of this entity''s serialized YAML as of the last sync or null for no last sync.';


--
-- Name: remote_sync_object_for_downgrade_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.remote_sync_object_for_downgrade ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.remote_sync_object_for_downgrade_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: remote_sync_object_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.remote_sync_object ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.remote_sync_object_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: remote_sync_task; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.remote_sync_task (
    id integer NOT NULL,
    sync_task_type character varying(24) NOT NULL,
    progress double precision,
    cancelled boolean DEFAULT false NOT NULL,
    started_at timestamp with time zone DEFAULT now() NOT NULL,
    ended_at timestamp with time zone,
    last_progress_report_at timestamp with time zone DEFAULT now() NOT NULL,
    initiated_by integer,
    error_message text,
    version character varying(50),
    conflicts text,
    outcome text,
    last_heartbeat_at timestamp with time zone,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE remote_sync_task; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.remote_sync_task IS 'Table to track remote sync tasks and their progress';


--
-- Name: COLUMN remote_sync_task.sync_task_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_task.sync_task_type IS 'Type of the sync task';


--
-- Name: COLUMN remote_sync_task.progress; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_task.progress IS 'Progress percentage of the sync task (0.0 to 1.0)';


--
-- Name: COLUMN remote_sync_task.cancelled; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_task.cancelled IS 'Whether the sync task was cancelled';


--
-- Name: COLUMN remote_sync_task.started_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_task.started_at IS 'Timestamp when the sync task started';


--
-- Name: COLUMN remote_sync_task.ended_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_task.ended_at IS 'Timestamp when the sync task ended';


--
-- Name: COLUMN remote_sync_task.last_progress_report_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_task.last_progress_report_at IS 'Timestamp of the last progress update';


--
-- Name: COLUMN remote_sync_task.initiated_by; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_task.initiated_by IS 'ID of the user who initiated the sync task';


--
-- Name: COLUMN remote_sync_task.error_message; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_task.error_message IS 'error message if this task failed';


--
-- Name: COLUMN remote_sync_task.version; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_task.version IS 'Version that was imported or exported (ex the Git SHA)';


--
-- Name: COLUMN remote_sync_task.conflicts; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_task.conflicts IS 'JSON serialized list of conflicts detected during import';


--
-- Name: COLUMN remote_sync_task.outcome; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_task.outcome IS 'JSON describing the task outcome (kind plus counts/branch), rendered to a localized confirmation message in the UI';


--
-- Name: COLUMN remote_sync_task.last_heartbeat_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_task.last_heartbeat_at IS 'Heartbeat timestamp stamped periodically while the task runs; a stale value means the owning process died. Null before the first beat.';


--
-- Name: remote_sync_task_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.remote_sync_task ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.remote_sync_task_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: remote_sync_worktree; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.remote_sync_worktree (
    id integer NOT NULL,
    branch character varying(254) NOT NULL,
    is_default boolean DEFAULT false NOT NULL,
    creator_id integer,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: TABLE remote_sync_worktree; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.remote_sync_worktree IS 'A checkout of a remote sync branch whose content lives in the same tables as the main app';


--
-- Name: COLUMN remote_sync_worktree.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_worktree.id IS 'Unique ID';


--
-- Name: COLUMN remote_sync_worktree.branch; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_worktree.branch IS 'The remote sync branch the worktree checks out, empty for the default worktree';


--
-- Name: COLUMN remote_sync_worktree.is_default; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_worktree.is_default IS 'Whether this is the default worktree, the main app';


--
-- Name: COLUMN remote_sync_worktree.creator_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_worktree.creator_id IS 'The user who created the worktree';


--
-- Name: COLUMN remote_sync_worktree.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_worktree.created_at IS 'The timestamp of when the worktree was created';


--
-- Name: COLUMN remote_sync_worktree.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_worktree.updated_at IS 'The timestamp of when the worktree was last updated';


--
-- Name: remote_sync_worktree_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.remote_sync_worktree ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.remote_sync_worktree_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: remote_sync_worktree_user; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.remote_sync_worktree_user (
    id integer NOT NULL,
    worktree_id integer NOT NULL,
    user_id integer NOT NULL
);


--
-- Name: TABLE remote_sync_worktree_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.remote_sync_worktree_user IS 'The worktree other than the default one a user has checked out, at most one per user';


--
-- Name: COLUMN remote_sync_worktree_user.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_worktree_user.id IS 'Unique ID';


--
-- Name: COLUMN remote_sync_worktree_user.worktree_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_worktree_user.worktree_id IS 'The worktree the user has checked out';


--
-- Name: COLUMN remote_sync_worktree_user.user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.remote_sync_worktree_user.user_id IS 'The user';


--
-- Name: remote_sync_worktree_user_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.remote_sync_worktree_user ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.remote_sync_worktree_user_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: report_card; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.report_card (
    id integer NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    name character varying(254) NOT NULL,
    description text,
    display character varying(254) NOT NULL,
    dataset_query text NOT NULL,
    visualization_settings text NOT NULL,
    creator_id integer NOT NULL,
    database_id integer NOT NULL,
    table_id integer,
    query_type character varying(16),
    archived boolean DEFAULT false NOT NULL,
    collection_id integer,
    public_uuid character varying(254),
    made_public_by_id integer,
    enable_embedding boolean DEFAULT false NOT NULL,
    embedding_params text,
    cache_ttl integer,
    result_metadata text,
    collection_position smallint,
    entity_id character(21) NOT NULL COLLATE pg_catalog."C",
    parameters text,
    parameter_mappings text,
    metabase_version character varying(100),
    type character varying(16) DEFAULT 'question'::character varying NOT NULL,
    initially_published_at timestamp with time zone,
    cache_invalidated_at timestamp with time zone,
    last_used_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    view_count integer DEFAULT 0 NOT NULL,
    archived_directly boolean DEFAULT false NOT NULL,
    dataset_query_metrics_v2_migration_backup text,
    source_card_id integer,
    dashboard_id integer,
    card_schema integer DEFAULT 20 NOT NULL,
    document_id integer,
    legacy_query text,
    embedding_type character varying(50),
    public_uuid_prefix character varying(36),
    dimensions text,
    dimension_mappings text,
    metabot_conversation_id character varying(36),
    metabot_chart_id character varying(36),
    worktree_id integer DEFAULT 1 NOT NULL,
    curated_dimensions text
);


--
-- Name: COLUMN report_card.metabase_version; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.report_card.metabase_version IS 'Metabase version used to create the card.';


--
-- Name: COLUMN report_card.type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.report_card.type IS 'The type of card, could be ''question'', ''model'', ''metric''';


--
-- Name: COLUMN report_card.initially_published_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.report_card.initially_published_at IS 'The timestamp when the card was first published in a static embed';


--
-- Name: COLUMN report_card.cache_invalidated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.report_card.cache_invalidated_at IS 'An invalidation time that can supersede cache_config.invalidated_at';


--
-- Name: COLUMN report_card.last_used_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.report_card.last_used_at IS 'The timestamp of when the card is last used';


--
-- Name: COLUMN report_card.view_count; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.report_card.view_count IS 'Keeps a running count of card views';


--
-- Name: COLUMN report_card.archived_directly; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.report_card.archived_directly IS 'Was this thing trashed directly';


--
-- Name: COLUMN report_card.dataset_query_metrics_v2_migration_backup; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.report_card.dataset_query_metrics_v2_migration_backup IS 'The copy of dataset_query before the metrics v2 migration';


--
-- Name: COLUMN report_card.source_card_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.report_card.source_card_id IS 'The ID of the model or question this card is based on';


--
-- Name: COLUMN report_card.dashboard_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.report_card.dashboard_id IS 'The dashboard that owns the card, if it is a dashboard-internal card.';


--
-- Name: COLUMN report_card.card_schema; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.report_card.card_schema IS 'Arbitrary revision number for how we store queries in report_card';


--
-- Name: COLUMN report_card.document_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.report_card.document_id IS 'Associates cards with a particular document';


--
-- Name: COLUMN report_card.legacy_query; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.report_card.legacy_query IS 'Legacy MBQL version of the query (serialized as JSON) for existing Cards created before v57, to support rollbacks to v56. This column should be removed in v58.';


--
-- Name: COLUMN report_card.embedding_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.report_card.embedding_type IS 'The type of embedding for this card';


--
-- Name: COLUMN report_card.public_uuid_prefix; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.report_card.public_uuid_prefix IS 'Plaintext leading characters of public_uuid, used as an indexed narrowing key for public-link lookups.';


--
-- Name: COLUMN report_card.dimensions; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.report_card.dimensions IS 'JSON array of persisted dimension definitions (id, display-name, types)';


--
-- Name: COLUMN report_card.dimension_mappings; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.report_card.dimension_mappings IS 'JSON array of dimension-to-field mappings (dimension-id, target, table-id)';


--
-- Name: COLUMN report_card.metabot_conversation_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.report_card.metabot_conversation_id IS 'The Metabot conversation this card was saved from; NULL when not AI-generated or after the conversation is trimmed';


--
-- Name: COLUMN report_card.metabot_chart_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.report_card.metabot_chart_id IS 'The generated chart id within the Metabot conversation this card was saved from; used to match the card back to its inline chart';


--
-- Name: COLUMN report_card.curated_dimensions; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.report_card.curated_dimensions IS 'JSON array of the dimensions curated for a Metric, each naming its column; NULL when not curated';


--
-- Name: report_card_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.report_card ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.report_card_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: report_cardfavorite; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.report_cardfavorite (
    id integer NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    card_id integer NOT NULL,
    owner_id integer NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: report_cardfavorite_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.report_cardfavorite ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.report_cardfavorite_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: report_dashboard; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.report_dashboard (
    id integer NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    name character varying(254) NOT NULL,
    description text,
    creator_id integer NOT NULL,
    parameters text NOT NULL,
    points_of_interest text,
    caveats text,
    show_in_getting_started boolean DEFAULT false NOT NULL,
    public_uuid character varying(254),
    made_public_by_id integer,
    enable_embedding boolean DEFAULT false NOT NULL,
    embedding_params text,
    archived boolean DEFAULT false NOT NULL,
    "position" integer,
    collection_id integer,
    collection_position smallint,
    cache_ttl integer,
    entity_id character(21) NOT NULL COLLATE pg_catalog."C",
    auto_apply_filters boolean DEFAULT true NOT NULL,
    width character varying(16) DEFAULT 'fixed'::character varying NOT NULL,
    initially_published_at timestamp with time zone,
    view_count integer DEFAULT 0 NOT NULL,
    archived_directly boolean DEFAULT false NOT NULL,
    last_viewed_at timestamp with time zone DEFAULT now() NOT NULL,
    embedding_type character varying(50),
    public_uuid_prefix character varying(36),
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: COLUMN report_dashboard.auto_apply_filters; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.report_dashboard.auto_apply_filters IS 'Whether or not to auto-apply filters on a dashboard';


--
-- Name: COLUMN report_dashboard.width; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.report_dashboard.width IS 'The value of the dashboard''s width setting can be fixed or full. New dashboards will be set to fixed';


--
-- Name: COLUMN report_dashboard.initially_published_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.report_dashboard.initially_published_at IS 'The timestamp when the dashboard was first published in a static embed';


--
-- Name: COLUMN report_dashboard.view_count; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.report_dashboard.view_count IS 'Keeps a running count of dashboard views';


--
-- Name: COLUMN report_dashboard.archived_directly; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.report_dashboard.archived_directly IS 'Was this thing trashed directly';


--
-- Name: COLUMN report_dashboard.last_viewed_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.report_dashboard.last_viewed_at IS 'Timestamp of when this dashboard was last viewed';


--
-- Name: COLUMN report_dashboard.embedding_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.report_dashboard.embedding_type IS 'The type of embedding for this dashboard';


--
-- Name: COLUMN report_dashboard.public_uuid_prefix; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.report_dashboard.public_uuid_prefix IS 'Plaintext leading characters of public_uuid, used as an indexed narrowing key for public-link lookups.';


--
-- Name: report_dashboard_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.report_dashboard ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.report_dashboard_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: report_dashboardcard; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.report_dashboardcard (
    id integer NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    size_x integer NOT NULL,
    size_y integer NOT NULL,
    "row" integer NOT NULL,
    col integer NOT NULL,
    card_id integer,
    dashboard_id integer NOT NULL,
    parameter_mappings text NOT NULL,
    visualization_settings text NOT NULL,
    entity_id character(21) NOT NULL COLLATE pg_catalog."C",
    action_id integer,
    dashboard_tab_id integer,
    inline_parameters text,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: COLUMN report_dashboardcard.action_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.report_dashboardcard.action_id IS 'The related action';


--
-- Name: COLUMN report_dashboardcard.dashboard_tab_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.report_dashboardcard.dashboard_tab_id IS 'The referenced tab id that dashcard is on, it''s nullable for dashboard with no tab';


--
-- Name: COLUMN report_dashboardcard.inline_parameters; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.report_dashboardcard.inline_parameters IS 'JSON array of parameter IDs that should be displayed inline with this card';


--
-- Name: report_dashboardcard_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.report_dashboardcard ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.report_dashboardcard_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: result_metadata_status; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.result_metadata_status (
    id integer NOT NULL,
    entity_type character varying(254) NOT NULL,
    entity_id integer NOT NULL,
    stale integer DEFAULT 0 NOT NULL,
    fail_count integer DEFAULT 0 NOT NULL,
    terminal boolean DEFAULT false NOT NULL,
    analysis_version integer NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE result_metadata_status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.result_metadata_status IS 'Whether the result metadata of each MBQL card is to be re-derived';


--
-- Name: COLUMN result_metadata_status.entity_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.result_metadata_status.entity_type IS 'The type of the entity';


--
-- Name: COLUMN result_metadata_status.entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.result_metadata_status.entity_id IS 'The ID of the entity';


--
-- Name: COLUMN result_metadata_status.stale; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.result_metadata_status.stale IS 'How many writes changed what the job reads for the entity since the job last read it; the job processes it while above 0';


--
-- Name: COLUMN result_metadata_status.fail_count; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.result_metadata_status.fail_count IS 'How many times in a row the job failed to process the entity since a write changed it';


--
-- Name: COLUMN result_metadata_status.terminal; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.result_metadata_status.terminal IS 'True when the job gave up on the entity after its failures, until a write changes it';


--
-- Name: COLUMN result_metadata_status.analysis_version; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.result_metadata_status.analysis_version IS 'The version of the result metadata logic that last processed the card';


--
-- Name: result_metadata_status_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.result_metadata_status ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.result_metadata_status_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: revision; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.revision (
    id integer NOT NULL,
    model character varying(16) NOT NULL,
    model_id integer NOT NULL,
    user_id integer NOT NULL,
    "timestamp" timestamp with time zone NOT NULL,
    object text NOT NULL,
    is_reversion boolean DEFAULT false NOT NULL,
    is_creation boolean DEFAULT false NOT NULL,
    message text,
    most_recent boolean DEFAULT false NOT NULL,
    metabase_version character varying(100),
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: COLUMN revision.most_recent; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.revision.most_recent IS 'Whether a revision is the most recent one';


--
-- Name: COLUMN revision.metabase_version; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.revision.metabase_version IS 'Metabase version used to create the revision.';


--
-- Name: revision_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.revision ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.revision_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: search_index____6zxorjy2s_yr694hmzp; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.search_index____6zxorjy2s_yr694hmzp (
    id bigint NOT NULL,
    search_vector tsvector NOT NULL,
    with_native_query_vector tsvector NOT NULL,
    model character varying(32) NOT NULL,
    display_data text NOT NULL,
    legacy_input text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    archived boolean DEFAULT false NOT NULL,
    model_updated_at timestamp with time zone,
    collection_type text,
    is_published boolean,
    pinned boolean,
    collection_id integer,
    official_collection boolean,
    name text NOT NULL,
    data_authority text,
    source_type text,
    curated boolean,
    exploration_id integer,
    last_edited_at timestamp with time zone,
    dashboardcard_count integer,
    collection_location text,
    dashboard_id integer,
    data_layer text,
    last_editor_id integer,
    model_id text,
    display_type text,
    last_viewed_at timestamp with time zone,
    database_id integer,
    creator_id integer,
    root_collection_type text,
    is_remote_synced boolean,
    view_count integer,
    model_created_at timestamp with time zone,
    verified boolean
);


--
-- Name: search_index____6zxorjy2s_yr694hmzp_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.search_index____6zxorjy2s_yr694hmzp ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.search_index____6zxorjy2s_yr694hmzp_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: search_index__pnxubv9qbn6dlxffdjifk; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.search_index__pnxubv9qbn6dlxffdjifk (
    id bigint NOT NULL,
    search_vector tsvector NOT NULL,
    with_native_query_vector tsvector NOT NULL,
    model character varying(32) NOT NULL,
    display_data text NOT NULL,
    legacy_input text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    archived boolean DEFAULT false NOT NULL,
    model_updated_at timestamp with time zone,
    collection_type text,
    is_published boolean,
    pinned boolean,
    collection_id integer,
    official_collection boolean,
    name text NOT NULL,
    data_authority text,
    source_type text,
    curated boolean,
    exploration_id integer,
    last_edited_at timestamp with time zone,
    dashboardcard_count integer,
    collection_location text,
    dashboard_id integer,
    data_layer text,
    last_editor_id integer,
    model_id text,
    display_type text,
    last_viewed_at timestamp with time zone,
    database_id integer,
    creator_id integer,
    root_collection_type text,
    is_remote_synced boolean,
    view_count integer,
    model_created_at timestamp with time zone,
    verified boolean
);


--
-- Name: search_index__pnxubv9qbn6dlxffdjifk_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.search_index__pnxubv9qbn6dlxffdjifk ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.search_index__pnxubv9qbn6dlxffdjifk_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: search_index_metadata; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.search_index_metadata (
    id integer NOT NULL,
    engine character varying(64) NOT NULL,
    version character varying(254) NOT NULL,
    index_name character varying(254) NOT NULL,
    status character varying(32),
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    lang_code character varying(10) DEFAULT 'en'::character varying NOT NULL
);


--
-- Name: TABLE search_index_metadata; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.search_index_metadata IS 'Each entry corresponds to some queryable index, and contains metadata about it.';


--
-- Name: COLUMN search_index_metadata.engine; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.search_index_metadata.engine IS 'The kind of search engine which this index belongs to.';


--
-- Name: COLUMN search_index_metadata.version; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.search_index_metadata.version IS 'Used to determine metabase compatibility. Format may depend on engine in future.';


--
-- Name: COLUMN search_index_metadata.index_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.search_index_metadata.index_name IS 'The name by which the given engine refers to this particular index, e.g. table name.';


--
-- Name: COLUMN search_index_metadata.status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.search_index_metadata.status IS 'One of ''pending'', ''active'', or ''retired''';


--
-- Name: COLUMN search_index_metadata.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.search_index_metadata.created_at IS 'The timestamp of when the index was created';


--
-- Name: COLUMN search_index_metadata.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.search_index_metadata.updated_at IS 'The timestamp of when the index status was updated';


--
-- Name: COLUMN search_index_metadata.lang_code; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.search_index_metadata.lang_code IS 'Language code the data in the index is in';


--
-- Name: search_index_metadata_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.search_index_metadata ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.search_index_metadata_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: secret; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.secret (
    id integer NOT NULL,
    version integer DEFAULT 1 NOT NULL,
    creator_id integer,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone,
    name character varying(254) NOT NULL,
    kind character varying(254) NOT NULL,
    source character varying(254),
    value bytea NOT NULL
);


--
-- Name: secret_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.secret ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.secret_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: security_advisory; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.security_advisory (
    id integer NOT NULL,
    advisory_id character varying(255) NOT NULL,
    severity character varying(32) NOT NULL,
    title character varying(255) NOT NULL,
    description text NOT NULL,
    advisory_url character varying(2048),
    remediation text NOT NULL,
    affected_versions text NOT NULL,
    matching_query text,
    published_at timestamp with time zone NOT NULL,
    fetched_at timestamp with time zone DEFAULT now() NOT NULL,
    match_status character varying(32) NOT NULL,
    last_evaluated_at timestamp with time zone,
    acknowledged_by integer,
    acknowledged_at timestamp with time zone,
    last_notified_at timestamp with time zone,
    updated_at timestamp with time zone NOT NULL,
    download_jar_urls text
);


--
-- Name: TABLE security_advisory; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.security_advisory IS 'Stores security advisories fetched from the advisory feed';


--
-- Name: COLUMN security_advisory.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.security_advisory.id IS 'Auto-incrementing primary key';


--
-- Name: COLUMN security_advisory.advisory_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.security_advisory.advisory_id IS 'Unique advisory identifier (e.g. SC-2026-001)';


--
-- Name: COLUMN security_advisory.severity; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.security_advisory.severity IS 'Severity level: critical, high, medium, or low';


--
-- Name: COLUMN security_advisory.title; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.security_advisory.title IS 'Human-readable advisory title';


--
-- Name: COLUMN security_advisory.description; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.security_advisory.description IS 'Short summary of the advisory';


--
-- Name: COLUMN security_advisory.advisory_url; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.security_advisory.advisory_url IS 'Link to the full advisory';


--
-- Name: COLUMN security_advisory.remediation; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.security_advisory.remediation IS 'Remediation instructions';


--
-- Name: COLUMN security_advisory.affected_versions; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.security_advisory.affected_versions IS 'JSON array of {min, fixed} version ranges';


--
-- Name: COLUMN security_advisory.matching_query; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.security_advisory.matching_query IS 'JSON HoneySQL query keyed by dialect (null = affects all instances)';


--
-- Name: COLUMN security_advisory.published_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.security_advisory.published_at IS 'When the advisory was published';


--
-- Name: COLUMN security_advisory.fetched_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.security_advisory.fetched_at IS 'When Metabase fetched this advisory';


--
-- Name: COLUMN security_advisory.match_status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.security_advisory.match_status IS 'Status: active, resolved, not_affected, or error';


--
-- Name: COLUMN security_advisory.last_evaluated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.security_advisory.last_evaluated_at IS 'Last time the matching query was evaluated';


--
-- Name: COLUMN security_advisory.acknowledged_by; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.security_advisory.acknowledged_by IS 'FK to core_user.id — admin who acknowledged the advisory';


--
-- Name: COLUMN security_advisory.acknowledged_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.security_advisory.acknowledged_at IS 'When the advisory was acknowledged';


--
-- Name: COLUMN security_advisory.last_notified_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.security_advisory.last_notified_at IS 'When the last notification was sent for this advisory';


--
-- Name: COLUMN security_advisory.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.security_advisory.updated_at IS 'When the advisory was last updated upstream (used as sync cursor)';


--
-- Name: COLUMN security_advisory.download_jar_urls; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.security_advisory.download_jar_urls IS 'JSON array of {version, url} downloadable JARs';


--
-- Name: security_advisory_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.security_advisory ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.security_advisory_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: segment; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.segment (
    id integer NOT NULL,
    table_id integer NOT NULL,
    creator_id integer NOT NULL,
    name character varying(254) NOT NULL,
    description text,
    archived boolean DEFAULT false NOT NULL,
    definition text NOT NULL,
    created_at timestamp with time zone NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    points_of_interest text,
    caveats text,
    show_in_getting_started boolean DEFAULT false NOT NULL,
    entity_id character(21) NOT NULL COLLATE pg_catalog."C",
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: segment_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.segment ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.segment_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: segment_test; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.segment_test (
    id integer NOT NULL,
    entity_id character(21) NOT NULL COLLATE pg_catalog."C",
    segment_id integer NOT NULL,
    creator_id integer NOT NULL,
    name text NOT NULL,
    description text,
    inputs text NOT NULL,
    expectations text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    now timestamp with time zone,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE segment_test; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.segment_test IS 'A test of a segment, with fixture inputs and expectations on the rows it selects';


--
-- Name: COLUMN segment_test.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.segment_test.id IS 'Unique ID';


--
-- Name: COLUMN segment_test.entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.segment_test.entity_id IS 'NanoID for serdes';


--
-- Name: COLUMN segment_test.segment_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.segment_test.segment_id IS 'The segment under test';


--
-- Name: COLUMN segment_test.creator_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.segment_test.creator_id IS 'The user who created the test';


--
-- Name: COLUMN segment_test.name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.segment_test.name IS 'The name of the test';


--
-- Name: COLUMN segment_test.description; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.segment_test.description IS 'A description of the test';


--
-- Name: COLUMN segment_test.inputs; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.segment_test.inputs IS 'JSON array of the input tables replaced with fixture data';


--
-- Name: COLUMN segment_test.expectations; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.segment_test.expectations IS 'JSON array of the expectations checked against the rows the segment selects';


--
-- Name: COLUMN segment_test.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.segment_test.created_at IS 'The timestamp this test was created';


--
-- Name: COLUMN segment_test.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.segment_test.updated_at IS 'The timestamp this test was last updated';


--
-- Name: COLUMN segment_test.now; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.segment_test.now IS 'The moment the segment reads as the current time when the test compiles it, or null for the real clock';


--
-- Name: segment_test_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.segment_test ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.segment_test_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: semantic_search_token_tracking; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.semantic_search_token_tracking (
    id integer NOT NULL,
    model_name character varying(256) NOT NULL,
    request_type character varying(32),
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    total_tokens integer NOT NULL
);


--
-- Name: TABLE semantic_search_token_tracking; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.semantic_search_token_tracking IS 'Token usage tracking info for semantic search';


--
-- Name: COLUMN semantic_search_token_tracking.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.semantic_search_token_tracking.id IS 'Unique ID of a request';


--
-- Name: COLUMN semantic_search_token_tracking.model_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.semantic_search_token_tracking.model_name IS 'Name of model used for embeddings generation';


--
-- Name: COLUMN semantic_search_token_tracking.request_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.semantic_search_token_tracking.request_type IS 'Type of request, possibly index or query';


--
-- Name: COLUMN semantic_search_token_tracking.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.semantic_search_token_tracking.created_at IS 'Datetime of insertion';


--
-- Name: COLUMN semantic_search_token_tracking.total_tokens; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.semantic_search_token_tracking.total_tokens IS 'Total tokens value as per OpenAI compatible API';


--
-- Name: semantic_search_token_tracking_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.semantic_search_token_tracking ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.semantic_search_token_tracking_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: sequences; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sequences (
    name character varying(50) NOT NULL,
    next_val bigint NOT NULL
);


--
-- Name: TABLE sequences; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.sequences IS 'A table for generating atomic sequence numbers';


--
-- Name: COLUMN sequences.name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sequences.name IS 'The name of the sequence';


--
-- Name: COLUMN sequences.next_val; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sequences.next_val IS 'The next value in this sequence';


--
-- Name: setting; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.setting (
    key character varying(254) NOT NULL,
    value text NOT NULL,
    value_with_aad text
);


--
-- Name: COLUMN setting.value_with_aad; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.setting.value_with_aad IS 'The setting''s value, encrypted under additional authenticated data naming the setting';


--
-- Name: source_dimension_daily; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.source_dimension_daily (
    id integer NOT NULL,
    source_type character varying(254) NOT NULL,
    source_id integer NOT NULL,
    ownership_mode character varying(254) NOT NULL,
    field_id integer NOT NULL,
    temporal_unit character varying(254),
    binning text,
    bucket_date date NOT NULL,
    count integer NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE source_dimension_daily; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.source_dimension_daily IS 'Daily source-scoped dimension usage rollups';


--
-- Name: COLUMN source_dimension_daily.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_dimension_daily.id IS 'Surrogate primary key';


--
-- Name: COLUMN source_dimension_daily.source_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_dimension_daily.source_type IS 'Owning source kind for the dimension fact';


--
-- Name: COLUMN source_dimension_daily.source_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_dimension_daily.source_id IS 'Owning table or card ID for the dimension fact';


--
-- Name: COLUMN source_dimension_daily.ownership_mode; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_dimension_daily.ownership_mode IS 'Ownership attribution mode for the dimension fact';


--
-- Name: COLUMN source_dimension_daily.field_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_dimension_daily.field_id IS 'Breakout field referenced by the dimension fact';


--
-- Name: COLUMN source_dimension_daily.temporal_unit; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_dimension_daily.temporal_unit IS 'Temporal bucketing unit for temporal breakouts when applicable';


--
-- Name: COLUMN source_dimension_daily.binning; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_dimension_daily.binning IS 'Canonical serialized binning configuration when applicable';


--
-- Name: COLUMN source_dimension_daily.bucket_date; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_dimension_daily.bucket_date IS 'UTC day covered by the rollup row';


--
-- Name: COLUMN source_dimension_daily.count; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_dimension_daily.count IS 'Number of observations for this fact on the bucket day';


--
-- Name: source_dimension_daily_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.source_dimension_daily ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.source_dimension_daily_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: source_dimension_profile_daily; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.source_dimension_profile_daily (
    id integer NOT NULL,
    source_type character varying(254) NOT NULL,
    source_id integer NOT NULL,
    field_id integer NOT NULL,
    source_basis character varying(254) NOT NULL,
    observation_type character varying(254) NOT NULL,
    observation_value text,
    bucket_date date NOT NULL,
    count integer NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE source_dimension_profile_daily; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.source_dimension_profile_daily IS 'Daily source-scoped dimension profile observations';


--
-- Name: COLUMN source_dimension_profile_daily.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_dimension_profile_daily.id IS 'Surrogate primary key';


--
-- Name: COLUMN source_dimension_profile_daily.source_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_dimension_profile_daily.source_type IS 'Owning source kind for the profiled dimension';


--
-- Name: COLUMN source_dimension_profile_daily.source_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_dimension_profile_daily.source_id IS 'Owning table or card ID for the profiled dimension';


--
-- Name: COLUMN source_dimension_profile_daily.field_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_dimension_profile_daily.field_id IS 'Field being profiled';


--
-- Name: COLUMN source_dimension_profile_daily.source_basis; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_dimension_profile_daily.source_basis IS 'Provenance of the profile signal such as fingerprint';


--
-- Name: COLUMN source_dimension_profile_daily.observation_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_dimension_profile_daily.observation_type IS 'Kind of profile observation such as single-value or all-null';


--
-- Name: COLUMN source_dimension_profile_daily.observation_value; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_dimension_profile_daily.observation_value IS 'Optional serialized value associated with the profile observation';


--
-- Name: COLUMN source_dimension_profile_daily.bucket_date; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_dimension_profile_daily.bucket_date IS 'UTC day when the profile observation was recorded';


--
-- Name: COLUMN source_dimension_profile_daily.count; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_dimension_profile_daily.count IS 'Number of times the observation was recorded on the bucket day';


--
-- Name: source_dimension_profile_daily_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.source_dimension_profile_daily ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.source_dimension_profile_daily_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: source_metric_daily; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.source_metric_daily (
    id integer NOT NULL,
    source_type character varying(254),
    source_id integer,
    ownership_mode character varying(254) NOT NULL,
    agg_type character varying(254) NOT NULL,
    agg_field_id integer,
    temporal_field_id integer,
    temporal_unit character varying(254),
    bucket_date date NOT NULL,
    count integer NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE source_metric_daily; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.source_metric_daily IS 'Daily source-scoped metric usage rollups';


--
-- Name: COLUMN source_metric_daily.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_metric_daily.id IS 'Surrogate primary key';


--
-- Name: COLUMN source_metric_daily.source_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_metric_daily.source_type IS 'Owning source kind for direct or projected facts, or null for canonical mixed facts';


--
-- Name: COLUMN source_metric_daily.source_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_metric_daily.source_id IS 'Owning table or card ID for direct or projected facts, or null for canonical mixed facts';


--
-- Name: COLUMN source_metric_daily.ownership_mode; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_metric_daily.ownership_mode IS 'Ownership attribution mode such as direct, projected, or mixed';


--
-- Name: COLUMN source_metric_daily.agg_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_metric_daily.agg_type IS 'Aggregation operator for the metric fact';


--
-- Name: COLUMN source_metric_daily.agg_field_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_metric_daily.agg_field_id IS 'Aggregated field referenced by the metric fact when applicable';


--
-- Name: COLUMN source_metric_daily.temporal_field_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_metric_daily.temporal_field_id IS 'Breakout field supplying temporal context for the metric fact when applicable';


--
-- Name: COLUMN source_metric_daily.temporal_unit; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_metric_daily.temporal_unit IS 'Temporal bucketing unit associated with the metric fact when applicable';


--
-- Name: COLUMN source_metric_daily.bucket_date; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_metric_daily.bucket_date IS 'UTC day covered by the rollup row';


--
-- Name: COLUMN source_metric_daily.count; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_metric_daily.count IS 'Number of observations for this fact on the bucket day';


--
-- Name: source_metric_daily_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.source_metric_daily ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.source_metric_daily_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: source_replacement_run; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.source_replacement_run (
    id integer NOT NULL,
    source_entity_type character varying(50) NOT NULL,
    source_entity_id integer NOT NULL,
    target_entity_type character varying(50) NOT NULL,
    target_entity_id integer NOT NULL,
    status character varying(50) NOT NULL,
    is_active boolean,
    progress double precision,
    message text,
    user_id integer,
    start_time timestamp with time zone DEFAULT now() NOT NULL,
    end_time timestamp with time zone,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE source_replacement_run; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.source_replacement_run IS 'Table to track source replacement executions and their status';


--
-- Name: COLUMN source_replacement_run.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_replacement_run.id IS 'Unique ID';


--
-- Name: COLUMN source_replacement_run.source_entity_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_replacement_run.source_entity_type IS 'Type of the source entity (card or table)';


--
-- Name: COLUMN source_replacement_run.source_entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_replacement_run.source_entity_id IS 'ID of the source entity';


--
-- Name: COLUMN source_replacement_run.target_entity_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_replacement_run.target_entity_type IS 'Type of the target entity (card or table)';


--
-- Name: COLUMN source_replacement_run.target_entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_replacement_run.target_entity_id IS 'ID of the target entity';


--
-- Name: COLUMN source_replacement_run.status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_replacement_run.status IS 'Current status (started, succeeded, failed, canceled, timeout)';


--
-- Name: COLUMN source_replacement_run.is_active; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_replacement_run.is_active IS 'True only for currently running replacements, null for completed';


--
-- Name: COLUMN source_replacement_run.progress; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_replacement_run.progress IS 'Progress from 0.0 to 1.0';


--
-- Name: COLUMN source_replacement_run.message; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_replacement_run.message IS 'Human-readable message; may contain error info';


--
-- Name: COLUMN source_replacement_run.user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_replacement_run.user_id IS 'User who initiated the replacement';


--
-- Name: COLUMN source_replacement_run.start_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_replacement_run.start_time IS 'When the replacement started';


--
-- Name: COLUMN source_replacement_run.end_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_replacement_run.end_time IS 'When the replacement completed (null if still running)';


--
-- Name: source_replacement_run_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.source_replacement_run ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.source_replacement_run_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: source_segment_composite_daily; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.source_segment_composite_daily (
    id integer NOT NULL,
    source_type character varying(256),
    source_id integer,
    ownership_mode character varying(256) NOT NULL,
    clause text NOT NULL,
    atom_fingerprints text NOT NULL,
    atom_count integer NOT NULL,
    bucket_date date NOT NULL,
    count integer NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE source_segment_composite_daily; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.source_segment_composite_daily IS 'Daily source-scoped composite segment usage rollups (whole :and baskets)';


--
-- Name: COLUMN source_segment_composite_daily.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_segment_composite_daily.id IS 'Surrogate primary key';


--
-- Name: COLUMN source_segment_composite_daily.source_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_segment_composite_daily.source_type IS 'Owning source kind for direct or projected facts, or null for canonical mixed facts';


--
-- Name: COLUMN source_segment_composite_daily.source_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_segment_composite_daily.source_id IS 'Owning table or card ID for direct or projected facts, or null for canonical mixed facts';


--
-- Name: COLUMN source_segment_composite_daily.ownership_mode; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_segment_composite_daily.ownership_mode IS 'Ownership attribution mode such as direct, projected, or mixed';


--
-- Name: COLUMN source_segment_composite_daily.clause; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_segment_composite_daily.clause IS 'Canonical serialized representation of the whole :and filter clause';


--
-- Name: COLUMN source_segment_composite_daily.atom_fingerprints; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_segment_composite_daily.atom_fingerprints IS 'Sorted JSON array of canonical serialized atom clauses contained in the basket';


--
-- Name: COLUMN source_segment_composite_daily.atom_count; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_segment_composite_daily.atom_count IS 'Number of atomic predicates in the basket';


--
-- Name: COLUMN source_segment_composite_daily.bucket_date; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_segment_composite_daily.bucket_date IS 'UTC day covered by the rollup row';


--
-- Name: COLUMN source_segment_composite_daily.count; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_segment_composite_daily.count IS 'Number of observations for this composite fact on the bucket day';


--
-- Name: source_segment_composite_daily_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.source_segment_composite_daily ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.source_segment_composite_daily_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: source_segment_daily; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.source_segment_daily (
    id integer NOT NULL,
    source_type character varying(254),
    source_id integer,
    ownership_mode character varying(254) NOT NULL,
    field_id integer,
    predicate text NOT NULL,
    bucket_date date NOT NULL,
    count integer NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE source_segment_daily; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.source_segment_daily IS 'Daily source-scoped segment usage rollups';


--
-- Name: COLUMN source_segment_daily.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_segment_daily.id IS 'Surrogate primary key';


--
-- Name: COLUMN source_segment_daily.source_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_segment_daily.source_type IS 'Owning source kind for direct or projected facts, or null for canonical mixed facts';


--
-- Name: COLUMN source_segment_daily.source_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_segment_daily.source_id IS 'Owning table or card ID for direct or projected facts, or null for canonical mixed facts';


--
-- Name: COLUMN source_segment_daily.ownership_mode; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_segment_daily.ownership_mode IS 'Ownership attribution mode such as direct, projected, or mixed';


--
-- Name: COLUMN source_segment_daily.field_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_segment_daily.field_id IS 'Field referenced by the segment fact when applicable';


--
-- Name: COLUMN source_segment_daily.predicate; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_segment_daily.predicate IS 'Canonical serialized representation of the atomic segment predicate';


--
-- Name: COLUMN source_segment_daily.bucket_date; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_segment_daily.bucket_date IS 'UTC day covered by the rollup row';


--
-- Name: COLUMN source_segment_daily.count; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.source_segment_daily.count IS 'Number of observations for this fact on the bucket day';


--
-- Name: source_segment_daily_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.source_segment_daily ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.source_segment_daily_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: sql_parsing_shadow_difference; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sql_parsing_shadow_difference (
    id integer NOT NULL,
    input_hash character varying(64) NOT NULL,
    method character varying(64) NOT NULL,
    dialect character varying(64),
    primary_backend character varying(32) NOT NULL,
    shadow_backend character varying(32) NOT NULL,
    outcome character varying(32) NOT NULL,
    sql text,
    arguments text,
    primary_result text,
    shadow_result text,
    seen_count integer DEFAULT 1 NOT NULL,
    first_seen_at timestamp with time zone DEFAULT now() NOT NULL,
    last_seen_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: TABLE sql_parsing_shadow_difference; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.sql_parsing_shadow_difference IS 'An input on which the primary and shadow SQL parsers did not agree';


--
-- Name: COLUMN sql_parsing_shadow_difference.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sql_parsing_shadow_difference.id IS 'Unique ID';


--
-- Name: COLUMN sql_parsing_shadow_difference.input_hash; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sql_parsing_shadow_difference.input_hash IS 'SHA-256 of the method, dialect, backends, SQL and arguments, to count repeats of one input';


--
-- Name: COLUMN sql_parsing_shadow_difference.method; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sql_parsing_shadow_difference.method IS 'The parser method, for example referenced-tables';


--
-- Name: COLUMN sql_parsing_shadow_difference.dialect; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sql_parsing_shadow_difference.dialect IS 'The SQLGlot dialect, or null for the default dialect';


--
-- Name: COLUMN sql_parsing_shadow_difference.primary_backend; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sql_parsing_shadow_difference.primary_backend IS 'The parser backend that answered the caller';


--
-- Name: COLUMN sql_parsing_shadow_difference.shadow_backend; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sql_parsing_shadow_difference.shadow_backend IS 'The parser backend that ran in the background';


--
-- Name: COLUMN sql_parsing_shadow_difference.outcome; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sql_parsing_shadow_difference.outcome IS 'How the parsers did not agree, for example mismatch or shadow-only-error';


--
-- Name: COLUMN sql_parsing_shadow_difference.sql; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sql_parsing_shadow_difference.sql IS 'The SQL, truncated';


--
-- Name: COLUMN sql_parsing_shadow_difference.arguments; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sql_parsing_shadow_difference.arguments IS 'The other arguments of the method as JSON, truncated';


--
-- Name: COLUMN sql_parsing_shadow_difference.primary_result; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sql_parsing_shadow_difference.primary_result IS 'What the primary parser returned or threw, as JSON, truncated';


--
-- Name: COLUMN sql_parsing_shadow_difference.shadow_result; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sql_parsing_shadow_difference.shadow_result IS 'What the shadow parser returned or threw, as JSON, truncated';


--
-- Name: COLUMN sql_parsing_shadow_difference.seen_count; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sql_parsing_shadow_difference.seen_count IS 'How many times the parsers did not agree on this input';


--
-- Name: COLUMN sql_parsing_shadow_difference.first_seen_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sql_parsing_shadow_difference.first_seen_at IS 'When the parsers first did not agree on this input';


--
-- Name: COLUMN sql_parsing_shadow_difference.last_seen_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sql_parsing_shadow_difference.last_seen_at IS 'When the parsers last did not agree on this input';


--
-- Name: sql_parsing_shadow_difference_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.sql_parsing_shadow_difference ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.sql_parsing_shadow_difference_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: sso_relay_state; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sso_relay_state (
    id character varying(128) NOT NULL,
    continue_url text NOT NULL,
    origin character varying(254),
    embedding boolean DEFAULT false NOT NULL,
    expires_at timestamp with time zone NOT NULL,
    created_at timestamp with time zone NOT NULL
);


--
-- Name: TABLE sso_relay_state; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.sso_relay_state IS 'Server-side store for SAML SSO RelayState context';


--
-- Name: COLUMN sso_relay_state.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sso_relay_state.id IS 'SHA-512 hash of the RelayState key';


--
-- Name: COLUMN sso_relay_state.continue_url; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sso_relay_state.continue_url IS 'URL the popup falls back to when there is no opener window';


--
-- Name: COLUMN sso_relay_state.origin; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sso_relay_state.origin IS 'Origin used as the postMessage target when handing the session back to the opener (embedding only)';


--
-- Name: COLUMN sso_relay_state.embedding; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sso_relay_state.embedding IS 'Whether this is a modular-embedding popup login (postMessage handback) vs. a regular redirect login';


--
-- Name: COLUMN sso_relay_state.expires_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sso_relay_state.expires_at IS 'When this RelayState entry expires and is no longer valid';


--
-- Name: COLUMN sso_relay_state.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sso_relay_state.created_at IS 'When this RelayState entry was created';


--
-- Name: stored_result; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.stored_result (
    id integer NOT NULL,
    result_data bytea NOT NULL,
    creator_id integer,
    database_id integer,
    dataset_query text NOT NULL,
    data_access_token text,
    row_count integer,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    resolved_source_ids text,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE stored_result; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.stored_result IS 'Cached query result snapshots referenced by static `cardEmbed` nodes in documents. Decoupled from any one feature so future tools can write static charts without going through explorations.';


--
-- Name: COLUMN stored_result.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.stored_result.id IS 'Primary key';


--
-- Name: COLUMN stored_result.result_data; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.stored_result.result_data IS 'gzipped+nippy serialized query result bytes';


--
-- Name: COLUMN stored_result.creator_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.stored_result.creator_id IS 'User who produced this snapshot. Used for the can-read? bypass and for the data-permission gate (sandboxing/impersonation) applied to non-creator readers.';


--
-- Name: COLUMN stored_result.database_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.stored_result.database_id IS 'Database the snapshot was produced against. Used by the data-permission gate without needing to parse `dataset_query`. NULL when the snapshot isn''t tied to a database (e.g. a synthetic chart).';


--
-- Name: COLUMN stored_result.dataset_query; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.stored_result.dataset_query IS 'JSON-encoded MBQL/native query that produced this snapshot.';


--
-- Name: COLUMN stored_result.data_access_token; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.stored_result.data_access_token IS 'JSON-encoded effective-data-access token (sandbox/impersonation/routing fingerprint) for the creator''s lens this snapshot was computed under. Compared against a viewer''s token to gate cached reads. NULL means creator+admin only.';


--
-- Name: COLUMN stored_result.row_count; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.stored_result.row_count IS 'Number of rows in the snapshot';


--
-- Name: COLUMN stored_result.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.stored_result.created_at IS 'When the snapshot was written';


--
-- Name: COLUMN stored_result.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.stored_result.updated_at IS 'When the snapshot was last updated';


--
-- Name: COLUMN stored_result.resolved_source_ids; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.stored_result.resolved_source_ids IS 'JSON source ids resolved from dataset_query, with its digest. NULL means resolve live.';


--
-- Name: stored_result_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.stored_result ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.stored_result_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: stored_result_use; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.stored_result_use (
    id integer NOT NULL,
    stored_result_id integer NOT NULL,
    exploration_id integer,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    card_id integer,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE stored_result_use; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.stored_result_use IS 'Records each reference to a stored_result snapshot.';


--
-- Name: COLUMN stored_result_use.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.stored_result_use.id IS 'Primary key';


--
-- Name: COLUMN stored_result_use.stored_result_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.stored_result_use.stored_result_id IS 'The cached snapshot this row references';


--
-- Name: COLUMN stored_result_use.exploration_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.stored_result_use.exploration_id IS 'The referencing exploration';


--
-- Name: COLUMN stored_result_use.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.stored_result_use.created_at IS 'When the reference was recorded';


--
-- Name: COLUMN stored_result_use.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.stored_result_use.updated_at IS 'When the reference row was last updated';


--
-- Name: COLUMN stored_result_use.card_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.stored_result_use.card_id IS 'The referencing Card';


--
-- Name: stored_result_use_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.stored_result_use ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.stored_result_use_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: support_access_grant_log; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.support_access_grant_log (
    id integer NOT NULL,
    user_id integer,
    ticket_number character varying(100),
    notes character varying(255),
    grant_start_timestamp timestamp with time zone NOT NULL,
    grant_end_timestamp timestamp with time zone NOT NULL,
    revoked_at timestamp with time zone,
    revoked_by_user_id integer,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: TABLE support_access_grant_log; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.support_access_grant_log IS 'Store support access grant requests and their lifecycle for audit purposes';


--
-- Name: COLUMN support_access_grant_log.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.support_access_grant_log.id IS 'Unique identifier for the grant';


--
-- Name: COLUMN support_access_grant_log.user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.support_access_grant_log.user_id IS 'ID of the admin user who created this grant';


--
-- Name: COLUMN support_access_grant_log.ticket_number; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.support_access_grant_log.ticket_number IS 'Support ticket number associated with this grant';


--
-- Name: COLUMN support_access_grant_log.notes; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.support_access_grant_log.notes IS 'Additional notes associated with this grant';


--
-- Name: COLUMN support_access_grant_log.grant_start_timestamp; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.support_access_grant_log.grant_start_timestamp IS 'When the grant becomes active (UTC)';


--
-- Name: COLUMN support_access_grant_log.grant_end_timestamp; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.support_access_grant_log.grant_end_timestamp IS 'When the grant expires (UTC)';


--
-- Name: COLUMN support_access_grant_log.revoked_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.support_access_grant_log.revoked_at IS 'When the grant was manually revoked (UTC), null if not revoked';


--
-- Name: COLUMN support_access_grant_log.revoked_by_user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.support_access_grant_log.revoked_by_user_id IS 'ID of the admin user who revoked this grant';


--
-- Name: COLUMN support_access_grant_log.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.support_access_grant_log.created_at IS 'When this record was created (UTC)';


--
-- Name: COLUMN support_access_grant_log.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.support_access_grant_log.updated_at IS 'When this record was last updated (UTC)';


--
-- Name: support_access_grant_log_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.support_access_grant_log ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.support_access_grant_log_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: table_privileges; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.table_privileges (
    table_id integer NOT NULL,
    role character varying(255),
    "select" boolean DEFAULT false NOT NULL,
    update boolean DEFAULT false NOT NULL,
    insert boolean DEFAULT false NOT NULL,
    delete boolean DEFAULT false NOT NULL
);


--
-- Name: TABLE table_privileges; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.table_privileges IS 'Table for user and role privileges by table';


--
-- Name: COLUMN table_privileges.table_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.table_privileges.table_id IS 'Table ID';


--
-- Name: COLUMN table_privileges.role; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.table_privileges.role IS 'Role name. NULL indicates the privileges are the current user''s';


--
-- Name: COLUMN table_privileges."select"; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.table_privileges."select" IS 'Privilege to select from the table';


--
-- Name: COLUMN table_privileges.update; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.table_privileges.update IS 'Privilege to update records in the table';


--
-- Name: COLUMN table_privileges.insert; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.table_privileges.insert IS 'Privilege to insert records into the table';


--
-- Name: COLUMN table_privileges.delete; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.table_privileges.delete IS 'Privilege to delete records from the table';


--
-- Name: table_remapping; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.table_remapping (
    id integer NOT NULL,
    database_id integer NOT NULL,
    from_db character varying(254) DEFAULT ''::character varying NOT NULL,
    from_schema character varying(254) DEFAULT ''::character varying NOT NULL,
    from_table_name character varying(254) NOT NULL,
    to_db character varying(254) DEFAULT ''::character varying NOT NULL,
    to_schema character varying(254) DEFAULT ''::character varying NOT NULL,
    to_table_name character varying(254) NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: TABLE table_remapping; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.table_remapping IS 'Maps production tables to workspace tables for query remapping';


--
-- Name: COLUMN table_remapping.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.table_remapping.id IS 'Unique ID';


--
-- Name: COLUMN table_remapping.database_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.table_remapping.database_id IS 'Database this remapping applies to';


--
-- Name: COLUMN table_remapping.from_db; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.table_remapping.from_db IS 'Source database/project (top-level identifier; e.g. BigQuery project, ClickHouse db). Empty string when driver does not emit this level.';


--
-- Name: COLUMN table_remapping.from_schema; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.table_remapping.from_schema IS 'Source schema name. Empty string for schema-less drivers.';


--
-- Name: COLUMN table_remapping.from_table_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.table_remapping.from_table_name IS 'Source table name';


--
-- Name: COLUMN table_remapping.to_db; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.table_remapping.to_db IS 'Target database/project (top-level identifier). Empty string when driver does not emit this level.';


--
-- Name: COLUMN table_remapping.to_schema; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.table_remapping.to_schema IS 'Target schema name. Empty string for schema-less drivers.';


--
-- Name: COLUMN table_remapping.to_table_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.table_remapping.to_table_name IS 'Target table name';


--
-- Name: COLUMN table_remapping.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.table_remapping.created_at IS 'When this remapping was created';


--
-- Name: table_remapping_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.table_remapping ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.table_remapping_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: task_history; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.task_history (
    id integer NOT NULL,
    task character varying(254) NOT NULL,
    db_id integer,
    started_at timestamp with time zone DEFAULT CURRENT_TIMESTAMP NOT NULL,
    ended_at timestamp with time zone,
    duration integer,
    task_details text,
    status character varying(21) DEFAULT 'started'::character varying NOT NULL,
    run_id integer,
    logs text,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: COLUMN task_history.status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.task_history.status IS 'the status of task history, could be started, failed, success, unknown';


--
-- Name: COLUMN task_history.run_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.task_history.run_id IS 'FK to task_run - groups tasks belonging to the same run';


--
-- Name: COLUMN task_history.logs; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.task_history.logs IS 'JSON array of captured log messages during task execution';


--
-- Name: task_history_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.task_history ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.task_history_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: task_run; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.task_run (
    id integer NOT NULL,
    run_type character varying(32) NOT NULL,
    entity_type character varying(32) NOT NULL,
    entity_id integer NOT NULL,
    started_at timestamp with time zone DEFAULT now() NOT NULL,
    ended_at timestamp with time zone,
    status character varying(21) NOT NULL,
    process_uuid character varying(36) DEFAULT 'unknown'::character varying NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    notification_id integer,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE task_run; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.task_run IS 'Groups related tasks from a single operation (subscription, alert, sync, fingerprint)';


--
-- Name: COLUMN task_run.run_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.task_run.run_type IS 'Type of run: subscription, alert, sync, fingerprint';


--
-- Name: COLUMN task_run.entity_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.task_run.entity_type IS 'Type of associated entity: database, card, dashboard';


--
-- Name: COLUMN task_run.entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.task_run.entity_id IS 'ID of associated entity';


--
-- Name: COLUMN task_run.started_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.task_run.started_at IS 'When the run started';


--
-- Name: COLUMN task_run.ended_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.task_run.ended_at IS 'When the run completed (null if still running)';


--
-- Name: COLUMN task_run.status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.task_run.status IS 'Overall status: started, success, failed';


--
-- Name: COLUMN task_run.process_uuid; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.task_run.process_uuid IS 'UUID of the Metabase instance that created this run';


--
-- Name: COLUMN task_run.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.task_run.updated_at IS 'Last heartbeat timestamp - updated periodically for running tasks';


--
-- Name: COLUMN task_run.notification_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.task_run.notification_id IS 'ID of the notification that produced this run (null for non-notification runs, or runs predating this column)';


--
-- Name: task_run_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.task_run ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.task_run_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: tenant; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.tenant (
    id integer NOT NULL,
    name character varying(254) NOT NULL,
    slug character varying(254) NOT NULL,
    is_active boolean DEFAULT true NOT NULL,
    updated_at timestamp with time zone NOT NULL,
    created_at timestamp with time zone NOT NULL,
    attributes text,
    tenant_collection_id integer NOT NULL
);


--
-- Name: TABLE tenant; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.tenant IS 'Tenants (collections of external users). A user can be in exactly zero or one tenants.';


--
-- Name: COLUMN tenant.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.tenant.id IS 'the ID of the tenant';


--
-- Name: COLUMN tenant.name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.tenant.name IS 'the unique name of the tenant';


--
-- Name: COLUMN tenant.slug; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.tenant.slug IS 'the slugified version of this tenant''s name';


--
-- Name: COLUMN tenant.is_active; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.tenant.is_active IS 'Whether the tenant is active or not';


--
-- Name: COLUMN tenant.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.tenant.updated_at IS 'The timestamp of when the tenant was updated';


--
-- Name: COLUMN tenant.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.tenant.created_at IS 'The timestamp of when the tenant was created';


--
-- Name: COLUMN tenant.attributes; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.tenant.attributes IS 'JSON object containing custom tenant attributes';


--
-- Name: COLUMN tenant.tenant_collection_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.tenant.tenant_collection_id IS 'The ID of the collection';


--
-- Name: tenant_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.tenant ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.tenant_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: test_fixture; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.test_fixture (
    id integer NOT NULL,
    entity_id character(21) NOT NULL COLLATE pg_catalog."C",
    name text NOT NULL,
    format character varying(32) DEFAULT 'rows'::character varying NOT NULL,
    columns text NOT NULL,
    fixture_rows text NOT NULL,
    creator_id integer NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE test_fixture; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.test_fixture IS 'A saved set of rows for one table, which data tests use as the data of an input';


--
-- Name: COLUMN test_fixture.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.test_fixture.id IS 'Unique ID';


--
-- Name: COLUMN test_fixture.entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.test_fixture.entity_id IS 'NanoID for serdes, and the id by which a test''s input names the fixture';


--
-- Name: COLUMN test_fixture.name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.test_fixture.name IS 'The name of the fixture, which names its file in serialization';


--
-- Name: COLUMN test_fixture.format; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.test_fixture.format IS 'How the fixture gives its data; rows is the only format';


--
-- Name: COLUMN test_fixture.columns; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.test_fixture.columns IS 'JSON array of the columns, each with its name and the type its cells are cast to';


--
-- Name: COLUMN test_fixture.fixture_rows; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.test_fixture.fixture_rows IS 'JSON array of the rows, each keyed by column name';


--
-- Name: COLUMN test_fixture.creator_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.test_fixture.creator_id IS 'The user who created the fixture';


--
-- Name: COLUMN test_fixture.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.test_fixture.created_at IS 'The timestamp this fixture was created';


--
-- Name: COLUMN test_fixture.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.test_fixture.updated_at IS 'The timestamp this fixture was last updated';


--
-- Name: COLUMN test_fixture.worktree_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.test_fixture.worktree_id IS 'The remote sync worktree of the fixture; 1 is the main app';


--
-- Name: test_fixture_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.test_fixture ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.test_fixture_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: test_suite; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.test_suite (
    id integer NOT NULL,
    entity_id character(21) NOT NULL COLLATE pg_catalog."C",
    name text NOT NULL,
    description text,
    creator_id integer NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE test_suite; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.test_suite IS 'A named list of saved data tests, run together';


--
-- Name: COLUMN test_suite.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.test_suite.id IS 'Unique ID';


--
-- Name: COLUMN test_suite.entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.test_suite.entity_id IS 'NanoID for serdes';


--
-- Name: COLUMN test_suite.name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.test_suite.name IS 'The name of the suite';


--
-- Name: COLUMN test_suite.description; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.test_suite.description IS 'A description of the suite';


--
-- Name: COLUMN test_suite.creator_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.test_suite.creator_id IS 'The user who created the suite';


--
-- Name: COLUMN test_suite.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.test_suite.created_at IS 'The timestamp this suite was created';


--
-- Name: COLUMN test_suite.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.test_suite.updated_at IS 'The timestamp this suite was last updated';


--
-- Name: test_suite_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.test_suite ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.test_suite_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: test_suite_member; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.test_suite_member (
    id integer NOT NULL,
    suite_id integer NOT NULL,
    test_type character varying(50) NOT NULL,
    test_entity_id character(21) NOT NULL COLLATE pg_catalog."C",
    "position" integer NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE test_suite_member; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.test_suite_member IS 'A saved data test in a test suite';


--
-- Name: COLUMN test_suite_member.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.test_suite_member.id IS 'Unique ID';


--
-- Name: COLUMN test_suite_member.suite_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.test_suite_member.suite_id IS 'The suite';


--
-- Name: COLUMN test_suite_member.test_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.test_suite_member.test_type IS 'The type of the test, which selects the table test_entity_id points into';


--
-- Name: COLUMN test_suite_member.test_entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.test_suite_member.test_entity_id IS 'The entity id of the test; no foreign key, as the test can be missing on this instance';


--
-- Name: COLUMN test_suite_member."position"; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.test_suite_member."position" IS 'The place of the test in the suite, from 0';


--
-- Name: test_suite_member_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.test_suite_member ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.test_suite_member_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: test_suite_run; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.test_suite_run (
    id integer NOT NULL,
    suite_id integer,
    initiated_by integer,
    status character varying(50) NOT NULL,
    start_time timestamp with time zone DEFAULT now() NOT NULL,
    end_time timestamp with time zone,
    last_heartbeat timestamp with time zone DEFAULT now() NOT NULL,
    members text,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE test_suite_run; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.test_suite_run IS 'A run of a test suite and the outcome of each of its members';


--
-- Name: COLUMN test_suite_run.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.test_suite_run.id IS 'Unique ID';


--
-- Name: COLUMN test_suite_run.suite_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.test_suite_run.suite_id IS 'The suite that was run; null once the suite is deleted';


--
-- Name: COLUMN test_suite_run.initiated_by; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.test_suite_run.initiated_by IS 'The user who started the run';


--
-- Name: COLUMN test_suite_run.status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.test_suite_run.status IS 'started, passed, failed, error, or timeout';


--
-- Name: COLUMN test_suite_run.start_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.test_suite_run.start_time IS 'When the run started';


--
-- Name: COLUMN test_suite_run.end_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.test_suite_run.end_time IS 'When the run finished; null while it is running';


--
-- Name: COLUMN test_suite_run.last_heartbeat; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.test_suite_run.last_heartbeat IS 'Heartbeat stamped while the run executes; a stale value means the owning process died';


--
-- Name: COLUMN test_suite_run.members; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.test_suite_run.members IS 'JSON array of the outcome of each member, written once every member has run; null when the run ended before that';


--
-- Name: test_suite_run_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.test_suite_run ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.test_suite_run_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: timeline; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.timeline (
    id integer NOT NULL,
    name character varying(255) NOT NULL,
    description character varying(255),
    icon character varying(128) NOT NULL,
    collection_id integer,
    archived boolean DEFAULT false NOT NULL,
    creator_id integer NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    "default" boolean DEFAULT false NOT NULL,
    entity_id character(21) NOT NULL COLLATE pg_catalog."C",
    archived_directly boolean DEFAULT false NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: COLUMN timeline.archived_directly; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.timeline.archived_directly IS 'Whether the Timeline was archived directly, rather than along with its collection';


--
-- Name: timeline_event; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.timeline_event (
    id integer NOT NULL,
    timeline_id integer NOT NULL,
    name character varying(255) NOT NULL,
    description character varying(255),
    "timestamp" timestamp with time zone NOT NULL,
    time_matters boolean NOT NULL,
    timezone character varying(255) NOT NULL,
    icon character varying(128) NOT NULL,
    archived boolean DEFAULT false NOT NULL,
    creator_id integer NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    entity_id character(21) NOT NULL COLLATE pg_catalog."C",
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: COLUMN timeline_event.entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.timeline_event.entity_id IS 'NanoID used to identify the event across instances';


--
-- Name: timeline_event_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.timeline_event ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.timeline_event_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: timeline_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.timeline ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.timeline_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: transform; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.transform (
    id integer NOT NULL,
    name text NOT NULL,
    description text,
    source text NOT NULL,
    target text NOT NULL,
    entity_id character(21) NOT NULL COLLATE pg_catalog."C",
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    source_type character varying(32) NOT NULL,
    creator_id integer DEFAULT 13371338 NOT NULL,
    source_database_id integer,
    collection_id integer,
    owner_user_id integer,
    owner_email text,
    target_db_id integer,
    last_checkpoint_value text,
    target_table_id integer,
    table_dependencies text,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE transform; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.transform IS 'The main table for Transform entities';


--
-- Name: COLUMN transform.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform.id IS 'Unique ID';


--
-- Name: COLUMN transform.name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform.name IS 'Name';


--
-- Name: COLUMN transform.description; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform.description IS 'the description of the transform';


--
-- Name: COLUMN transform.source; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform.source IS 'JSON of source';


--
-- Name: COLUMN transform.target; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform.target IS 'JSON of target';


--
-- Name: COLUMN transform.entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform.entity_id IS 'Random NanoID tag for unique identity.';


--
-- Name: COLUMN transform.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform.created_at IS 'The timestamp of when the transform was created';


--
-- Name: COLUMN transform.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform.updated_at IS 'The timestamp of when the transform was updated';


--
-- Name: COLUMN transform.source_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform.source_type IS 'The type of transform ("python", "native", or "mbql")';


--
-- Name: COLUMN transform.creator_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform.creator_id IS 'User who created this transform';


--
-- Name: COLUMN transform.source_database_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform.source_database_id IS 'The database containing the source data for this transform';


--
-- Name: COLUMN transform.collection_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform.collection_id IS 'The collection the transform is in';


--
-- Name: COLUMN transform.owner_user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform.owner_user_id IS 'The user ID of the owner of this transform (can be different from creator)';


--
-- Name: COLUMN transform.owner_email; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform.owner_email IS 'An optional email address of the owner of this transform (for external owners), exclusive with owner_user_id';


--
-- Name: COLUMN transform.target_db_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform.target_db_id IS 'Target database ID for the transform output';


--
-- Name: COLUMN transform.last_checkpoint_value; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform.last_checkpoint_value IS 'Serialized checkpoint watermark value for incremental transforms, temporal as ISO8601';


--
-- Name: COLUMN transform.target_table_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform.target_table_id IS 'FK to metabase_table for the transform''s target table';


--
-- Name: COLUMN transform.table_dependencies; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform.table_dependencies IS 'Precomputed table dependencies (JSON) used for execution ordering and cycle detection. Null means not yet computed.';


--
-- Name: transform_dag_run; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.transform_dag_run (
    id integer NOT NULL,
    source_transform_id integer,
    source_transform_name text,
    source_transform_entity_id character(21),
    direction character varying(20) NOT NULL,
    transform_count integer,
    status character varying(32) NOT NULL,
    is_active boolean,
    start_time timestamp with time zone DEFAULT now() NOT NULL,
    end_time timestamp with time zone,
    message text,
    user_id integer,
    last_heartbeat timestamp with time zone DEFAULT now() NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE transform_dag_run; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.transform_dag_run IS 'Tracks manual DAG-reprocess runs (reprocessing a transform''s upstream/downstream dependency DAG)';


--
-- Name: COLUMN transform_dag_run.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_dag_run.id IS 'Unique ID';


--
-- Name: COLUMN transform_dag_run.source_transform_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_dag_run.source_transform_id IS 'The seed transform the DAG reprocess was triggered from (null if it was later deleted)';


--
-- Name: COLUMN transform_dag_run.source_transform_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_dag_run.source_transform_name IS 'Name of the seed transform at run start, preserved after its deletion';


--
-- Name: COLUMN transform_dag_run.source_transform_entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_dag_run.source_transform_entity_id IS 'entity_id of the seed transform at run start, for potential reconnection when it is recreated';


--
-- Name: COLUMN transform_dag_run.direction; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_dag_run.direction IS 'DAG traversal direction (upstream/downstream) that selected the transforms to run';


--
-- Name: COLUMN transform_dag_run.transform_count; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_dag_run.transform_count IS 'Number of transforms the run''s plan selected to run, for display in run listings';


--
-- Name: COLUMN transform_dag_run.status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_dag_run.status IS 'Current status of the run (started, succeeded, failed, timeout, canceled)';


--
-- Name: COLUMN transform_dag_run.is_active; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_dag_run.is_active IS 'True only for currently running DAG runs, null for the others';


--
-- Name: COLUMN transform_dag_run.start_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_dag_run.start_time IS 'When the DAG run started';


--
-- Name: COLUMN transform_dag_run.end_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_dag_run.end_time IS 'When the DAG run completed (null if still running)';


--
-- Name: COLUMN transform_dag_run.message; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_dag_run.message IS 'Human-readable message about the run; may contain the error message when the run failed';


--
-- Name: COLUMN transform_dag_run.user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_dag_run.user_id IS 'The user who triggered the DAG run (null if the user was later deleted)';


--
-- Name: COLUMN transform_dag_run.last_heartbeat; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_dag_run.last_heartbeat IS 'Heartbeat timestamp stamped periodically while the run executes; a stale value means the owning process died';


--
-- Name: COLUMN transform_dag_run.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_dag_run.created_at IS 'The timestamp this DAG run was created.';


--
-- Name: COLUMN transform_dag_run.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_dag_run.updated_at IS 'The timestamp this DAG run was last updated.';


--
-- Name: transform_dag_run_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.transform_dag_run ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.transform_dag_run_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: transform_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.transform ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.transform_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: transform_job; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.transform_job (
    id integer NOT NULL,
    name text NOT NULL,
    description text,
    schedule text NOT NULL,
    entity_id character(21) NOT NULL COLLATE pg_catalog."C",
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    built_in_type character varying(255),
    ui_display_type character varying(32) DEFAULT 'cron/raw'::character varying NOT NULL,
    active boolean DEFAULT true NOT NULL
);


--
-- Name: TABLE transform_job; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.transform_job IS 'Jobs that execute transforms based on tags';


--
-- Name: COLUMN transform_job.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_job.id IS 'Unique ID';


--
-- Name: COLUMN transform_job.name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_job.name IS 'The name of the transform job.';


--
-- Name: COLUMN transform_job.description; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_job.description IS 'A description of the transform job.';


--
-- Name: COLUMN transform_job.schedule; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_job.schedule IS 'Cron expression for job schedule';


--
-- Name: COLUMN transform_job.entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_job.entity_id IS 'NanoID identifier for the job';


--
-- Name: COLUMN transform_job.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_job.created_at IS 'The timestamp this transform job was created.';


--
-- Name: COLUMN transform_job.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_job.updated_at IS 'The timestamp this transform job was last updated.';


--
-- Name: COLUMN transform_job.built_in_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_job.built_in_type IS 'Type of the built-in transform job: hourly, daily, weekly, monthly.';


--
-- Name: COLUMN transform_job.ui_display_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_job.ui_display_type IS 'The display type of the schedule, used for the UI only; "cron/raw" or "cron/builder".';


--
-- Name: COLUMN transform_job.active; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_job.active IS 'Whether the job is active. Inactive jobs do not run on schedule.';


--
-- Name: transform_job_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.transform_job ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.transform_job_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: transform_job_run; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.transform_job_run (
    id integer NOT NULL,
    job_id bigint NOT NULL,
    run_method character varying(255) NOT NULL,
    status character varying(50) NOT NULL,
    is_active boolean,
    start_time timestamp with time zone DEFAULT now() NOT NULL,
    end_time timestamp with time zone,
    message text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    last_heartbeat timestamp with time zone DEFAULT now() NOT NULL,
    job_name text,
    job_entity_id character(21)
);


--
-- Name: TABLE transform_job_run; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.transform_job_run IS 'Table to track transform job executions and their status in the app database';


--
-- Name: COLUMN transform_job_run.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_job_run.id IS 'Unique ID';


--
-- Name: COLUMN transform_job_run.job_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_job_run.job_id IS 'Identifier for the transform job';


--
-- Name: COLUMN transform_job_run.run_method; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_job_run.run_method IS 'Method used to execute the transform job';


--
-- Name: COLUMN transform_job_run.status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_job_run.status IS 'Current status of the transform job (running, completed, failed, etc.)';


--
-- Name: COLUMN transform_job_run.is_active; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_job_run.is_active IS 'True only for currently running jobs, null for the others';


--
-- Name: COLUMN transform_job_run.start_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_job_run.start_time IS 'When the transform job started';


--
-- Name: COLUMN transform_job_run.end_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_job_run.end_time IS 'When the tranform job completed (null if still running)';


--
-- Name: COLUMN transform_job_run.message; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_job_run.message IS 'Human-readable message about the run; may contain error message in case status is error';


--
-- Name: COLUMN transform_job_run.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_job_run.created_at IS 'The timestamp this transform job run was created.';


--
-- Name: COLUMN transform_job_run.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_job_run.updated_at IS 'The timestamp this transform job run was last updated.';


--
-- Name: COLUMN transform_job_run.last_heartbeat; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_job_run.last_heartbeat IS 'Heartbeat timestamp stamped periodically while the run executes; a stale value means the owning process died';


--
-- Name: COLUMN transform_job_run.job_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_job_run.job_name IS 'Name of the job at run start, preserved after its deletion';


--
-- Name: COLUMN transform_job_run.job_entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_job_run.job_entity_id IS 'entity_id of the job at run start, for potential reconnection when it is recreated';


--
-- Name: transform_job_run_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.transform_job_run ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.transform_job_run_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: transform_job_transform_tag; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.transform_job_transform_tag (
    id integer NOT NULL,
    job_id integer NOT NULL,
    tag_id integer NOT NULL,
    entity_id character(21) NOT NULL COLLATE pg_catalog."C",
    "position" integer NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE transform_job_transform_tag; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.transform_job_transform_tag IS 'Join table for jobs and tags';


--
-- Name: COLUMN transform_job_transform_tag.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_job_transform_tag.id IS 'Unique ID';


--
-- Name: COLUMN transform_job_transform_tag.job_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_job_transform_tag.job_id IS 'The id of the transform job.';


--
-- Name: COLUMN transform_job_transform_tag.tag_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_job_transform_tag.tag_id IS 'The id of the transform tag.';


--
-- Name: COLUMN transform_job_transform_tag.entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_job_transform_tag.entity_id IS 'Random NanoID tag for unique identity.';


--
-- Name: COLUMN transform_job_transform_tag."position"; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_job_transform_tag."position" IS 'The ordering position of this tag for the job.';


--
-- Name: transform_job_transform_tag_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.transform_job_transform_tag ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.transform_job_transform_tag_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: transform_run; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.transform_run (
    id integer NOT NULL,
    transform_id integer,
    run_method character varying(255) NOT NULL,
    status character varying(50) NOT NULL,
    is_active boolean,
    start_time timestamp with time zone DEFAULT now() NOT NULL,
    end_time timestamp with time zone,
    message text,
    user_id integer,
    transform_name character varying(254),
    transform_entity_id character(21),
    checkpoint_filter_field_id integer,
    checkpoint_lo_value text,
    checkpoint_hi_value text,
    metered_as character varying(50),
    last_heartbeat timestamp with time zone DEFAULT now() NOT NULL,
    job_run_id bigint,
    dag_run_id bigint,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE transform_run; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.transform_run IS 'Table to track transform executions and their status in the app database';


--
-- Name: COLUMN transform_run.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_run.id IS 'Unique ID';


--
-- Name: COLUMN transform_run.transform_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_run.transform_id IS 'Identifier for the transform';


--
-- Name: COLUMN transform_run.run_method; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_run.run_method IS 'Method used to execute the transform job';


--
-- Name: COLUMN transform_run.status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_run.status IS 'Current status of the transform job (running, completed, failed, etc.)';


--
-- Name: COLUMN transform_run.is_active; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_run.is_active IS 'True only for currently running jobs, null for the others';


--
-- Name: COLUMN transform_run.start_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_run.start_time IS 'When the transform job started';


--
-- Name: COLUMN transform_run.end_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_run.end_time IS 'When the transform job completed (null if still running)';


--
-- Name: COLUMN transform_run.message; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_run.message IS 'Human-readable message about the run; may contain error message in case status is error';


--
-- Name: COLUMN transform_run.user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_run.user_id IS 'The user ID who triggered this run (owner for scheduled runs, current user for manual runs)';


--
-- Name: COLUMN transform_run.transform_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_run.transform_name IS 'Name of transform at time of run, stored for historical purposes';


--
-- Name: COLUMN transform_run.transform_entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_run.transform_entity_id IS 'Original transform entity_id, stored for historical purposes';


--
-- Name: COLUMN transform_run.checkpoint_filter_field_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_run.checkpoint_filter_field_id IS 'The field ID used for incremental checkpoint filtering';


--
-- Name: COLUMN transform_run.checkpoint_lo_value; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_run.checkpoint_lo_value IS 'The low checkpoint value for this run (exclusive lower bound)';


--
-- Name: COLUMN transform_run.checkpoint_hi_value; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_run.checkpoint_hi_value IS 'The high checkpoint value for this run (inclusive upper bound)';


--
-- Name: COLUMN transform_run.metered_as; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_run.metered_as IS 'The meter bucket this run counts toward (transform-basic, transform-advanced, or null)';


--
-- Name: COLUMN transform_run.last_heartbeat; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_run.last_heartbeat IS 'Heartbeat timestamp stamped periodically while the run executes; a stale value means the owning process died';


--
-- Name: COLUMN transform_run.job_run_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_run.job_run_id IS 'FK to transform_job_run; links each transform execution to its parent job run';


--
-- Name: COLUMN transform_run.dag_run_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_run.dag_run_id IS 'FK to transform_dag_run; links each transform execution to its coordinating DAG run';


--
-- Name: transform_run_cancelation; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.transform_run_cancelation (
    run_id integer NOT NULL,
    "time" timestamp with time zone DEFAULT now() NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE transform_run_cancelation; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.transform_run_cancelation IS 'Table to track the cancelation of transform job executions';


--
-- Name: COLUMN transform_run_cancelation.run_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_run_cancelation.run_id IS 'The transform_run ID';


--
-- Name: COLUMN transform_run_cancelation."time"; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_run_cancelation."time" IS 'The time of the request';


--
-- Name: transform_run_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.transform_run ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.transform_run_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: transform_tag; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.transform_tag (
    id integer NOT NULL,
    name character varying(254) NOT NULL,
    entity_id character(21) NOT NULL COLLATE pg_catalog."C",
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    built_in_type character varying(255),
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE transform_tag; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.transform_tag IS 'Tags for grouping transforms';


--
-- Name: COLUMN transform_tag.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_tag.id IS 'Unique ID';


--
-- Name: COLUMN transform_tag.name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_tag.name IS 'The name of the transform tag.';


--
-- Name: COLUMN transform_tag.entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_tag.entity_id IS 'Random NanoID tag for unique identity.';


--
-- Name: COLUMN transform_tag.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_tag.created_at IS 'The time the transform tag was created.';


--
-- Name: COLUMN transform_tag.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_tag.updated_at IS 'The time the transform tag was last updated.';


--
-- Name: COLUMN transform_tag.built_in_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_tag.built_in_type IS 'Type of the built-in transform tag: hourly, daily, weekly, monthly.';


--
-- Name: transform_tag_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.transform_tag ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.transform_tag_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: transform_test; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.transform_test (
    id integer NOT NULL,
    entity_id character(21) NOT NULL COLLATE pg_catalog."C",
    transform_id integer NOT NULL,
    creator_id integer NOT NULL,
    name text NOT NULL,
    description text,
    inputs text NOT NULL,
    expectations text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    now timestamp with time zone,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE transform_test; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.transform_test IS 'A test for a transform, with fixture inputs and expectations on its output';


--
-- Name: COLUMN transform_test.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_test.id IS 'Unique ID';


--
-- Name: COLUMN transform_test.entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_test.entity_id IS 'NanoID for serdes';


--
-- Name: COLUMN transform_test.transform_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_test.transform_id IS 'The transform under test';


--
-- Name: COLUMN transform_test.creator_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_test.creator_id IS 'The user who created the test suite';


--
-- Name: COLUMN transform_test.name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_test.name IS 'The name of the test suite';


--
-- Name: COLUMN transform_test.description; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_test.description IS 'A description of the test suite';


--
-- Name: COLUMN transform_test.inputs; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_test.inputs IS 'JSON array of the input tables replaced with fixture data';


--
-- Name: COLUMN transform_test.expectations; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_test.expectations IS 'JSON array of the expectations checked against the transform output';


--
-- Name: COLUMN transform_test.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_test.created_at IS 'The timestamp this test suite was created';


--
-- Name: COLUMN transform_test.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_test.updated_at IS 'The timestamp this test suite was last updated';


--
-- Name: COLUMN transform_test.now; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_test.now IS 'The moment the transform reads as the current time when the test compiles it, or null for the real clock';


--
-- Name: transform_test_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.transform_test ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.transform_test_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: transform_transform_tag; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.transform_transform_tag (
    id integer NOT NULL,
    transform_id integer NOT NULL,
    tag_id integer NOT NULL,
    entity_id character(21) NOT NULL COLLATE pg_catalog."C",
    "position" integer NOT NULL,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE transform_transform_tag; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.transform_transform_tag IS 'Join table for transforms and tags';


--
-- Name: COLUMN transform_transform_tag.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_transform_tag.id IS 'Unique ID';


--
-- Name: COLUMN transform_transform_tag.transform_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_transform_tag.transform_id IS 'The id of the transform.';


--
-- Name: COLUMN transform_transform_tag.tag_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_transform_tag.tag_id IS 'The id of the tag.';


--
-- Name: COLUMN transform_transform_tag.entity_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_transform_tag.entity_id IS 'Random NanoID tag for unique identity.';


--
-- Name: COLUMN transform_transform_tag."position"; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.transform_transform_tag."position" IS 'The relative UI ordering of this tag on the transform';


--
-- Name: transform_transform_tag_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.transform_transform_tag ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.transform_transform_tag_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: user_key_value; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.user_key_value (
    id integer NOT NULL,
    user_id integer NOT NULL,
    namespace character varying(254) NOT NULL,
    key character varying(254) NOT NULL,
    value text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    expires_at timestamp with time zone
);


--
-- Name: TABLE user_key_value; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.user_key_value IS 'A simple key value store for each user.';


--
-- Name: COLUMN user_key_value.user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.user_key_value.user_id IS 'The ID of the user this KV-pair is for';


--
-- Name: COLUMN user_key_value.namespace; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.user_key_value.namespace IS 'The namespace for this KV, e.g. "dashboard-filters" or "nobody-knows"';


--
-- Name: COLUMN user_key_value.key; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.user_key_value.key IS 'The key';


--
-- Name: COLUMN user_key_value.value; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.user_key_value.value IS 'The value, serialized JSON';


--
-- Name: COLUMN user_key_value.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.user_key_value.created_at IS 'When this row was created';


--
-- Name: COLUMN user_key_value.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.user_key_value.updated_at IS 'When this row was last updated';


--
-- Name: COLUMN user_key_value.expires_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.user_key_value.expires_at IS 'If set, when this row expires';


--
-- Name: user_key_value_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.user_key_value ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.user_key_value_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: user_parameter_value; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.user_parameter_value (
    id integer NOT NULL,
    user_id integer NOT NULL,
    parameter_id character varying(36) NOT NULL,
    value text,
    dashboard_id integer,
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: TABLE user_parameter_value; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.user_parameter_value IS 'Table holding last set value of a parameter per user';


--
-- Name: COLUMN user_parameter_value.user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.user_parameter_value.user_id IS 'ID of the User who has set the parameter value';


--
-- Name: COLUMN user_parameter_value.parameter_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.user_parameter_value.parameter_id IS 'The parameter ID';


--
-- Name: COLUMN user_parameter_value.value; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.user_parameter_value.value IS 'Value of the parameter';


--
-- Name: COLUMN user_parameter_value.dashboard_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.user_parameter_value.dashboard_id IS 'The ID of the dashboard';


--
-- Name: user_parameter_value_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.user_parameter_value ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.user_parameter_value_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: v_agent_api_calls; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_agent_api_calls AS
 SELECT t.id AS call_id,
    t.created_at,
    t.operation,
    t.status,
    t.error_message,
    t.duration_ms,
    t.user_id,
    COALESCE((((u.first_name)::text || ' '::text) || (u.last_name)::text), (u.email)::text) AS user_display_name,
    ( SELECT pg.name
           FROM (public.permissions_group_membership pgm
             JOIN public.permissions_group pg ON ((pg.id = pgm.group_id)))
          WHERE ((pgm.user_id = t.user_id) AND (pg.id <> 1))
          ORDER BY pg.name
         LIMIT 1) AS group_name,
    t.client_name,
        CASE t.client_name
            WHEN 'metabase-cli'::text THEN 'Metabase CLI'::character varying
            WHEN 'other'::text THEN 'Other'::character varying
            ELSE t.client_name
        END AS client_display_name,
    t.tenant_id,
    tn.name AS tenant_name,
    t.ip_address
   FROM ((public.agent_api_call_log t
     LEFT JOIN public.core_user u ON ((u.id = t.user_id)))
     LEFT JOIN public.tenant tn ON ((tn.id = t.tenant_id)));


--
-- Name: v_ai_usage_log; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_ai_usage_log AS
 SELECT a.id AS usage_log_id,
    a.created_at,
    a.source,
        CASE a.source
            WHEN 'metabot_agent'::text THEN 'Metabot'::character varying
            WHEN 'agent'::text THEN 'Metabot'::character varying
            WHEN 'contextual_interestingness'::text THEN 'Research'::character varying
            WHEN 'exploration'::text THEN 'Research'::character varying
            WHEN 'document_generate_content'::text THEN 'Documents'::character varying
            WHEN 'example_question_generation_batch'::text THEN 'Suggested Prompts'::character varying
            WHEN 'conversation_title'::text THEN 'Conversation titles'::character varying
            WHEN 'slack'::text THEN 'Slackbot'::character varying
            WHEN 'slackbot'::text THEN 'Slackbot'::character varying
            WHEN 'oss-sql-gen'::text THEN 'SQL'::character varying
            WHEN 'sql-gen'::text THEN 'SQL'::character varying
            WHEN 'custom_expression_generate'::text THEN 'Custom Expressions'::character varying
            WHEN 'unknown'::text THEN 'Unknown'::character varying
            ELSE a.source
        END AS source_name,
    a.model,
    a.profile_id,
    a.prompt_tokens,
    a.completion_tokens,
    a.total_tokens,
    a.conversation_id,
    a.user_id,
    ('user_'::text || a.user_id) AS user_qualified_id,
    COALESCE((((u.first_name)::text || ' '::text) || (u.last_name)::text), (u.email)::text) AS user_display_name,
    ( SELECT pg.name
           FROM (public.permissions_group_membership pgm
             JOIN public.permissions_group pg ON ((pg.id = pgm.group_id)))
          WHERE ((pgm.user_id = a.user_id) AND (pg.id <> 1))
          ORDER BY pg.name
         LIMIT 1) AS group_name,
    c.ip_address,
    c.embedding_hostname,
    c.embedding_path,
    c.user_agent,
    c.sanitized_user_agent,
    c.forked_from_conversation_id,
    a.tenant_id,
    a.request_id,
    a.cache_creation_tokens,
    a.cache_read_tokens
   FROM ((public.ai_usage_log a
     LEFT JOIN public.core_user u ON ((u.id = a.user_id)))
     LEFT JOIN public.metabot_conversation c ON (((c.id)::text = (a.conversation_id)::text)));


--
-- Name: v_alerts; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_alerts AS
 WITH parsed_cron AS (
         SELECT n_1.id,
            ns.cron_schedule,
            ns.ui_display_type,
            split_part((ns.cron_schedule)::text, ' '::text, 2) AS minutes,
            split_part((ns.cron_schedule)::text, ' '::text, 3) AS hours,
            split_part((ns.cron_schedule)::text, ' '::text, 4) AS day_of_month,
            split_part((ns.cron_schedule)::text, ' '::text, 6) AS day_of_week
           FROM (public.notification n_1
             JOIN public.notification_subscription ns ON ((n_1.id = ns.notification_id)))
          WHERE (((n_1.payload_type)::text = 'notification/card'::text) AND ((ns.type)::text = 'notification-subscription/cron'::text))
        ), schedule_info AS (
         SELECT parsed_cron.id,
                CASE
                    WHEN ((parsed_cron.ui_display_type)::text = 'cron/raw'::text) THEN 'custom'::text
                    WHEN ((parsed_cron.minutes ~ '^\*$'::text) OR (parsed_cron.minutes ~ '^\d+/\d+$'::text)) THEN 'by the minute'::text
                    WHEN ((parsed_cron.day_of_month <> '*'::text) AND ((parsed_cron.day_of_week = '?'::text) OR (parsed_cron.day_of_week ~ '^\d#1$'::text) OR (parsed_cron.day_of_week ~ '^\dL$'::text))) THEN 'monthly'::text
                    WHEN ((parsed_cron.day_of_week <> '?'::text) AND (parsed_cron.day_of_week <> '*'::text)) THEN 'weekly'::text
                    WHEN (parsed_cron.hours <> '*'::text) THEN 'daily'::text
                    ELSE 'hourly'::text
                END AS schedule_type,
                CASE
                    WHEN (parsed_cron.day_of_week ~ '^1'::text) THEN 'sun'::text
                    WHEN (parsed_cron.day_of_week ~ '^2'::text) THEN 'mon'::text
                    WHEN (parsed_cron.day_of_week ~ '^3'::text) THEN 'tue'::text
                    WHEN (parsed_cron.day_of_week ~ '^4'::text) THEN 'wed'::text
                    WHEN (parsed_cron.day_of_week ~ '^5'::text) THEN 'thu'::text
                    WHEN (parsed_cron.day_of_week ~ '^6'::text) THEN 'fri'::text
                    WHEN (parsed_cron.day_of_week ~ '^7'::text) THEN 'sat'::text
                    ELSE NULL::text
                END AS schedule_day,
                CASE
                    WHEN (parsed_cron.hours = '*'::text) THEN NULL::integer
                    WHEN (parsed_cron.hours ~ '^\d+$'::text) THEN (parsed_cron.hours)::integer
                    WHEN (parsed_cron.hours ~ '^(\d+)/\d+$'::text) THEN ("substring"(parsed_cron.hours, '^(\d+)/\d+$'::text))::integer
                    ELSE NULL::integer
                END AS schedule_hour
           FROM parsed_cron
        ), agg_recipients AS (
         SELECT nr.notification_handler_id,
            string_agg((cu.email)::text, ','::text) AS recipients
           FROM (public.notification_recipient nr
             LEFT JOIN public.core_user cu ON (((nr.user_id = cu.id) AND ((nr.type)::text = 'notification-recipient/user'::text))))
          GROUP BY nr.notification_handler_id
        )
 SELECT n.id AS entity_id,
    ('notification_'::text || n.id) AS entity_qualified_id,
    n.created_at,
    n.updated_at,
    n.creator_id,
    nc.card_id,
    ('card_'::text || nc.card_id) AS card_qualified_id,
        CASE
            WHEN ((nc.send_condition)::text = 'has_result'::text) THEN 'rows'::text
            WHEN ((nc.send_condition)::text = ANY ((ARRAY['goal_above'::character varying, 'goal_below'::character varying])::text[])) THEN 'goal'::text
            ELSE NULL::text
        END AS alert_condition,
    si.schedule_type,
    si.schedule_day,
    si.schedule_hour,
    (NOT n.active) AS archived,
    nh.channel_type AS recipient_type,
    ar.recipients,
    NULL::text AS recipient_external
   FROM ((((public.notification n
     JOIN public.notification_card nc ON ((n.payload_id = nc.id)))
     JOIN schedule_info si ON ((n.id = si.id)))
     LEFT JOIN public.notification_handler nh ON ((n.id = nh.notification_id)))
     LEFT JOIN agg_recipients ar ON ((nh.id = ar.notification_handler_id)))
  WHERE ((n.payload_type)::text = 'notification/card'::text);


--
-- Name: v_api_key_usage; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_api_key_usage AS
 SELECT t.id AS log_id,
    t.occurred_at,
    t.route_template,
    t.http_method,
    t.status,
    t.duration_ms,
    t.api_key_id,
    ak.name AS api_key_name,
    t.user_id AS actor_user_id,
    t.created_by_id AS creator_id,
    COALESCE((((creator.first_name)::text || ' '::text) || (creator.last_name)::text), (creator.email)::text) AS creator_display_name,
    ( SELECT pg.name
           FROM (public.permissions_group_membership pgm
             JOIN public.permissions_group pg ON ((pg.id = pgm.group_id)))
          WHERE (pgm.user_id = ak.user_id)
          ORDER BY
                CASE
                    WHEN (pg.id = 1) THEN 1
                    ELSE 0
                END, pg.name
         LIMIT 1) AS group_name,
    t.client_name,
        CASE t.client_name
            WHEN 'metabase-cli'::text THEN 'Metabase CLI'::character varying
            WHEN 'curl'::text THEN 'curl'::character varying
            WHEN 'postman'::text THEN 'Postman'::character varying
            WHEN 'python-requests'::text THEN 'Python'::character varying
            WHEN 'r'::text THEN 'R'::character varying
            WHEN 'node'::text THEN 'Node.js'::character varying
            WHEN 'other'::text THEN 'Other'::character varying
            ELSE t.client_name
        END AS client_display_name,
    t.embedding_client,
    t.embedding_hostname,
    t.ip_address,
    t.user_agent
   FROM ((public.api_key_usage_log t
     LEFT JOIN public.api_key ak ON ((ak.id = t.api_key_id)))
     LEFT JOIN public.core_user creator ON ((creator.id = t.created_by_id)));


--
-- Name: v_audit_log; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_audit_log AS
 SELECT id,
        CASE
            WHEN ((topic)::text = 'card-create'::text) THEN 'card-create'::character varying
            WHEN ((topic)::text = 'card-delete'::text) THEN 'card-delete'::character varying
            WHEN ((topic)::text = 'card-update'::text) THEN 'card-update'::character varying
            WHEN ((topic)::text = 'pulse-create'::text) THEN 'subscription-create'::character varying
            WHEN ((topic)::text = 'pulse-delete'::text) THEN 'subscription-delete'::character varying
            ELSE topic
        END AS topic,
    "timestamp",
    NULL::text AS end_timestamp,
    COALESCE(user_id, 0) AS user_id,
    lower((model)::text) AS entity_type,
    model_id AS entity_id,
        CASE
            WHEN ((model)::text = 'Dataset'::text) THEN ('card_'::text || model_id)
            WHEN (model_id IS NULL) THEN NULL::text
            ELSE ((lower((model)::text) || '_'::text) || model_id)
        END AS entity_qualified_id,
    details
   FROM public.audit_log
  WHERE ((topic)::text <> ALL ((ARRAY['card-read'::character varying, 'card-query'::character varying, 'dashboard-read'::character varying, 'dashboard-query'::character varying, 'table-read'::character varying])::text[]));


--
-- Name: v_content; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_content AS
 SELECT action.id AS entity_id,
    ('action_'::text || action.id) AS entity_qualified_id,
    'action'::text AS entity_type,
    action.created_at,
    action.updated_at,
    action.creator_id,
    action.name,
    action.description,
    NULL::integer AS collection_id,
    action.made_public_by_id AS made_public_by_user,
    NULL::boolean AS is_embedding_enabled,
    NULL::boolean AS is_verified,
    action.archived,
    action.type AS action_type,
    action.model_id AS action_model_id,
    NULL::boolean AS collection_is_official,
    NULL::boolean AS collection_is_personal,
    NULL::text AS question_viz_type,
    NULL::text AS question_database_id,
    NULL::boolean AS question_is_native,
    NULL::timestamp without time zone AS event_timestamp
   FROM public.action
UNION
 SELECT collection.id AS entity_id,
    ('collection_'::text || collection.id) AS entity_qualified_id,
    'collection'::text AS entity_type,
    collection.created_at,
    NULL::timestamp with time zone AS updated_at,
    NULL::integer AS creator_id,
    collection.name,
    collection.description,
    NULL::integer AS collection_id,
    NULL::integer AS made_public_by_user,
    NULL::boolean AS is_embedding_enabled,
    NULL::boolean AS is_verified,
    collection.archived,
    NULL::text AS action_type,
    NULL::integer AS action_model_id,
        CASE
            WHEN ((collection.authority_level)::text = 'official'::text) THEN true
            ELSE false
        END AS collection_is_official,
        CASE
            WHEN (collection.personal_owner_id IS NOT NULL) THEN true
            ELSE false
        END AS collection_is_personal,
    NULL::text AS question_viz_type,
    NULL::text AS question_database_id,
    NULL::boolean AS question_is_native,
    NULL::timestamp without time zone AS event_timestamp
   FROM public.collection
UNION
 SELECT report_card.id AS entity_id,
    ('card_'::text || report_card.id) AS entity_qualified_id,
    report_card.type AS entity_type,
    report_card.created_at,
    report_card.updated_at,
    report_card.creator_id,
    report_card.name,
    report_card.description,
    report_card.collection_id,
    report_card.made_public_by_id AS made_public_by_user,
    report_card.enable_embedding AS is_embedding_enabled,
        CASE
            WHEN moderation.is_verified THEN true
            ELSE false
        END AS is_verified,
    report_card.archived,
    NULL::text AS action_type,
    NULL::integer AS action_model_id,
    NULL::boolean AS collection_is_official,
    NULL::boolean AS collection_is_personal,
    report_card.display AS question_viz_type,
    ('database_'::text || report_card.database_id) AS question_database_id,
        CASE
            WHEN ((report_card.query_type)::text = 'native'::text) THEN true
            ELSE false
        END AS question_is_native,
    NULL::timestamp without time zone AS event_timestamp
   FROM (public.report_card
     LEFT JOIN ( SELECT (((moderation_review.moderated_item_type)::text || '_'::text) || moderation_review.moderated_item_id) AS entity_qualified_id,
                CASE
                    WHEN ((moderation_review.status)::text = 'verified'::text) THEN true
                    ELSE false
                END AS is_verified
           FROM public.moderation_review
          WHERE moderation_review.most_recent) moderation ON ((('card_'::text || report_card.id) = moderation.entity_qualified_id)))
UNION
 SELECT report_dashboard.id AS entity_id,
    ('dashboard_'::text || report_dashboard.id) AS entity_qualified_id,
    'dashboard'::text AS entity_type,
    report_dashboard.created_at,
    report_dashboard.updated_at,
    report_dashboard.creator_id,
    report_dashboard.name,
    report_dashboard.description,
    report_dashboard.collection_id,
    report_dashboard.made_public_by_id AS made_public_by_user,
    report_dashboard.enable_embedding AS is_embedding_enabled,
        CASE
            WHEN moderation.is_verified THEN true
            ELSE false
        END AS is_verified,
    report_dashboard.archived,
    NULL::text AS action_type,
    NULL::integer AS action_model_id,
    NULL::boolean AS collection_is_official,
    NULL::boolean AS collection_is_personal,
    NULL::text AS question_viz_type,
    NULL::text AS question_database_id,
    NULL::boolean AS question_is_native,
    NULL::timestamp without time zone AS event_timestamp
   FROM (public.report_dashboard
     LEFT JOIN ( SELECT (((moderation_review.moderated_item_type)::text || '_'::text) || moderation_review.moderated_item_id) AS entity_qualified_id,
                CASE
                    WHEN ((moderation_review.status)::text = 'verified'::text) THEN true
                    ELSE false
                END AS is_verified
           FROM public.moderation_review
          WHERE moderation_review.most_recent) moderation ON ((('dashboard_'::text || report_dashboard.id) = moderation.entity_qualified_id)))
UNION
 SELECT document.id AS entity_id,
    ('document_'::text || document.id) AS entity_qualified_id,
    'document'::text AS entity_type,
    document.created_at,
    document.updated_at,
    document.creator_id,
    document.name,
    NULL::text AS description,
    document.collection_id,
    NULL::integer AS made_public_by_user,
    NULL::boolean AS is_embedding_enabled,
    NULL::boolean AS is_verified,
    document.archived,
    NULL::text AS action_type,
    NULL::integer AS action_model_id,
    NULL::boolean AS collection_is_official,
    NULL::boolean AS collection_is_personal,
    NULL::text AS question_viz_type,
    NULL::text AS question_database_id,
    NULL::boolean AS question_is_native,
    NULL::timestamp without time zone AS event_timestamp
   FROM public.document
  WHERE (document.exploration_id IS NULL)
UNION
 SELECT exploration.id AS entity_id,
    ('exploration_'::text || exploration.id) AS entity_qualified_id,
    'exploration'::text AS entity_type,
    exploration.created_at,
    exploration.updated_at,
    exploration.creator_id,
    exploration.name,
    exploration.description,
    exploration.collection_id,
    NULL::integer AS made_public_by_user,
    NULL::boolean AS is_embedding_enabled,
    NULL::boolean AS is_verified,
    exploration.archived,
    NULL::text AS action_type,
    NULL::integer AS action_model_id,
    NULL::boolean AS collection_is_official,
    NULL::boolean AS collection_is_personal,
    NULL::text AS question_viz_type,
    NULL::text AS question_database_id,
    NULL::boolean AS question_is_native,
    NULL::timestamp without time zone AS event_timestamp
   FROM public.exploration
UNION
 SELECT event.id AS entity_id,
    ('event_'::text || event.id) AS entity_qualified_id,
    'event'::text AS entity_type,
    event.created_at,
    event.updated_at,
    event.creator_id,
    event.name,
    event.description,
    timeline.collection_id,
    NULL::integer AS made_public_by_user,
    NULL::boolean AS is_embedding_enabled,
    NULL::boolean AS is_verified,
    event.archived,
    NULL::text AS action_type,
    NULL::integer AS action_model_id,
    NULL::boolean AS collection_is_official,
    NULL::boolean AS collection_is_personal,
    NULL::text AS question_viz_type,
    NULL::text AS question_database_id,
    NULL::boolean AS question_is_native,
    event."timestamp" AS event_timestamp
   FROM (public.timeline_event event
     LEFT JOIN public.timeline ON ((event.timeline_id = timeline.id)))
UNION
 SELECT transform.id AS entity_id,
    ('transform_'::text || transform.id) AS entity_qualified_id,
    'transform'::text AS entity_type,
    transform.created_at,
    transform.updated_at,
    transform.creator_id,
    transform.name,
    transform.description,
    NULL::integer AS collection_id,
    NULL::integer AS made_public_by_user,
    NULL::boolean AS is_embedding_enabled,
    NULL::boolean AS is_verified,
    false AS archived,
    NULL::text AS action_type,
    NULL::integer AS action_model_id,
    NULL::boolean AS collection_is_official,
    NULL::boolean AS collection_is_personal,
    NULL::text AS question_viz_type,
    NULL::text AS question_database_id,
    NULL::boolean AS question_is_native,
    NULL::timestamp without time zone AS event_timestamp
   FROM public.transform
UNION
 SELECT glossary.id AS entity_id,
    ('glossary_'::text || glossary.id) AS entity_qualified_id,
    'glossary'::text AS entity_type,
    glossary.created_at,
    glossary.updated_at,
    glossary.creator_id,
    glossary.term AS name,
    glossary.definition AS description,
    NULL::integer AS collection_id,
    NULL::integer AS made_public_by_user,
    NULL::boolean AS is_embedding_enabled,
    NULL::boolean AS is_verified,
    false AS archived,
    NULL::text AS action_type,
    NULL::integer AS action_model_id,
    NULL::boolean AS collection_is_official,
    NULL::boolean AS collection_is_personal,
    NULL::text AS question_viz_type,
    NULL::text AS question_database_id,
    NULL::boolean AS question_is_native,
    NULL::timestamp without time zone AS event_timestamp
   FROM public.glossary;


--
-- Name: v_dashboardcard; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_dashboardcard AS
 SELECT id AS entity_id,
    concat('dashboardcard_', id) AS entity_qualified_id,
    concat('dashboard_', dashboard_id) AS dashboard_qualified_id,
    concat('dashboardtab_', dashboard_tab_id) AS dashboardtab_id,
    concat('card_', card_id) AS card_qualified_id,
    created_at,
    updated_at,
    size_x,
    size_y,
    visualization_settings,
    parameter_mappings
   FROM public.report_dashboardcard;


--
-- Name: v_databases; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_databases AS
 SELECT id AS entity_id,
    concat('database_', id) AS entity_qualified_id,
    created_at,
    updated_at,
    name,
    description,
    engine AS database_type,
    metadata_sync_schedule,
    cache_field_values_schedule,
    timezone,
    is_on_demand,
    auto_run_queries,
    cache_ttl,
    creator_id,
    dbms_version AS db_version
   FROM public.metabase_database
  WHERE (id <> 13371337);


--
-- Name: v_fields; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_fields AS
 SELECT f.id AS entity_id,
    ('field_'::text || f.id) AS entity_qualified_id,
    f.created_at,
    f.updated_at,
    f.name,
    COALESCE(u.display_name, f.display_name) AS display_name,
        CASE
            WHEN u.description_set THEN u.description
            ELSE f.description
        END AS description,
    f.base_type,
    COALESCE(u.visibility_type, f.visibility_type) AS visibility_type,
        CASE
            WHEN u.fk_target_field_id_set THEN u.fk_target_field_id
            ELSE f.fk_target_field_id
        END AS fk_target_field_id,
    COALESCE(u.has_field_values, f.has_field_values) AS has_field_values,
    f.active,
    f.table_id
   FROM (public.metabase_field f
     LEFT JOIN public.metabase_field_user_settings u ON ((u.field_id = f.id)));


--
-- Name: v_group_members; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_group_members AS
 SELECT permissions_group_membership.user_id,
    permissions_group.id AS group_id,
    permissions_group.name AS group_name
   FROM (public.permissions_group_membership
     LEFT JOIN public.permissions_group ON ((permissions_group_membership.group_id = permissions_group.id)))
UNION
 SELECT 0 AS user_id,
    0 AS group_id,
    'Anonymous users'::character varying AS group_name;


--
-- Name: v_mcp_tool_calls; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_mcp_tool_calls AS
 SELECT t.id AS tool_call_id,
    t.created_at,
    t.tool_name,
    t.status,
        CASE t.error_code
            WHEN '-32600'::integer THEN 'Invalid request'::text
            WHEN '-32601'::integer THEN 'Method not found'::text
            WHEN '-32602'::integer THEN 'Invalid params'::text
            WHEN '-32603'::integer THEN 'Internal error'::text
            WHEN '-32000'::integer THEN 'Server error'::text
            ELSE NULL::text
        END AS error_type,
    t.error_message,
    t.duration_ms,
    t.user_id,
    COALESCE((((u.first_name)::text || ' '::text) || (u.last_name)::text), (u.email)::text) AS user_display_name,
    ( SELECT pg.name
           FROM (public.permissions_group_membership pgm
             JOIN public.permissions_group pg ON ((pg.id = pgm.group_id)))
          WHERE ((pgm.user_id = t.user_id) AND (pg.id <> 1))
          ORDER BY pg.name
         LIMIT 1) AS group_name,
    t.client_name,
        CASE t.client_name
            WHEN 'claude'::text THEN 'Claude'::character varying
            WHEN 'chatgpt'::text THEN 'ChatGPT'::character varying
            WHEN 'cursor-vscode'::text THEN 'Cursor'::character varying
            WHEN 'vscode'::text THEN 'VS Code'::character varying
            WHEN 'zed'::text THEN 'Zed'::character varying
            WHEN 'other'::text THEN 'Other'::character varying
            ELSE t.client_name
        END AS client_display_name,
    t.client_version,
    t.tenant_id,
    tn.name AS tenant_name,
    t.ip_address,
    t.user_agent,
    t.sanitized_user_agent
   FROM ((public.mcp_tool_call_log t
     LEFT JOIN public.core_user u ON ((u.id = t.user_id)))
     LEFT JOIN public.tenant tn ON ((tn.id = t.tenant_id)));


--
-- Name: v_metabot_conversations; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_metabot_conversations AS
SELECT
    NULL::character varying(36) AS conversation_id,
    NULL::timestamp with time zone AS created_at,
    NULL::integer AS user_id,
    NULL::text AS title,
    NULL::text AS user_display_name,
    NULL::bigint AS message_count,
    NULL::bigint AS user_message_count,
    NULL::bigint AS assistant_message_count,
    NULL::bigint AS new_message_count,
    NULL::bigint AS total_tokens,
    NULL::bigint AS prompt_tokens,
    NULL::bigint AS completion_tokens,
    NULL::timestamp with time zone AS last_message_at,
    NULL::text AS profile_id,
    NULL::text AS profile_name,
    NULL::character varying(255) AS group_name,
    NULL::character varying(100) AS source,
    NULL::character varying AS source_name,
    NULL::character varying(45) AS ip_address,
    NULL::character varying(512) AS embedding_hostname,
    NULL::character varying(2048) AS embedding_path,
    NULL::character varying(512) AS user_agent,
    NULL::character varying(512) AS sanitized_user_agent,
    NULL::character varying(36) AS forked_from_conversation_id,
    NULL::integer AS tenant_id,
    NULL::text AS tenant_name,
    NULL::character varying(255) AS model;


--
-- Name: v_metabot_messages; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_metabot_messages AS
 SELECT m.id AS message_id,
    m.conversation_id,
    m.created_at,
    m.role,
    m.profile_id,
    m.total_tokens,
    COALESCE(m.user_id, c.user_id) AS user_id,
    m.slack_msg_id,
    m.channel_id
   FROM (public.metabot_message m
     JOIN public.metabot_conversation c ON (((c.id)::text = (m.conversation_id)::text)))
  WHERE (m.forked_from_message_id IS NULL);


--
-- Name: v_query_log; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_query_log AS
 SELECT query_execution.id AS entity_id,
    query_execution.started_at,
    ((query_execution.running_time)::double precision / (1000)::double precision) AS running_time_seconds,
    query_execution.result_rows,
    query_execution.native AS is_native,
    query_execution.context AS query_source,
    query_execution.error,
    COALESCE(query_execution.executor_id, 0) AS user_id,
    query_execution.card_id,
    ('card_'::text || query_execution.card_id) AS card_qualified_id,
    query_execution.dashboard_id,
    ('dashboard_'::text || query_execution.dashboard_id) AS dashboard_qualified_id,
    query_execution.pulse_id,
    query_execution.database_id,
    ('database_'::text || query_execution.database_id) AS database_qualified_id,
    query_execution.cache_hit,
    query_execution.action_id,
    ('action_'::text || query_execution.action_id) AS action_qualified_id,
    query_execution.transform_id,
    ('transform_'::text || query_execution.transform_id) AS transform_qualified_id,
    query_execution.lens_id,
    query_execution.lens_params,
    query.query,
    query_execution.embedding_client,
    query_execution.embedding_client_identifier,
    query_execution.embedding_route,
        CASE
            WHEN ((query_execution.embedding_client)::text ~~ '%-preview'::text) THEN true
            ELSE false
        END AS is_preview,
    query_execution.embedding_sdk_version,
    query_execution.metabase_version,
    query_execution.auth_method,
    query_execution.is_sandboxed,
    query_execution.sandbox_details,
    query_execution.is_impersonated,
    query_execution.is_db_routed,
    query_execution.parameters,
    query_execution.tenant_id,
    query_execution.embedding_hostname,
    query_execution.embedding_path,
    query_execution.user_agent,
    query_execution.sanitized_user_agent,
    query_execution.ip_address
   FROM (public.query_execution
     LEFT JOIN public.query ON ((query_execution.hash = query.query_hash)));


--
-- Name: v_subscriptions; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_subscriptions AS
 WITH agg_recipients AS (
         SELECT pulse_channel_recipient.pulse_channel_id,
            string_agg((core_user.email)::text, ','::text) AS recipients
           FROM (public.pulse_channel_recipient
             LEFT JOIN public.core_user ON ((pulse_channel_recipient.user_id = core_user.id)))
          GROUP BY pulse_channel_recipient.pulse_channel_id
        )
 SELECT pulse.id AS entity_id,
    ('pulse_'::text || pulse.id) AS entity_qualified_id,
    pulse.created_at,
    pulse.updated_at,
    pulse.creator_id,
    pulse.archived,
    ('dashboard_'::text || pulse.dashboard_id) AS dashboard_qualified_id,
    pulse_channel.schedule_type,
    pulse_channel.schedule_day,
    pulse_channel.schedule_hour,
    pulse_channel.channel_type AS recipient_type,
    agg_recipients.recipients,
    NULL::text AS recipient_external,
    pulse.parameters
   FROM ((public.pulse
     LEFT JOIN public.pulse_channel ON ((pulse.id = pulse_channel.pulse_id)))
     LEFT JOIN agg_recipients ON ((pulse_channel.id = agg_recipients.pulse_channel_id)))
  WHERE (pulse.alert_condition IS NULL);


--
-- Name: v_tables; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_tables AS
 SELECT id AS entity_id,
    ('table_'::text || id) AS entity_qualified_id,
    created_at,
    updated_at,
    name,
    display_name,
    description,
    active,
    db_id AS database_id,
    schema,
    is_upload,
    entity_type,
        CASE
            WHEN ((data_layer)::text = 'hidden'::text) THEN 'hidden'::text
            ELSE NULL::text
        END AS visibility_type,
    estimated_row_count,
    view_count,
    owner_email,
    owner_user_id
   FROM public.metabase_table;


--
-- Name: v_task_runs; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_task_runs AS
 SELECT id,
    run_type,
    entity_type,
    entity_id,
        CASE
            WHEN ((entity_type)::text = 'database'::text) THEN ('database_'::text || entity_id)
            WHEN ((entity_type)::text = 'card'::text) THEN ('card_'::text || entity_id)
            WHEN ((entity_type)::text = 'dashboard'::text) THEN ('dashboard_'::text || entity_id)
            ELSE (((entity_type)::text || '_'::text) || entity_id)
        END AS entity_qualified_id,
    started_at,
    ended_at,
        CASE
            WHEN (ended_at IS NOT NULL) THEN (EXTRACT(epoch FROM (ended_at - started_at)))::double precision
            ELSE NULL::double precision
        END AS duration_seconds,
    status,
    process_uuid,
    updated_at
   FROM public.task_run;


--
-- Name: v_tasks; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_tasks AS
 SELECT id,
    task,
    status,
    ('database_'::text || db_id) AS database_qualified_id,
    started_at,
    ended_at,
    ((duration)::double precision / (1000)::double precision) AS duration_seconds,
    task_details AS details,
    run_id
   FROM public.task_history;


--
-- Name: v_tenants; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_tenants AS
 SELECT id AS tenant_id,
    ('tenant_'::text || id) AS entity_qualified_id,
    name,
    slug,
    is_active,
    attributes,
    created_at,
    updated_at,
    tenant_collection_id,
    ('collection_'::text || tenant_collection_id) AS tenant_collection_qualified_id
   FROM public.tenant;


--
-- Name: v_users; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_users AS
 SELECT core_user.id AS user_id,
    ('user_'::text || core_user.id) AS entity_qualified_id,
    core_user.type,
        CASE
            WHEN ((core_user.type)::text = 'api-key'::text) THEN NULL::public.citext
            ELSE core_user.email
        END AS email,
    core_user.first_name,
    core_user.last_name,
    COALESCE((((core_user.first_name)::text || ' '::text) || (core_user.last_name)::text), (core_user.first_name)::text, (core_user.last_name)::text) AS full_name,
    core_user.date_joined,
    core_user.last_login,
    core_user.updated_at,
    core_user.is_superuser AS is_admin,
    core_user.is_active,
    core_user.sso_source,
    core_user.locale,
    core_user.tenant_id,
    ('tenant_'::text || core_user.tenant_id) AS tenant_qualified_id
   FROM public.core_user
UNION
 SELECT 0 AS user_id,
    'user_0'::text AS entity_qualified_id,
    'anonymous'::character varying AS type,
    NULL::public.citext AS email,
    'External'::character varying AS first_name,
    'User'::character varying AS last_name,
    'External User'::text AS full_name,
    NULL::timestamp with time zone AS date_joined,
    NULL::timestamp with time zone AS last_login,
    NULL::timestamp with time zone AS updated_at,
    false AS is_admin,
    NULL::boolean AS is_active,
    NULL::character varying AS sso_source,
    NULL::character varying AS locale,
    NULL::integer AS tenant_id,
    NULL::text AS tenant_qualified_id;


--
-- Name: view_log; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.view_log (
    id integer NOT NULL,
    user_id integer,
    model character varying(16) NOT NULL,
    model_id integer NOT NULL,
    "timestamp" timestamp with time zone NOT NULL,
    metadata text,
    has_access boolean,
    context character varying(32),
    embedding_client character varying(254),
    embedding_sdk_version character varying(254),
    auth_method character varying(32),
    tenant_id integer,
    embedding_hostname character varying(512),
    embedding_path character varying(2048),
    user_agent character varying(512),
    ip_address character varying(45),
    sanitized_user_agent character varying(512),
    embedding_route character varying(64),
    metabase_version character varying(32),
    embedding_client_identifier character varying(254),
    worktree_id integer DEFAULT 1 NOT NULL
);


--
-- Name: COLUMN view_log.has_access; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.view_log.has_access IS 'Whether the user who initiated the view had read access to the item being viewed.';


--
-- Name: COLUMN view_log.context; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.view_log.context IS 'The context of the view, can be collection, question, or dashboard. Only for cards.';


--
-- Name: COLUMN view_log.embedding_client; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.view_log.embedding_client IS 'Used by the embedding team to track SDK usage';


--
-- Name: COLUMN view_log.embedding_sdk_version; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.view_log.embedding_sdk_version IS 'Used by the embedding team to track SDK version usage';


--
-- Name: COLUMN view_log.auth_method; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.view_log.auth_method IS 'Authentication method used (e.g. jwt, saml, api-key, public, guest, etc.)';


--
-- Name: COLUMN view_log.tenant_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.view_log.tenant_id IS 'Tenant ID of the user who generated this view';


--
-- Name: COLUMN view_log.embedding_hostname; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.view_log.embedding_hostname IS 'Hostname from Origin header, PII';


--
-- Name: COLUMN view_log.embedding_path; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.view_log.embedding_path IS 'Path from Referer header (query params stripped), PII';


--
-- Name: COLUMN view_log.user_agent; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.view_log.user_agent IS 'User-Agent header, PII';


--
-- Name: COLUMN view_log.ip_address; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.view_log.ip_address IS 'Client IP address, PII';


--
-- Name: COLUMN view_log.sanitized_user_agent; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.view_log.sanitized_user_agent IS 'Human-friendly parsed User-Agent (e.g. Browser (Chrome/Windows)), PII';


--
-- Name: COLUMN view_log.embedding_route; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.view_log.embedding_route IS 'API route surface (e.g. public, guest-embed, metabot, agent-api)';


--
-- Name: COLUMN view_log.metabase_version; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.view_log.metabase_version IS 'Metabase server version tag at time of insert';


--
-- Name: COLUMN view_log.embedding_client_identifier; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.view_log.embedding_client_identifier IS 'Identifier of the concrete embedding client (e.g. the data-app name) from the X-Metabase-Client-Identifier header';


--
-- Name: v_view_log; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_view_log AS
 SELECT id,
    "timestamp",
    COALESCE(user_id, 0) AS user_id,
    model AS entity_type,
    model_id AS entity_id,
    (((model)::text || '_'::text) || model_id) AS entity_qualified_id,
    embedding_client,
    embedding_client_identifier,
    embedding_route,
        CASE
            WHEN ((embedding_client)::text ~~ '%-preview'::text) THEN true
            ELSE false
        END AS is_preview,
    has_access,
    context,
    embedding_sdk_version,
    metabase_version,
    auth_method,
    tenant_id,
    embedding_hostname,
    embedding_path,
    user_agent,
    sanitized_user_agent,
    ip_address
   FROM public.view_log;


--
-- Name: v_worktree_field; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_worktree_field AS
 SELECT w.id AS worktree_id,
    b.active,
    b.base_type,
    COALESCE(u.caveats, b.caveats) AS caveats,
        CASE
            WHEN (u.effective_type IS NOT NULL) THEN u.coercion_strategy
            ELSE b.coercion_strategy
        END AS coercion_strategy,
    b.created_at,
    COALESCE(u.custom_position, b.custom_position) AS custom_position,
    COALESCE(u.data_sensitivity, b.data_sensitivity) AS data_sensitivity,
    b.database_default,
    b.database_indexed,
    b.database_is_auto_increment,
    b.database_is_generated,
    b.database_is_nullable,
    b.database_is_pk,
    b.database_partitioned,
    b.database_position,
    b.database_required,
    b.database_type,
        CASE
            WHEN u.description_set THEN u.description
            ELSE b.description
        END AS description,
    b.dimension_interestingness,
    COALESCE(u.display_name, b.display_name) AS display_name,
    COALESCE(u.effective_type, b.effective_type) AS effective_type,
    b.fingerprint,
    b.fingerprint_version,
        CASE
            WHEN u.fk_target_field_id_set THEN u.fk_target_field_id
            ELSE b.fk_target_field_id
        END AS fk_target_field_id,
    COALESCE(u.has_field_values, b.has_field_values) AS has_field_values,
    b.id,
    b.is_defective_duplicate,
    COALESCE(u.json_unfolding, b.json_unfolding) AS json_unfolding,
    b.last_analyzed,
    b.name,
    b.nfc_path,
    b.parent_id,
    COALESCE(u.points_of_interest, b.points_of_interest) AS points_of_interest,
    b."position",
    b.preview_display,
        CASE
            WHEN u.semantic_type_set THEN u.semantic_type
            ELSE b.semantic_type
        END AS semantic_type,
    COALESCE(u.settings, b.settings) AS settings,
    b.table_id,
    b.unique_field_helper,
    b.updated_at,
    COALESCE(u.visibility_type, b.visibility_type) AS visibility_type,
    b.fk_target_field_id AS field_fk_target_field_id,
    u.fk_target_field_id AS settings_fk_target_field_id
   FROM ((public.metabase_field b
     CROSS JOIN public.remote_sync_worktree w)
     LEFT JOIN public.metabase_field_user_settings u ON (((u.field_id = b.id) AND (u.worktree_id = w.id))));


--
-- Name: v_worktree_table; Type: VIEW; Schema: public; Owner: -
--

CREATE VIEW public.v_worktree_table AS
 SELECT w.id AS worktree_id,
    b.active,
    b.archived_at,
    COALESCE(u.caveats, b.caveats) AS caveats,
    b.created_at,
    COALESCE(u.data_authority, b.data_authority) AS data_authority,
        CASE
            WHEN u.data_layer_set THEN u.data_layer
            ELSE b.data_layer
        END AS data_layer,
        CASE
            WHEN u.data_source_set THEN u.data_source
            ELSE b.data_source
        END AS data_source,
    b.database_require_filter,
    b.db_id,
    b.deactivated_at,
        CASE
            WHEN u.description_set THEN u.description
            ELSE b.description
        END AS description,
    COALESCE(u.display_name, b.display_name) AS display_name,
    COALESCE(u.entity_type, b.entity_type) AS entity_type,
    b.estimated_row_count,
    COALESCE(u.field_order, b.field_order) AS field_order,
    b.id,
    b.initial_sync_status,
    b.is_defective_duplicate,
    b.is_upload,
    b.is_writable,
    b.name,
    COALESCE(u.owner_email, b.owner_email) AS owner_email,
    COALESCE(u.owner_user_id, b.owner_user_id) AS owner_user_id,
    COALESCE(u.points_of_interest, b.points_of_interest) AS points_of_interest,
    b.schema,
    COALESCE(u.show_in_getting_started, b.show_in_getting_started) AS show_in_getting_started,
    b.transform_target,
    b.unique_table_helper,
    b.updated_at,
    b.view_count
   FROM ((public.metabase_table b
     CROSS JOIN public.remote_sync_worktree w)
     LEFT JOIN public.metabase_table_user_settings u ON (((u.table_id = b.id) AND (u.worktree_id = w.id))));


--
-- Name: view_log_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.view_log ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.view_log_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: workspace; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.workspace (
    id integer NOT NULL,
    name character varying(254) NOT NULL,
    creator_id integer,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    idempotency_key character varying(255)
);


--
-- Name: TABLE workspace; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.workspace IS 'Groups one or more databases with override credentials and per-database schema config';


--
-- Name: COLUMN workspace.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.workspace.id IS 'Unique ID';


--
-- Name: COLUMN workspace.name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.workspace.name IS 'Display name of the workspace';


--
-- Name: COLUMN workspace.creator_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.workspace.creator_id IS 'User who created this workspace';


--
-- Name: COLUMN workspace.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.workspace.created_at IS 'When this workspace was created';


--
-- Name: COLUMN workspace.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.workspace.updated_at IS 'When this workspace was last updated';


--
-- Name: COLUMN workspace.idempotency_key; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.workspace.idempotency_key IS 'Idempotency-Key header of the request that created this workspace, unique per creator';


--
-- Name: workspace_database; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.workspace_database (
    id integer NOT NULL,
    workspace_id integer NOT NULL,
    database_id integer NOT NULL,
    database_details text NOT NULL,
    output_namespace character varying(254) NOT NULL,
    input_schemas text NOT NULL,
    status character varying(254) DEFAULT 'unprovisioned'::character varying NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


--
-- Name: TABLE workspace_database; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.workspace_database IS 'Associates a workspace with a database, with override credentials and schema config';


--
-- Name: COLUMN workspace_database.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.workspace_database.id IS 'Unique ID';


--
-- Name: COLUMN workspace_database.workspace_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.workspace_database.workspace_id IS 'The workspace this row belongs to';


--
-- Name: COLUMN workspace_database.database_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.workspace_database.database_id IS 'The underlying database this row configures';


--
-- Name: COLUMN workspace_database.database_details; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.workspace_database.database_details IS 'JSON-encoded override connection details';


--
-- Name: COLUMN workspace_database.output_namespace; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.workspace_database.output_namespace IS 'Driver-opaque namespace string where workspace output tables are written (schema on Postgres-shaped drivers, database name on MySQL)';


--
-- Name: COLUMN workspace_database.input_schemas; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.workspace_database.input_schemas IS 'JSON array of input schema names';


--
-- Name: COLUMN workspace_database.status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.workspace_database.status IS 'Provisioning state';


--
-- Name: COLUMN workspace_database.created_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.workspace_database.created_at IS 'When this row was created';


--
-- Name: COLUMN workspace_database.updated_at; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.workspace_database.updated_at IS 'When this row was last updated';


--
-- Name: workspace_database_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.workspace_database ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.workspace_database_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: workspace_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.workspace ALTER COLUMN id ADD GENERATED BY DEFAULT AS IDENTITY (
    SEQUENCE NAME public.workspace_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- Name: query_execution_2027_01; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.query_execution ATTACH PARTITION public.query_execution_2027_01 FOR VALUES FROM ('1970-01-01 00:00:00+00') TO ('2027-02-01 00:00:00+00');


--
-- Name: query_execution_2027_02; Type: TABLE ATTACH; Schema: public; Owner: -
--

ALTER TABLE ONLY public.query_execution ATTACH PARTITION public.query_execution_2027_02 FOR VALUES FROM ('2027-02-01 00:00:00+00') TO ('2027-03-01 00:00:00+00');


--
-- Name: action action_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.action
    ADD CONSTRAINT action_pkey PRIMARY KEY (id);


--
-- Name: action_test action_test_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.action_test
    ADD CONSTRAINT action_test_pkey PRIMARY KEY (id);


--
-- Name: agent_api_call_log agent_api_call_log_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.agent_api_call_log
    ADD CONSTRAINT agent_api_call_log_pkey PRIMARY KEY (id);


--
-- Name: ai_usage_log ai_usage_log_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ai_usage_log
    ADD CONSTRAINT ai_usage_log_pkey PRIMARY KEY (id);


--
-- Name: analysis_finding_error analysis_finding_error_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.analysis_finding_error
    ADD CONSTRAINT analysis_finding_error_pkey PRIMARY KEY (id);


--
-- Name: analysis_finding analysis_finding_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.analysis_finding
    ADD CONSTRAINT analysis_finding_pkey PRIMARY KEY (id);


--
-- Name: analysis_finding_status analysis_finding_status_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.analysis_finding_status
    ADD CONSTRAINT analysis_finding_status_pkey PRIMARY KEY (id);


--
-- Name: api_key api_key_key_prefix_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.api_key
    ADD CONSTRAINT api_key_key_prefix_key UNIQUE (key_prefix);


--
-- Name: api_key api_key_name_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.api_key
    ADD CONSTRAINT api_key_name_key UNIQUE (name);


--
-- Name: api_key api_key_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.api_key
    ADD CONSTRAINT api_key_pkey PRIMARY KEY (id);


--
-- Name: api_key_usage_log api_key_usage_log_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.api_key_usage_log
    ADD CONSTRAINT api_key_usage_log_pkey PRIMARY KEY (id);


--
-- Name: audit_log audit_log_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.audit_log
    ADD CONSTRAINT audit_log_pkey PRIMARY KEY (id);


--
-- Name: auth_identity auth_identity_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_identity
    ADD CONSTRAINT auth_identity_pkey PRIMARY KEY (id);


--
-- Name: bookmark_ordering bookmark_ordering_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bookmark_ordering
    ADD CONSTRAINT bookmark_ordering_pkey PRIMARY KEY (id);


--
-- Name: cache_config cache_config_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cache_config
    ADD CONSTRAINT cache_config_pkey PRIMARY KEY (id);


--
-- Name: card_bookmark card_bookmark_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.card_bookmark
    ADD CONSTRAINT card_bookmark_pkey PRIMARY KEY (id);


--
-- Name: card_label card_label_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.card_label
    ADD CONSTRAINT card_label_pkey PRIMARY KEY (id);


--
-- Name: card_test card_test_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.card_test
    ADD CONSTRAINT card_test_pkey PRIMARY KEY (id);


--
-- Name: change_log change_log_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.change_log
    ADD CONSTRAINT change_log_pkey PRIMARY KEY (id);


--
-- Name: channel channel_name_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.channel
    ADD CONSTRAINT channel_name_key UNIQUE (name);


--
-- Name: channel channel_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.channel
    ADD CONSTRAINT channel_pkey PRIMARY KEY (id);


--
-- Name: channel_template channel_template_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.channel_template
    ADD CONSTRAINT channel_template_pkey PRIMARY KEY (id);


--
-- Name: cloud_migration cloud_migration_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cloud_migration
    ADD CONSTRAINT cloud_migration_pkey PRIMARY KEY (id);


--
-- Name: collection_bookmark collection_bookmark_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.collection_bookmark
    ADD CONSTRAINT collection_bookmark_pkey PRIMARY KEY (id);


--
-- Name: collection collection_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.collection
    ADD CONSTRAINT collection_pkey PRIMARY KEY (id);


--
-- Name: collection_permission_graph_revision collection_revision_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.collection_permission_graph_revision
    ADD CONSTRAINT collection_revision_pkey PRIMARY KEY (id);


--
-- Name: comment comment_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.comment
    ADD CONSTRAINT comment_pkey PRIMARY KEY (id);


--
-- Name: comment_reaction comment_reaction_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.comment_reaction
    ADD CONSTRAINT comment_reaction_pkey PRIMARY KEY (id);


--
-- Name: connection_impersonations conn_impersonation_unique_group_id_db_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.connection_impersonations
    ADD CONSTRAINT conn_impersonation_unique_group_id_db_id UNIQUE (group_id, db_id);


--
-- Name: connection_impersonations connection_impersonations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.connection_impersonations
    ADD CONSTRAINT connection_impersonations_pkey PRIMARY KEY (id);


--
-- Name: content_diagnostics_finding content_diagnostics_finding_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.content_diagnostics_finding
    ADD CONSTRAINT content_diagnostics_finding_pkey PRIMARY KEY (id);


--
-- Name: content_translation content_translation_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.content_translation
    ADD CONSTRAINT content_translation_pkey PRIMARY KEY (id);


--
-- Name: core_session core_session_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.core_session
    ADD CONSTRAINT core_session_pkey PRIMARY KEY (id);


--
-- Name: core_user core_user_email_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.core_user
    ADD CONSTRAINT core_user_email_key UNIQUE (email);


--
-- Name: core_user core_user_entity_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.core_user
    ADD CONSTRAINT core_user_entity_id_key UNIQUE (entity_id);


--
-- Name: core_user core_user_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.core_user
    ADD CONSTRAINT core_user_pkey PRIMARY KEY (id);


--
-- Name: custom_viz_plugin custom_viz_plugin_identifier_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.custom_viz_plugin
    ADD CONSTRAINT custom_viz_plugin_identifier_key UNIQUE (identifier);


--
-- Name: custom_viz_plugin custom_viz_plugin_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.custom_viz_plugin
    ADD CONSTRAINT custom_viz_plugin_pkey PRIMARY KEY (id);


--
-- Name: dashboard_bookmark dashboard_bookmark_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dashboard_bookmark
    ADD CONSTRAINT dashboard_bookmark_pkey PRIMARY KEY (id);


--
-- Name: dashboard_favorite dashboard_favorite_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dashboard_favorite
    ADD CONSTRAINT dashboard_favorite_pkey PRIMARY KEY (id);


--
-- Name: dashboard_tab dashboard_tab_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dashboard_tab
    ADD CONSTRAINT dashboard_tab_pkey PRIMARY KEY (id);


--
-- Name: dashboardcard_series dashboardcard_series_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dashboardcard_series
    ADD CONSTRAINT dashboardcard_series_pkey PRIMARY KEY (id);


--
-- Name: data_app data_app_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.data_app
    ADD CONSTRAINT data_app_pkey PRIMARY KEY (id);


--
-- Name: data_complexity_score data_complexity_score_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.data_complexity_score
    ADD CONSTRAINT data_complexity_score_pkey PRIMARY KEY (id);


--
-- Name: data_edit_undo_chain data_edit_undo_chain_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.data_edit_undo_chain
    ADD CONSTRAINT data_edit_undo_chain_pkey PRIMARY KEY (id);


--
-- Name: data_permissions data_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.data_permissions
    ADD CONSTRAINT data_permissions_pkey PRIMARY KEY (id);


--
-- Name: databasechangelog_version databasechangelog_version_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.databasechangelog_version
    ADD CONSTRAINT databasechangelog_version_pkey PRIMARY KEY (id);


--
-- Name: db_router db_router_database_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.db_router
    ADD CONSTRAINT db_router_database_id_key UNIQUE (database_id);


--
-- Name: db_router db_router_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.db_router
    ADD CONSTRAINT db_router_pkey PRIMARY KEY (id);


--
-- Name: dependency dependency_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dependency
    ADD CONSTRAINT dependency_pkey PRIMARY KEY (id);


--
-- Name: dependency_status dependency_status_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dependency_status
    ADD CONSTRAINT dependency_status_pkey PRIMARY KEY (id);


--
-- Name: dimension dimension_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dimension
    ADD CONSTRAINT dimension_pkey PRIMARY KEY (id);


--
-- Name: document_bookmark document_bookmark_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.document_bookmark
    ADD CONSTRAINT document_bookmark_pkey PRIMARY KEY (id);


--
-- Name: document document_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.document
    ADD CONSTRAINT document_pkey PRIMARY KEY (id);


--
-- Name: embedding_sdk_react_18_host embedding_sdk_react_18_host_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.embedding_sdk_react_18_host
    ADD CONSTRAINT embedding_sdk_react_18_host_pkey PRIMARY KEY (id);


--
-- Name: embedding_theme embedding_theme_entity_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.embedding_theme
    ADD CONSTRAINT embedding_theme_entity_id_key UNIQUE (entity_id);


--
-- Name: embedding_theme embedding_theme_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.embedding_theme
    ADD CONSTRAINT embedding_theme_pkey PRIMARY KEY (id);


--
-- Name: exploration_block exploration_block_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exploration_block
    ADD CONSTRAINT exploration_block_pkey PRIMARY KEY (id);


--
-- Name: exploration_bookmark exploration_bookmark_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exploration_bookmark
    ADD CONSTRAINT exploration_bookmark_pkey PRIMARY KEY (id);


--
-- Name: exploration_page exploration_page_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exploration_page
    ADD CONSTRAINT exploration_page_pkey PRIMARY KEY (id);


--
-- Name: exploration exploration_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exploration
    ADD CONSTRAINT exploration_pkey PRIMARY KEY (id);


--
-- Name: exploration_query exploration_query_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exploration_query
    ADD CONSTRAINT exploration_query_pkey PRIMARY KEY (id);


--
-- Name: exploration_query_result exploration_query_result_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exploration_query_result
    ADD CONSTRAINT exploration_query_result_pkey PRIMARY KEY (id);


--
-- Name: exploration_thread exploration_thread_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exploration_thread
    ADD CONSTRAINT exploration_thread_pkey PRIMARY KEY (id);


--
-- Name: exploration_thread_timeline exploration_thread_timeline_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exploration_thread_timeline
    ADD CONSTRAINT exploration_thread_timeline_pkey PRIMARY KEY (id);


--
-- Name: application_permissions_revision general_permissions_revision_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.application_permissions_revision
    ADD CONSTRAINT general_permissions_revision_pkey PRIMARY KEY (id);


--
-- Name: glossary glossary_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.glossary
    ADD CONSTRAINT glossary_pkey PRIMARY KEY (id);


--
-- Name: sandboxes group_table_access_policy_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sandboxes
    ADD CONSTRAINT group_table_access_policy_pkey PRIMARY KEY (id);


--
-- Name: health_inspector_runs health_inspector_runs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.health_inspector_runs
    ADD CONSTRAINT health_inspector_runs_pkey PRIMARY KEY (id);


--
-- Name: cache_config idx_cache_config_unique_model; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cache_config
    ADD CONSTRAINT idx_cache_config_unique_model UNIQUE (model, model_id, worktree_id);


--
-- Name: change_log idx_change_log_position; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.change_log
    ADD CONSTRAINT idx_change_log_position UNIQUE ("position", worktree_id);


--
-- Name: databasechangelog idx_databasechangelog_id_author_filename; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.databasechangelog
    ADD CONSTRAINT idx_databasechangelog_id_author_filename UNIQUE (id, author, filename);


--
-- Name: document_bookmark idx_document_bookmark_user_document_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.document_bookmark
    ADD CONSTRAINT idx_document_bookmark_user_document_unique UNIQUE (user_id, document_id, worktree_id);


--
-- Name: exploration_bookmark idx_exploration_bookmark_user_exploration_unique; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exploration_bookmark
    ADD CONSTRAINT idx_exploration_bookmark_user_exploration_unique UNIQUE (user_id, exploration_id, worktree_id);


--
-- Name: search_index_metadata idx_search_index_metadata_unique_status; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.search_index_metadata
    ADD CONSTRAINT idx_search_index_metadata_unique_status UNIQUE (engine, version, lang_code, status);


--
-- Name: content_diagnostics_finding idx_uniq_cd_finding; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.content_diagnostics_finding
    ADD CONSTRAINT idx_uniq_cd_finding UNIQUE (scan_id, entity_type, entity_id, finding_type, worktree_id);


--
-- Name: metabase_field_user_settings idx_uniq_metabase_field_user_settings_field_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabase_field_user_settings
    ADD CONSTRAINT idx_uniq_metabase_field_user_settings_field_id UNIQUE (field_id, worktree_id);


--
-- Name: metabase_table_user_settings idx_uniq_metabase_table_user_settings_table_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabase_table_user_settings
    ADD CONSTRAINT idx_uniq_metabase_table_user_settings_table_id UNIQUE (table_id, worktree_id);


--
-- Name: osi_ai_context idx_uniq_osi_ai_context_entity; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.osi_ai_context
    ADD CONSTRAINT idx_uniq_osi_ai_context_entity UNIQUE (entity_type, entity_local_id);


--
-- Name: metabase_table idx_uniq_table_db_id_schema_name; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabase_table
    ADD CONSTRAINT idx_uniq_table_db_id_schema_name UNIQUE (db_id, schema, name);


--
-- Name: source_replacement_run idx_unique_active_source_replacement_run; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.source_replacement_run
    ADD CONSTRAINT idx_unique_active_source_replacement_run UNIQUE (is_active, worktree_id);


--
-- Name: transform_dag_run idx_unique_active_transform_dag_run; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform_dag_run
    ADD CONSTRAINT idx_unique_active_transform_dag_run UNIQUE (source_transform_id, is_active, worktree_id);


--
-- Name: transform_run idx_unique_active_transform_run; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform_run
    ADD CONSTRAINT idx_unique_active_transform_run UNIQUE (transform_id, is_active, worktree_id);


--
-- Name: analysis_finding idx_unique_analysis_finding; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.analysis_finding
    ADD CONSTRAINT idx_unique_analysis_finding UNIQUE (entity_type, entity_id, worktree_id);


--
-- Name: analysis_finding_status idx_unique_analysis_finding_status; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.analysis_finding_status
    ADD CONSTRAINT idx_unique_analysis_finding_status UNIQUE (entity_type, entity_id, worktree_id);


--
-- Name: report_cardfavorite idx_unique_cardfavorite_card_id_owner_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.report_cardfavorite
    ADD CONSTRAINT idx_unique_cardfavorite_card_id_owner_id UNIQUE (card_id, owner_id, worktree_id);


--
-- Name: data_permissions idx_unique_data_permissions; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.data_permissions
    ADD CONSTRAINT idx_unique_data_permissions UNIQUE (group_id, perm_type, db_id, unique_perms_helper);


--
-- Name: dependency idx_unique_dependency; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dependency
    ADD CONSTRAINT idx_unique_dependency UNIQUE (from_entity_type, from_entity_id, to_entity_type, to_entity_id, worktree_id);


--
-- Name: dependency_status idx_unique_dependency_status; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dependency_status
    ADD CONSTRAINT idx_unique_dependency_status UNIQUE (entity_type, entity_id, worktree_id);


--
-- Name: metabase_field idx_unique_field; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabase_field
    ADD CONSTRAINT idx_unique_field UNIQUE (name, table_id, unique_field_helper);


--
-- Name: metabase_database idx_unique_metabase_database_router_database_id_name; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabase_database
    ADD CONSTRAINT idx_unique_metabase_database_router_database_id_name UNIQUE (router_database_id, name);


--
-- Name: result_metadata_status idx_unique_result_metadata_status; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.result_metadata_status
    ADD CONSTRAINT idx_unique_result_metadata_status UNIQUE (entity_type, entity_id, worktree_id);


--
-- Name: metabase_table idx_unique_table; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabase_table
    ADD CONSTRAINT idx_unique_table UNIQUE (db_id, name, unique_table_helper);


--
-- Name: table_remapping idx_unique_table_remapping_source; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.table_remapping
    ADD CONSTRAINT idx_unique_table_remapping_source UNIQUE (database_id, from_db, from_schema, from_table_name);


--
-- Name: table_remapping idx_unique_table_remapping_target; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.table_remapping
    ADD CONSTRAINT idx_unique_table_remapping_target UNIQUE (database_id, to_db, to_schema, to_table_name);


--
-- Name: workspace_database idx_unique_workspace_database; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.workspace_database
    ADD CONSTRAINT idx_unique_workspace_database UNIQUE (workspace_id, database_id);


--
-- Name: label label_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.label
    ADD CONSTRAINT label_pkey PRIMARY KEY (id);


--
-- Name: label label_slug_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.label
    ADD CONSTRAINT label_slug_key UNIQUE (slug);


--
-- Name: login_history login_history_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.login_history
    ADD CONSTRAINT login_history_pkey PRIMARY KEY (id);


--
-- Name: mcp_feedback mcp_feedback_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mcp_feedback
    ADD CONSTRAINT mcp_feedback_pkey PRIMARY KEY (id);


--
-- Name: mcp_group_permission mcp_group_permission_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mcp_group_permission
    ADD CONSTRAINT mcp_group_permission_pkey PRIMARY KEY (id);


--
-- Name: mcp_query_handle mcp_query_handle_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mcp_query_handle
    ADD CONSTRAINT mcp_query_handle_pkey PRIMARY KEY (id);


--
-- Name: mcp_session_log mcp_session_log_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mcp_session_log
    ADD CONSTRAINT mcp_session_log_pkey PRIMARY KEY (id);


--
-- Name: mcp_tool_call_log mcp_tool_call_log_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mcp_tool_call_log
    ADD CONSTRAINT mcp_tool_call_log_pkey PRIMARY KEY (id);


--
-- Name: measure measure_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.measure
    ADD CONSTRAINT measure_pkey PRIMARY KEY (id);


--
-- Name: measure_test measure_test_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.measure_test
    ADD CONSTRAINT measure_test_pkey PRIMARY KEY (id);


--
-- Name: metabase_cluster_lock metabase_cluster_lock_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabase_cluster_lock
    ADD CONSTRAINT metabase_cluster_lock_pkey PRIMARY KEY (lock_name);


--
-- Name: metabase_database metabase_database_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabase_database
    ADD CONSTRAINT metabase_database_pkey PRIMARY KEY (id);


--
-- Name: metabase_field metabase_field_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabase_field
    ADD CONSTRAINT metabase_field_pkey PRIMARY KEY (id);


--
-- Name: metabase_field_user_settings metabase_field_user_settings_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabase_field_user_settings
    ADD CONSTRAINT metabase_field_user_settings_pkey PRIMARY KEY (id);


--
-- Name: metabase_fieldvalues metabase_fieldvalues_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabase_fieldvalues
    ADD CONSTRAINT metabase_fieldvalues_pkey PRIMARY KEY (id);


--
-- Name: metabase_table_indexes metabase_table_indexes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabase_table_indexes
    ADD CONSTRAINT metabase_table_indexes_pkey PRIMARY KEY (id);


--
-- Name: metabase_table metabase_table_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabase_table
    ADD CONSTRAINT metabase_table_pkey PRIMARY KEY (id);


--
-- Name: metabase_table_user_settings metabase_table_user_settings_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabase_table_user_settings
    ADD CONSTRAINT metabase_table_user_settings_pkey PRIMARY KEY (id);


--
-- Name: metabot_conversation metabot_conversation_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabot_conversation
    ADD CONSTRAINT metabot_conversation_pkey PRIMARY KEY (id);


--
-- Name: metabot metabot_entity_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabot
    ADD CONSTRAINT metabot_entity_id_key UNIQUE (entity_id);


--
-- Name: metabot_feedback metabot_feedback_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabot_feedback
    ADD CONSTRAINT metabot_feedback_pkey PRIMARY KEY (id);


--
-- Name: metabot_group_limit metabot_group_limit_group_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabot_group_limit
    ADD CONSTRAINT metabot_group_limit_group_id_key UNIQUE (group_id);


--
-- Name: metabot_group_limit metabot_group_limit_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabot_group_limit
    ADD CONSTRAINT metabot_group_limit_pkey PRIMARY KEY (id);


--
-- Name: metabot_instance_limit metabot_instance_limit_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabot_instance_limit
    ADD CONSTRAINT metabot_instance_limit_pkey PRIMARY KEY (id);


--
-- Name: metabot_instance_limit metabot_instance_limit_tenant_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabot_instance_limit
    ADD CONSTRAINT metabot_instance_limit_tenant_id_key UNIQUE (tenant_id);


--
-- Name: metabot_llm_call metabot_llm_call_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabot_llm_call
    ADD CONSTRAINT metabot_llm_call_pkey PRIMARY KEY (id);


--
-- Name: metabot_message metabot_message_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabot_message
    ADD CONSTRAINT metabot_message_pkey PRIMARY KEY (id);


--
-- Name: metabot_permissions metabot_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabot_permissions
    ADD CONSTRAINT metabot_permissions_pkey PRIMARY KEY (id);


--
-- Name: metabot metabot_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabot
    ADD CONSTRAINT metabot_pkey PRIMARY KEY (id);


--
-- Name: metabot_prompt metabot_prompt_entity_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabot_prompt
    ADD CONSTRAINT metabot_prompt_entity_id_key UNIQUE (entity_id);


--
-- Name: metabot_prompt metabot_prompt_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabot_prompt
    ADD CONSTRAINT metabot_prompt_pkey PRIMARY KEY (id);


--
-- Name: metabot_source_feedback metabot_source_feedback_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabot_source_feedback
    ADD CONSTRAINT metabot_source_feedback_pkey PRIMARY KEY (id);


--
-- Name: metabot_tool_call metabot_tool_call_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabot_tool_call
    ADD CONSTRAINT metabot_tool_call_pkey PRIMARY KEY (id);


--
-- Name: metabot_used_table metabot_used_table_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabot_used_table
    ADD CONSTRAINT metabot_used_table_pkey PRIMARY KEY (id);


--
-- Name: metric metric_entity_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metric
    ADD CONSTRAINT metric_entity_id_key UNIQUE (entity_id);


--
-- Name: metric_important_field metric_important_field_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metric_important_field
    ADD CONSTRAINT metric_important_field_pkey PRIMARY KEY (id);


--
-- Name: metric metric_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metric
    ADD CONSTRAINT metric_pkey PRIMARY KEY (id);


--
-- Name: model_index model_index_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.model_index
    ADD CONSTRAINT model_index_pkey PRIMARY KEY (id);


--
-- Name: moderation_review moderation_review_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.moderation_review
    ADD CONSTRAINT moderation_review_pkey PRIMARY KEY (id);


--
-- Name: native_query_snippet native_query_snippet_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.native_query_snippet
    ADD CONSTRAINT native_query_snippet_pkey PRIMARY KEY (id);


--
-- Name: notification_card notification_card_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notification_card
    ADD CONSTRAINT notification_card_pkey PRIMARY KEY (id);


--
-- Name: notification_handler notification_handler_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notification_handler
    ADD CONSTRAINT notification_handler_pkey PRIMARY KEY (id);


--
-- Name: notification notification_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notification
    ADD CONSTRAINT notification_pkey PRIMARY KEY (id);


--
-- Name: notification_recipient notification_recipient_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notification_recipient
    ADD CONSTRAINT notification_recipient_pkey PRIMARY KEY (id);


--
-- Name: notification_subscription notification_subscription_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notification_subscription
    ADD CONSTRAINT notification_subscription_pkey PRIMARY KEY (id);


--
-- Name: oauth_access_token oauth_access_token_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.oauth_access_token
    ADD CONSTRAINT oauth_access_token_pkey PRIMARY KEY (id);


--
-- Name: oauth_authorization_code oauth_authorization_code_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.oauth_authorization_code
    ADD CONSTRAINT oauth_authorization_code_pkey PRIMARY KEY (id);


--
-- Name: oauth_client_event oauth_client_event_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.oauth_client_event
    ADD CONSTRAINT oauth_client_event_pkey PRIMARY KEY (id);


--
-- Name: oauth_client oauth_client_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.oauth_client
    ADD CONSTRAINT oauth_client_pkey PRIMARY KEY (id);


--
-- Name: oauth_refresh_token oauth_refresh_token_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.oauth_refresh_token
    ADD CONSTRAINT oauth_refresh_token_pkey PRIMARY KEY (id);


--
-- Name: osi_ai_context osi_ai_context_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.osi_ai_context
    ADD CONSTRAINT osi_ai_context_pkey PRIMARY KEY (id);


--
-- Name: parameter_card parameter_card_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.parameter_card
    ADD CONSTRAINT parameter_card_pkey PRIMARY KEY (id);


--
-- Name: permissions_group permissions_group_entity_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.permissions_group
    ADD CONSTRAINT permissions_group_entity_id_key UNIQUE (entity_id);


--
-- Name: permissions permissions_group_id_object_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.permissions
    ADD CONSTRAINT permissions_group_id_object_key UNIQUE (group_id, object);


--
-- Name: permissions_group permissions_group_magic_group_type_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.permissions_group
    ADD CONSTRAINT permissions_group_magic_group_type_key UNIQUE (magic_group_type);


--
-- Name: permissions_group_membership permissions_group_membership_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.permissions_group_membership
    ADD CONSTRAINT permissions_group_membership_pkey PRIMARY KEY (id);


--
-- Name: permissions_group permissions_group_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.permissions_group
    ADD CONSTRAINT permissions_group_pkey PRIMARY KEY (id);


--
-- Name: permissions permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.permissions
    ADD CONSTRAINT permissions_pkey PRIMARY KEY (id);


--
-- Name: permissions_revision permissions_revision_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.permissions_revision
    ADD CONSTRAINT permissions_revision_pkey PRIMARY KEY (id);


--
-- Name: persisted_info persisted_info_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.persisted_info
    ADD CONSTRAINT persisted_info_pkey PRIMARY KEY (id);


--
-- Name: databasechangelog_first_run pk_databasechangelog_first_run; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.databasechangelog_first_run
    ADD CONSTRAINT pk_databasechangelog_first_run PRIMARY KEY (changeset_id, author, filename);


--
-- Name: impersonation_query_cache pk_impersonation_query_cache; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.impersonation_query_cache
    ADD CONSTRAINT pk_impersonation_query_cache PRIMARY KEY (id);


--
-- Name: implicit_action pk_implicit_action; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.implicit_action
    ADD CONSTRAINT pk_implicit_action PRIMARY KEY (action_id);


--
-- Name: python_library pk_python_library; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.python_library
    ADD CONSTRAINT pk_python_library PRIMARY KEY (id);


--
-- Name: qrtz_blob_triggers pk_qrtz_blob_triggers; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.qrtz_blob_triggers
    ADD CONSTRAINT pk_qrtz_blob_triggers PRIMARY KEY (sched_name, trigger_name, trigger_group);


--
-- Name: qrtz_calendars pk_qrtz_calendars; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.qrtz_calendars
    ADD CONSTRAINT pk_qrtz_calendars PRIMARY KEY (sched_name, calendar_name);


--
-- Name: qrtz_cron_triggers pk_qrtz_cron_triggers; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.qrtz_cron_triggers
    ADD CONSTRAINT pk_qrtz_cron_triggers PRIMARY KEY (sched_name, trigger_name, trigger_group);


--
-- Name: qrtz_fired_triggers pk_qrtz_fired_triggers; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.qrtz_fired_triggers
    ADD CONSTRAINT pk_qrtz_fired_triggers PRIMARY KEY (sched_name, entry_id);


--
-- Name: qrtz_job_details pk_qrtz_job_details; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.qrtz_job_details
    ADD CONSTRAINT pk_qrtz_job_details PRIMARY KEY (sched_name, job_name, job_group);


--
-- Name: qrtz_locks pk_qrtz_locks; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.qrtz_locks
    ADD CONSTRAINT pk_qrtz_locks PRIMARY KEY (sched_name, lock_name);


--
-- Name: qrtz_scheduler_state pk_qrtz_scheduler_state; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.qrtz_scheduler_state
    ADD CONSTRAINT pk_qrtz_scheduler_state PRIMARY KEY (sched_name, instance_name);


--
-- Name: qrtz_simple_triggers pk_qrtz_simple_triggers; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.qrtz_simple_triggers
    ADD CONSTRAINT pk_qrtz_simple_triggers PRIMARY KEY (sched_name, trigger_name, trigger_group);


--
-- Name: qrtz_simprop_triggers pk_qrtz_simprop_triggers; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.qrtz_simprop_triggers
    ADD CONSTRAINT pk_qrtz_simprop_triggers PRIMARY KEY (sched_name, trigger_name, trigger_group);


--
-- Name: qrtz_triggers pk_qrtz_triggers; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.qrtz_triggers
    ADD CONSTRAINT pk_qrtz_triggers PRIMARY KEY (sched_name, trigger_name, trigger_group);


--
-- Name: query_action pk_query_action; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.query_action
    ADD CONSTRAINT pk_query_action PRIMARY KEY (action_id);


--
-- Name: qrtz_paused_trigger_grps pk_sched_name; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.qrtz_paused_trigger_grps
    ADD CONSTRAINT pk_sched_name PRIMARY KEY (sched_name, trigger_group);


--
-- Name: premium_features_token_cache premium_features_token_cache_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.premium_features_token_cache
    ADD CONSTRAINT premium_features_token_cache_pkey PRIMARY KEY (token_hash);


--
-- Name: pulse_card pulse_card_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pulse_card
    ADD CONSTRAINT pulse_card_pkey PRIMARY KEY (id);


--
-- Name: pulse_channel pulse_channel_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pulse_channel
    ADD CONSTRAINT pulse_channel_pkey PRIMARY KEY (id);


--
-- Name: pulse_channel_recipient pulse_channel_recipient_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pulse_channel_recipient
    ADD CONSTRAINT pulse_channel_recipient_pkey PRIMARY KEY (id);


--
-- Name: pulse pulse_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pulse
    ADD CONSTRAINT pulse_pkey PRIMARY KEY (id);


--
-- Name: query_cache query_cache_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.query_cache
    ADD CONSTRAINT query_cache_pkey PRIMARY KEY (query_hash);


--
-- Name: query_field query_field_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.query_field
    ADD CONSTRAINT query_field_pkey PRIMARY KEY (id);


--
-- Name: query query_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.query
    ADD CONSTRAINT query_pkey PRIMARY KEY (query_hash);


--
-- Name: query_table query_table_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.query_table
    ADD CONSTRAINT query_table_pkey PRIMARY KEY (id);


--
-- Name: queue_message_outbox queue_message_outbox_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.queue_message_outbox
    ADD CONSTRAINT queue_message_outbox_pkey PRIMARY KEY (id);


--
-- Name: recent_views recent_views_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.recent_views
    ADD CONSTRAINT recent_views_pkey PRIMARY KEY (id);


--
-- Name: remote_sync_object_for_downgrade remote_sync_object_for_downgrade_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.remote_sync_object_for_downgrade
    ADD CONSTRAINT remote_sync_object_for_downgrade_pkey PRIMARY KEY (id);


--
-- Name: remote_sync_object remote_sync_object_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.remote_sync_object
    ADD CONSTRAINT remote_sync_object_pkey PRIMARY KEY (id);


--
-- Name: remote_sync_task remote_sync_task_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.remote_sync_task
    ADD CONSTRAINT remote_sync_task_pkey PRIMARY KEY (id);


--
-- Name: remote_sync_worktree remote_sync_worktree_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.remote_sync_worktree
    ADD CONSTRAINT remote_sync_worktree_pkey PRIMARY KEY (id);


--
-- Name: remote_sync_worktree_user remote_sync_worktree_user_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.remote_sync_worktree_user
    ADD CONSTRAINT remote_sync_worktree_user_pkey PRIMARY KEY (id);


--
-- Name: report_card report_card_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.report_card
    ADD CONSTRAINT report_card_pkey PRIMARY KEY (id);


--
-- Name: report_cardfavorite report_cardfavorite_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.report_cardfavorite
    ADD CONSTRAINT report_cardfavorite_pkey PRIMARY KEY (id);


--
-- Name: report_dashboard report_dashboard_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.report_dashboard
    ADD CONSTRAINT report_dashboard_pkey PRIMARY KEY (id);


--
-- Name: report_dashboardcard report_dashboardcard_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.report_dashboardcard
    ADD CONSTRAINT report_dashboardcard_pkey PRIMARY KEY (id);


--
-- Name: result_metadata_status result_metadata_status_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.result_metadata_status
    ADD CONSTRAINT result_metadata_status_pkey PRIMARY KEY (id);


--
-- Name: revision revision_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.revision
    ADD CONSTRAINT revision_pkey PRIMARY KEY (id);


--
-- Name: search_index____6zxorjy2s_yr694hmzp search_index____6zxorjy2s_yr694hmzp_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.search_index____6zxorjy2s_yr694hmzp
    ADD CONSTRAINT search_index____6zxorjy2s_yr694hmzp_pkey PRIMARY KEY (id);


--
-- Name: search_index__pnxubv9qbn6dlxffdjifk search_index__pnxubv9qbn6dlxffdjifk_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.search_index__pnxubv9qbn6dlxffdjifk
    ADD CONSTRAINT search_index__pnxubv9qbn6dlxffdjifk_pkey PRIMARY KEY (id);


--
-- Name: search_index_metadata search_index_metadata_index_name_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.search_index_metadata
    ADD CONSTRAINT search_index_metadata_index_name_key UNIQUE (index_name);


--
-- Name: search_index_metadata search_index_metadata_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.search_index_metadata
    ADD CONSTRAINT search_index_metadata_pkey PRIMARY KEY (id);


--
-- Name: secret secret_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.secret
    ADD CONSTRAINT secret_pkey PRIMARY KEY (id, version);


--
-- Name: security_advisory security_advisory_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.security_advisory
    ADD CONSTRAINT security_advisory_pkey PRIMARY KEY (id);


--
-- Name: segment segment_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.segment
    ADD CONSTRAINT segment_pkey PRIMARY KEY (id);


--
-- Name: segment_test segment_test_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.segment_test
    ADD CONSTRAINT segment_test_pkey PRIMARY KEY (id);


--
-- Name: semantic_search_token_tracking semantic_search_token_tracking_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.semantic_search_token_tracking
    ADD CONSTRAINT semantic_search_token_tracking_pkey PRIMARY KEY (id);


--
-- Name: sequences sequences_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sequences
    ADD CONSTRAINT sequences_pkey PRIMARY KEY (name);


--
-- Name: setting setting_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.setting
    ADD CONSTRAINT setting_pkey PRIMARY KEY (key);


--
-- Name: source_dimension_daily source_dimension_daily_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.source_dimension_daily
    ADD CONSTRAINT source_dimension_daily_pkey PRIMARY KEY (id);


--
-- Name: source_dimension_profile_daily source_dimension_profile_daily_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.source_dimension_profile_daily
    ADD CONSTRAINT source_dimension_profile_daily_pkey PRIMARY KEY (id);


--
-- Name: source_metric_daily source_metric_daily_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.source_metric_daily
    ADD CONSTRAINT source_metric_daily_pkey PRIMARY KEY (id);


--
-- Name: source_replacement_run source_replacement_run_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.source_replacement_run
    ADD CONSTRAINT source_replacement_run_pkey PRIMARY KEY (id);


--
-- Name: source_segment_composite_daily source_segment_composite_daily_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.source_segment_composite_daily
    ADD CONSTRAINT source_segment_composite_daily_pkey PRIMARY KEY (id);


--
-- Name: source_segment_daily source_segment_daily_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.source_segment_daily
    ADD CONSTRAINT source_segment_daily_pkey PRIMARY KEY (id);


--
-- Name: sql_parsing_shadow_difference sql_parsing_shadow_difference_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sql_parsing_shadow_difference
    ADD CONSTRAINT sql_parsing_shadow_difference_pkey PRIMARY KEY (id);


--
-- Name: sso_relay_state sso_relay_state_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sso_relay_state
    ADD CONSTRAINT sso_relay_state_pkey PRIMARY KEY (id);


--
-- Name: stored_result stored_result_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stored_result
    ADD CONSTRAINT stored_result_pkey PRIMARY KEY (id);


--
-- Name: stored_result_use stored_result_use_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stored_result_use
    ADD CONSTRAINT stored_result_use_pkey PRIMARY KEY (id);


--
-- Name: support_access_grant_log support_access_grant_log_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.support_access_grant_log
    ADD CONSTRAINT support_access_grant_log_pkey PRIMARY KEY (id);


--
-- Name: table_remapping table_remapping_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.table_remapping
    ADD CONSTRAINT table_remapping_pkey PRIMARY KEY (id);


--
-- Name: task_history task_history_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.task_history
    ADD CONSTRAINT task_history_pkey PRIMARY KEY (id);


--
-- Name: task_run task_run_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.task_run
    ADD CONSTRAINT task_run_pkey PRIMARY KEY (id);


--
-- Name: tenant tenant_name_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tenant
    ADD CONSTRAINT tenant_name_key UNIQUE (name);


--
-- Name: tenant tenant_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tenant
    ADD CONSTRAINT tenant_pkey PRIMARY KEY (id);


--
-- Name: tenant tenant_slug_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tenant
    ADD CONSTRAINT tenant_slug_key UNIQUE (slug);


--
-- Name: test_fixture test_fixture_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.test_fixture
    ADD CONSTRAINT test_fixture_pkey PRIMARY KEY (id);


--
-- Name: test_suite_member test_suite_member_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.test_suite_member
    ADD CONSTRAINT test_suite_member_pkey PRIMARY KEY (id);


--
-- Name: test_suite test_suite_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.test_suite
    ADD CONSTRAINT test_suite_pkey PRIMARY KEY (id);


--
-- Name: test_suite_run test_suite_run_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.test_suite_run
    ADD CONSTRAINT test_suite_run_pkey PRIMARY KEY (id);


--
-- Name: timeline_event timeline_event_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.timeline_event
    ADD CONSTRAINT timeline_event_pkey PRIMARY KEY (id);


--
-- Name: timeline timeline_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.timeline
    ADD CONSTRAINT timeline_pkey PRIMARY KEY (id);


--
-- Name: transform_dag_run transform_dag_run_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform_dag_run
    ADD CONSTRAINT transform_dag_run_pkey PRIMARY KEY (id);


--
-- Name: transform_job transform_job_entity_id_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform_job
    ADD CONSTRAINT transform_job_entity_id_key UNIQUE (entity_id);


--
-- Name: transform_job transform_job_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform_job
    ADD CONSTRAINT transform_job_pkey PRIMARY KEY (id);


--
-- Name: transform_job_run transform_job_run_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform_job_run
    ADD CONSTRAINT transform_job_run_pkey PRIMARY KEY (id);


--
-- Name: transform_job_transform_tag transform_job_transform_tag_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform_job_transform_tag
    ADD CONSTRAINT transform_job_transform_tag_pkey PRIMARY KEY (id);


--
-- Name: transform transform_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform
    ADD CONSTRAINT transform_pkey PRIMARY KEY (id);


--
-- Name: transform_run_cancelation transform_run_cancelation_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform_run_cancelation
    ADD CONSTRAINT transform_run_cancelation_pkey PRIMARY KEY (run_id);


--
-- Name: transform_run transform_run_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform_run
    ADD CONSTRAINT transform_run_pkey PRIMARY KEY (id);


--
-- Name: transform_tag transform_tag_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform_tag
    ADD CONSTRAINT transform_tag_pkey PRIMARY KEY (id);


--
-- Name: transform_test transform_test_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform_test
    ADD CONSTRAINT transform_test_pkey PRIMARY KEY (id);


--
-- Name: data_test_run transform_test_run_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.data_test_run
    ADD CONSTRAINT transform_test_run_pkey PRIMARY KEY (id);


--
-- Name: transform_transform_tag transform_transform_tag_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform_transform_tag
    ADD CONSTRAINT transform_transform_tag_pkey PRIMARY KEY (id);


--
-- Name: python_library uk_python_library_path; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.python_library
    ADD CONSTRAINT uk_python_library_path UNIQUE (path, worktree_id);


--
-- Name: auth_identity unique_auth_identity_user_provider; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_identity
    ADD CONSTRAINT unique_auth_identity_user_provider UNIQUE (user_id, provider);


--
-- Name: bookmark_ordering unique_bookmark_user_id_ordering; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bookmark_ordering
    ADD CONSTRAINT unique_bookmark_user_id_ordering UNIQUE (user_id, ordering, worktree_id);


--
-- Name: bookmark_ordering unique_bookmark_user_id_type_item_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bookmark_ordering
    ADD CONSTRAINT unique_bookmark_user_id_type_item_id UNIQUE (user_id, type, item_id, worktree_id);


--
-- Name: card_bookmark unique_card_bookmark_user_id_card_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.card_bookmark
    ADD CONSTRAINT unique_card_bookmark_user_id_card_id UNIQUE (user_id, card_id, worktree_id);


--
-- Name: card_label unique_card_label_card_id_label_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.card_label
    ADD CONSTRAINT unique_card_label_card_id_label_id UNIQUE (card_id, label_id, worktree_id);


--
-- Name: collection_bookmark unique_collection_bookmark_user_id_collection_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.collection_bookmark
    ADD CONSTRAINT unique_collection_bookmark_user_id_collection_id UNIQUE (user_id, collection_id, worktree_id);


--
-- Name: collection unique_collection_personal_owner_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.collection
    ADD CONSTRAINT unique_collection_personal_owner_id UNIQUE (personal_owner_id, worktree_id);


--
-- Name: dashboard_bookmark unique_dashboard_bookmark_user_id_dashboard_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dashboard_bookmark
    ADD CONSTRAINT unique_dashboard_bookmark_user_id_dashboard_id UNIQUE (user_id, dashboard_id, worktree_id);


--
-- Name: dashboard_favorite unique_dashboard_favorite_user_id_dashboard_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dashboard_favorite
    ADD CONSTRAINT unique_dashboard_favorite_user_id_dashboard_id UNIQUE (user_id, dashboard_id, worktree_id);


--
-- Name: dimension unique_dimension_field_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dimension
    ADD CONSTRAINT unique_dimension_field_id UNIQUE (field_id, worktree_id);


--
-- Name: sandboxes unique_gtap_table_id_group_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sandboxes
    ADD CONSTRAINT unique_gtap_table_id_group_id UNIQUE (table_id, group_id);


--
-- Name: transform_job_transform_tag unique_job_tag; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform_job_transform_tag
    ADD CONSTRAINT unique_job_tag UNIQUE (job_id, tag_id, worktree_id);


--
-- Name: mcp_group_permission unique_mcp_group_permission_group_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mcp_group_permission
    ADD CONSTRAINT unique_mcp_group_permission_group_id UNIQUE (group_id);


--
-- Name: metabot_permissions unique_metabot_permissions_group_id_perm_type; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabot_permissions
    ADD CONSTRAINT unique_metabot_permissions_group_id_perm_type UNIQUE (group_id, perm_type);


--
-- Name: metric_important_field unique_metric_important_field_metric_id_field_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metric_important_field
    ADD CONSTRAINT unique_metric_important_field_metric_id_field_id UNIQUE (metric_id, field_id);


--
-- Name: model_index_value unique_model_index_value_model_index_id_model_pk; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.model_index_value
    ADD CONSTRAINT unique_model_index_value_model_index_id_model_pk UNIQUE (model_index_id, model_pk, worktree_id);


--
-- Name: parameter_card unique_parameterized_object_card_parameter; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.parameter_card
    ADD CONSTRAINT unique_parameterized_object_card_parameter UNIQUE (parameterized_object_id, parameterized_object_type, parameter_id, worktree_id);


--
-- Name: permissions_group_membership unique_permissions_group_membership_user_id_group_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.permissions_group_membership
    ADD CONSTRAINT unique_permissions_group_membership_user_id_group_id UNIQUE (user_id, group_id);


--
-- Name: permissions_group unique_permissions_group_name; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.permissions_group
    ADD CONSTRAINT unique_permissions_group_name UNIQUE (name);


--
-- Name: python_library unique_python_library_entity_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.python_library
    ADD CONSTRAINT unique_python_library_entity_id UNIQUE (entity_id, worktree_id);


--
-- Name: transform_transform_tag unique_transform_tag; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform_transform_tag
    ADD CONSTRAINT unique_transform_tag UNIQUE (transform_id, tag_id, worktree_id);


--
-- Name: comment_reaction unique_user_comment_emoji; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.comment_reaction
    ADD CONSTRAINT unique_user_comment_emoji UNIQUE (comment_id, user_id, emoji, worktree_id);


--
-- Name: user_key_value unique_user_key_value_user_id_namespace_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_key_value
    ADD CONSTRAINT unique_user_key_value_user_id_namespace_key UNIQUE (user_id, namespace, key);


--
-- Name: action uq_action_entity_id_worktree_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.action
    ADD CONSTRAINT uq_action_entity_id_worktree_id UNIQUE (entity_id, worktree_id);


--
-- Name: action uq_action_public_uuid_worktree_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.action
    ADD CONSTRAINT uq_action_public_uuid_worktree_id UNIQUE (public_uuid, worktree_id);


--
-- Name: action_test uq_action_test_entity_id_worktree_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.action_test
    ADD CONSTRAINT uq_action_test_entity_id_worktree_id UNIQUE (entity_id, worktree_id);


--
-- Name: card_test uq_card_test_entity_id_worktree_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.card_test
    ADD CONSTRAINT uq_card_test_entity_id_worktree_id UNIQUE (entity_id, worktree_id);


--
-- Name: collection uq_collection_entity_id_worktree_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.collection
    ADD CONSTRAINT uq_collection_entity_id_worktree_id UNIQUE (entity_id, worktree_id);


--
-- Name: dashboard_tab uq_dashboard_tab_entity_id_worktree_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dashboard_tab
    ADD CONSTRAINT uq_dashboard_tab_entity_id_worktree_id UNIQUE (entity_id, worktree_id);


--
-- Name: data_app uq_data_app_entity_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.data_app
    ADD CONSTRAINT uq_data_app_entity_id UNIQUE (entity_id, worktree_id);


--
-- Name: data_app uq_data_app_resource_collection_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.data_app
    ADD CONSTRAINT uq_data_app_resource_collection_id UNIQUE (resource_collection_id, worktree_id);


--
-- Name: data_app uq_data_app_slug_worktree_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.data_app
    ADD CONSTRAINT uq_data_app_slug_worktree_id UNIQUE (slug, worktree_id);


--
-- Name: databasechangelog_version uq_databasechangelog_version; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.databasechangelog_version
    ADD CONSTRAINT uq_databasechangelog_version UNIQUE (deployment_id, metabase_version);


--
-- Name: dimension uq_dimension_entity_id_worktree_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dimension
    ADD CONSTRAINT uq_dimension_entity_id_worktree_id UNIQUE (entity_id, worktree_id);


--
-- Name: document uq_document_entity_id_worktree_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.document
    ADD CONSTRAINT uq_document_entity_id_worktree_id UNIQUE (entity_id, worktree_id);


--
-- Name: embedding_sdk_react_18_host uq_embedding_sdk_react_18_host_host; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.embedding_sdk_react_18_host
    ADD CONSTRAINT uq_embedding_sdk_react_18_host_host UNIQUE (host);


--
-- Name: exploration uq_exploration_entity_id_worktree_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exploration
    ADD CONSTRAINT uq_exploration_entity_id_worktree_id UNIQUE (entity_id, worktree_id);


--
-- Name: exploration_page uq_exploration_page_entity_id_worktree_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exploration_page
    ADD CONSTRAINT uq_exploration_page_entity_id_worktree_id UNIQUE (entity_id, worktree_id);


--
-- Name: exploration_query uq_exploration_query_entity_id_worktree_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exploration_query
    ADD CONSTRAINT uq_exploration_query_entity_id_worktree_id UNIQUE (entity_id, worktree_id);


--
-- Name: exploration_query_result uq_exploration_query_result_query_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exploration_query_result
    ADD CONSTRAINT uq_exploration_query_result_query_id UNIQUE (exploration_query_id, worktree_id);


--
-- Name: exploration_thread uq_exploration_thread_entity_id_worktree_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exploration_thread
    ADD CONSTRAINT uq_exploration_thread_entity_id_worktree_id UNIQUE (entity_id, worktree_id);


--
-- Name: exploration_thread_timeline uq_exploration_thread_timeline_thread_timeline; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exploration_thread_timeline
    ADD CONSTRAINT uq_exploration_thread_timeline_thread_timeline UNIQUE (exploration_thread_id, timeline_id, worktree_id);


--
-- Name: glossary uq_glossary_entity_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.glossary
    ADD CONSTRAINT uq_glossary_entity_id UNIQUE (entity_id, worktree_id);


--
-- Name: glossary uq_glossary_term_worktree_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.glossary
    ADD CONSTRAINT uq_glossary_term_worktree_id UNIQUE (term, worktree_id);


--
-- Name: impersonation_query_cache uq_impersonation_query_cache_input; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.impersonation_query_cache
    ADD CONSTRAINT uq_impersonation_query_cache_input UNIQUE (input_query_hash, input_engine, input_allow_write, input_admin, input_version);


--
-- Name: measure uq_measure_entity_id_worktree_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.measure
    ADD CONSTRAINT uq_measure_entity_id_worktree_id UNIQUE (entity_id, worktree_id);


--
-- Name: measure_test uq_measure_test_entity_id_worktree_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.measure_test
    ADD CONSTRAINT uq_measure_test_entity_id_worktree_id UNIQUE (entity_id, worktree_id);


--
-- Name: metabot_feedback uq_metabot_feedback_message_id_user_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabot_feedback
    ADD CONSTRAINT uq_metabot_feedback_message_id_user_id UNIQUE (message_id, user_id);


--
-- Name: metabot_message uq_metabot_message_external_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabot_message
    ADD CONSTRAINT uq_metabot_message_external_id UNIQUE (external_id);


--
-- Name: metabot_source_feedback uq_metabot_source_feedback_message_user_source; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabot_source_feedback
    ADD CONSTRAINT uq_metabot_source_feedback_message_user_source UNIQUE (message_id, user_id, source_type, source_id);


--
-- Name: metabot_used_table uq_metabot_used_table_message_table; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabot_used_table
    ADD CONSTRAINT uq_metabot_used_table_message_table UNIQUE (message_id, table_id);


--
-- Name: native_query_snippet uq_native_query_snippet_entity_id_worktree_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.native_query_snippet
    ADD CONSTRAINT uq_native_query_snippet_entity_id_worktree_id UNIQUE (entity_id, worktree_id);


--
-- Name: native_query_snippet uq_native_query_snippet_name_worktree_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.native_query_snippet
    ADD CONSTRAINT uq_native_query_snippet_name_worktree_id UNIQUE (name, worktree_id);


--
-- Name: notification uq_notification_internal_id_worktree_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notification
    ADD CONSTRAINT uq_notification_internal_id_worktree_id UNIQUE (internal_id, worktree_id);


--
-- Name: oauth_access_token uq_oauth_access_token_token; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.oauth_access_token
    ADD CONSTRAINT uq_oauth_access_token_token UNIQUE (token);


--
-- Name: oauth_authorization_code uq_oauth_authorization_code_code; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.oauth_authorization_code
    ADD CONSTRAINT uq_oauth_authorization_code_code UNIQUE (code);


--
-- Name: oauth_client uq_oauth_client_client_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.oauth_client
    ADD CONSTRAINT uq_oauth_client_client_id UNIQUE (client_id);


--
-- Name: oauth_refresh_token uq_oauth_refresh_token_token; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.oauth_refresh_token
    ADD CONSTRAINT uq_oauth_refresh_token_token UNIQUE (token);


--
-- Name: osi_ai_context uq_osi_ai_context_entity_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.osi_ai_context
    ADD CONSTRAINT uq_osi_ai_context_entity_id UNIQUE (entity_id);


--
-- Name: persisted_info uq_persisted_info_card_id_worktree_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.persisted_info
    ADD CONSTRAINT uq_persisted_info_card_id_worktree_id UNIQUE (card_id, worktree_id);


--
-- Name: pulse_card uq_pulse_card_entity_id_worktree_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pulse_card
    ADD CONSTRAINT uq_pulse_card_entity_id_worktree_id UNIQUE (entity_id, worktree_id);


--
-- Name: pulse_channel uq_pulse_channel_entity_id_worktree_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pulse_channel
    ADD CONSTRAINT uq_pulse_channel_entity_id_worktree_id UNIQUE (entity_id, worktree_id);


--
-- Name: pulse uq_pulse_entity_id_worktree_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pulse
    ADD CONSTRAINT uq_pulse_entity_id_worktree_id UNIQUE (entity_id, worktree_id);


--
-- Name: remote_sync_object uq_remote_sync_object_entity_worktree; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.remote_sync_object
    ADD CONSTRAINT uq_remote_sync_object_entity_worktree UNIQUE (entity_type, entity_id, worktree_id);


--
-- Name: remote_sync_worktree_user uq_remote_sync_worktree_user_user_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.remote_sync_worktree_user
    ADD CONSTRAINT uq_remote_sync_worktree_user_user_id UNIQUE (user_id);


--
-- Name: report_card uq_report_card_entity_id_worktree_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.report_card
    ADD CONSTRAINT uq_report_card_entity_id_worktree_id UNIQUE (entity_id, worktree_id);


--
-- Name: report_card uq_report_card_public_uuid_worktree_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.report_card
    ADD CONSTRAINT uq_report_card_public_uuid_worktree_id UNIQUE (public_uuid, worktree_id);


--
-- Name: report_dashboard uq_report_dashboard_entity_id_worktree_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.report_dashboard
    ADD CONSTRAINT uq_report_dashboard_entity_id_worktree_id UNIQUE (entity_id, worktree_id);


--
-- Name: report_dashboard uq_report_dashboard_public_uuid_worktree_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.report_dashboard
    ADD CONSTRAINT uq_report_dashboard_public_uuid_worktree_id UNIQUE (public_uuid, worktree_id);


--
-- Name: report_dashboardcard uq_report_dashboardcard_entity_id_worktree_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.report_dashboardcard
    ADD CONSTRAINT uq_report_dashboardcard_entity_id_worktree_id UNIQUE (entity_id, worktree_id);


--
-- Name: security_advisory uq_security_advisory_advisory_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.security_advisory
    ADD CONSTRAINT uq_security_advisory_advisory_id UNIQUE (advisory_id);


--
-- Name: segment uq_segment_entity_id_worktree_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.segment
    ADD CONSTRAINT uq_segment_entity_id_worktree_id UNIQUE (entity_id, worktree_id);


--
-- Name: segment_test uq_segment_test_entity_id_worktree_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.segment_test
    ADD CONSTRAINT uq_segment_test_entity_id_worktree_id UNIQUE (entity_id, worktree_id);


--
-- Name: metabase_table_indexes uq_table_indexes_transform_id_index_name; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabase_table_indexes
    ADD CONSTRAINT uq_table_indexes_transform_id_index_name UNIQUE (transform_id, index_name, worktree_id);


--
-- Name: test_fixture uq_test_fixture_entity_id_worktree_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.test_fixture
    ADD CONSTRAINT uq_test_fixture_entity_id_worktree_id UNIQUE (entity_id, worktree_id);


--
-- Name: test_suite uq_test_suite_entity_id_worktree_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.test_suite
    ADD CONSTRAINT uq_test_suite_entity_id_worktree_id UNIQUE (entity_id, worktree_id);


--
-- Name: test_suite_member uq_test_suite_member_suite_test; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.test_suite_member
    ADD CONSTRAINT uq_test_suite_member_suite_test UNIQUE (suite_id, test_type, test_entity_id, worktree_id);


--
-- Name: timeline uq_timeline_entity_id_worktree_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.timeline
    ADD CONSTRAINT uq_timeline_entity_id_worktree_id UNIQUE (entity_id, worktree_id);


--
-- Name: timeline_event uq_timeline_event_entity_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.timeline_event
    ADD CONSTRAINT uq_timeline_event_entity_id UNIQUE (entity_id, worktree_id);


--
-- Name: transform uq_transform_entity_id_worktree_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform
    ADD CONSTRAINT uq_transform_entity_id_worktree_id UNIQUE (entity_id, worktree_id);


--
-- Name: transform_job_transform_tag uq_transform_job_transform_tag_entity_id_worktree_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform_job_transform_tag
    ADD CONSTRAINT uq_transform_job_transform_tag_entity_id_worktree_id UNIQUE (entity_id, worktree_id);


--
-- Name: transform_tag uq_transform_tag_entity_id_worktree_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform_tag
    ADD CONSTRAINT uq_transform_tag_entity_id_worktree_id UNIQUE (entity_id, worktree_id);


--
-- Name: transform_test uq_transform_test_entity_id_worktree_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform_test
    ADD CONSTRAINT uq_transform_test_entity_id_worktree_id UNIQUE (entity_id, worktree_id);


--
-- Name: transform_transform_tag uq_transform_transform_tag_entity_id_worktree_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform_transform_tag
    ADD CONSTRAINT uq_transform_transform_tag_entity_id_worktree_id UNIQUE (entity_id, worktree_id);


--
-- Name: user_key_value user_key_value_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_key_value
    ADD CONSTRAINT user_key_value_pkey PRIMARY KEY (id);


--
-- Name: user_parameter_value user_parameter_value_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_parameter_value
    ADD CONSTRAINT user_parameter_value_pkey PRIMARY KEY (id);


--
-- Name: view_log view_log_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.view_log
    ADD CONSTRAINT view_log_pkey PRIMARY KEY (id);


--
-- Name: workspace_database workspace_database_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.workspace_database
    ADD CONSTRAINT workspace_database_pkey PRIMARY KEY (id);


--
-- Name: workspace workspace_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.workspace
    ADD CONSTRAINT workspace_pkey PRIMARY KEY (id);


--
-- Name: idx_action_collection_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_action_collection_id ON public.action USING btree (collection_id);


--
-- Name: idx_action_creator_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_action_creator_id ON public.action USING btree (creator_id);


--
-- Name: idx_action_made_public_by_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_action_made_public_by_id ON public.action USING btree (made_public_by_id);


--
-- Name: idx_action_model_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_action_model_id ON public.action USING btree (model_id);


--
-- Name: idx_action_public_uuid; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_action_public_uuid ON public.action USING btree (public_uuid);


--
-- Name: idx_action_public_uuid_prefix; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_action_public_uuid_prefix ON public.action USING btree (public_uuid_prefix);


--
-- Name: idx_action_test_action_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_action_test_action_id ON public.action_test USING btree (action_id);


--
-- Name: idx_action_test_action_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_action_test_action_wt ON public.action_test USING btree (worktree_id, action_id);


--
-- Name: idx_action_test_creator_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_action_test_creator_id ON public.action_test USING btree (creator_id);


--
-- Name: idx_action_test_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_action_test_worktree_id ON public.action_test USING btree (worktree_id);


--
-- Name: idx_action_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_action_worktree_id ON public.action USING btree (worktree_id);


--
-- Name: idx_agent_api_call_log_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_agent_api_call_log_created_at ON public.agent_api_call_log USING btree (created_at);


--
-- Name: idx_agent_api_call_log_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_agent_api_call_log_user_id ON public.agent_api_call_log USING btree (user_id);


--
-- Name: idx_ai_usage_log_conversation_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_ai_usage_log_conversation_id ON public.ai_usage_log USING btree (conversation_id);


--
-- Name: idx_ai_usage_log_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_ai_usage_log_created_at ON public.ai_usage_log USING btree (created_at);


--
-- Name: idx_ai_usage_log_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_ai_usage_log_user_id ON public.ai_usage_log USING btree (user_id);


--
-- Name: idx_analysis_finding_error_analyzed; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_analysis_finding_error_analyzed ON public.analysis_finding_error USING btree (analyzed_entity_type, analyzed_entity_id);


--
-- Name: idx_analysis_finding_error_source; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_analysis_finding_error_source ON public.analysis_finding_error USING btree (source_entity_type, source_entity_id);


--
-- Name: idx_analysis_finding_error_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_analysis_finding_error_worktree_id ON public.analysis_finding_error USING btree (worktree_id);


--
-- Name: idx_analysis_finding_status_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_analysis_finding_status_worktree_id ON public.analysis_finding_status USING btree (worktree_id);


--
-- Name: idx_analysis_finding_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_analysis_finding_worktree_id ON public.analysis_finding USING btree (worktree_id);


--
-- Name: idx_analysis_result; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_analysis_result ON public.analysis_finding USING btree (result);


--
-- Name: idx_api_key_created_by; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_api_key_created_by ON public.api_key USING btree (creator_id);


--
-- Name: idx_api_key_updated_by_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_api_key_updated_by_id ON public.api_key USING btree (updated_by_id);


--
-- Name: idx_api_key_usage_log_api_key_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_api_key_usage_log_api_key_id ON public.api_key_usage_log USING btree (api_key_id);


--
-- Name: idx_api_key_usage_log_created_by_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_api_key_usage_log_created_by_id ON public.api_key_usage_log USING btree (created_by_id);


--
-- Name: idx_api_key_usage_log_occurred_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_api_key_usage_log_occurred_at ON public.api_key_usage_log USING btree (occurred_at);


--
-- Name: idx_api_key_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_api_key_user_id ON public.api_key USING btree (user_id);


--
-- Name: idx_application_permissions_revision_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_application_permissions_revision_user_id ON public.application_permissions_revision USING btree (user_id);


--
-- Name: idx_audit_log_entity_qualified_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_audit_log_entity_qualified_id ON public.audit_log USING btree ((
CASE
    WHEN ((model)::text = 'Dataset'::text) THEN ('card_'::text || model_id)
    WHEN (model_id IS NULL) THEN NULL::text
    ELSE ((lower((model)::text) || '_'::text) || model_id)
END));


--
-- Name: idx_audit_log_model_model_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_audit_log_model_model_id ON public.audit_log USING btree (model, model_id);


--
-- Name: idx_audit_log_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_audit_log_worktree_id ON public.audit_log USING btree (worktree_id);


--
-- Name: idx_auth_identity_provider; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_auth_identity_provider ON public.auth_identity USING btree (provider);


--
-- Name: idx_auth_identity_provider_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_auth_identity_provider_id ON public.auth_identity USING btree (provider_id);


--
-- Name: idx_auth_identity_provider_provider_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_auth_identity_provider_provider_id ON public.auth_identity USING btree (provider, provider_id);


--
-- Name: idx_auth_identity_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_auth_identity_user_id ON public.auth_identity USING btree (user_id);


--
-- Name: idx_bookmark_ordering_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_bookmark_ordering_user_id ON public.bookmark_ordering USING btree (user_id);


--
-- Name: idx_bookmark_ordering_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_bookmark_ordering_worktree_id ON public.bookmark_ordering USING btree (worktree_id);


--
-- Name: idx_cache_config_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_cache_config_worktree_id ON public.cache_config USING btree (worktree_id);


--
-- Name: idx_card_bookmark_card_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_card_bookmark_card_id ON public.card_bookmark USING btree (card_id);


--
-- Name: idx_card_bookmark_card_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_card_bookmark_card_wt ON public.card_bookmark USING btree (worktree_id, card_id);


--
-- Name: idx_card_bookmark_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_card_bookmark_user_id ON public.card_bookmark USING btree (user_id);


--
-- Name: idx_card_bookmark_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_card_bookmark_worktree_id ON public.card_bookmark USING btree (worktree_id);


--
-- Name: idx_card_collection_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_card_collection_id ON public.report_card USING btree (collection_id);


--
-- Name: idx_card_creator_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_card_creator_id ON public.report_card USING btree (creator_id);


--
-- Name: idx_card_label_card_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_card_label_card_id ON public.card_label USING btree (card_id);


--
-- Name: idx_card_label_card_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_card_label_card_wt ON public.card_label USING btree (worktree_id, card_id);


--
-- Name: idx_card_label_label_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_card_label_label_id ON public.card_label USING btree (label_id);


--
-- Name: idx_card_label_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_card_label_worktree_id ON public.card_label USING btree (worktree_id);


--
-- Name: idx_card_public_uuid; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_card_public_uuid ON public.report_card USING btree (public_uuid);


--
-- Name: idx_card_test_card_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_card_test_card_id ON public.card_test USING btree (card_id);


--
-- Name: idx_card_test_card_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_card_test_card_wt ON public.card_test USING btree (worktree_id, card_id);


--
-- Name: idx_card_test_creator_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_card_test_creator_id ON public.card_test USING btree (creator_id);


--
-- Name: idx_card_test_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_card_test_worktree_id ON public.card_test USING btree (worktree_id);


--
-- Name: idx_cardfavorite_card_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_cardfavorite_card_id ON public.report_cardfavorite USING btree (card_id);


--
-- Name: idx_cardfavorite_owner_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_cardfavorite_owner_id ON public.report_cardfavorite USING btree (owner_id);


--
-- Name: idx_cd_finding_detected; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_cd_finding_detected ON public.content_diagnostics_finding USING btree (detected_at);


--
-- Name: idx_cd_finding_entity; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_cd_finding_entity ON public.content_diagnostics_finding USING btree (entity_type, entity_id);


--
-- Name: idx_cd_finding_ftype_active; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_cd_finding_ftype_active ON public.content_diagnostics_finding USING btree (finding_type, last_active_at);


--
-- Name: idx_cd_finding_ftype_content_count; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_cd_finding_ftype_content_count ON public.content_diagnostics_finding USING btree (finding_type, content_count);


--
-- Name: idx_cd_finding_ftype_created; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_cd_finding_ftype_created ON public.content_diagnostics_finding USING btree (finding_type, entity_created_at);


--
-- Name: idx_cd_finding_ftype_duplicate_count; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_cd_finding_ftype_duplicate_count ON public.content_diagnostics_finding USING btree (finding_type, duplicate_count);


--
-- Name: idx_cd_finding_ftype_duration; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_cd_finding_ftype_duration ON public.content_diagnostics_finding USING btree (finding_type, duration_ms);


--
-- Name: idx_cd_finding_ftype_entity_kind; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_cd_finding_ftype_entity_kind ON public.content_diagnostics_finding USING btree (finding_type, entity_kind);


--
-- Name: idx_cd_finding_invalidated; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_cd_finding_invalidated ON public.content_diagnostics_finding USING btree (invalidated_at);


--
-- Name: idx_change_log_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_change_log_created_at ON public.change_log USING btree (created_at);


--
-- Name: idx_change_log_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_change_log_worktree_id ON public.change_log USING btree (worktree_id);


--
-- Name: idx_collection_bookmark_collection_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_collection_bookmark_collection_id ON public.collection_bookmark USING btree (collection_id);


--
-- Name: idx_collection_bookmark_collection_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_collection_bookmark_collection_wt ON public.collection_bookmark USING btree (worktree_id, collection_id);


--
-- Name: idx_collection_bookmark_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_collection_bookmark_user_id ON public.collection_bookmark USING btree (user_id);


--
-- Name: idx_collection_bookmark_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_collection_bookmark_worktree_id ON public.collection_bookmark USING btree (worktree_id);


--
-- Name: idx_collection_location; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_collection_location ON public.collection USING btree (location);


--
-- Name: idx_collection_permission_graph_revision_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_collection_permission_graph_revision_user_id ON public.collection_permission_graph_revision USING btree (user_id);


--
-- Name: idx_collection_personal_owner_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_collection_personal_owner_id ON public.collection USING btree (personal_owner_id);


--
-- Name: idx_collection_type; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_collection_type ON public.collection USING btree (type);


--
-- Name: idx_collection_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_collection_worktree_id ON public.collection USING btree (worktree_id);


--
-- Name: idx_collection_worktree_id_is_remote_synced; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_collection_worktree_id_is_remote_synced ON public.collection USING btree (worktree_id, is_remote_synced);


--
-- Name: idx_collection_worktree_id_namespace; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_collection_worktree_id_namespace ON public.collection USING btree (worktree_id, namespace);


--
-- Name: idx_comment_creator_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_comment_creator_id ON public.comment USING btree (creator_id);


--
-- Name: idx_comment_entity; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_comment_entity ON public.comment USING btree (target_type, target_id);


--
-- Name: idx_comment_parent_comment_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_comment_parent_comment_id ON public.comment USING btree (parent_comment_id);


--
-- Name: idx_comment_reaction_comment_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_comment_reaction_comment_id ON public.comment_reaction USING btree (comment_id);


--
-- Name: idx_comment_reaction_comment_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_comment_reaction_comment_wt ON public.comment_reaction USING btree (worktree_id, comment_id);


--
-- Name: idx_comment_reaction_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_comment_reaction_worktree_id ON public.comment_reaction USING btree (worktree_id);


--
-- Name: idx_comment_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_comment_worktree_id ON public.comment USING btree (worktree_id);


--
-- Name: idx_conn_impersonations_db_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_conn_impersonations_db_id ON public.connection_impersonations USING btree (db_id);


--
-- Name: idx_conn_impersonations_group_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_conn_impersonations_group_id ON public.connection_impersonations USING btree (group_id);


--
-- Name: idx_content_diagnostics_finding_scope_collection_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_content_diagnostics_finding_scope_collection_id ON public.content_diagnostics_finding USING btree (scope_collection_id);


--
-- Name: idx_content_diagnostics_finding_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_content_diagnostics_finding_worktree_id ON public.content_diagnostics_finding USING btree (worktree_id);


--
-- Name: idx_core_session_auth_identity_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_core_session_auth_identity_id ON public.core_session USING btree (auth_identity_id);


--
-- Name: idx_core_session_ended_by_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_core_session_ended_by_user_id ON public.core_session USING btree (ended_by_user_id);


--
-- Name: idx_core_session_key_hashed; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_core_session_key_hashed ON public.core_session USING btree (key_hashed);


--
-- Name: idx_core_session_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_core_session_user_id ON public.core_session USING btree (user_id);


--
-- Name: idx_core_user_tenant_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_core_user_tenant_id ON public.core_user USING btree (tenant_id);


--
-- Name: idx_dashboard_bookmark_dashboard_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dashboard_bookmark_dashboard_id ON public.dashboard_bookmark USING btree (dashboard_id);


--
-- Name: idx_dashboard_bookmark_dashboard_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dashboard_bookmark_dashboard_wt ON public.dashboard_bookmark USING btree (worktree_id, dashboard_id);


--
-- Name: idx_dashboard_bookmark_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dashboard_bookmark_user_id ON public.dashboard_bookmark USING btree (user_id);


--
-- Name: idx_dashboard_bookmark_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dashboard_bookmark_worktree_id ON public.dashboard_bookmark USING btree (worktree_id);


--
-- Name: idx_dashboard_collection_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dashboard_collection_id ON public.report_dashboard USING btree (collection_id);


--
-- Name: idx_dashboard_creator_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dashboard_creator_id ON public.report_dashboard USING btree (creator_id);


--
-- Name: idx_dashboard_favorite_dashboard_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dashboard_favorite_dashboard_id ON public.dashboard_favorite USING btree (dashboard_id);


--
-- Name: idx_dashboard_favorite_dashboard_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dashboard_favorite_dashboard_wt ON public.dashboard_favorite USING btree (worktree_id, dashboard_id);


--
-- Name: idx_dashboard_favorite_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dashboard_favorite_user_id ON public.dashboard_favorite USING btree (user_id);


--
-- Name: idx_dashboard_favorite_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dashboard_favorite_worktree_id ON public.dashboard_favorite USING btree (worktree_id);


--
-- Name: idx_dashboard_public_uuid; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dashboard_public_uuid ON public.report_dashboard USING btree (public_uuid);


--
-- Name: idx_dashboard_tab_dashboard_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dashboard_tab_dashboard_id ON public.dashboard_tab USING btree (dashboard_id);


--
-- Name: idx_dashboard_tab_dashboard_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dashboard_tab_dashboard_wt ON public.dashboard_tab USING btree (worktree_id, dashboard_id);


--
-- Name: idx_dashboard_tab_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dashboard_tab_worktree_id ON public.dashboard_tab USING btree (worktree_id);


--
-- Name: idx_dashboardcard_card_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dashboardcard_card_id ON public.report_dashboardcard USING btree (card_id);


--
-- Name: idx_dashboardcard_dashboard_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dashboardcard_dashboard_id ON public.report_dashboardcard USING btree (dashboard_id);


--
-- Name: idx_dashboardcard_series_card_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dashboardcard_series_card_id ON public.dashboardcard_series USING btree (card_id);


--
-- Name: idx_dashboardcard_series_card_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dashboardcard_series_card_wt ON public.dashboardcard_series USING btree (worktree_id, card_id);


--
-- Name: idx_dashboardcard_series_dashboardcard_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dashboardcard_series_dashboardcard_id ON public.dashboardcard_series USING btree (dashboardcard_id);


--
-- Name: idx_dashboardcard_series_dashboardcard_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dashboardcard_series_dashboardcard_wt ON public.dashboardcard_series USING btree (worktree_id, dashboardcard_id);


--
-- Name: idx_dashboardcard_series_position_dashboardcard_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX idx_dashboardcard_series_position_dashboardcard_id ON public.dashboardcard_series USING btree ("position", dashboardcard_id, worktree_id);


--
-- Name: idx_dashboardcard_series_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dashboardcard_series_worktree_id ON public.dashboardcard_series USING btree (worktree_id);


--
-- Name: idx_data_app_resource_collection_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_data_app_resource_collection_id ON public.data_app USING btree (resource_collection_id);


--
-- Name: idx_data_app_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_data_app_worktree_id ON public.data_app USING btree (worktree_id);


--
-- Name: idx_data_permissions_db_table_type_value_group; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_data_permissions_db_table_type_value_group ON public.data_permissions USING btree (db_id, table_id, perm_type, perm_value, group_id);


--
-- Name: idx_data_permissions_group_id_db_id_perm_value; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_data_permissions_group_id_db_id_perm_value ON public.data_permissions USING btree (group_id, db_id, perm_value);


--
-- Name: idx_data_permissions_group_id_db_id_table_id_perm_value; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_data_permissions_group_id_db_id_table_id_perm_value ON public.data_permissions USING btree (group_id, db_id, table_id, perm_value);


--
-- Name: idx_data_permissions_table_id_perm_type_perm_value_group_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_data_permissions_table_id_perm_type_perm_value_group_id ON public.data_permissions USING btree (table_id, perm_type, perm_value, group_id);


--
-- Name: idx_data_test_run_start_time; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_data_test_run_start_time ON public.data_test_run USING btree (start_time);


--
-- Name: idx_data_test_run_test_start_time; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_data_test_run_test_start_time ON public.data_test_run USING btree (test_type, test_id, start_time);


--
-- Name: idx_data_test_run_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_data_test_run_worktree_id ON public.data_test_run USING btree (worktree_id);


--
-- Name: idx_dependency_status_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dependency_status_worktree_id ON public.dependency_status USING btree (worktree_id);


--
-- Name: idx_dependency_to; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dependency_to ON public.dependency USING btree (to_entity_type, to_entity_id);


--
-- Name: idx_dependency_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dependency_worktree_id ON public.dependency USING btree (worktree_id);


--
-- Name: idx_dimension_field_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dimension_field_id ON public.dimension USING btree (field_id);


--
-- Name: idx_dimension_human_readable_field_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dimension_human_readable_field_id ON public.dimension USING btree (human_readable_field_id);


--
-- Name: idx_dimension_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dimension_worktree_id ON public.dimension USING btree (worktree_id);


--
-- Name: idx_document_bookmark_document_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_document_bookmark_document_id ON public.document_bookmark USING btree (document_id);


--
-- Name: idx_document_bookmark_document_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_document_bookmark_document_wt ON public.document_bookmark USING btree (worktree_id, document_id);


--
-- Name: idx_document_bookmark_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_document_bookmark_user_id ON public.document_bookmark USING btree (user_id);


--
-- Name: idx_document_bookmark_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_document_bookmark_worktree_id ON public.document_bookmark USING btree (worktree_id);


--
-- Name: idx_document_collection_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_document_collection_id ON public.document USING btree (collection_id);


--
-- Name: idx_document_creator_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_document_creator_id ON public.document USING btree (creator_id);


--
-- Name: idx_document_exploration_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_document_exploration_id ON public.document USING btree (exploration_id);


--
-- Name: idx_document_made_public_by_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_document_made_public_by_id ON public.document USING btree (made_public_by_id);


--
-- Name: idx_document_public_uuid; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX idx_document_public_uuid ON public.document USING btree (public_uuid, worktree_id);


--
-- Name: idx_document_public_uuid_prefix; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_document_public_uuid_prefix ON public.document USING btree (public_uuid_prefix);


--
-- Name: idx_document_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_document_worktree_id ON public.document USING btree (worktree_id);


--
-- Name: idx_exploration_block_exploration_thread_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_exploration_block_exploration_thread_wt ON public.exploration_block USING btree (worktree_id, exploration_thread_id);


--
-- Name: idx_exploration_block_thread_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_exploration_block_thread_id ON public.exploration_block USING btree (exploration_thread_id);


--
-- Name: idx_exploration_block_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_exploration_block_worktree_id ON public.exploration_block USING btree (worktree_id);


--
-- Name: idx_exploration_bookmark_exploration_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_exploration_bookmark_exploration_id ON public.exploration_bookmark USING btree (exploration_id);


--
-- Name: idx_exploration_bookmark_exploration_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_exploration_bookmark_exploration_wt ON public.exploration_bookmark USING btree (worktree_id, exploration_id);


--
-- Name: idx_exploration_bookmark_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_exploration_bookmark_user_id ON public.exploration_bookmark USING btree (user_id);


--
-- Name: idx_exploration_bookmark_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_exploration_bookmark_worktree_id ON public.exploration_bookmark USING btree (worktree_id);


--
-- Name: idx_exploration_collection_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_exploration_collection_id ON public.exploration USING btree (collection_id);


--
-- Name: idx_exploration_creator_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_exploration_creator_id ON public.exploration USING btree (creator_id);


--
-- Name: idx_exploration_page_block_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_exploration_page_block_id ON public.exploration_page USING btree (exploration_block_id);


--
-- Name: idx_exploration_page_card_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_exploration_page_card_id ON public.exploration_page USING btree (card_id);


--
-- Name: idx_exploration_page_card_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_exploration_page_card_wt ON public.exploration_page USING btree (worktree_id, card_id);


--
-- Name: idx_exploration_page_exploration_block_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_exploration_page_exploration_block_wt ON public.exploration_page USING btree (worktree_id, exploration_block_id);


--
-- Name: idx_exploration_page_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_exploration_page_worktree_id ON public.exploration_page USING btree (worktree_id);


--
-- Name: idx_exploration_query_card_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_exploration_query_card_id ON public.exploration_query USING btree (card_id);


--
-- Name: idx_exploration_query_card_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_exploration_query_card_wt ON public.exploration_query USING btree (worktree_id, card_id);


--
-- Name: idx_exploration_query_database_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_exploration_query_database_id ON public.exploration_query USING btree (database_id);


--
-- Name: idx_exploration_query_exploration_thread_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_exploration_query_exploration_thread_wt ON public.exploration_query USING btree (worktree_id, exploration_thread_id);


--
-- Name: idx_exploration_query_page_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_exploration_query_page_id ON public.exploration_query USING btree (page_id);


--
-- Name: idx_exploration_query_page_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_exploration_query_page_wt ON public.exploration_query USING btree (worktree_id, page_id);


--
-- Name: idx_exploration_query_result_exploration_query_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_exploration_query_result_exploration_query_wt ON public.exploration_query_result USING btree (worktree_id, exploration_query_id);


--
-- Name: idx_exploration_query_result_stored_result_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_exploration_query_result_stored_result_id ON public.exploration_query_result USING btree (stored_result_id);


--
-- Name: idx_exploration_query_result_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_exploration_query_result_worktree_id ON public.exploration_query_result USING btree (worktree_id);


--
-- Name: idx_exploration_query_segment_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_exploration_query_segment_id ON public.exploration_query USING btree (segment_id);


--
-- Name: idx_exploration_query_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_exploration_query_status ON public.exploration_query USING btree (status);


--
-- Name: idx_exploration_query_thread_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_exploration_query_thread_id ON public.exploration_query USING btree (exploration_thread_id);


--
-- Name: idx_exploration_query_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_exploration_query_worktree_id ON public.exploration_query USING btree (worktree_id);


--
-- Name: idx_exploration_thread_exploration_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_exploration_thread_exploration_id ON public.exploration_thread USING btree (exploration_id);


--
-- Name: idx_exploration_thread_exploration_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_exploration_thread_exploration_wt ON public.exploration_thread USING btree (worktree_id, exploration_id);


--
-- Name: idx_exploration_thread_source_page_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_exploration_thread_source_page_id ON public.exploration_thread USING btree (source_page_id);


--
-- Name: idx_exploration_thread_timeline_exploration_thread_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_exploration_thread_timeline_exploration_thread_wt ON public.exploration_thread_timeline USING btree (worktree_id, exploration_thread_id);


--
-- Name: idx_exploration_thread_timeline_timeline_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_exploration_thread_timeline_timeline_id ON public.exploration_thread_timeline USING btree (timeline_id);


--
-- Name: idx_exploration_thread_timeline_timeline_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_exploration_thread_timeline_timeline_wt ON public.exploration_thread_timeline USING btree (worktree_id, timeline_id);


--
-- Name: idx_exploration_thread_timeline_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_exploration_thread_timeline_worktree_id ON public.exploration_thread_timeline USING btree (worktree_id);


--
-- Name: idx_exploration_thread_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_exploration_thread_worktree_id ON public.exploration_thread USING btree (worktree_id);


--
-- Name: idx_exploration_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_exploration_worktree_id ON public.exploration USING btree (worktree_id);


--
-- Name: idx_field_entity_qualified_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_field_entity_qualified_id ON public.metabase_field USING btree ((('field_'::text || id)));


--
-- Name: idx_field_fk_target_field_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_field_fk_target_field_id ON public.metabase_field USING btree (fk_target_field_id);


--
-- Name: idx_field_name_lower; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_field_name_lower ON public.metabase_field USING btree (lower((name)::text));


--
-- Name: idx_field_parent_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_field_parent_id ON public.metabase_field USING btree (parent_id);


--
-- Name: idx_field_table_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_field_table_id ON public.metabase_field USING btree (table_id);


--
-- Name: idx_field_user_settings_fk_target_field_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_field_user_settings_fk_target_field_id ON public.metabase_field_user_settings USING btree (fk_target_field_id);


--
-- Name: idx_fieldvalues_field_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_fieldvalues_field_id ON public.metabase_fieldvalues USING btree (field_id);


--
-- Name: idx_glossary_creator_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_glossary_creator_id ON public.glossary USING btree (creator_id);


--
-- Name: idx_glossary_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_glossary_worktree_id ON public.glossary USING btree (worktree_id);


--
-- Name: idx_gtap_table_id_group_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_gtap_table_id_group_id ON public.sandboxes USING btree (table_id, group_id);


--
-- Name: idx_health_inspector_runs_check_time; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_health_inspector_runs_check_time ON public.health_inspector_runs USING btree (check_name, run_at, id);


--
-- Name: idx_health_inspector_runs_run_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_health_inspector_runs_run_at ON public.health_inspector_runs USING btree (run_at);


--
-- Name: idx_implicit_action_action_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_implicit_action_action_wt ON public.implicit_action USING btree (worktree_id, action_id);


--
-- Name: idx_implicit_action_table_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_implicit_action_table_id ON public.implicit_action USING btree (table_id);


--
-- Name: idx_implicit_action_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_implicit_action_worktree_id ON public.implicit_action USING btree (worktree_id);


--
-- Name: idx_label_slug; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_label_slug ON public.label USING btree (slug);


--
-- Name: idx_lower_email; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_lower_email ON public.core_user USING btree (lower((email)::text));


--
-- Name: idx_mcp_query_handle_core_session_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_mcp_query_handle_core_session_id ON public.mcp_query_handle USING btree (core_session_id);


--
-- Name: idx_mcp_query_handle_mcp_session_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_mcp_query_handle_mcp_session_id ON public.mcp_query_handle USING btree (mcp_session_id);


--
-- Name: idx_mcp_session_log_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_mcp_session_log_created_at ON public.mcp_session_log USING btree (created_at);


--
-- Name: idx_mcp_session_log_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_mcp_session_log_user_id ON public.mcp_session_log USING btree (user_id);


--
-- Name: idx_mcp_tool_call_log_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_mcp_tool_call_log_created_at ON public.mcp_tool_call_log USING btree (created_at);


--
-- Name: idx_mcp_tool_call_log_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_mcp_tool_call_log_user_id ON public.mcp_tool_call_log USING btree (user_id);


--
-- Name: idx_measure_creator_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_measure_creator_id ON public.measure USING btree (creator_id);


--
-- Name: idx_measure_table_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_measure_table_id ON public.measure USING btree (table_id);


--
-- Name: idx_measure_test_creator_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_measure_test_creator_id ON public.measure_test USING btree (creator_id);


--
-- Name: idx_measure_test_measure_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_measure_test_measure_id ON public.measure_test USING btree (measure_id);


--
-- Name: idx_measure_test_measure_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_measure_test_measure_wt ON public.measure_test USING btree (worktree_id, measure_id);


--
-- Name: idx_measure_test_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_measure_test_worktree_id ON public.measure_test USING btree (worktree_id);


--
-- Name: idx_measure_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_measure_worktree_id ON public.measure USING btree (worktree_id);


--
-- Name: idx_metabase_database_creator_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_metabase_database_creator_id ON public.metabase_database USING btree (creator_id);


--
-- Name: idx_metabase_field_user_settings_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_metabase_field_user_settings_worktree_id ON public.metabase_field_user_settings USING btree (worktree_id);


--
-- Name: idx_metabase_table_db_deactivated; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_metabase_table_db_deactivated ON public.metabase_table USING btree (db_id, deactivated_at) WHERE ((active = false) AND (archived_at IS NULL) AND (deactivated_at IS NOT NULL));


--
-- Name: idx_metabase_table_db_id_schema; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_metabase_table_db_id_schema ON public.metabase_table USING btree (db_id, schema);


--
-- Name: idx_metabase_table_indexes_transform_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_metabase_table_indexes_transform_wt ON public.metabase_table_indexes USING btree (worktree_id, transform_id);


--
-- Name: idx_metabase_table_indexes_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_metabase_table_indexes_worktree_id ON public.metabase_table_indexes USING btree (worktree_id);


--
-- Name: idx_metabase_table_show_in_getting_started; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_metabase_table_show_in_getting_started ON public.metabase_table USING btree (show_in_getting_started);


--
-- Name: idx_metabase_table_user_settings_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_metabase_table_user_settings_worktree_id ON public.metabase_table_user_settings USING btree (worktree_id);


--
-- Name: idx_metabot_collection_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_metabot_collection_id ON public.metabot USING btree (collection_id);


--
-- Name: idx_metabot_conversation_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_metabot_conversation_created_at ON public.metabot_conversation USING btree (created_at);


--
-- Name: idx_metabot_conversation_forked_from_conversation_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_metabot_conversation_forked_from_conversation_id ON public.metabot_conversation USING btree (forked_from_conversation_id);


--
-- Name: idx_metabot_conversation_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_metabot_conversation_user_id ON public.metabot_conversation USING btree (user_id);


--
-- Name: idx_metabot_llm_call_conversation_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_metabot_llm_call_conversation_id ON public.metabot_llm_call USING btree (conversation_id);


--
-- Name: idx_metabot_llm_call_message_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_metabot_llm_call_message_id ON public.metabot_llm_call USING btree (message_id);


--
-- Name: idx_metabot_llm_call_started_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_metabot_llm_call_started_at ON public.metabot_llm_call USING btree (started_at);


--
-- Name: idx_metabot_llm_call_usage_log_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_metabot_llm_call_usage_log_id ON public.metabot_llm_call USING btree (usage_log_id);


--
-- Name: idx_metabot_message_channel_id_slack_msg_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_metabot_message_channel_id_slack_msg_id ON public.metabot_message USING btree (channel_id, slack_msg_id);


--
-- Name: idx_metabot_message_conversation_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_metabot_message_conversation_id ON public.metabot_message USING btree (conversation_id);


--
-- Name: idx_metabot_message_user_id_conversation_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_metabot_message_user_id_conversation_id ON public.metabot_message USING btree (user_id, conversation_id);


--
-- Name: idx_metabot_permissions_group_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_metabot_permissions_group_id ON public.metabot_permissions USING btree (group_id);


--
-- Name: idx_metabot_prompt_card_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_metabot_prompt_card_id ON public.metabot_prompt USING btree (card_id);


--
-- Name: idx_metabot_prompt_metabot_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_metabot_prompt_metabot_id ON public.metabot_prompt USING btree (metabot_id);


--
-- Name: idx_metabot_source_feedback_message_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_metabot_source_feedback_message_id ON public.metabot_source_feedback USING btree (message_id);


--
-- Name: idx_metabot_tool_call_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_metabot_tool_call_created_at ON public.metabot_tool_call USING btree (created_at);


--
-- Name: idx_metabot_tool_call_llm_call_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_metabot_tool_call_llm_call_id ON public.metabot_tool_call USING btree (llm_call_id);


--
-- Name: idx_metabot_tool_call_message_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_metabot_tool_call_message_id ON public.metabot_tool_call USING btree (message_id);


--
-- Name: idx_metabot_used_table_table_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_metabot_used_table_table_id ON public.metabot_used_table USING btree (table_id);


--
-- Name: idx_metric_creator_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_metric_creator_id ON public.metric USING btree (creator_id);


--
-- Name: idx_metric_important_field_field_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_metric_important_field_field_id ON public.metric_important_field USING btree (field_id);


--
-- Name: idx_metric_important_field_metric_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_metric_important_field_metric_id ON public.metric_important_field USING btree (metric_id);


--
-- Name: idx_metric_show_in_getting_started; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_metric_show_in_getting_started ON public.metric USING btree (show_in_getting_started);


--
-- Name: idx_metric_table_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_metric_table_id ON public.metric USING btree (table_id);


--
-- Name: idx_model_index_creator_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_model_index_creator_id ON public.model_index USING btree (creator_id);


--
-- Name: idx_model_index_model_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_model_index_model_id ON public.model_index USING btree (model_id);


--
-- Name: idx_model_index_value_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_model_index_value_worktree_id ON public.model_index_value USING btree (worktree_id);


--
-- Name: idx_model_index_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_model_index_worktree_id ON public.model_index USING btree (worktree_id);


--
-- Name: idx_moderation_review_item_type_item_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_moderation_review_item_type_item_id ON public.moderation_review USING btree (moderated_item_type, moderated_item_id);


--
-- Name: idx_moderation_review_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_moderation_review_worktree_id ON public.moderation_review USING btree (worktree_id);


--
-- Name: idx_native_query_snippet_creator_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_native_query_snippet_creator_id ON public.native_query_snippet USING btree (creator_id);


--
-- Name: idx_native_query_snippet_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_native_query_snippet_worktree_id ON public.native_query_snippet USING btree (worktree_id);


--
-- Name: idx_notification_card_card_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_notification_card_card_id ON public.notification_card USING btree (card_id);


--
-- Name: idx_notification_card_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_notification_card_worktree_id ON public.notification_card USING btree (worktree_id);


--
-- Name: idx_notification_creator_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_notification_creator_id ON public.notification USING btree (creator_id);


--
-- Name: idx_notification_handler_channel_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_notification_handler_channel_id ON public.notification_handler USING btree (channel_id);


--
-- Name: idx_notification_handler_notification_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_notification_handler_notification_id ON public.notification_handler USING btree (notification_id);


--
-- Name: idx_notification_handler_notification_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_notification_handler_notification_wt ON public.notification_handler USING btree (worktree_id, notification_id);


--
-- Name: idx_notification_handler_template_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_notification_handler_template_id ON public.notification_handler USING btree (template_id);


--
-- Name: idx_notification_handler_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_notification_handler_worktree_id ON public.notification_handler USING btree (worktree_id);


--
-- Name: idx_notification_payload_type_payload_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_notification_payload_type_payload_id ON public.notification USING btree (payload_type, payload_id);


--
-- Name: idx_notification_recipient_notification_handler_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_notification_recipient_notification_handler_id ON public.notification_recipient USING btree (notification_handler_id);


--
-- Name: idx_notification_recipient_notification_handler_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_notification_recipient_notification_handler_wt ON public.notification_recipient USING btree (worktree_id, notification_handler_id);


--
-- Name: idx_notification_recipient_permissions_group_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_notification_recipient_permissions_group_id ON public.notification_recipient USING btree (permissions_group_id);


--
-- Name: idx_notification_recipient_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_notification_recipient_user_id ON public.notification_recipient USING btree (user_id);


--
-- Name: idx_notification_recipient_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_notification_recipient_worktree_id ON public.notification_recipient USING btree (worktree_id);


--
-- Name: idx_notification_subscription_notification_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_notification_subscription_notification_id ON public.notification_subscription USING btree (notification_id);


--
-- Name: idx_notification_subscription_notification_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_notification_subscription_notification_wt ON public.notification_subscription USING btree (worktree_id, notification_id);


--
-- Name: idx_notification_subscription_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_notification_subscription_worktree_id ON public.notification_subscription USING btree (worktree_id);


--
-- Name: idx_notification_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_notification_worktree_id ON public.notification USING btree (worktree_id);


--
-- Name: idx_oauth_access_token_expiry; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_oauth_access_token_expiry ON public.oauth_access_token USING btree (expiry);


--
-- Name: idx_oauth_access_token_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_oauth_access_token_user_id ON public.oauth_access_token USING btree (user_id);


--
-- Name: idx_oauth_authorization_code_expiry; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_oauth_authorization_code_expiry ON public.oauth_authorization_code USING btree (expiry);


--
-- Name: idx_oauth_authorization_code_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_oauth_authorization_code_user_id ON public.oauth_authorization_code USING btree (user_id);


--
-- Name: idx_oauth_client_event_oauth_client_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_oauth_client_event_oauth_client_id ON public.oauth_client_event USING btree (oauth_client_id);


--
-- Name: idx_oauth_client_event_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_oauth_client_event_user_id ON public.oauth_client_event USING btree (user_id);


--
-- Name: idx_oauth_refresh_token_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_oauth_refresh_token_user_id ON public.oauth_refresh_token USING btree (user_id);


--
-- Name: idx_parameter_card_card_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_parameter_card_card_id ON public.parameter_card USING btree (card_id);


--
-- Name: idx_parameter_card_card_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_parameter_card_card_wt ON public.parameter_card USING btree (worktree_id, card_id);


--
-- Name: idx_parameter_card_parameterized_object_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_parameter_card_parameterized_object_id ON public.parameter_card USING btree (parameterized_object_id);


--
-- Name: idx_parameter_card_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_parameter_card_worktree_id ON public.parameter_card USING btree (worktree_id);


--
-- Name: idx_permissions_collection_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_permissions_collection_id ON public.permissions USING btree (collection_id);


--
-- Name: idx_permissions_group_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_permissions_group_id ON public.permissions USING btree (group_id);


--
-- Name: idx_permissions_group_id_object; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_permissions_group_id_object ON public.permissions USING btree (group_id, object);


--
-- Name: idx_permissions_group_membership_group_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_permissions_group_membership_group_id ON public.permissions_group_membership USING btree (group_id);


--
-- Name: idx_permissions_group_membership_group_id_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_permissions_group_membership_group_id_user_id ON public.permissions_group_membership USING btree (group_id, user_id);


--
-- Name: idx_permissions_group_membership_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_permissions_group_membership_user_id ON public.permissions_group_membership USING btree (user_id);


--
-- Name: idx_permissions_group_name; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_permissions_group_name ON public.permissions_group USING btree (name);


--
-- Name: idx_permissions_object; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_permissions_object ON public.permissions USING btree (object);


--
-- Name: idx_permissions_perm_type; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_permissions_perm_type ON public.permissions USING btree (perm_type);


--
-- Name: idx_permissions_perm_value; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_permissions_perm_value ON public.permissions USING btree (perm_value);


--
-- Name: idx_permissions_revision_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_permissions_revision_user_id ON public.permissions_revision USING btree (user_id);


--
-- Name: idx_persisted_info_creator_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_persisted_info_creator_id ON public.persisted_info USING btree (creator_id);


--
-- Name: idx_persisted_info_database_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_persisted_info_database_id ON public.persisted_info USING btree (database_id);


--
-- Name: idx_persisted_info_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_persisted_info_worktree_id ON public.persisted_info USING btree (worktree_id);


--
-- Name: idx_pulse_card_card_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_pulse_card_card_id ON public.pulse_card USING btree (card_id);


--
-- Name: idx_pulse_card_card_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_pulse_card_card_wt ON public.pulse_card USING btree (worktree_id, card_id);


--
-- Name: idx_pulse_card_dashboard_card_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_pulse_card_dashboard_card_id ON public.pulse_card USING btree (dashboard_card_id);


--
-- Name: idx_pulse_card_pulse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_pulse_card_pulse_id ON public.pulse_card USING btree (pulse_id);


--
-- Name: idx_pulse_card_pulse_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_pulse_card_pulse_wt ON public.pulse_card USING btree (worktree_id, pulse_id);


--
-- Name: idx_pulse_card_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_pulse_card_worktree_id ON public.pulse_card USING btree (worktree_id);


--
-- Name: idx_pulse_channel_channel_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_pulse_channel_channel_id ON public.pulse_channel USING btree (channel_id);


--
-- Name: idx_pulse_channel_pulse_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_pulse_channel_pulse_id ON public.pulse_channel USING btree (pulse_id);


--
-- Name: idx_pulse_channel_pulse_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_pulse_channel_pulse_wt ON public.pulse_channel USING btree (worktree_id, pulse_id);


--
-- Name: idx_pulse_channel_recipient_pulse_channel_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_pulse_channel_recipient_pulse_channel_id ON public.pulse_channel_recipient USING btree (pulse_channel_id);


--
-- Name: idx_pulse_channel_recipient_pulse_channel_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_pulse_channel_recipient_pulse_channel_wt ON public.pulse_channel_recipient USING btree (worktree_id, pulse_channel_id);


--
-- Name: idx_pulse_channel_recipient_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_pulse_channel_recipient_user_id ON public.pulse_channel_recipient USING btree (user_id);


--
-- Name: idx_pulse_channel_recipient_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_pulse_channel_recipient_worktree_id ON public.pulse_channel_recipient USING btree (worktree_id);


--
-- Name: idx_pulse_channel_schedule_type; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_pulse_channel_schedule_type ON public.pulse_channel USING btree (schedule_type);


--
-- Name: idx_pulse_channel_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_pulse_channel_worktree_id ON public.pulse_channel USING btree (worktree_id);


--
-- Name: idx_pulse_collection_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_pulse_collection_id ON public.pulse USING btree (collection_id);


--
-- Name: idx_pulse_creator_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_pulse_creator_id ON public.pulse USING btree (creator_id);


--
-- Name: idx_pulse_dashboard_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_pulse_dashboard_id ON public.pulse USING btree (dashboard_id);


--
-- Name: idx_pulse_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_pulse_worktree_id ON public.pulse USING btree (worktree_id);


--
-- Name: idx_python_library_entity_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_python_library_entity_id ON public.python_library USING btree (entity_id);


--
-- Name: idx_python_library_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_python_library_worktree_id ON public.python_library USING btree (worktree_id);


--
-- Name: idx_qrtz_ft_inst_job_req_rcvry; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_qrtz_ft_inst_job_req_rcvry ON public.qrtz_fired_triggers USING btree (sched_name, instance_name, requests_recovery);


--
-- Name: idx_qrtz_ft_j_g; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_qrtz_ft_j_g ON public.qrtz_fired_triggers USING btree (sched_name, job_name, job_group);


--
-- Name: idx_qrtz_ft_jg; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_qrtz_ft_jg ON public.qrtz_fired_triggers USING btree (sched_name, job_group);


--
-- Name: idx_qrtz_ft_t_g; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_qrtz_ft_t_g ON public.qrtz_fired_triggers USING btree (sched_name, trigger_name, trigger_group);


--
-- Name: idx_qrtz_ft_tg; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_qrtz_ft_tg ON public.qrtz_fired_triggers USING btree (sched_name, trigger_group);


--
-- Name: idx_qrtz_ft_trig_inst_name; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_qrtz_ft_trig_inst_name ON public.qrtz_fired_triggers USING btree (sched_name, instance_name);


--
-- Name: idx_qrtz_j_grp; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_qrtz_j_grp ON public.qrtz_job_details USING btree (sched_name, job_group);


--
-- Name: idx_qrtz_j_req_recovery; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_qrtz_j_req_recovery ON public.qrtz_job_details USING btree (sched_name, requests_recovery);


--
-- Name: idx_qrtz_t_c; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_qrtz_t_c ON public.qrtz_triggers USING btree (sched_name, calendar_name);


--
-- Name: idx_qrtz_t_g; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_qrtz_t_g ON public.qrtz_triggers USING btree (sched_name, trigger_group);


--
-- Name: idx_qrtz_t_j; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_qrtz_t_j ON public.qrtz_triggers USING btree (sched_name, job_name, job_group);


--
-- Name: idx_qrtz_t_jg; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_qrtz_t_jg ON public.qrtz_triggers USING btree (sched_name, job_group);


--
-- Name: idx_qrtz_t_n_g_state; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_qrtz_t_n_g_state ON public.qrtz_triggers USING btree (sched_name, trigger_group, trigger_state);


--
-- Name: idx_qrtz_t_n_state; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_qrtz_t_n_state ON public.qrtz_triggers USING btree (sched_name, trigger_name, trigger_group, trigger_state);


--
-- Name: idx_qrtz_t_next_fire_time; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_qrtz_t_next_fire_time ON public.qrtz_triggers USING btree (sched_name, next_fire_time);


--
-- Name: idx_qrtz_t_nft_misfire; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_qrtz_t_nft_misfire ON public.qrtz_triggers USING btree (sched_name, misfire_instr, next_fire_time);


--
-- Name: idx_qrtz_t_nft_st; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_qrtz_t_nft_st ON public.qrtz_triggers USING btree (sched_name, trigger_state, next_fire_time);


--
-- Name: idx_qrtz_t_nft_st_misfire; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_qrtz_t_nft_st_misfire ON public.qrtz_triggers USING btree (sched_name, misfire_instr, next_fire_time, trigger_state);


--
-- Name: idx_qrtz_t_nft_st_misfire_grp; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_qrtz_t_nft_st_misfire_grp ON public.qrtz_triggers USING btree (sched_name, misfire_instr, next_fire_time, trigger_group, trigger_state);


--
-- Name: idx_qrtz_t_state; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_qrtz_t_state ON public.qrtz_triggers USING btree (sched_name, trigger_state);


--
-- Name: idx_query_action_action_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_query_action_action_wt ON public.query_action USING btree (worktree_id, action_id);


--
-- Name: idx_query_action_database_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_query_action_database_id ON public.query_action USING btree (database_id);


--
-- Name: idx_query_action_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_query_action_worktree_id ON public.query_action USING btree (worktree_id);


--
-- Name: idx_query_cache_updated_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_query_cache_updated_at ON public.query_cache USING btree (updated_at);


--
-- Name: query_execution_action_id_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX query_execution_action_id_idx ON ONLY public.query_execution USING btree (action_id);


--
-- Name: idx_query_execution_action_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_query_execution_action_id ON public.query_execution_2027_01 USING btree (action_id);


--
-- Name: query_execution_card_id_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX query_execution_card_id_idx ON ONLY public.query_execution USING btree (card_id);


--
-- Name: idx_query_execution_card_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_query_execution_card_id ON public.query_execution_2027_01 USING btree (card_id);


--
-- Name: query_execution_card_id_started_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX query_execution_card_id_started_at_idx ON ONLY public.query_execution USING btree (card_id, started_at);


--
-- Name: idx_query_execution_card_id_started_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_query_execution_card_id_started_at ON public.query_execution_2027_01 USING btree (card_id, started_at);


--
-- Name: query_execution_expr_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX query_execution_expr_idx ON ONLY public.query_execution USING btree ((('card_'::text || card_id)));


--
-- Name: idx_query_execution_card_qualified_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_query_execution_card_qualified_id ON public.query_execution_2027_01 USING btree ((('card_'::text || card_id)));


--
-- Name: query_execution_context_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX query_execution_context_idx ON ONLY public.query_execution USING btree (context);


--
-- Name: idx_query_execution_context; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_query_execution_context ON public.query_execution_2027_01 USING btree (context);


--
-- Name: query_execution_executor_id_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX query_execution_executor_id_idx ON ONLY public.query_execution USING btree (executor_id);


--
-- Name: idx_query_execution_executor_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_query_execution_executor_id ON public.query_execution_2027_01 USING btree (executor_id);


--
-- Name: query_execution_hash_started_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX query_execution_hash_started_at_idx ON ONLY public.query_execution USING btree (hash, started_at);


--
-- Name: idx_query_execution_query_hash_started_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_query_execution_query_hash_started_at ON public.query_execution_2027_01 USING btree (hash, started_at);


--
-- Name: query_execution_started_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX query_execution_started_at_idx ON ONLY public.query_execution USING btree (started_at);


--
-- Name: idx_query_execution_started_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_query_execution_started_at ON public.query_execution_2027_01 USING btree (started_at);


--
-- Name: query_execution_tenant_id_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX query_execution_tenant_id_idx ON ONLY public.query_execution USING btree (tenant_id);


--
-- Name: idx_query_execution_tenant_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_query_execution_tenant_id ON public.query_execution_2027_01 USING btree (tenant_id);


--
-- Name: query_execution_transform_id_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX query_execution_transform_id_idx ON ONLY public.query_execution USING btree (transform_id);


--
-- Name: idx_query_execution_transform_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_query_execution_transform_id ON public.query_execution_2027_01 USING btree (transform_id);


--
-- Name: idx_query_execution_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_query_execution_worktree_id ON ONLY public.query_execution USING btree (worktree_id);


--
-- Name: idx_query_field_card_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_query_field_card_id ON public.query_field USING btree (card_id);


--
-- Name: idx_query_field_card_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_query_field_card_wt ON public.query_field USING btree (worktree_id, card_id);


--
-- Name: idx_query_field_field_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_query_field_field_id ON public.query_field USING btree (field_id);


--
-- Name: idx_query_field_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_query_field_worktree_id ON public.query_field USING btree (worktree_id);


--
-- Name: idx_query_table_card_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_query_table_card_id ON public.query_table USING btree (card_id);


--
-- Name: idx_query_table_card_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_query_table_card_wt ON public.query_table USING btree (worktree_id, card_id);


--
-- Name: idx_query_table_table_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_query_table_table_id ON public.query_table USING btree (table_id);


--
-- Name: idx_query_table_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_query_table_worktree_id ON public.query_table USING btree (worktree_id);


--
-- Name: idx_queue_message_outbox_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_queue_message_outbox_created_at ON public.queue_message_outbox USING btree (created_at);


--
-- Name: idx_queue_message_outbox_next_attempt_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_queue_message_outbox_next_attempt_at ON public.queue_message_outbox USING btree (next_attempt_at);


--
-- Name: idx_recent_views_model_model_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_recent_views_model_model_id ON public.recent_views USING btree (model, model_id);


--
-- Name: idx_recent_views_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_recent_views_user_id ON public.recent_views USING btree (user_id);


--
-- Name: idx_recent_views_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_recent_views_worktree_id ON public.recent_views USING btree (worktree_id);


--
-- Name: idx_remote_sync_object_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_remote_sync_object_worktree_id ON public.remote_sync_object USING btree (worktree_id);


--
-- Name: idx_remote_sync_task_current; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_remote_sync_task_current ON public.remote_sync_task USING btree (started_at DESC, id DESC);


--
-- Name: idx_remote_sync_task_initiated_by; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_remote_sync_task_initiated_by ON public.remote_sync_task USING btree (initiated_by);


--
-- Name: idx_remote_sync_task_progress_report; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_remote_sync_task_progress_report ON public.remote_sync_task USING btree (last_progress_report_at);


--
-- Name: idx_remote_sync_task_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_remote_sync_task_worktree_id ON public.remote_sync_task USING btree (worktree_id);


--
-- Name: idx_remote_sync_worktree_user_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_remote_sync_worktree_user_worktree_id ON public.remote_sync_worktree_user USING btree (worktree_id);


--
-- Name: idx_repord_card_document_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_repord_card_document_id ON public.report_card USING btree (document_id);


--
-- Name: idx_report_card_card_schema; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_report_card_card_schema ON public.report_card USING btree (card_schema);


--
-- Name: idx_report_card_dashboard_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_report_card_dashboard_id ON public.report_card USING btree (dashboard_id);


--
-- Name: idx_report_card_database_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_report_card_database_id ON public.report_card USING btree (database_id);


--
-- Name: idx_report_card_enable_embedding; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_report_card_enable_embedding ON public.report_card USING btree (enable_embedding);


--
-- Name: idx_report_card_made_public_by_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_report_card_made_public_by_id ON public.report_card USING btree (made_public_by_id);


--
-- Name: idx_report_card_metabot_conversation_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_report_card_metabot_conversation_id ON public.report_card USING btree (metabot_conversation_id);


--
-- Name: idx_report_card_public_uuid_prefix; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_report_card_public_uuid_prefix ON public.report_card USING btree (public_uuid_prefix);


--
-- Name: idx_report_card_source_card_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_report_card_source_card_id ON public.report_card USING btree (source_card_id);


--
-- Name: idx_report_card_table_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_report_card_table_id ON public.report_card USING btree (table_id);


--
-- Name: idx_report_card_type; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_report_card_type ON public.report_card USING btree (type);


--
-- Name: idx_report_card_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_report_card_worktree_id ON public.report_card USING btree (worktree_id);


--
-- Name: idx_report_cardfavorite_card_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_report_cardfavorite_card_wt ON public.report_cardfavorite USING btree (worktree_id, card_id);


--
-- Name: idx_report_cardfavorite_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_report_cardfavorite_worktree_id ON public.report_cardfavorite USING btree (worktree_id);


--
-- Name: idx_report_dashboard_enable_embedding; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_report_dashboard_enable_embedding ON public.report_dashboard USING btree (enable_embedding);


--
-- Name: idx_report_dashboard_made_public_by_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_report_dashboard_made_public_by_id ON public.report_dashboard USING btree (made_public_by_id);


--
-- Name: idx_report_dashboard_public_uuid_prefix; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_report_dashboard_public_uuid_prefix ON public.report_dashboard USING btree (public_uuid_prefix);


--
-- Name: idx_report_dashboard_show_in_getting_started; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_report_dashboard_show_in_getting_started ON public.report_dashboard USING btree (show_in_getting_started);


--
-- Name: idx_report_dashboard_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_report_dashboard_worktree_id ON public.report_dashboard USING btree (worktree_id);


--
-- Name: idx_report_dashboardcard_action_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_report_dashboardcard_action_id ON public.report_dashboardcard USING btree (action_id);


--
-- Name: idx_report_dashboardcard_dashboard_tab_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_report_dashboardcard_dashboard_tab_id ON public.report_dashboardcard USING btree (dashboard_tab_id);


--
-- Name: idx_report_dashboardcard_dashboard_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_report_dashboardcard_dashboard_wt ON public.report_dashboardcard USING btree (worktree_id, dashboard_id);


--
-- Name: idx_report_dashboardcard_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_report_dashboardcard_worktree_id ON public.report_dashboardcard USING btree (worktree_id);


--
-- Name: idx_result_metadata_status_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_result_metadata_status_worktree_id ON public.result_metadata_status USING btree (worktree_id);


--
-- Name: idx_revision_model_model_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_revision_model_model_id ON public.revision USING btree (model, model_id);


--
-- Name: idx_revision_most_recent; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_revision_most_recent ON public.revision USING btree (most_recent);


--
-- Name: idx_revision_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_revision_user_id ON public.revision USING btree (user_id);


--
-- Name: idx_revision_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_revision_worktree_id ON public.revision USING btree (worktree_id);


--
-- Name: idx_sandboxes_card_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_sandboxes_card_id ON public.sandboxes USING btree (card_id);


--
-- Name: idx_secret_creator_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_secret_creator_id ON public.secret USING btree (creator_id);


--
-- Name: idx_security_advisory_acknowledged_by; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_security_advisory_acknowledged_by ON public.security_advisory USING btree (acknowledged_by);


--
-- Name: idx_security_advisory_match_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_security_advisory_match_status ON public.security_advisory USING btree (match_status);


--
-- Name: idx_segment_creator_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_segment_creator_id ON public.segment USING btree (creator_id);


--
-- Name: idx_segment_show_in_getting_started; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_segment_show_in_getting_started ON public.segment USING btree (show_in_getting_started);


--
-- Name: idx_segment_table_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_segment_table_id ON public.segment USING btree (table_id);


--
-- Name: idx_segment_test_creator_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_segment_test_creator_id ON public.segment_test USING btree (creator_id);


--
-- Name: idx_segment_test_segment_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_segment_test_segment_id ON public.segment_test USING btree (segment_id);


--
-- Name: idx_segment_test_segment_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_segment_test_segment_wt ON public.segment_test USING btree (worktree_id, segment_id);


--
-- Name: idx_segment_test_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_segment_test_worktree_id ON public.segment_test USING btree (worktree_id);


--
-- Name: idx_segment_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_segment_worktree_id ON public.segment USING btree (worktree_id);


--
-- Name: idx_semantic_search_token_tracking_created_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_semantic_search_token_tracking_created_at ON public.semantic_search_token_tracking USING btree (created_at);


--
-- Name: idx_session_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_session_id ON public.login_history USING btree (session_id);


--
-- Name: idx_snippet_collection_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_snippet_collection_id ON public.native_query_snippet USING btree (collection_id);


--
-- Name: idx_snippet_name; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_snippet_name ON public.native_query_snippet USING btree (name);


--
-- Name: idx_source_dimension_daily_bucket_source; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_source_dimension_daily_bucket_source ON public.source_dimension_daily USING btree (bucket_date, source_type, source_id, ownership_mode);


--
-- Name: idx_source_dimension_daily_field; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_source_dimension_daily_field ON public.source_dimension_daily USING btree (field_id);


--
-- Name: idx_source_dimension_daily_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_source_dimension_daily_worktree_id ON public.source_dimension_daily USING btree (worktree_id);


--
-- Name: idx_source_dimension_profile_daily_bucket_source; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_source_dimension_profile_daily_bucket_source ON public.source_dimension_profile_daily USING btree (bucket_date, source_type, source_id);


--
-- Name: idx_source_dimension_profile_daily_field; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_source_dimension_profile_daily_field ON public.source_dimension_profile_daily USING btree (field_id, observation_type);


--
-- Name: idx_source_dimension_profile_daily_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_source_dimension_profile_daily_worktree_id ON public.source_dimension_profile_daily USING btree (worktree_id);


--
-- Name: idx_source_metric_daily_agg; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_source_metric_daily_agg ON public.source_metric_daily USING btree (agg_type, agg_field_id);


--
-- Name: idx_source_metric_daily_bucket_source; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_source_metric_daily_bucket_source ON public.source_metric_daily USING btree (bucket_date, source_type, source_id, ownership_mode);


--
-- Name: idx_source_metric_daily_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_source_metric_daily_worktree_id ON public.source_metric_daily USING btree (worktree_id);


--
-- Name: idx_source_replacement_run_source_entity; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_source_replacement_run_source_entity ON public.source_replacement_run USING btree (source_entity_type, source_entity_id);


--
-- Name: idx_source_replacement_run_target_entity; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_source_replacement_run_target_entity ON public.source_replacement_run USING btree (target_entity_type, target_entity_id);


--
-- Name: idx_source_replacement_run_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_source_replacement_run_user_id ON public.source_replacement_run USING btree (user_id);


--
-- Name: idx_source_replacement_run_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_source_replacement_run_worktree_id ON public.source_replacement_run USING btree (worktree_id);


--
-- Name: idx_source_segment_composite_daily_bucket_source; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_source_segment_composite_daily_bucket_source ON public.source_segment_composite_daily USING btree (bucket_date, source_type, source_id, ownership_mode);


--
-- Name: idx_source_segment_composite_daily_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_source_segment_composite_daily_worktree_id ON public.source_segment_composite_daily USING btree (worktree_id);


--
-- Name: idx_source_segment_daily_bucket_source; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_source_segment_daily_bucket_source ON public.source_segment_daily USING btree (bucket_date, source_type, source_id, ownership_mode);


--
-- Name: idx_source_segment_daily_field; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_source_segment_daily_field ON public.source_segment_daily USING btree (field_id);


--
-- Name: idx_source_segment_daily_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_source_segment_daily_worktree_id ON public.source_segment_daily USING btree (worktree_id);


--
-- Name: idx_sql_parsing_shadow_difference_input_hash; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX idx_sql_parsing_shadow_difference_input_hash ON public.sql_parsing_shadow_difference USING btree (input_hash);


--
-- Name: idx_sso_relay_state_expires_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_sso_relay_state_expires_at ON public.sso_relay_state USING btree (expires_at);


--
-- Name: idx_stored_result_creator_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_stored_result_creator_id ON public.stored_result USING btree (creator_id);


--
-- Name: idx_stored_result_database_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_stored_result_database_id ON public.stored_result USING btree (database_id);


--
-- Name: idx_stored_result_use_card_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_stored_result_use_card_id ON public.stored_result_use USING btree (card_id);


--
-- Name: idx_stored_result_use_exploration_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_stored_result_use_exploration_id ON public.stored_result_use USING btree (exploration_id);


--
-- Name: idx_stored_result_use_stored_result_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_stored_result_use_stored_result_id ON public.stored_result_use USING btree (stored_result_id);


--
-- Name: idx_stored_result_use_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_stored_result_use_worktree_id ON public.stored_result_use USING btree (worktree_id);


--
-- Name: idx_stored_result_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_stored_result_worktree_id ON public.stored_result USING btree (worktree_id);


--
-- Name: idx_support_access_grant_log_active; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_support_access_grant_log_active ON public.support_access_grant_log USING btree (grant_end_timestamp, revoked_at);


--
-- Name: idx_support_access_grant_log_revoked_by_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_support_access_grant_log_revoked_by_user_id ON public.support_access_grant_log USING btree (revoked_by_user_id);


--
-- Name: idx_support_access_grant_log_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_support_access_grant_log_user_id ON public.support_access_grant_log USING btree (user_id);


--
-- Name: idx_table_db_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_table_db_id ON public.metabase_table USING btree (db_id);


--
-- Name: idx_table_indexes_created_by; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_table_indexes_created_by ON public.metabase_table_indexes USING btree (created_by);


--
-- Name: idx_table_privileges_role; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_table_privileges_role ON public.table_privileges USING btree (role);


--
-- Name: idx_table_privileges_table_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_table_privileges_table_id ON public.table_privileges USING btree (table_id);


--
-- Name: idx_table_user_settings_collection_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_table_user_settings_collection_id ON public.metabase_table_user_settings USING btree (collection_id);


--
-- Name: idx_table_user_settings_owner_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_table_user_settings_owner_user_id ON public.metabase_table_user_settings USING btree (owner_user_id);


--
-- Name: idx_task_history_db_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_task_history_db_id ON public.task_history USING btree (db_id);


--
-- Name: idx_task_history_end_time; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_task_history_end_time ON public.task_history USING btree (ended_at);


--
-- Name: idx_task_history_run_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_task_history_run_id ON public.task_history USING btree (run_id);


--
-- Name: idx_task_history_started_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_task_history_started_at ON public.task_history USING btree (started_at);


--
-- Name: idx_task_history_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_task_history_worktree_id ON public.task_history USING btree (worktree_id);


--
-- Name: idx_task_run_notification_id_started_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_task_run_notification_id_started_at ON public.task_run USING btree (notification_id, started_at DESC);


--
-- Name: idx_task_run_started_at; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_task_run_started_at ON public.task_run USING btree (started_at DESC);


--
-- Name: idx_task_run_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_task_run_status ON public.task_run USING btree (status);


--
-- Name: idx_task_run_type_entity; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_task_run_type_entity ON public.task_run USING btree (run_type, entity_type, entity_id);


--
-- Name: idx_task_run_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_task_run_worktree_id ON public.task_run USING btree (worktree_id);


--
-- Name: idx_tenant_tenant_collection_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_tenant_tenant_collection_id ON public.tenant USING btree (tenant_collection_id);


--
-- Name: idx_test_fixture_creator_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_test_fixture_creator_id ON public.test_fixture USING btree (creator_id);


--
-- Name: idx_test_fixture_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_test_fixture_worktree_id ON public.test_fixture USING btree (worktree_id);


--
-- Name: idx_test_suite_creator_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_test_suite_creator_id ON public.test_suite USING btree (creator_id);


--
-- Name: idx_test_suite_member_suite_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_test_suite_member_suite_wt ON public.test_suite_member USING btree (worktree_id, suite_id);


--
-- Name: idx_test_suite_member_test; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_test_suite_member_test ON public.test_suite_member USING btree (test_type, test_entity_id);


--
-- Name: idx_test_suite_member_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_test_suite_member_worktree_id ON public.test_suite_member USING btree (worktree_id);


--
-- Name: idx_test_suite_run_initiated_by; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_test_suite_run_initiated_by ON public.test_suite_run USING btree (initiated_by);


--
-- Name: idx_test_suite_run_suite_id_start_time; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_test_suite_run_suite_id_start_time ON public.test_suite_run USING btree (suite_id, start_time);


--
-- Name: idx_test_suite_run_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_test_suite_run_worktree_id ON public.test_suite_run USING btree (worktree_id);


--
-- Name: idx_test_suite_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_test_suite_worktree_id ON public.test_suite USING btree (worktree_id);


--
-- Name: idx_timeline_collection_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_timeline_collection_id ON public.timeline USING btree (collection_id);


--
-- Name: idx_timeline_creator_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_timeline_creator_id ON public.timeline USING btree (creator_id);


--
-- Name: idx_timeline_event_creator_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_timeline_event_creator_id ON public.timeline_event USING btree (creator_id);


--
-- Name: idx_timeline_event_timeline_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_timeline_event_timeline_id ON public.timeline_event USING btree (timeline_id);


--
-- Name: idx_timeline_event_timeline_id_timestamp; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_timeline_event_timeline_id_timestamp ON public.timeline_event USING btree (timeline_id, "timestamp");


--
-- Name: idx_timeline_event_timeline_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_timeline_event_timeline_wt ON public.timeline_event USING btree (worktree_id, timeline_id);


--
-- Name: idx_timeline_event_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_timeline_event_worktree_id ON public.timeline_event USING btree (worktree_id);


--
-- Name: idx_timeline_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_timeline_worktree_id ON public.timeline USING btree (worktree_id);


--
-- Name: idx_timestamp; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_timestamp ON public.login_history USING btree ("timestamp");


--
-- Name: idx_transform_collection_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_transform_collection_id ON public.transform USING btree (collection_id);


--
-- Name: idx_transform_creator_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_transform_creator_id ON public.transform USING btree (creator_id);


--
-- Name: idx_transform_dag_run_active_runs; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_transform_dag_run_active_runs ON public.transform_dag_run USING btree (is_active, last_heartbeat);


--
-- Name: idx_transform_dag_run_source_transform_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_transform_dag_run_source_transform_id ON public.transform_dag_run USING btree (source_transform_id);


--
-- Name: idx_transform_dag_run_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_transform_dag_run_user_id ON public.transform_dag_run USING btree (user_id);


--
-- Name: idx_transform_dag_run_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_transform_dag_run_worktree_id ON public.transform_dag_run USING btree (worktree_id);


--
-- Name: idx_transform_job_run_active_runs; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_transform_job_run_active_runs ON public.transform_job_run USING btree (is_active, last_heartbeat);


--
-- Name: idx_transform_job_transform_tag_tag_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_transform_job_transform_tag_tag_wt ON public.transform_job_transform_tag USING btree (worktree_id, tag_id);


--
-- Name: idx_transform_job_transform_tag_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_transform_job_transform_tag_worktree_id ON public.transform_job_transform_tag USING btree (worktree_id);


--
-- Name: idx_transform_owner_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_transform_owner_user_id ON public.transform USING btree (owner_user_id);


--
-- Name: idx_transform_run_active_runs; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_transform_run_active_runs ON public.transform_run USING btree (is_active, transform_id);


--
-- Name: idx_transform_run_cancelation_run_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_transform_run_cancelation_run_wt ON public.transform_run_cancelation USING btree (worktree_id, run_id);


--
-- Name: idx_transform_run_cancelation_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_transform_run_cancelation_worktree_id ON public.transform_run_cancelation USING btree (worktree_id);


--
-- Name: idx_transform_run_dag_run_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_transform_run_dag_run_id ON public.transform_run USING btree (dag_run_id);


--
-- Name: idx_transform_run_job_run_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_transform_run_job_run_id ON public.transform_run USING btree (job_run_id);


--
-- Name: idx_transform_run_last_run_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_transform_run_last_run_idx ON public.transform_run USING btree (transform_id, start_time DESC);


--
-- Name: idx_transform_run_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_transform_run_user_id ON public.transform_run USING btree (user_id);


--
-- Name: idx_transform_run_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_transform_run_worktree_id ON public.transform_run USING btree (worktree_id);


--
-- Name: idx_transform_source_database_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_transform_source_database_id ON public.transform USING btree (source_database_id);


--
-- Name: idx_transform_tag_name; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX idx_transform_tag_name ON public.transform_tag USING btree (name, worktree_id);


--
-- Name: idx_transform_tag_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_transform_tag_worktree_id ON public.transform_tag USING btree (worktree_id);


--
-- Name: idx_transform_target_db_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_transform_target_db_id ON public.transform USING btree (target_db_id);


--
-- Name: idx_transform_target_table_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_transform_target_table_id ON public.transform USING btree (target_table_id);


--
-- Name: idx_transform_test_creator_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_transform_test_creator_id ON public.transform_test USING btree (creator_id);


--
-- Name: idx_transform_test_run_active_runs; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_transform_test_run_active_runs ON public.data_test_run USING btree (status, last_heartbeat);


--
-- Name: idx_transform_test_run_initiated_by; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_transform_test_run_initiated_by ON public.data_test_run USING btree (initiated_by);


--
-- Name: idx_transform_test_transform_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_transform_test_transform_id ON public.transform_test USING btree (transform_id);


--
-- Name: idx_transform_test_transform_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_transform_test_transform_wt ON public.transform_test USING btree (worktree_id, transform_id);


--
-- Name: idx_transform_test_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_transform_test_worktree_id ON public.transform_test USING btree (worktree_id);


--
-- Name: idx_transform_transform_tag_tag_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_transform_transform_tag_tag_wt ON public.transform_transform_tag USING btree (worktree_id, tag_id);


--
-- Name: idx_transform_transform_tag_transform_wt; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_transform_transform_tag_transform_wt ON public.transform_transform_tag USING btree (worktree_id, transform_id);


--
-- Name: idx_transform_transform_tag_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_transform_transform_tag_worktree_id ON public.transform_transform_tag USING btree (worktree_id);


--
-- Name: idx_transform_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_transform_worktree_id ON public.transform USING btree (worktree_id);


--
-- Name: idx_uniq_table_db_id_schema_name_2col; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX idx_uniq_table_db_id_schema_name_2col ON public.metabase_table USING btree (db_id, name) WHERE (schema IS NULL);


--
-- Name: idx_user_full_name; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_user_full_name ON public.core_user USING btree (((((first_name)::text || ' '::text) || (last_name)::text)));


--
-- Name: idx_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_user_id ON public.login_history USING btree (user_id);


--
-- Name: idx_user_id_device_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_user_id_device_id ON public.login_history USING btree (user_id, device_id);


--
-- Name: idx_user_id_timestamp; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_user_id_timestamp ON public.login_history USING btree (user_id, "timestamp");


--
-- Name: idx_user_parameter_value_dashboard_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_user_parameter_value_dashboard_id ON public.user_parameter_value USING btree (dashboard_id);


--
-- Name: idx_user_parameter_value_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_user_parameter_value_user_id ON public.user_parameter_value USING btree (user_id);


--
-- Name: idx_user_parameter_value_user_id_dashboard_id_parameter_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_user_parameter_value_user_id_dashboard_id_parameter_id ON public.user_parameter_value USING btree (user_id, dashboard_id, parameter_id);


--
-- Name: idx_user_parameter_value_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_user_parameter_value_worktree_id ON public.user_parameter_value USING btree (worktree_id);


--
-- Name: idx_user_qualified_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_user_qualified_id ON public.core_user USING btree ((('user_'::text || id)));


--
-- Name: idx_view_log_entity_qualified_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_view_log_entity_qualified_id ON public.view_log USING btree (((((model)::text || '_'::text) || model_id)));


--
-- Name: idx_view_log_model_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_view_log_model_id ON public.view_log USING btree (model_id);


--
-- Name: idx_view_log_tenant_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_view_log_tenant_id ON public.view_log USING btree (tenant_id);


--
-- Name: idx_view_log_timestamp; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_view_log_timestamp ON public.view_log USING btree ("timestamp");


--
-- Name: idx_view_log_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_view_log_user_id ON public.view_log USING btree (user_id);


--
-- Name: idx_view_log_worktree_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_view_log_worktree_id ON public.view_log USING btree (worktree_id);


--
-- Name: idx_workspace_creator_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_workspace_creator_id ON public.workspace USING btree (creator_id);


--
-- Name: idx_workspace_database_workspace_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_workspace_database_workspace_id ON public.workspace_database USING btree (workspace_id);


--
-- Name: idx_workspace_idempotency_key_creator_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX idx_workspace_idempotency_key_creator_id ON public.workspace USING btree (idempotency_key, creator_id);


--
-- Name: query_execution_2027_01_worktree_id_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX query_execution_2027_01_worktree_id_idx ON public.query_execution_2027_01 USING btree (worktree_id);


--
-- Name: query_execution_2027_02_action_id_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX query_execution_2027_02_action_id_idx ON public.query_execution_2027_02 USING btree (action_id);


--
-- Name: query_execution_2027_02_card_id_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX query_execution_2027_02_card_id_idx ON public.query_execution_2027_02 USING btree (card_id);


--
-- Name: query_execution_2027_02_card_id_started_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX query_execution_2027_02_card_id_started_at_idx ON public.query_execution_2027_02 USING btree (card_id, started_at);


--
-- Name: query_execution_2027_02_context_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX query_execution_2027_02_context_idx ON public.query_execution_2027_02 USING btree (context);


--
-- Name: query_execution_2027_02_executor_id_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX query_execution_2027_02_executor_id_idx ON public.query_execution_2027_02 USING btree (executor_id);


--
-- Name: query_execution_2027_02_expr_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX query_execution_2027_02_expr_idx ON public.query_execution_2027_02 USING btree ((('card_'::text || card_id)));


--
-- Name: query_execution_2027_02_hash_started_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX query_execution_2027_02_hash_started_at_idx ON public.query_execution_2027_02 USING btree (hash, started_at);


--
-- Name: query_execution_2027_02_started_at_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX query_execution_2027_02_started_at_idx ON public.query_execution_2027_02 USING btree (started_at);


--
-- Name: query_execution_2027_02_tenant_id_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX query_execution_2027_02_tenant_id_idx ON public.query_execution_2027_02 USING btree (tenant_id);


--
-- Name: query_execution_2027_02_transform_id_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX query_execution_2027_02_transform_id_idx ON public.query_execution_2027_02 USING btree (transform_id);


--
-- Name: query_execution_2027_02_worktree_id_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX query_execution_2027_02_worktree_id_idx ON public.query_execution_2027_02 USING btree (worktree_id);


--
-- Name: search_index____6zxorjy2s_yr694hmzp_archived_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX search_index____6zxorjy2s_yr694hmzp_archived_idx ON public.search_index____6zxorjy2s_yr694hmzp USING btree (archived);


--
-- Name: search_index____6zxorjy2s_yr694hmzp_identity_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX search_index____6zxorjy2s_yr694hmzp_identity_idx ON public.search_index____6zxorjy2s_yr694hmzp USING btree (model, model_id);


--
-- Name: search_index____6zxorjy2s_yr694hmzp_model_archived_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX search_index____6zxorjy2s_yr694hmzp_model_archived_idx ON public.search_index____6zxorjy2s_yr694hmzp USING btree (model, archived);


--
-- Name: search_index____6zxorjy2s_yr694hmzp_native_tsvector_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX search_index____6zxorjy2s_yr694hmzp_native_tsvector_idx ON public.search_index____6zxorjy2s_yr694hmzp USING gin (with_native_query_vector);


--
-- Name: search_index____6zxorjy2s_yr694hmzp_tsvector_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX search_index____6zxorjy2s_yr694hmzp_tsvector_idx ON public.search_index____6zxorjy2s_yr694hmzp USING gin (search_vector);


--
-- Name: search_index__pnxubv9qbn6dlxffdjifk_archived_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX search_index__pnxubv9qbn6dlxffdjifk_archived_idx ON public.search_index__pnxubv9qbn6dlxffdjifk USING btree (archived);


--
-- Name: search_index__pnxubv9qbn6dlxffdjifk_identity_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX search_index__pnxubv9qbn6dlxffdjifk_identity_idx ON public.search_index__pnxubv9qbn6dlxffdjifk USING btree (model, model_id);


--
-- Name: search_index__pnxubv9qbn6dlxffdjifk_model_archived_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX search_index__pnxubv9qbn6dlxffdjifk_model_archived_idx ON public.search_index__pnxubv9qbn6dlxffdjifk USING btree (model, archived);


--
-- Name: search_index__pnxubv9qbn6dlxffdjifk_native_tsvector_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX search_index__pnxubv9qbn6dlxffdjifk_native_tsvector_idx ON public.search_index__pnxubv9qbn6dlxffdjifk USING gin (with_native_query_vector);


--
-- Name: search_index__pnxubv9qbn6dlxffdjifk_tsvector_idx; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX search_index__pnxubv9qbn6dlxffdjifk_tsvector_idx ON public.search_index__pnxubv9qbn6dlxffdjifk USING gin (search_vector);


--
-- Name: idx_query_execution_action_id; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.query_execution_action_id_idx ATTACH PARTITION public.idx_query_execution_action_id;


--
-- Name: idx_query_execution_card_id; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.query_execution_card_id_idx ATTACH PARTITION public.idx_query_execution_card_id;


--
-- Name: idx_query_execution_card_id_started_at; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.query_execution_card_id_started_at_idx ATTACH PARTITION public.idx_query_execution_card_id_started_at;


--
-- Name: idx_query_execution_card_qualified_id; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.query_execution_expr_idx ATTACH PARTITION public.idx_query_execution_card_qualified_id;


--
-- Name: idx_query_execution_context; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.query_execution_context_idx ATTACH PARTITION public.idx_query_execution_context;


--
-- Name: idx_query_execution_executor_id; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.query_execution_executor_id_idx ATTACH PARTITION public.idx_query_execution_executor_id;


--
-- Name: idx_query_execution_query_hash_started_at; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.query_execution_hash_started_at_idx ATTACH PARTITION public.idx_query_execution_query_hash_started_at;


--
-- Name: idx_query_execution_started_at; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.query_execution_started_at_idx ATTACH PARTITION public.idx_query_execution_started_at;


--
-- Name: idx_query_execution_tenant_id; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.query_execution_tenant_id_idx ATTACH PARTITION public.idx_query_execution_tenant_id;


--
-- Name: idx_query_execution_transform_id; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.query_execution_transform_id_idx ATTACH PARTITION public.idx_query_execution_transform_id;


--
-- Name: query_execution_2027_01_worktree_id_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_query_execution_worktree_id ATTACH PARTITION public.query_execution_2027_01_worktree_id_idx;


--
-- Name: query_execution_2027_02_action_id_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.query_execution_action_id_idx ATTACH PARTITION public.query_execution_2027_02_action_id_idx;


--
-- Name: query_execution_2027_02_card_id_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.query_execution_card_id_idx ATTACH PARTITION public.query_execution_2027_02_card_id_idx;


--
-- Name: query_execution_2027_02_card_id_started_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.query_execution_card_id_started_at_idx ATTACH PARTITION public.query_execution_2027_02_card_id_started_at_idx;


--
-- Name: query_execution_2027_02_context_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.query_execution_context_idx ATTACH PARTITION public.query_execution_2027_02_context_idx;


--
-- Name: query_execution_2027_02_executor_id_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.query_execution_executor_id_idx ATTACH PARTITION public.query_execution_2027_02_executor_id_idx;


--
-- Name: query_execution_2027_02_expr_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.query_execution_expr_idx ATTACH PARTITION public.query_execution_2027_02_expr_idx;


--
-- Name: query_execution_2027_02_hash_started_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.query_execution_hash_started_at_idx ATTACH PARTITION public.query_execution_2027_02_hash_started_at_idx;


--
-- Name: query_execution_2027_02_started_at_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.query_execution_started_at_idx ATTACH PARTITION public.query_execution_2027_02_started_at_idx;


--
-- Name: query_execution_2027_02_tenant_id_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.query_execution_tenant_id_idx ATTACH PARTITION public.query_execution_2027_02_tenant_id_idx;


--
-- Name: query_execution_2027_02_transform_id_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.query_execution_transform_id_idx ATTACH PARTITION public.query_execution_2027_02_transform_id_idx;


--
-- Name: query_execution_2027_02_worktree_id_idx; Type: INDEX ATTACH; Schema: public; Owner: -
--

ALTER INDEX public.idx_query_execution_worktree_id ATTACH PARTITION public.query_execution_2027_02_worktree_id_idx;


--
-- Name: v_metabot_conversations _RETURN; Type: RULE; Schema: public; Owner: -
--

CREATE OR REPLACE VIEW public.v_metabot_conversations AS
 SELECT c.id AS conversation_id,
    c.created_at,
    c.user_id,
    c.title,
    COALESCE((((u.first_name)::text || ' '::text) || (u.last_name)::text), (u.email)::text) AS user_display_name,
    count(m.id) AS message_count,
    count(
        CASE
            WHEN ((m.role)::text = 'user'::text) THEN 1
            ELSE NULL::integer
        END) AS user_message_count,
    count(
        CASE
            WHEN ((m.role)::text = 'assistant'::text) THEN 1
            ELSE NULL::integer
        END) AS assistant_message_count,
    count(
        CASE
            WHEN (m.forked_from_message_id IS NULL) THEN 1
            ELSE NULL::integer
        END) AS new_message_count,
    COALESCE(max(a.total_tokens), (0)::bigint) AS total_tokens,
    COALESCE(max(a.prompt_tokens), (0)::bigint) AS prompt_tokens,
    COALESCE(max(a.completion_tokens), (0)::bigint) AS completion_tokens,
    max(m.created_at) AS last_message_at,
    ( SELECT mm.profile_id
           FROM public.metabot_message mm
          WHERE (((mm.conversation_id)::text = (c.id)::text) AND ((mm.role)::text = 'assistant'::text))
          ORDER BY mm.created_at, mm.id
         LIMIT 1) AS profile_id,
    ( SELECT
                CASE mm.profile_id
                    WHEN 'internal'::text THEN 'Internal'::text
                    WHEN 'embedding_next'::text THEN 'Embedding'::text
                    WHEN 'nlq'::text THEN 'NLQ'::text
                    WHEN 'sql'::text THEN 'SQL'::text
                    WHEN 'slackbot'::text THEN 'Slackbot'::text
                    WHEN 'transforms_codegen'::text THEN 'Transforms codegen'::text
                    WHEN 'document-generate-content'::text THEN 'Documents'::text
                    WHEN 'explorations'::text THEN 'Research'::text
                    ELSE mm.profile_id
                END AS profile_id
           FROM public.metabot_message mm
          WHERE (((mm.conversation_id)::text = (c.id)::text) AND ((mm.role)::text = 'assistant'::text))
          ORDER BY mm.created_at, mm.id
         LIMIT 1) AS profile_name,
    ( SELECT pg.name
           FROM (public.permissions_group_membership pgm
             JOIN public.permissions_group pg ON ((pg.id = pgm.group_id)))
          WHERE ((pgm.user_id = c.user_id) AND (pg.id <> 1))
          ORDER BY pg.name
         LIMIT 1) AS group_name,
    ( SELECT aul.source
           FROM public.ai_usage_log aul
          WHERE (((aul.conversation_id)::text = (c.id)::text) AND ((aul.source)::text <> 'conversation_title'::text))
          ORDER BY aul.created_at
         LIMIT 1) AS source,
    ( SELECT
                CASE aul.source
                    WHEN 'metabot_agent'::text THEN 'Metabot'::character varying
                    WHEN 'agent'::text THEN 'Metabot'::character varying
                    WHEN 'document_generate_content'::text THEN 'Documents'::character varying
                    WHEN 'example_question_generation_batch'::text THEN 'Suggested Prompts'::character varying
                    WHEN 'slack'::text THEN 'Slackbot'::character varying
                    WHEN 'slackbot'::text THEN 'Slackbot'::character varying
                    WHEN 'oss-sql-gen'::text THEN 'SQL'::character varying
                    WHEN 'sql-gen'::text THEN 'SQL'::character varying
                    WHEN 'unknown'::text THEN 'Unknown'::character varying
                    WHEN 'contextual_interestingness'::text THEN 'Research'::character varying
                    WHEN 'exploration'::text THEN 'Research'::character varying
                    ELSE aul.source
                END AS source
           FROM public.ai_usage_log aul
          WHERE (((aul.conversation_id)::text = (c.id)::text) AND ((aul.source)::text <> 'conversation_title'::text))
          ORDER BY aul.created_at
         LIMIT 1) AS source_name,
    c.ip_address,
    c.embedding_hostname,
    c.embedding_path,
    c.user_agent,
    c.sanitized_user_agent,
    c.forked_from_conversation_id,
    max(a.tenant_id) AS tenant_id,
    max((t.name)::text) AS tenant_name,
    ( SELECT aul.model
           FROM public.ai_usage_log aul
          WHERE (((aul.conversation_id)::text = (c.id)::text) AND ((aul.source)::text <> 'conversation_title'::text))
          ORDER BY aul.created_at
         LIMIT 1) AS model
   FROM ((((public.metabot_conversation c
     LEFT JOIN public.core_user u ON ((u.id = c.user_id)))
     LEFT JOIN public.metabot_message m ON (((m.conversation_id)::text = (c.id)::text)))
     LEFT JOIN ( SELECT ai_usage_log.conversation_id,
            COALESCE(sum(ai_usage_log.prompt_tokens), (0)::bigint) AS prompt_tokens,
            COALESCE(sum(ai_usage_log.completion_tokens), (0)::bigint) AS completion_tokens,
            COALESCE(sum(ai_usage_log.total_tokens), (0)::bigint) AS total_tokens,
            min(ai_usage_log.tenant_id) AS tenant_id
           FROM public.ai_usage_log
          WHERE (ai_usage_log.conversation_id IS NOT NULL)
          GROUP BY ai_usage_log.conversation_id) a ON (((a.conversation_id)::text = (c.id)::text)))
     LEFT JOIN public.tenant t ON ((t.id = a.tenant_id)))
  GROUP BY c.id, c.created_at, c.user_id, c.title, u.first_name, u.last_name, u.email;


--
-- Name: action fk_action_collection_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.action
    ADD CONSTRAINT fk_action_collection_id FOREIGN KEY (collection_id) REFERENCES public.collection(id) ON DELETE CASCADE;


--
-- Name: action fk_action_creator_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.action
    ADD CONSTRAINT fk_action_creator_id FOREIGN KEY (creator_id) REFERENCES public.core_user(id);


--
-- Name: action fk_action_made_public_by_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.action
    ADD CONSTRAINT fk_action_made_public_by_id FOREIGN KEY (made_public_by_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: action fk_action_model_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.action
    ADD CONSTRAINT fk_action_model_id FOREIGN KEY (model_id) REFERENCES public.report_card(id) ON DELETE CASCADE;


--
-- Name: action_test fk_action_test_action_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.action_test
    ADD CONSTRAINT fk_action_test_action_id FOREIGN KEY (action_id) REFERENCES public.action(id) ON DELETE CASCADE;


--
-- Name: action_test fk_action_test_creator_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.action_test
    ADD CONSTRAINT fk_action_test_creator_id FOREIGN KEY (creator_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: action_test fk_action_test_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.action_test
    ADD CONSTRAINT fk_action_test_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: action fk_action_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.action
    ADD CONSTRAINT fk_action_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: analysis_finding_error fk_analysis_finding_error_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.analysis_finding_error
    ADD CONSTRAINT fk_analysis_finding_error_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: analysis_finding_status fk_analysis_finding_status_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.analysis_finding_status
    ADD CONSTRAINT fk_analysis_finding_status_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: analysis_finding fk_analysis_finding_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.analysis_finding
    ADD CONSTRAINT fk_analysis_finding_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: api_key fk_api_key_created_by_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.api_key
    ADD CONSTRAINT fk_api_key_created_by_user_id FOREIGN KEY (creator_id) REFERENCES public.core_user(id);


--
-- Name: api_key fk_api_key_updated_by_id_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.api_key
    ADD CONSTRAINT fk_api_key_updated_by_id_user_id FOREIGN KEY (updated_by_id) REFERENCES public.core_user(id);


--
-- Name: api_key fk_api_key_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.api_key
    ADD CONSTRAINT fk_api_key_user_id FOREIGN KEY (user_id) REFERENCES public.core_user(id);


--
-- Name: audit_log fk_audit_log_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.audit_log
    ADD CONSTRAINT fk_audit_log_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: auth_identity fk_auth_identity_core_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.auth_identity
    ADD CONSTRAINT fk_auth_identity_core_user_id FOREIGN KEY (user_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: bookmark_ordering fk_bookmark_ordering_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bookmark_ordering
    ADD CONSTRAINT fk_bookmark_ordering_user_id FOREIGN KEY (user_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: bookmark_ordering fk_bookmark_ordering_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.bookmark_ordering
    ADD CONSTRAINT fk_bookmark_ordering_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: cache_config fk_cache_config_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.cache_config
    ADD CONSTRAINT fk_cache_config_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: card_bookmark fk_card_bookmark_dashboard_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.card_bookmark
    ADD CONSTRAINT fk_card_bookmark_dashboard_id FOREIGN KEY (card_id) REFERENCES public.report_card(id) ON DELETE CASCADE;


--
-- Name: card_bookmark fk_card_bookmark_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.card_bookmark
    ADD CONSTRAINT fk_card_bookmark_user_id FOREIGN KEY (user_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: card_bookmark fk_card_bookmark_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.card_bookmark
    ADD CONSTRAINT fk_card_bookmark_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: report_card fk_card_collection_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.report_card
    ADD CONSTRAINT fk_card_collection_id FOREIGN KEY (collection_id) REFERENCES public.collection(id) ON DELETE CASCADE;


--
-- Name: card_label fk_card_label_ref_card_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.card_label
    ADD CONSTRAINT fk_card_label_ref_card_id FOREIGN KEY (card_id) REFERENCES public.report_card(id) ON DELETE CASCADE;


--
-- Name: card_label fk_card_label_ref_label_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.card_label
    ADD CONSTRAINT fk_card_label_ref_label_id FOREIGN KEY (label_id) REFERENCES public.label(id) ON DELETE CASCADE;


--
-- Name: card_label fk_card_label_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.card_label
    ADD CONSTRAINT fk_card_label_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: report_card fk_card_made_public_by_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.report_card
    ADD CONSTRAINT fk_card_made_public_by_id FOREIGN KEY (made_public_by_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: report_card fk_card_ref_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.report_card
    ADD CONSTRAINT fk_card_ref_user_id FOREIGN KEY (creator_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: card_test fk_card_test_card_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.card_test
    ADD CONSTRAINT fk_card_test_card_id FOREIGN KEY (card_id) REFERENCES public.report_card(id) ON DELETE CASCADE;


--
-- Name: card_test fk_card_test_creator_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.card_test
    ADD CONSTRAINT fk_card_test_creator_id FOREIGN KEY (creator_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: card_test fk_card_test_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.card_test
    ADD CONSTRAINT fk_card_test_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: report_cardfavorite fk_cardfavorite_ref_card_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.report_cardfavorite
    ADD CONSTRAINT fk_cardfavorite_ref_card_id FOREIGN KEY (card_id) REFERENCES public.report_card(id) ON DELETE CASCADE;


--
-- Name: report_cardfavorite fk_cardfavorite_ref_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.report_cardfavorite
    ADD CONSTRAINT fk_cardfavorite_ref_user_id FOREIGN KEY (owner_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: change_log fk_change_log_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.change_log
    ADD CONSTRAINT fk_change_log_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: collection_bookmark fk_collection_bookmark_collection_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.collection_bookmark
    ADD CONSTRAINT fk_collection_bookmark_collection_id FOREIGN KEY (collection_id) REFERENCES public.collection(id) ON DELETE CASCADE;


--
-- Name: collection_bookmark fk_collection_bookmark_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.collection_bookmark
    ADD CONSTRAINT fk_collection_bookmark_user_id FOREIGN KEY (user_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: collection_bookmark fk_collection_bookmark_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.collection_bookmark
    ADD CONSTRAINT fk_collection_bookmark_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: collection fk_collection_personal_owner_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.collection
    ADD CONSTRAINT fk_collection_personal_owner_id FOREIGN KEY (personal_owner_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: collection_permission_graph_revision fk_collection_revision_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.collection_permission_graph_revision
    ADD CONSTRAINT fk_collection_revision_user_id FOREIGN KEY (user_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: collection fk_collection_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.collection
    ADD CONSTRAINT fk_collection_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: comment fk_comment_creator_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.comment
    ADD CONSTRAINT fk_comment_creator_id FOREIGN KEY (creator_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: comment fk_comment_parent_comment_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.comment
    ADD CONSTRAINT fk_comment_parent_comment_id FOREIGN KEY (parent_comment_id) REFERENCES public.comment(id) ON DELETE CASCADE;


--
-- Name: comment_reaction fk_comment_reaction_comment_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.comment_reaction
    ADD CONSTRAINT fk_comment_reaction_comment_id FOREIGN KEY (comment_id) REFERENCES public.comment(id) ON DELETE CASCADE;


--
-- Name: comment_reaction fk_comment_reaction_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.comment_reaction
    ADD CONSTRAINT fk_comment_reaction_user_id FOREIGN KEY (user_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: comment_reaction fk_comment_reaction_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.comment_reaction
    ADD CONSTRAINT fk_comment_reaction_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: comment fk_comment_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.comment
    ADD CONSTRAINT fk_comment_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: connection_impersonations fk_conn_impersonation_db_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.connection_impersonations
    ADD CONSTRAINT fk_conn_impersonation_db_id FOREIGN KEY (db_id) REFERENCES public.metabase_database(id) ON DELETE CASCADE;


--
-- Name: connection_impersonations fk_conn_impersonation_group_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.connection_impersonations
    ADD CONSTRAINT fk_conn_impersonation_group_id FOREIGN KEY (group_id) REFERENCES public.permissions_group(id) ON DELETE CASCADE;


--
-- Name: content_diagnostics_finding fk_content_diagnostics_finding_scope_collection_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.content_diagnostics_finding
    ADD CONSTRAINT fk_content_diagnostics_finding_scope_collection_id FOREIGN KEY (scope_collection_id) REFERENCES public.collection(id) ON DELETE CASCADE;


--
-- Name: content_diagnostics_finding fk_content_diagnostics_finding_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.content_diagnostics_finding
    ADD CONSTRAINT fk_content_diagnostics_finding_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: core_session fk_core_session_ended_by_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.core_session
    ADD CONSTRAINT fk_core_session_ended_by_user_id FOREIGN KEY (ended_by_user_id) REFERENCES public.core_user(id) ON DELETE SET NULL;


--
-- Name: core_user fk_core_user_tenant_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.core_user
    ADD CONSTRAINT fk_core_user_tenant_id FOREIGN KEY (tenant_id) REFERENCES public.tenant(id) ON DELETE RESTRICT;


--
-- Name: dashboard_bookmark fk_dashboard_bookmark_dashboard_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dashboard_bookmark
    ADD CONSTRAINT fk_dashboard_bookmark_dashboard_id FOREIGN KEY (dashboard_id) REFERENCES public.report_dashboard(id) ON DELETE CASCADE;


--
-- Name: dashboard_bookmark fk_dashboard_bookmark_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dashboard_bookmark
    ADD CONSTRAINT fk_dashboard_bookmark_user_id FOREIGN KEY (user_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: dashboard_bookmark fk_dashboard_bookmark_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dashboard_bookmark
    ADD CONSTRAINT fk_dashboard_bookmark_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: report_dashboard fk_dashboard_collection_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.report_dashboard
    ADD CONSTRAINT fk_dashboard_collection_id FOREIGN KEY (collection_id) REFERENCES public.collection(id) ON DELETE CASCADE;


--
-- Name: dashboard_favorite fk_dashboard_favorite_dashboard_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dashboard_favorite
    ADD CONSTRAINT fk_dashboard_favorite_dashboard_id FOREIGN KEY (dashboard_id) REFERENCES public.report_dashboard(id) ON DELETE CASCADE;


--
-- Name: dashboard_favorite fk_dashboard_favorite_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dashboard_favorite
    ADD CONSTRAINT fk_dashboard_favorite_user_id FOREIGN KEY (user_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: dashboard_favorite fk_dashboard_favorite_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dashboard_favorite
    ADD CONSTRAINT fk_dashboard_favorite_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: report_dashboard fk_dashboard_made_public_by_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.report_dashboard
    ADD CONSTRAINT fk_dashboard_made_public_by_id FOREIGN KEY (made_public_by_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: report_dashboard fk_dashboard_ref_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.report_dashboard
    ADD CONSTRAINT fk_dashboard_ref_user_id FOREIGN KEY (creator_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: dashboard_tab fk_dashboard_tab_ref_dashboard_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dashboard_tab
    ADD CONSTRAINT fk_dashboard_tab_ref_dashboard_id FOREIGN KEY (dashboard_id) REFERENCES public.report_dashboard(id) ON DELETE CASCADE;


--
-- Name: dashboard_tab fk_dashboard_tab_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dashboard_tab
    ADD CONSTRAINT fk_dashboard_tab_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: report_dashboardcard fk_dashboardcard_ref_card_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.report_dashboardcard
    ADD CONSTRAINT fk_dashboardcard_ref_card_id FOREIGN KEY (card_id) REFERENCES public.report_card(id) ON DELETE CASCADE;


--
-- Name: report_dashboardcard fk_dashboardcard_ref_dashboard_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.report_dashboardcard
    ADD CONSTRAINT fk_dashboardcard_ref_dashboard_id FOREIGN KEY (dashboard_id) REFERENCES public.report_dashboard(id) ON DELETE CASCADE;


--
-- Name: dashboardcard_series fk_dashboardcard_series_ref_card_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dashboardcard_series
    ADD CONSTRAINT fk_dashboardcard_series_ref_card_id FOREIGN KEY (card_id) REFERENCES public.report_card(id) ON DELETE CASCADE;


--
-- Name: dashboardcard_series fk_dashboardcard_series_ref_dashboardcard_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dashboardcard_series
    ADD CONSTRAINT fk_dashboardcard_series_ref_dashboardcard_id FOREIGN KEY (dashboardcard_id) REFERENCES public.report_dashboardcard(id) ON DELETE CASCADE;


--
-- Name: dashboardcard_series fk_dashboardcard_series_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dashboardcard_series
    ADD CONSTRAINT fk_dashboardcard_series_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: data_app fk_data_app_resource_collection_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.data_app
    ADD CONSTRAINT fk_data_app_resource_collection_id FOREIGN KEY (resource_collection_id) REFERENCES public.collection(id) ON DELETE SET NULL;


--
-- Name: data_app fk_data_app_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.data_app
    ADD CONSTRAINT fk_data_app_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: data_permissions fk_data_permissions_ref_db_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.data_permissions
    ADD CONSTRAINT fk_data_permissions_ref_db_id FOREIGN KEY (db_id) REFERENCES public.metabase_database(id) ON DELETE CASCADE;


--
-- Name: data_permissions fk_data_permissions_ref_permissions_group; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.data_permissions
    ADD CONSTRAINT fk_data_permissions_ref_permissions_group FOREIGN KEY (group_id) REFERENCES public.permissions_group(id) ON DELETE CASCADE;


--
-- Name: data_permissions fk_data_permissions_ref_table_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.data_permissions
    ADD CONSTRAINT fk_data_permissions_ref_table_id FOREIGN KEY (table_id) REFERENCES public.metabase_table(id) ON DELETE CASCADE;


--
-- Name: data_test_run fk_data_test_run_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.data_test_run
    ADD CONSTRAINT fk_data_test_run_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: metabase_database fk_database_creator_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabase_database
    ADD CONSTRAINT fk_database_creator_id FOREIGN KEY (creator_id) REFERENCES public.core_user(id) ON DELETE SET NULL;


--
-- Name: db_router fk_db_router_database_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.db_router
    ADD CONSTRAINT fk_db_router_database_id FOREIGN KEY (database_id) REFERENCES public.metabase_database(id);


--
-- Name: dependency_status fk_dependency_status_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dependency_status
    ADD CONSTRAINT fk_dependency_status_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: dependency fk_dependency_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dependency
    ADD CONSTRAINT fk_dependency_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: dimension fk_dimension_displayfk_ref_field_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dimension
    ADD CONSTRAINT fk_dimension_displayfk_ref_field_id FOREIGN KEY (human_readable_field_id) REFERENCES public.metabase_field(id) ON DELETE CASCADE;


--
-- Name: dimension fk_dimension_ref_field_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dimension
    ADD CONSTRAINT fk_dimension_ref_field_id FOREIGN KEY (field_id) REFERENCES public.metabase_field(id) ON DELETE CASCADE;


--
-- Name: dimension fk_dimension_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.dimension
    ADD CONSTRAINT fk_dimension_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: document_bookmark fk_document_bookmark_document_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.document_bookmark
    ADD CONSTRAINT fk_document_bookmark_document_id FOREIGN KEY (document_id) REFERENCES public.document(id) ON DELETE CASCADE;


--
-- Name: document_bookmark fk_document_bookmark_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.document_bookmark
    ADD CONSTRAINT fk_document_bookmark_user_id FOREIGN KEY (user_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: document_bookmark fk_document_bookmark_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.document_bookmark
    ADD CONSTRAINT fk_document_bookmark_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: document fk_document_exploration_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.document
    ADD CONSTRAINT fk_document_exploration_id FOREIGN KEY (exploration_id) REFERENCES public.exploration(id) ON DELETE CASCADE;


--
-- Name: document fk_document_made_public_by_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.document
    ADD CONSTRAINT fk_document_made_public_by_id FOREIGN KEY (made_public_by_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: document fk_document_ref_collection_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.document
    ADD CONSTRAINT fk_document_ref_collection_id FOREIGN KEY (collection_id) REFERENCES public.collection(id) ON DELETE CASCADE;


--
-- Name: document fk_document_ref_creator_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.document
    ADD CONSTRAINT fk_document_ref_creator_id FOREIGN KEY (creator_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: document fk_document_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.document
    ADD CONSTRAINT fk_document_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: timeline_event fk_event_creator_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.timeline_event
    ADD CONSTRAINT fk_event_creator_id FOREIGN KEY (creator_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: timeline_event fk_events_timeline_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.timeline_event
    ADD CONSTRAINT fk_events_timeline_id FOREIGN KEY (timeline_id) REFERENCES public.timeline(id) ON DELETE CASCADE;


--
-- Name: exploration_block fk_exploration_block_thread_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exploration_block
    ADD CONSTRAINT fk_exploration_block_thread_id FOREIGN KEY (exploration_thread_id) REFERENCES public.exploration_thread(id) ON DELETE CASCADE;


--
-- Name: exploration_block fk_exploration_block_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exploration_block
    ADD CONSTRAINT fk_exploration_block_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: exploration_bookmark fk_exploration_bookmark_exploration_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exploration_bookmark
    ADD CONSTRAINT fk_exploration_bookmark_exploration_id FOREIGN KEY (exploration_id) REFERENCES public.exploration(id) ON DELETE CASCADE;


--
-- Name: exploration_bookmark fk_exploration_bookmark_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exploration_bookmark
    ADD CONSTRAINT fk_exploration_bookmark_user_id FOREIGN KEY (user_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: exploration_bookmark fk_exploration_bookmark_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exploration_bookmark
    ADD CONSTRAINT fk_exploration_bookmark_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: exploration fk_exploration_collection_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exploration
    ADD CONSTRAINT fk_exploration_collection_id FOREIGN KEY (collection_id) REFERENCES public.collection(id) ON DELETE CASCADE;


--
-- Name: exploration fk_exploration_creator_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exploration
    ADD CONSTRAINT fk_exploration_creator_id FOREIGN KEY (creator_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: exploration_page fk_exploration_page_block_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exploration_page
    ADD CONSTRAINT fk_exploration_page_block_id FOREIGN KEY (exploration_block_id) REFERENCES public.exploration_block(id) ON DELETE CASCADE;


--
-- Name: exploration_page fk_exploration_page_card_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exploration_page
    ADD CONSTRAINT fk_exploration_page_card_id FOREIGN KEY (card_id) REFERENCES public.report_card(id) ON DELETE CASCADE;


--
-- Name: exploration_page fk_exploration_page_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exploration_page
    ADD CONSTRAINT fk_exploration_page_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: exploration_query fk_exploration_query_card_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exploration_query
    ADD CONSTRAINT fk_exploration_query_card_id FOREIGN KEY (card_id) REFERENCES public.report_card(id) ON DELETE CASCADE;


--
-- Name: exploration_query fk_exploration_query_database_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exploration_query
    ADD CONSTRAINT fk_exploration_query_database_id FOREIGN KEY (database_id) REFERENCES public.metabase_database(id) ON DELETE CASCADE;


--
-- Name: exploration_query fk_exploration_query_page_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exploration_query
    ADD CONSTRAINT fk_exploration_query_page_id FOREIGN KEY (page_id) REFERENCES public.exploration_page(id) ON DELETE CASCADE;


--
-- Name: exploration_query_result fk_exploration_query_result_query_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exploration_query_result
    ADD CONSTRAINT fk_exploration_query_result_query_id FOREIGN KEY (exploration_query_id) REFERENCES public.exploration_query(id) ON DELETE CASCADE;


--
-- Name: exploration_query_result fk_exploration_query_result_stored_result_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exploration_query_result
    ADD CONSTRAINT fk_exploration_query_result_stored_result_id FOREIGN KEY (stored_result_id) REFERENCES public.stored_result(id) ON DELETE CASCADE;


--
-- Name: exploration_query_result fk_exploration_query_result_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exploration_query_result
    ADD CONSTRAINT fk_exploration_query_result_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: exploration_query fk_exploration_query_segment_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exploration_query
    ADD CONSTRAINT fk_exploration_query_segment_id FOREIGN KEY (segment_id) REFERENCES public.segment(id) ON DELETE CASCADE;


--
-- Name: exploration_query fk_exploration_query_thread_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exploration_query
    ADD CONSTRAINT fk_exploration_query_thread_id FOREIGN KEY (exploration_thread_id) REFERENCES public.exploration_thread(id) ON DELETE CASCADE;


--
-- Name: exploration_query fk_exploration_query_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exploration_query
    ADD CONSTRAINT fk_exploration_query_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: exploration_thread fk_exploration_thread_exploration_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exploration_thread
    ADD CONSTRAINT fk_exploration_thread_exploration_id FOREIGN KEY (exploration_id) REFERENCES public.exploration(id) ON DELETE CASCADE;


--
-- Name: exploration_thread fk_exploration_thread_source_page_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exploration_thread
    ADD CONSTRAINT fk_exploration_thread_source_page_id FOREIGN KEY (source_page_id) REFERENCES public.exploration_page(id) ON DELETE SET NULL;


--
-- Name: exploration_thread_timeline fk_exploration_thread_timeline_thread_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exploration_thread_timeline
    ADD CONSTRAINT fk_exploration_thread_timeline_thread_id FOREIGN KEY (exploration_thread_id) REFERENCES public.exploration_thread(id) ON DELETE CASCADE;


--
-- Name: exploration_thread_timeline fk_exploration_thread_timeline_timeline_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exploration_thread_timeline
    ADD CONSTRAINT fk_exploration_thread_timeline_timeline_id FOREIGN KEY (timeline_id) REFERENCES public.timeline(id) ON DELETE CASCADE;


--
-- Name: exploration_thread_timeline fk_exploration_thread_timeline_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exploration_thread_timeline
    ADD CONSTRAINT fk_exploration_thread_timeline_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: exploration_thread fk_exploration_thread_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exploration_thread
    ADD CONSTRAINT fk_exploration_thread_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: exploration fk_exploration_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.exploration
    ADD CONSTRAINT fk_exploration_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: metabase_field fk_field_fk_target_ref_field_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabase_field
    ADD CONSTRAINT fk_field_fk_target_ref_field_id FOREIGN KEY (fk_target_field_id) REFERENCES public.metabase_field(id) ON DELETE SET NULL;


--
-- Name: metabase_field fk_field_parent_ref_field_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabase_field
    ADD CONSTRAINT fk_field_parent_ref_field_id FOREIGN KEY (parent_id) REFERENCES public.metabase_field(id) ON DELETE RESTRICT;


--
-- Name: metabase_field fk_field_ref_table_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabase_field
    ADD CONSTRAINT fk_field_ref_table_id FOREIGN KEY (table_id) REFERENCES public.metabase_table(id) ON DELETE CASCADE;


--
-- Name: metabase_field_user_settings fk_field_user_setting_field_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabase_field_user_settings
    ADD CONSTRAINT fk_field_user_setting_field_id FOREIGN KEY (field_id) REFERENCES public.metabase_field(id) ON DELETE CASCADE;


--
-- Name: metabase_field_user_settings fk_field_user_settings_fk_target_ref_field_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabase_field_user_settings
    ADD CONSTRAINT fk_field_user_settings_fk_target_ref_field_id FOREIGN KEY (fk_target_field_id) REFERENCES public.metabase_field(id) ON DELETE SET NULL;


--
-- Name: metabase_fieldvalues fk_fieldvalues_ref_field_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabase_fieldvalues
    ADD CONSTRAINT fk_fieldvalues_ref_field_id FOREIGN KEY (field_id) REFERENCES public.metabase_field(id) ON DELETE CASCADE;


--
-- Name: application_permissions_revision fk_general_permissions_revision_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.application_permissions_revision
    ADD CONSTRAINT fk_general_permissions_revision_user_id FOREIGN KEY (user_id) REFERENCES public.core_user(id);


--
-- Name: glossary fk_glossary_ref_creator_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.glossary
    ADD CONSTRAINT fk_glossary_ref_creator_id FOREIGN KEY (creator_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: glossary fk_glossary_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.glossary
    ADD CONSTRAINT fk_glossary_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: sandboxes fk_gtap_card_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sandboxes
    ADD CONSTRAINT fk_gtap_card_id FOREIGN KEY (card_id) REFERENCES public.report_card(id) ON DELETE CASCADE;


--
-- Name: sandboxes fk_gtap_group_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sandboxes
    ADD CONSTRAINT fk_gtap_group_id FOREIGN KEY (group_id) REFERENCES public.permissions_group(id) ON DELETE CASCADE;


--
-- Name: sandboxes fk_gtap_table_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sandboxes
    ADD CONSTRAINT fk_gtap_table_id FOREIGN KEY (table_id) REFERENCES public.metabase_table(id) ON DELETE CASCADE;


--
-- Name: implicit_action fk_implicit_action_action_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.implicit_action
    ADD CONSTRAINT fk_implicit_action_action_id FOREIGN KEY (action_id) REFERENCES public.action(id) ON DELETE CASCADE;


--
-- Name: implicit_action fk_implicit_action_table_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.implicit_action
    ADD CONSTRAINT fk_implicit_action_table_id FOREIGN KEY (table_id) REFERENCES public.metabase_table(id) ON DELETE CASCADE;


--
-- Name: implicit_action fk_implicit_action_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.implicit_action
    ADD CONSTRAINT fk_implicit_action_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: login_history fk_login_history_session_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.login_history
    ADD CONSTRAINT fk_login_history_session_id FOREIGN KEY (session_id) REFERENCES public.core_session(id) ON DELETE SET NULL;


--
-- Name: login_history fk_login_history_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.login_history
    ADD CONSTRAINT fk_login_history_user_id FOREIGN KEY (user_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: mcp_group_permission fk_mcp_group_permission_ref_permissions_group; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mcp_group_permission
    ADD CONSTRAINT fk_mcp_group_permission_ref_permissions_group FOREIGN KEY (group_id) REFERENCES public.permissions_group(id) ON DELETE CASCADE;


--
-- Name: mcp_query_handle fk_mcp_query_handle_ref_core_session; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.mcp_query_handle
    ADD CONSTRAINT fk_mcp_query_handle_ref_core_session FOREIGN KEY (core_session_id) REFERENCES public.core_session(id) ON DELETE CASCADE;


--
-- Name: measure fk_measure_ref_creator_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.measure
    ADD CONSTRAINT fk_measure_ref_creator_id FOREIGN KEY (creator_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: measure fk_measure_ref_table_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.measure
    ADD CONSTRAINT fk_measure_ref_table_id FOREIGN KEY (table_id) REFERENCES public.metabase_table(id) ON DELETE CASCADE;


--
-- Name: measure_test fk_measure_test_creator_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.measure_test
    ADD CONSTRAINT fk_measure_test_creator_id FOREIGN KEY (creator_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: measure_test fk_measure_test_measure_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.measure_test
    ADD CONSTRAINT fk_measure_test_measure_id FOREIGN KEY (measure_id) REFERENCES public.measure(id) ON DELETE CASCADE;


--
-- Name: measure_test fk_measure_test_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.measure_test
    ADD CONSTRAINT fk_measure_test_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: measure fk_measure_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.measure
    ADD CONSTRAINT fk_measure_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: metabase_database fk_metabase_database_metabase_database_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabase_database
    ADD CONSTRAINT fk_metabase_database_metabase_database_id FOREIGN KEY (router_database_id) REFERENCES public.metabase_database(id) ON DELETE RESTRICT;


--
-- Name: metabase_field_user_settings fk_metabase_field_user_settings_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabase_field_user_settings
    ADD CONSTRAINT fk_metabase_field_user_settings_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: metabase_table_indexes fk_metabase_table_indexes_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabase_table_indexes
    ADD CONSTRAINT fk_metabase_table_indexes_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: metabase_table_user_settings fk_metabase_table_user_settings_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabase_table_user_settings
    ADD CONSTRAINT fk_metabase_table_user_settings_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: metabot fk_metabot_collection_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabot
    ADD CONSTRAINT fk_metabot_collection_id FOREIGN KEY (collection_id) REFERENCES public.collection(id) ON DELETE SET NULL;


--
-- Name: metabot_conversation fk_metabot_conversation_forked_from_conversation_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabot_conversation
    ADD CONSTRAINT fk_metabot_conversation_forked_from_conversation_id FOREIGN KEY (forked_from_conversation_id) REFERENCES public.metabot_conversation(id) ON DELETE SET NULL;


--
-- Name: metabot_conversation fk_metabot_conversation_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabot_conversation
    ADD CONSTRAINT fk_metabot_conversation_user_id FOREIGN KEY (user_id) REFERENCES public.core_user(id);


--
-- Name: metabot_feedback fk_metabot_feedback_message_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabot_feedback
    ADD CONSTRAINT fk_metabot_feedback_message_id FOREIGN KEY (message_id) REFERENCES public.metabot_message(id) ON DELETE CASCADE;


--
-- Name: metabot_group_limit fk_metabot_group_limit_ref_permissions_group; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabot_group_limit
    ADD CONSTRAINT fk_metabot_group_limit_ref_permissions_group FOREIGN KEY (group_id) REFERENCES public.permissions_group(id) ON DELETE CASCADE;


--
-- Name: metabot_instance_limit fk_metabot_instance_limit_ref_tenant; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabot_instance_limit
    ADD CONSTRAINT fk_metabot_instance_limit_ref_tenant FOREIGN KEY (tenant_id) REFERENCES public.tenant(id) ON DELETE CASCADE;


--
-- Name: metabot_llm_call fk_metabot_llm_call_conversation_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabot_llm_call
    ADD CONSTRAINT fk_metabot_llm_call_conversation_id FOREIGN KEY (conversation_id) REFERENCES public.metabot_conversation(id) ON DELETE CASCADE;


--
-- Name: metabot_llm_call fk_metabot_llm_call_message_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabot_llm_call
    ADD CONSTRAINT fk_metabot_llm_call_message_id FOREIGN KEY (message_id) REFERENCES public.metabot_message(id) ON DELETE CASCADE;


--
-- Name: metabot_llm_call fk_metabot_llm_call_usage_log_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabot_llm_call
    ADD CONSTRAINT fk_metabot_llm_call_usage_log_id FOREIGN KEY (usage_log_id) REFERENCES public.ai_usage_log(id) ON DELETE SET NULL;


--
-- Name: metabot_message fk_metabot_message_conversation_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabot_message
    ADD CONSTRAINT fk_metabot_message_conversation_id FOREIGN KEY (conversation_id) REFERENCES public.metabot_conversation(id) ON DELETE CASCADE;


--
-- Name: metabot_permissions fk_metabot_permissions_ref_permissions_group; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabot_permissions
    ADD CONSTRAINT fk_metabot_permissions_ref_permissions_group FOREIGN KEY (group_id) REFERENCES public.permissions_group(id) ON DELETE CASCADE;


--
-- Name: metabot_prompt fk_metabot_prompt_card_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabot_prompt
    ADD CONSTRAINT fk_metabot_prompt_card_id FOREIGN KEY (card_id) REFERENCES public.report_card(id) ON DELETE CASCADE;


--
-- Name: metabot_prompt fk_metabot_prompt_metabot_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabot_prompt
    ADD CONSTRAINT fk_metabot_prompt_metabot_id FOREIGN KEY (metabot_id) REFERENCES public.metabot(id) ON DELETE CASCADE;


--
-- Name: metabot_source_feedback fk_metabot_source_feedback_message_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabot_source_feedback
    ADD CONSTRAINT fk_metabot_source_feedback_message_id FOREIGN KEY (message_id) REFERENCES public.metabot_message(id) ON DELETE CASCADE;


--
-- Name: metabot_tool_call fk_metabot_tool_call_llm_call_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabot_tool_call
    ADD CONSTRAINT fk_metabot_tool_call_llm_call_id FOREIGN KEY (llm_call_id) REFERENCES public.metabot_llm_call(id) ON DELETE CASCADE;


--
-- Name: metabot_tool_call fk_metabot_tool_call_message_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabot_tool_call
    ADD CONSTRAINT fk_metabot_tool_call_message_id FOREIGN KEY (message_id) REFERENCES public.metabot_message(id) ON DELETE CASCADE;


--
-- Name: metabot_used_table fk_metabot_used_table_message_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabot_used_table
    ADD CONSTRAINT fk_metabot_used_table_message_id FOREIGN KEY (message_id) REFERENCES public.metabot_message(id) ON DELETE CASCADE;


--
-- Name: metabot_used_table fk_metabot_used_table_table_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabot_used_table
    ADD CONSTRAINT fk_metabot_used_table_table_id FOREIGN KEY (table_id) REFERENCES public.metabase_table(id) ON DELETE CASCADE;


--
-- Name: metric_important_field fk_metric_important_field_metabase_field_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metric_important_field
    ADD CONSTRAINT fk_metric_important_field_metabase_field_id FOREIGN KEY (field_id) REFERENCES public.metabase_field(id) ON DELETE CASCADE;


--
-- Name: metric_important_field fk_metric_important_field_metric_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metric_important_field
    ADD CONSTRAINT fk_metric_important_field_metric_id FOREIGN KEY (metric_id) REFERENCES public.metric(id) ON DELETE CASCADE;


--
-- Name: metric fk_metric_ref_creator_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metric
    ADD CONSTRAINT fk_metric_ref_creator_id FOREIGN KEY (creator_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: metric fk_metric_ref_table_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metric
    ADD CONSTRAINT fk_metric_ref_table_id FOREIGN KEY (table_id) REFERENCES public.metabase_table(id) ON DELETE CASCADE;


--
-- Name: model_index fk_model_index_creator_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.model_index
    ADD CONSTRAINT fk_model_index_creator_id FOREIGN KEY (creator_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: model_index fk_model_index_model_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.model_index
    ADD CONSTRAINT fk_model_index_model_id FOREIGN KEY (model_id) REFERENCES public.report_card(id) ON DELETE CASCADE;


--
-- Name: model_index_value fk_model_index_value_model_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.model_index_value
    ADD CONSTRAINT fk_model_index_value_model_id FOREIGN KEY (model_index_id) REFERENCES public.model_index(id) ON DELETE CASCADE;


--
-- Name: model_index_value fk_model_index_value_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.model_index_value
    ADD CONSTRAINT fk_model_index_value_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: model_index fk_model_index_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.model_index
    ADD CONSTRAINT fk_model_index_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: moderation_review fk_moderation_review_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.moderation_review
    ADD CONSTRAINT fk_moderation_review_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: native_query_snippet fk_native_query_snippet_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.native_query_snippet
    ADD CONSTRAINT fk_native_query_snippet_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: notification_card fk_notification_card_card_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notification_card
    ADD CONSTRAINT fk_notification_card_card_id FOREIGN KEY (card_id) REFERENCES public.report_card(id) ON DELETE CASCADE;


--
-- Name: notification_card fk_notification_card_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notification_card
    ADD CONSTRAINT fk_notification_card_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: notification fk_notification_creator_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notification
    ADD CONSTRAINT fk_notification_creator_id FOREIGN KEY (creator_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: notification_handler fk_notification_handler_channel_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notification_handler
    ADD CONSTRAINT fk_notification_handler_channel_id FOREIGN KEY (channel_id) REFERENCES public.channel(id) ON DELETE CASCADE;


--
-- Name: notification_handler fk_notification_handler_notification_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notification_handler
    ADD CONSTRAINT fk_notification_handler_notification_id FOREIGN KEY (notification_id) REFERENCES public.notification(id) ON DELETE CASCADE;


--
-- Name: notification_handler fk_notification_handler_template_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notification_handler
    ADD CONSTRAINT fk_notification_handler_template_id FOREIGN KEY (template_id) REFERENCES public.channel_template(id) ON DELETE SET NULL;


--
-- Name: notification_handler fk_notification_handler_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notification_handler
    ADD CONSTRAINT fk_notification_handler_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: notification_recipient fk_notification_recipient_notification_handler_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notification_recipient
    ADD CONSTRAINT fk_notification_recipient_notification_handler_id FOREIGN KEY (notification_handler_id) REFERENCES public.notification_handler(id) ON DELETE CASCADE;


--
-- Name: notification_recipient fk_notification_recipient_permissions_group_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notification_recipient
    ADD CONSTRAINT fk_notification_recipient_permissions_group_id FOREIGN KEY (permissions_group_id) REFERENCES public.permissions_group(id) ON DELETE CASCADE;


--
-- Name: notification_recipient fk_notification_recipient_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notification_recipient
    ADD CONSTRAINT fk_notification_recipient_user_id FOREIGN KEY (user_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: notification_recipient fk_notification_recipient_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notification_recipient
    ADD CONSTRAINT fk_notification_recipient_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: notification_subscription fk_notification_subscription_notification_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notification_subscription
    ADD CONSTRAINT fk_notification_subscription_notification_id FOREIGN KEY (notification_id) REFERENCES public.notification(id) ON DELETE CASCADE;


--
-- Name: notification_subscription fk_notification_subscription_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notification_subscription
    ADD CONSTRAINT fk_notification_subscription_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: notification fk_notification_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.notification
    ADD CONSTRAINT fk_notification_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: oauth_access_token fk_oauth_access_token_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.oauth_access_token
    ADD CONSTRAINT fk_oauth_access_token_user_id FOREIGN KEY (user_id) REFERENCES public.core_user(id);


--
-- Name: oauth_authorization_code fk_oauth_authorization_code_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.oauth_authorization_code
    ADD CONSTRAINT fk_oauth_authorization_code_user_id FOREIGN KEY (user_id) REFERENCES public.core_user(id);


--
-- Name: oauth_client_event fk_oauth_client_event_oauth_client_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.oauth_client_event
    ADD CONSTRAINT fk_oauth_client_event_oauth_client_id FOREIGN KEY (oauth_client_id) REFERENCES public.oauth_client(id) ON DELETE SET NULL;


--
-- Name: oauth_client_event fk_oauth_client_event_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.oauth_client_event
    ADD CONSTRAINT fk_oauth_client_event_user_id FOREIGN KEY (user_id) REFERENCES public.core_user(id) ON DELETE SET NULL;


--
-- Name: oauth_refresh_token fk_oauth_refresh_token_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.oauth_refresh_token
    ADD CONSTRAINT fk_oauth_refresh_token_user_id FOREIGN KEY (user_id) REFERENCES public.core_user(id);


--
-- Name: parameter_card fk_parameter_card_ref_card_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.parameter_card
    ADD CONSTRAINT fk_parameter_card_ref_card_id FOREIGN KEY (card_id) REFERENCES public.report_card(id) ON DELETE CASCADE;


--
-- Name: parameter_card fk_parameter_card_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.parameter_card
    ADD CONSTRAINT fk_parameter_card_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: permissions_group_membership fk_permissions_group_group_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.permissions_group_membership
    ADD CONSTRAINT fk_permissions_group_group_id FOREIGN KEY (group_id) REFERENCES public.permissions_group(id) ON DELETE CASCADE;


--
-- Name: permissions fk_permissions_group_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.permissions
    ADD CONSTRAINT fk_permissions_group_id FOREIGN KEY (group_id) REFERENCES public.permissions_group(id) ON DELETE CASCADE;


--
-- Name: permissions_group_membership fk_permissions_group_membership_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.permissions_group_membership
    ADD CONSTRAINT fk_permissions_group_membership_user_id FOREIGN KEY (user_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: permissions fk_permissions_ref_collection_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.permissions
    ADD CONSTRAINT fk_permissions_ref_collection_id FOREIGN KEY (collection_id) REFERENCES public.collection(id) ON DELETE CASCADE;


--
-- Name: permissions_revision fk_permissions_revision_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.permissions_revision
    ADD CONSTRAINT fk_permissions_revision_user_id FOREIGN KEY (user_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: persisted_info fk_persisted_info_card_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.persisted_info
    ADD CONSTRAINT fk_persisted_info_card_id FOREIGN KEY (card_id) REFERENCES public.report_card(id) ON DELETE SET NULL;


--
-- Name: persisted_info fk_persisted_info_database_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.persisted_info
    ADD CONSTRAINT fk_persisted_info_database_id FOREIGN KEY (database_id) REFERENCES public.metabase_database(id) ON DELETE CASCADE;


--
-- Name: persisted_info fk_persisted_info_ref_creator_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.persisted_info
    ADD CONSTRAINT fk_persisted_info_ref_creator_id FOREIGN KEY (creator_id) REFERENCES public.core_user(id);


--
-- Name: persisted_info fk_persisted_info_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.persisted_info
    ADD CONSTRAINT fk_persisted_info_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: pulse_card fk_pulse_card_ref_card_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pulse_card
    ADD CONSTRAINT fk_pulse_card_ref_card_id FOREIGN KEY (card_id) REFERENCES public.report_card(id) ON DELETE CASCADE;


--
-- Name: pulse_card fk_pulse_card_ref_pulse_card_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pulse_card
    ADD CONSTRAINT fk_pulse_card_ref_pulse_card_id FOREIGN KEY (dashboard_card_id) REFERENCES public.report_dashboardcard(id) ON DELETE CASCADE;


--
-- Name: pulse_card fk_pulse_card_ref_pulse_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pulse_card
    ADD CONSTRAINT fk_pulse_card_ref_pulse_id FOREIGN KEY (pulse_id) REFERENCES public.pulse(id) ON DELETE CASCADE;


--
-- Name: pulse_card fk_pulse_card_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pulse_card
    ADD CONSTRAINT fk_pulse_card_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: pulse_channel fk_pulse_channel_channel_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pulse_channel
    ADD CONSTRAINT fk_pulse_channel_channel_id FOREIGN KEY (channel_id) REFERENCES public.channel(id) ON DELETE CASCADE;


--
-- Name: pulse_channel_recipient fk_pulse_channel_recipient_ref_pulse_channel_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pulse_channel_recipient
    ADD CONSTRAINT fk_pulse_channel_recipient_ref_pulse_channel_id FOREIGN KEY (pulse_channel_id) REFERENCES public.pulse_channel(id) ON DELETE CASCADE;


--
-- Name: pulse_channel_recipient fk_pulse_channel_recipient_ref_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pulse_channel_recipient
    ADD CONSTRAINT fk_pulse_channel_recipient_ref_user_id FOREIGN KEY (user_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: pulse_channel_recipient fk_pulse_channel_recipient_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pulse_channel_recipient
    ADD CONSTRAINT fk_pulse_channel_recipient_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: pulse_channel fk_pulse_channel_ref_pulse_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pulse_channel
    ADD CONSTRAINT fk_pulse_channel_ref_pulse_id FOREIGN KEY (pulse_id) REFERENCES public.pulse(id) ON DELETE CASCADE;


--
-- Name: pulse_channel fk_pulse_channel_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pulse_channel
    ADD CONSTRAINT fk_pulse_channel_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: pulse fk_pulse_collection_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pulse
    ADD CONSTRAINT fk_pulse_collection_id FOREIGN KEY (collection_id) REFERENCES public.collection(id) ON DELETE CASCADE;


--
-- Name: pulse fk_pulse_ref_creator_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pulse
    ADD CONSTRAINT fk_pulse_ref_creator_id FOREIGN KEY (creator_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: pulse fk_pulse_ref_dashboard_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pulse
    ADD CONSTRAINT fk_pulse_ref_dashboard_id FOREIGN KEY (dashboard_id) REFERENCES public.report_dashboard(id) ON DELETE CASCADE;


--
-- Name: pulse fk_pulse_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.pulse
    ADD CONSTRAINT fk_pulse_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: python_library fk_python_library_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.python_library
    ADD CONSTRAINT fk_python_library_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: qrtz_blob_triggers fk_qrtz_blob_triggers_triggers; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.qrtz_blob_triggers
    ADD CONSTRAINT fk_qrtz_blob_triggers_triggers FOREIGN KEY (sched_name, trigger_name, trigger_group) REFERENCES public.qrtz_triggers(sched_name, trigger_name, trigger_group);


--
-- Name: qrtz_cron_triggers fk_qrtz_cron_triggers_triggers; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.qrtz_cron_triggers
    ADD CONSTRAINT fk_qrtz_cron_triggers_triggers FOREIGN KEY (sched_name, trigger_name, trigger_group) REFERENCES public.qrtz_triggers(sched_name, trigger_name, trigger_group);


--
-- Name: qrtz_simple_triggers fk_qrtz_simple_triggers_triggers; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.qrtz_simple_triggers
    ADD CONSTRAINT fk_qrtz_simple_triggers_triggers FOREIGN KEY (sched_name, trigger_name, trigger_group) REFERENCES public.qrtz_triggers(sched_name, trigger_name, trigger_group);


--
-- Name: qrtz_simprop_triggers fk_qrtz_simprop_triggers_triggers; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.qrtz_simprop_triggers
    ADD CONSTRAINT fk_qrtz_simprop_triggers_triggers FOREIGN KEY (sched_name, trigger_name, trigger_group) REFERENCES public.qrtz_triggers(sched_name, trigger_name, trigger_group);


--
-- Name: qrtz_triggers fk_qrtz_triggers_job_details; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.qrtz_triggers
    ADD CONSTRAINT fk_qrtz_triggers_job_details FOREIGN KEY (sched_name, job_name, job_group) REFERENCES public.qrtz_job_details(sched_name, job_name, job_group);


--
-- Name: query_action fk_query_action_database_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.query_action
    ADD CONSTRAINT fk_query_action_database_id FOREIGN KEY (database_id) REFERENCES public.metabase_database(id) ON DELETE CASCADE;


--
-- Name: query_action fk_query_action_ref_action_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.query_action
    ADD CONSTRAINT fk_query_action_ref_action_id FOREIGN KEY (action_id) REFERENCES public.action(id) ON DELETE CASCADE;


--
-- Name: query_action fk_query_action_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.query_action
    ADD CONSTRAINT fk_query_action_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: query_execution fk_query_execution_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE public.query_execution
    ADD CONSTRAINT fk_query_execution_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: query_field fk_query_field_card_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.query_field
    ADD CONSTRAINT fk_query_field_card_id FOREIGN KEY (card_id) REFERENCES public.report_card(id) ON DELETE CASCADE;


--
-- Name: query_field fk_query_field_field_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.query_field
    ADD CONSTRAINT fk_query_field_field_id FOREIGN KEY (field_id) REFERENCES public.metabase_field(id) ON DELETE CASCADE;


--
-- Name: query_field fk_query_field_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.query_field
    ADD CONSTRAINT fk_query_field_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: query_table fk_query_table_card_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.query_table
    ADD CONSTRAINT fk_query_table_card_id FOREIGN KEY (card_id) REFERENCES public.report_card(id) ON DELETE CASCADE;


--
-- Name: query_table fk_query_table_table_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.query_table
    ADD CONSTRAINT fk_query_table_table_id FOREIGN KEY (table_id) REFERENCES public.metabase_table(id) ON DELETE CASCADE;


--
-- Name: query_table fk_query_table_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.query_table
    ADD CONSTRAINT fk_query_table_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: recent_views fk_recent_views_ref_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.recent_views
    ADD CONSTRAINT fk_recent_views_ref_user_id FOREIGN KEY (user_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: recent_views fk_recent_views_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.recent_views
    ADD CONSTRAINT fk_recent_views_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: remote_sync_object fk_remote_sync_object_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.remote_sync_object
    ADD CONSTRAINT fk_remote_sync_object_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: remote_sync_task fk_remote_sync_task_initiated_by; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.remote_sync_task
    ADD CONSTRAINT fk_remote_sync_task_initiated_by FOREIGN KEY (initiated_by) REFERENCES public.core_user(id) ON DELETE SET NULL;


--
-- Name: remote_sync_task fk_remote_sync_task_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.remote_sync_task
    ADD CONSTRAINT fk_remote_sync_task_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: remote_sync_worktree_user fk_remote_sync_worktree_user_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.remote_sync_worktree_user
    ADD CONSTRAINT fk_remote_sync_worktree_user_user_id FOREIGN KEY (user_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: remote_sync_worktree_user fk_remote_sync_worktree_user_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.remote_sync_worktree_user
    ADD CONSTRAINT fk_remote_sync_worktree_user_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: report_card fk_report_card_document_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.report_card
    ADD CONSTRAINT fk_report_card_document_id FOREIGN KEY (document_id) REFERENCES public.document(id) ON DELETE CASCADE;


--
-- Name: report_card fk_report_card_metabot_conversation_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.report_card
    ADD CONSTRAINT fk_report_card_metabot_conversation_id FOREIGN KEY (metabot_conversation_id) REFERENCES public.metabot_conversation(id) ON DELETE SET NULL;


--
-- Name: report_card fk_report_card_ref_dashboard_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.report_card
    ADD CONSTRAINT fk_report_card_ref_dashboard_id FOREIGN KEY (dashboard_id) REFERENCES public.report_dashboard(id) ON DELETE CASCADE;


--
-- Name: report_card fk_report_card_ref_database_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.report_card
    ADD CONSTRAINT fk_report_card_ref_database_id FOREIGN KEY (database_id) REFERENCES public.metabase_database(id) ON DELETE CASCADE;


--
-- Name: report_card fk_report_card_ref_table_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.report_card
    ADD CONSTRAINT fk_report_card_ref_table_id FOREIGN KEY (table_id) REFERENCES public.metabase_table(id) ON DELETE CASCADE;


--
-- Name: report_card fk_report_card_source_card_id_ref_report_card_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.report_card
    ADD CONSTRAINT fk_report_card_source_card_id_ref_report_card_id FOREIGN KEY (source_card_id) REFERENCES public.report_card(id) ON DELETE SET NULL;


--
-- Name: report_card fk_report_card_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.report_card
    ADD CONSTRAINT fk_report_card_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: report_cardfavorite fk_report_cardfavorite_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.report_cardfavorite
    ADD CONSTRAINT fk_report_cardfavorite_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: report_dashboard fk_report_dashboard_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.report_dashboard
    ADD CONSTRAINT fk_report_dashboard_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: report_dashboardcard fk_report_dashboardcard_ref_action_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.report_dashboardcard
    ADD CONSTRAINT fk_report_dashboardcard_ref_action_id FOREIGN KEY (action_id) REFERENCES public.action(id) ON DELETE CASCADE;


--
-- Name: report_dashboardcard fk_report_dashboardcard_ref_dashboard_tab_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.report_dashboardcard
    ADD CONSTRAINT fk_report_dashboardcard_ref_dashboard_tab_id FOREIGN KEY (dashboard_tab_id) REFERENCES public.dashboard_tab(id) ON DELETE CASCADE;


--
-- Name: report_dashboardcard fk_report_dashboardcard_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.report_dashboardcard
    ADD CONSTRAINT fk_report_dashboardcard_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: result_metadata_status fk_result_metadata_status_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.result_metadata_status
    ADD CONSTRAINT fk_result_metadata_status_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: revision fk_revision_ref_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.revision
    ADD CONSTRAINT fk_revision_ref_user_id FOREIGN KEY (user_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: revision fk_revision_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.revision
    ADD CONSTRAINT fk_revision_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: secret fk_secret_ref_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.secret
    ADD CONSTRAINT fk_secret_ref_user_id FOREIGN KEY (creator_id) REFERENCES public.core_user(id);


--
-- Name: security_advisory fk_security_advisory_acknowledged_by; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.security_advisory
    ADD CONSTRAINT fk_security_advisory_acknowledged_by FOREIGN KEY (acknowledged_by) REFERENCES public.core_user(id) ON DELETE SET NULL;


--
-- Name: segment fk_segment_ref_creator_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.segment
    ADD CONSTRAINT fk_segment_ref_creator_id FOREIGN KEY (creator_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: segment fk_segment_ref_table_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.segment
    ADD CONSTRAINT fk_segment_ref_table_id FOREIGN KEY (table_id) REFERENCES public.metabase_table(id) ON DELETE CASCADE;


--
-- Name: segment_test fk_segment_test_creator_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.segment_test
    ADD CONSTRAINT fk_segment_test_creator_id FOREIGN KEY (creator_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: segment_test fk_segment_test_segment_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.segment_test
    ADD CONSTRAINT fk_segment_test_segment_id FOREIGN KEY (segment_id) REFERENCES public.segment(id) ON DELETE CASCADE;


--
-- Name: segment_test fk_segment_test_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.segment_test
    ADD CONSTRAINT fk_segment_test_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: segment fk_segment_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.segment
    ADD CONSTRAINT fk_segment_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: core_session fk_session_auth_identity; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.core_session
    ADD CONSTRAINT fk_session_auth_identity FOREIGN KEY (auth_identity_id) REFERENCES public.auth_identity(id) ON DELETE CASCADE;


--
-- Name: core_session fk_session_ref_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.core_session
    ADD CONSTRAINT fk_session_ref_user_id FOREIGN KEY (user_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: native_query_snippet fk_snippet_collection_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.native_query_snippet
    ADD CONSTRAINT fk_snippet_collection_id FOREIGN KEY (collection_id) REFERENCES public.collection(id) ON DELETE CASCADE;


--
-- Name: native_query_snippet fk_snippet_creator_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.native_query_snippet
    ADD CONSTRAINT fk_snippet_creator_id FOREIGN KEY (creator_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: source_dimension_daily fk_source_dimension_daily_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.source_dimension_daily
    ADD CONSTRAINT fk_source_dimension_daily_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: source_dimension_profile_daily fk_source_dimension_profile_daily_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.source_dimension_profile_daily
    ADD CONSTRAINT fk_source_dimension_profile_daily_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: source_metric_daily fk_source_metric_daily_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.source_metric_daily
    ADD CONSTRAINT fk_source_metric_daily_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: source_replacement_run fk_source_replacement_run_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.source_replacement_run
    ADD CONSTRAINT fk_source_replacement_run_user_id FOREIGN KEY (user_id) REFERENCES public.core_user(id);


--
-- Name: source_replacement_run fk_source_replacement_run_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.source_replacement_run
    ADD CONSTRAINT fk_source_replacement_run_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: source_segment_composite_daily fk_source_segment_composite_daily_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.source_segment_composite_daily
    ADD CONSTRAINT fk_source_segment_composite_daily_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: source_segment_daily fk_source_segment_daily_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.source_segment_daily
    ADD CONSTRAINT fk_source_segment_daily_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: stored_result fk_stored_result_creator_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stored_result
    ADD CONSTRAINT fk_stored_result_creator_id FOREIGN KEY (creator_id) REFERENCES public.core_user(id) ON DELETE SET NULL;


--
-- Name: stored_result fk_stored_result_database_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stored_result
    ADD CONSTRAINT fk_stored_result_database_id FOREIGN KEY (database_id) REFERENCES public.metabase_database(id) ON DELETE CASCADE;


--
-- Name: stored_result_use fk_stored_result_use_card_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stored_result_use
    ADD CONSTRAINT fk_stored_result_use_card_id FOREIGN KEY (card_id) REFERENCES public.report_card(id) ON DELETE CASCADE;


--
-- Name: stored_result_use fk_stored_result_use_exploration_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stored_result_use
    ADD CONSTRAINT fk_stored_result_use_exploration_id FOREIGN KEY (exploration_id) REFERENCES public.exploration(id) ON DELETE CASCADE;


--
-- Name: stored_result_use fk_stored_result_use_stored_result_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stored_result_use
    ADD CONSTRAINT fk_stored_result_use_stored_result_id FOREIGN KEY (stored_result_id) REFERENCES public.stored_result(id) ON DELETE CASCADE;


--
-- Name: stored_result_use fk_stored_result_use_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stored_result_use
    ADD CONSTRAINT fk_stored_result_use_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: stored_result fk_stored_result_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.stored_result
    ADD CONSTRAINT fk_stored_result_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: support_access_grant_log fk_support_access_grant_log_revoked_by_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.support_access_grant_log
    ADD CONSTRAINT fk_support_access_grant_log_revoked_by_user_id FOREIGN KEY (revoked_by_user_id) REFERENCES public.core_user(id) ON DELETE SET NULL;


--
-- Name: support_access_grant_log fk_support_access_grant_log_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.support_access_grant_log
    ADD CONSTRAINT fk_support_access_grant_log_user_id FOREIGN KEY (user_id) REFERENCES public.core_user(id) ON DELETE SET NULL;


--
-- Name: metabase_table_indexes fk_table_indexes_created_by; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabase_table_indexes
    ADD CONSTRAINT fk_table_indexes_created_by FOREIGN KEY (created_by) REFERENCES public.core_user(id) ON DELETE SET NULL;


--
-- Name: metabase_table_indexes fk_table_indexes_transform_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabase_table_indexes
    ADD CONSTRAINT fk_table_indexes_transform_id FOREIGN KEY (transform_id) REFERENCES public.transform(id) ON DELETE CASCADE;


--
-- Name: table_privileges fk_table_privileges_table_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.table_privileges
    ADD CONSTRAINT fk_table_privileges_table_id FOREIGN KEY (table_id) REFERENCES public.metabase_table(id) ON DELETE CASCADE;


--
-- Name: metabase_table fk_table_ref_database_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabase_table
    ADD CONSTRAINT fk_table_ref_database_id FOREIGN KEY (db_id) REFERENCES public.metabase_database(id) ON DELETE CASCADE;


--
-- Name: table_remapping fk_table_remapping_database_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.table_remapping
    ADD CONSTRAINT fk_table_remapping_database_id FOREIGN KEY (database_id) REFERENCES public.metabase_database(id) ON DELETE CASCADE;


--
-- Name: metabase_table_user_settings fk_table_user_settings_collection_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabase_table_user_settings
    ADD CONSTRAINT fk_table_user_settings_collection_id FOREIGN KEY (collection_id) REFERENCES public.collection(id) ON DELETE SET NULL;


--
-- Name: metabase_table_user_settings fk_table_user_settings_owner_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabase_table_user_settings
    ADD CONSTRAINT fk_table_user_settings_owner_user_id FOREIGN KEY (owner_user_id) REFERENCES public.core_user(id) ON DELETE SET NULL;


--
-- Name: metabase_table_user_settings fk_table_user_settings_table_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.metabase_table_user_settings
    ADD CONSTRAINT fk_table_user_settings_table_id FOREIGN KEY (table_id) REFERENCES public.metabase_table(id) ON DELETE CASCADE;


--
-- Name: task_history fk_task_history_run_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.task_history
    ADD CONSTRAINT fk_task_history_run_id FOREIGN KEY (run_id) REFERENCES public.task_run(id) ON DELETE SET NULL;


--
-- Name: task_history fk_task_history_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.task_history
    ADD CONSTRAINT fk_task_history_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: task_run fk_task_run_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.task_run
    ADD CONSTRAINT fk_task_run_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: tenant fk_tenant_tenant_collection_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.tenant
    ADD CONSTRAINT fk_tenant_tenant_collection_id FOREIGN KEY (tenant_collection_id) REFERENCES public.collection(id) ON DELETE CASCADE;


--
-- Name: test_fixture fk_test_fixture_creator_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.test_fixture
    ADD CONSTRAINT fk_test_fixture_creator_id FOREIGN KEY (creator_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: test_fixture fk_test_fixture_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.test_fixture
    ADD CONSTRAINT fk_test_fixture_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: test_suite fk_test_suite_creator_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.test_suite
    ADD CONSTRAINT fk_test_suite_creator_id FOREIGN KEY (creator_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: test_suite_member fk_test_suite_member_suite_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.test_suite_member
    ADD CONSTRAINT fk_test_suite_member_suite_id FOREIGN KEY (suite_id) REFERENCES public.test_suite(id) ON DELETE CASCADE;


--
-- Name: test_suite_member fk_test_suite_member_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.test_suite_member
    ADD CONSTRAINT fk_test_suite_member_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: test_suite_run fk_test_suite_run_initiated_by; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.test_suite_run
    ADD CONSTRAINT fk_test_suite_run_initiated_by FOREIGN KEY (initiated_by) REFERENCES public.core_user(id) ON DELETE SET NULL;


--
-- Name: test_suite_run fk_test_suite_run_suite_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.test_suite_run
    ADD CONSTRAINT fk_test_suite_run_suite_id FOREIGN KEY (suite_id) REFERENCES public.test_suite(id) ON DELETE SET NULL;


--
-- Name: test_suite_run fk_test_suite_run_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.test_suite_run
    ADD CONSTRAINT fk_test_suite_run_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: test_suite fk_test_suite_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.test_suite
    ADD CONSTRAINT fk_test_suite_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: timeline fk_timeline_collection_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.timeline
    ADD CONSTRAINT fk_timeline_collection_id FOREIGN KEY (collection_id) REFERENCES public.collection(id) ON DELETE CASCADE;


--
-- Name: timeline fk_timeline_creator_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.timeline
    ADD CONSTRAINT fk_timeline_creator_id FOREIGN KEY (creator_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: timeline_event fk_timeline_event_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.timeline_event
    ADD CONSTRAINT fk_timeline_event_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: timeline fk_timeline_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.timeline
    ADD CONSTRAINT fk_timeline_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: transform fk_tranform_source_database_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform
    ADD CONSTRAINT fk_tranform_source_database_id FOREIGN KEY (source_database_id) REFERENCES public.metabase_database(id) ON DELETE CASCADE;


--
-- Name: transform fk_transform_collection_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform
    ADD CONSTRAINT fk_transform_collection_id FOREIGN KEY (collection_id) REFERENCES public.collection(id) ON DELETE CASCADE;


--
-- Name: transform_dag_run fk_transform_dag_run_source_transform_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform_dag_run
    ADD CONSTRAINT fk_transform_dag_run_source_transform_id FOREIGN KEY (source_transform_id) REFERENCES public.transform(id) ON DELETE SET NULL;


--
-- Name: transform_dag_run fk_transform_dag_run_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform_dag_run
    ADD CONSTRAINT fk_transform_dag_run_user_id FOREIGN KEY (user_id) REFERENCES public.core_user(id) ON DELETE SET NULL;


--
-- Name: transform_dag_run fk_transform_dag_run_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform_dag_run
    ADD CONSTRAINT fk_transform_dag_run_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: transform_job_transform_tag fk_transform_job_transform_tag_job_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform_job_transform_tag
    ADD CONSTRAINT fk_transform_job_transform_tag_job_id FOREIGN KEY (job_id) REFERENCES public.transform_job(id) ON DELETE CASCADE;


--
-- Name: transform_job_transform_tag fk_transform_job_transform_tag_tag_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform_job_transform_tag
    ADD CONSTRAINT fk_transform_job_transform_tag_tag_id FOREIGN KEY (tag_id) REFERENCES public.transform_tag(id) ON DELETE CASCADE;


--
-- Name: transform_job_transform_tag fk_transform_job_transform_tag_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform_job_transform_tag
    ADD CONSTRAINT fk_transform_job_transform_tag_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: transform fk_transform_owner_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform
    ADD CONSTRAINT fk_transform_owner_user_id FOREIGN KEY (owner_user_id) REFERENCES public.core_user(id) ON DELETE SET NULL;


--
-- Name: transform fk_transform_ref_creator_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform
    ADD CONSTRAINT fk_transform_ref_creator_id FOREIGN KEY (creator_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: transform_run_cancelation fk_transform_run_cancelation_transform_run_run_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform_run_cancelation
    ADD CONSTRAINT fk_transform_run_cancelation_transform_run_run_id FOREIGN KEY (run_id) REFERENCES public.transform_run(id) ON DELETE CASCADE;


--
-- Name: transform_run_cancelation fk_transform_run_cancelation_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform_run_cancelation
    ADD CONSTRAINT fk_transform_run_cancelation_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: transform_run fk_transform_run_transform_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform_run
    ADD CONSTRAINT fk_transform_run_transform_id FOREIGN KEY (transform_id) REFERENCES public.transform(id) ON DELETE SET NULL;


--
-- Name: transform_run fk_transform_run_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform_run
    ADD CONSTRAINT fk_transform_run_user_id FOREIGN KEY (user_id) REFERENCES public.core_user(id) ON DELETE SET NULL;


--
-- Name: transform_run fk_transform_run_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform_run
    ADD CONSTRAINT fk_transform_run_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: transform_tag fk_transform_tag_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform_tag
    ADD CONSTRAINT fk_transform_tag_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: transform fk_transform_target_db_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform
    ADD CONSTRAINT fk_transform_target_db_id FOREIGN KEY (target_db_id) REFERENCES public.metabase_database(id) ON DELETE SET NULL;


--
-- Name: transform fk_transform_target_table_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform
    ADD CONSTRAINT fk_transform_target_table_id FOREIGN KEY (target_table_id) REFERENCES public.metabase_table(id) ON DELETE SET NULL;


--
-- Name: transform_test fk_transform_test_creator_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform_test
    ADD CONSTRAINT fk_transform_test_creator_id FOREIGN KEY (creator_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: data_test_run fk_transform_test_run_initiated_by; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.data_test_run
    ADD CONSTRAINT fk_transform_test_run_initiated_by FOREIGN KEY (initiated_by) REFERENCES public.core_user(id) ON DELETE SET NULL;


--
-- Name: transform_test fk_transform_test_transform_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform_test
    ADD CONSTRAINT fk_transform_test_transform_id FOREIGN KEY (transform_id) REFERENCES public.transform(id) ON DELETE CASCADE;


--
-- Name: transform_test fk_transform_test_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform_test
    ADD CONSTRAINT fk_transform_test_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: transform_transform_tag fk_transform_transform_tag_tag_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform_transform_tag
    ADD CONSTRAINT fk_transform_transform_tag_tag_id FOREIGN KEY (tag_id) REFERENCES public.transform_tag(id) ON DELETE CASCADE;


--
-- Name: transform_transform_tag fk_transform_transform_tag_transform_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform_transform_tag
    ADD CONSTRAINT fk_transform_transform_tag_transform_id FOREIGN KEY (transform_id) REFERENCES public.transform(id) ON DELETE CASCADE;


--
-- Name: transform_transform_tag fk_transform_transform_tag_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform_transform_tag
    ADD CONSTRAINT fk_transform_transform_tag_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: transform fk_transform_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.transform
    ADD CONSTRAINT fk_transform_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: user_key_value fk_user_key_value_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_key_value
    ADD CONSTRAINT fk_user_key_value_user_id FOREIGN KEY (user_id) REFERENCES public.core_user(id);


--
-- Name: user_parameter_value fk_user_parameter_value_dashboard_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_parameter_value
    ADD CONSTRAINT fk_user_parameter_value_dashboard_id FOREIGN KEY (dashboard_id) REFERENCES public.report_dashboard(id) ON DELETE CASCADE;


--
-- Name: user_parameter_value fk_user_parameter_value_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_parameter_value
    ADD CONSTRAINT fk_user_parameter_value_user_id FOREIGN KEY (user_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: user_parameter_value fk_user_parameter_value_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.user_parameter_value
    ADD CONSTRAINT fk_user_parameter_value_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: view_log fk_view_log_ref_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.view_log
    ADD CONSTRAINT fk_view_log_ref_user_id FOREIGN KEY (user_id) REFERENCES public.core_user(id) ON DELETE CASCADE;


--
-- Name: view_log fk_view_log_worktree_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.view_log
    ADD CONSTRAINT fk_view_log_worktree_id FOREIGN KEY (worktree_id) REFERENCES public.remote_sync_worktree(id) ON DELETE CASCADE;


--
-- Name: workspace fk_workspace_creator_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.workspace
    ADD CONSTRAINT fk_workspace_creator_id FOREIGN KEY (creator_id) REFERENCES public.core_user(id) ON DELETE SET NULL;


--
-- Name: workspace_database fk_workspace_database_database_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.workspace_database
    ADD CONSTRAINT fk_workspace_database_database_id FOREIGN KEY (database_id) REFERENCES public.metabase_database(id) ON DELETE RESTRICT;


--
-- Name: workspace_database fk_workspace_database_workspace_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.workspace_database
    ADD CONSTRAINT fk_workspace_database_workspace_id FOREIGN KEY (workspace_id) REFERENCES public.workspace(id) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict lPBcp29qcGoTgBAeo1AjLoo3sGxdJYfO3oNeXd8BiMkD9lF5E2FNMsB6JSaPB6n

