--
-- PostgreSQL database dump
--

-- Dumped from database version 15.0
-- Dumped by pg_dump version 15.0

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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: api_log; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.api_log (
    id bigint NOT NULL,
    title character varying(50) NOT NULL,
    description character varying(200),
    username character varying(50) NOT NULL,
    client character varying(30),
    module character varying(128) NOT NULL,
    ip character varying(128),
    type character varying(20) NOT NULL,
    method character varying(10),
    url character varying(255) NOT NULL,
    params character varying(2000),
    result character varying(2000),
    code character varying(20) NOT NULL,
    create_user bigint,
    create_time timestamp(6) without time zone,
    update_user bigint,
    update_time timestamp(6) without time zone,
    tenant_id character varying(34)
);


--
-- Name: TABLE api_log; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.api_log IS '系统日志';


--
-- Name: COLUMN api_log.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_log.id IS '主键';


--
-- Name: COLUMN api_log.title; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_log.title IS '模块标题';


--
-- Name: COLUMN api_log.description; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_log.description IS '接口描述';


--
-- Name: COLUMN api_log.username; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_log.username IS '操作人员';


--
-- Name: COLUMN api_log.client; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_log.client IS '客户端类型';


--
-- Name: COLUMN api_log.module; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_log.module IS '模块名';


--
-- Name: COLUMN api_log.ip; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_log.ip IS '主机地址';


--
-- Name: COLUMN api_log.type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_log.type IS '业务类型';


--
-- Name: COLUMN api_log.method; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_log.method IS '请求方式';


--
-- Name: COLUMN api_log.url; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_log.url IS '请求URL';


--
-- Name: COLUMN api_log.params; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_log.params IS '请求参数';


--
-- Name: COLUMN api_log.result; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_log.result IS '返回参数';


--
-- Name: COLUMN api_log.code; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_log.code IS '状态码';


--
-- Name: COLUMN api_log.create_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_log.create_user IS '创建人';


--
-- Name: COLUMN api_log.create_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_log.create_time IS '创建时间';


--
-- Name: COLUMN api_log.update_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_log.update_user IS '修改人';


--
-- Name: COLUMN api_log.update_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_log.update_time IS '修改时间';


--
-- Name: COLUMN api_log.tenant_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.api_log.tenant_id IS '租户id';


--
-- Name: authorities; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.authorities (
    username character varying(50) NOT NULL,
    authority character varying(50) NOT NULL
);


--
-- Name: TABLE authorities; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.authorities IS 'spring security 用户角色关联表';


--
-- Name: lf_design; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.lf_design (
    id bigint NOT NULL,
    create_user bigint,
    create_time timestamp(6) without time zone,
    update_user bigint,
    update_time timestamp(6) without time zone,
    is_deleted smallint DEFAULT 0,
    name character varying(64) NOT NULL,
    status smallint NOT NULL,
    description character varying(255),
    data jsonb,
    type character varying(100),
    icon character varying(255),
    last_version bigint
);


--
-- Name: TABLE lf_design; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.lf_design IS '流程图设计';


--
-- Name: COLUMN lf_design.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_design.id IS '主键';


--
-- Name: COLUMN lf_design.create_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_design.create_user IS '创建人';


--
-- Name: COLUMN lf_design.create_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_design.create_time IS '创建时间';


--
-- Name: COLUMN lf_design.update_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_design.update_user IS '修改人';


--
-- Name: COLUMN lf_design.update_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_design.update_time IS '修改时间';


--
-- Name: COLUMN lf_design.is_deleted; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_design.is_deleted IS '是否已删除';


--
-- Name: COLUMN lf_design.name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_design.name IS '名称';


--
-- Name: COLUMN lf_design.status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_design.status IS '状态(0未发布，1已经发布)';


--
-- Name: COLUMN lf_design.description; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_design.description IS '备注说明';


--
-- Name: COLUMN lf_design.data; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_design.data IS '数据（实时设计最新的流程数据）';


--
-- Name: COLUMN lf_design.type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_design.type IS '流程类型（字典项 lf_process_type）';


--
-- Name: COLUMN lf_design.icon; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_design.icon IS '图标';


--
-- Name: COLUMN lf_design.last_version; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_design.last_version IS '最后发布版本号';


--
-- Name: lf_design_permissions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.lf_design_permissions (
    id bigint NOT NULL,
    design_id bigint NOT NULL,
    user_id bigint,
    dept_id bigint,
    perm_edit smallint,
    perm_delete smallint,
    perm_publish smallint,
    perm_share smallint
);


--
-- Name: TABLE lf_design_permissions; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.lf_design_permissions IS '流程图权限表';


--
-- Name: COLUMN lf_design_permissions.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_design_permissions.id IS '主键';


--
-- Name: COLUMN lf_design_permissions.design_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_design_permissions.design_id IS '设计图 id';


--
-- Name: COLUMN lf_design_permissions.user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_design_permissions.user_id IS '用户id';


--
-- Name: COLUMN lf_design_permissions.dept_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_design_permissions.dept_id IS '部门id';


--
-- Name: COLUMN lf_design_permissions.perm_edit; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_design_permissions.perm_edit IS '编辑权限';


--
-- Name: COLUMN lf_design_permissions.perm_delete; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_design_permissions.perm_delete IS '删除权限';


--
-- Name: COLUMN lf_design_permissions.perm_publish; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_design_permissions.perm_publish IS '发布权限';


--
-- Name: COLUMN lf_design_permissions.perm_share; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_design_permissions.perm_share IS '分享权限';


--
-- Name: lf_edges; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.lf_edges (
    id character varying(36) NOT NULL,
    source_node_id character varying(36) NOT NULL,
    target_node_id character varying(36) NOT NULL,
    properties jsonb,
    text character varying(255),
    type character varying(100) NOT NULL,
    process_id bigint NOT NULL
);


--
-- Name: TABLE lf_edges; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.lf_edges IS '流程连线表';


--
-- Name: COLUMN lf_edges.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_edges.id IS '主键（节点的id，这里是使用前端生成的 uuid）';


--
-- Name: COLUMN lf_edges.source_node_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_edges.source_node_id IS '起始节点 id';


--
-- Name: COLUMN lf_edges.target_node_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_edges.target_node_id IS '指向节点 id';


--
-- Name: COLUMN lf_edges.properties; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_edges.properties IS '线的属性数据';


--
-- Name: COLUMN lf_edges.text; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_edges.text IS '线上的文字';


--
-- Name: COLUMN lf_edges.type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_edges.type IS '线类型（字典项 lf_node_type）';


--
-- Name: COLUMN lf_edges.process_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_edges.process_id IS '流程 id';


--
-- Name: lf_form; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.lf_form (
    id bigint NOT NULL,
    create_user bigint,
    create_time timestamp(6) without time zone,
    update_user bigint,
    update_time timestamp(6) without time zone,
    is_deleted smallint DEFAULT 0,
    name character varying(64) NOT NULL,
    status smallint NOT NULL,
    description character varying(255),
    data jsonb,
    type character varying(100) NOT NULL,
    path character varying(500),
    last_version bigint
);


--
-- Name: TABLE lf_form; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.lf_form IS '流程表单';


--
-- Name: COLUMN lf_form.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_form.id IS '主键';


--
-- Name: COLUMN lf_form.create_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_form.create_user IS '创建人';


--
-- Name: COLUMN lf_form.create_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_form.create_time IS '创建时间';


--
-- Name: COLUMN lf_form.update_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_form.update_user IS '修改人';


--
-- Name: COLUMN lf_form.update_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_form.update_time IS '修改时间';


--
-- Name: COLUMN lf_form.is_deleted; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_form.is_deleted IS '是否已删除';


--
-- Name: COLUMN lf_form.name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_form.name IS '名称';


--
-- Name: COLUMN lf_form.status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_form.status IS '状态(0未发布，1已经发布)';


--
-- Name: COLUMN lf_form.description; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_form.description IS '备注说明';


--
-- Name: COLUMN lf_form.data; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_form.data IS '数据（实时设计最新的表单数据）';


--
-- Name: COLUMN lf_form.type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_form.type IS '表单类型，是表单还是单组件（字典项 lf_form_type）';


--
-- Name: COLUMN lf_form.path; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_form.path IS '表单组件路径';


--
-- Name: COLUMN lf_form.last_version; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_form.last_version IS '最后发布版本号';


--
-- Name: lf_form_release; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.lf_form_release (
    id bigint NOT NULL,
    create_user bigint,
    create_time timestamp(6) without time zone,
    update_user bigint,
    update_time timestamp(6) without time zone,
    is_deleted smallint DEFAULT 0,
    form_id bigint NOT NULL,
    name character varying(64) NOT NULL,
    status smallint NOT NULL,
    description character varying(255),
    data jsonb NOT NULL,
    version bigint NOT NULL,
    type character varying(100) NOT NULL,
    path character varying(500)
);


--
-- Name: TABLE lf_form_release; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.lf_form_release IS '流程表单发布表';


--
-- Name: COLUMN lf_form_release.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_form_release.id IS '主键';


--
-- Name: COLUMN lf_form_release.create_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_form_release.create_user IS '创建人';


--
-- Name: COLUMN lf_form_release.create_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_form_release.create_time IS '创建时间';


--
-- Name: COLUMN lf_form_release.update_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_form_release.update_user IS '修改人';


--
-- Name: COLUMN lf_form_release.update_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_form_release.update_time IS '修改时间';


--
-- Name: COLUMN lf_form_release.is_deleted; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_form_release.is_deleted IS '是否已删除';


--
-- Name: COLUMN lf_form_release.form_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_form_release.form_id IS '表单 id';


--
-- Name: COLUMN lf_form_release.name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_form_release.name IS '发布名称';


--
-- Name: COLUMN lf_form_release.status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_form_release.status IS '状态(0 关闭 1 打开)';


--
-- Name: COLUMN lf_form_release.description; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_form_release.description IS '备注说明';


--
-- Name: COLUMN lf_form_release.data; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_form_release.data IS '数据（每个版本的数据）';


--
-- Name: COLUMN lf_form_release.version; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_form_release.version IS '版本号（yyyyMMddHHmmss）';


--
-- Name: COLUMN lf_form_release.type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_form_release.type IS '表单类型，是表单还是单组件（字典项 lf_form_type）';


--
-- Name: COLUMN lf_form_release.path; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_form_release.path IS '表单组件路径';


--
-- Name: lf_history; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.lf_history (
    id bigint NOT NULL,
    "time" timestamp(6) without time zone NOT NULL,
    user_id bigint,
    dept_id bigint,
    process_id bigint NOT NULL,
    action character varying(100) NOT NULL,
    sort bigint NOT NULL,
    data jsonb,
    node_id character varying(36) NOT NULL,
    post_id bigint,
    node_type character varying(100) NOT NULL
);


--
-- Name: TABLE lf_history; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.lf_history IS '流程历史';


--
-- Name: COLUMN lf_history.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_history.id IS '主键';


--
-- Name: COLUMN lf_history."time"; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_history."time" IS '操作时间';


--
-- Name: COLUMN lf_history.user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_history.user_id IS '操作人 id';


--
-- Name: COLUMN lf_history.dept_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_history.dept_id IS '操作人的部门';


--
-- Name: COLUMN lf_history.process_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_history.process_id IS '流程 id';


--
-- Name: COLUMN lf_history.action; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_history.action IS '动作（节点的 text 或者单独有个 action 的属性）';


--
-- Name: COLUMN lf_history.sort; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_history.sort IS '操作顺序';


--
-- Name: COLUMN lf_history.data; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_history.data IS '当前节点操作的数据';


--
-- Name: COLUMN lf_history.node_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_history.node_id IS '当前操作的节点 id';


--
-- Name: COLUMN lf_history.post_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_history.post_id IS '操作人的岗位';


--
-- Name: COLUMN lf_history.node_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_history.node_type IS '当前节点类型（字典项 lf_node_type）';


--
-- Name: lf_nodes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.lf_nodes (
    id character varying(36) NOT NULL,
    process_id bigint NOT NULL,
    properties jsonb,
    text character varying(255),
    type character varying(100) NOT NULL
);


--
-- Name: TABLE lf_nodes; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.lf_nodes IS '流程节点';


--
-- Name: COLUMN lf_nodes.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_nodes.id IS '主键（节点的id，这里是使用前端生成的 uuid）';


--
-- Name: COLUMN lf_nodes.process_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_nodes.process_id IS '流程 id';


--
-- Name: COLUMN lf_nodes.properties; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_nodes.properties IS '节点的属性数据';


--
-- Name: COLUMN lf_nodes.text; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_nodes.text IS '节点上的文字';


--
-- Name: COLUMN lf_nodes.type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_nodes.type IS '节点类型（字典项 lf_node_type）';


--
-- Name: lf_present_process; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.lf_present_process (
    process_id bigint NOT NULL,
    node_id character varying(36) NOT NULL,
    node_type character varying(100) NOT NULL,
    update_time timestamp(6) without time zone NOT NULL
);


--
-- Name: TABLE lf_present_process; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.lf_present_process IS '当前正在进行的流程';


--
-- Name: COLUMN lf_present_process.process_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_present_process.process_id IS '流程 id';


--
-- Name: COLUMN lf_present_process.node_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_present_process.node_id IS '当前节点 id';


--
-- Name: COLUMN lf_present_process.node_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_present_process.node_type IS '当前节点类型（字典项 lf_node_type）';


--
-- Name: COLUMN lf_present_process.update_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_present_process.update_time IS '更新时间';


--
-- Name: lf_process; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.lf_process (
    id bigint NOT NULL,
    create_user bigint,
    create_time timestamp(6) without time zone,
    update_user bigint,
    update_time timestamp(6) without time zone,
    is_deleted smallint DEFAULT 0,
    design_id bigint NOT NULL,
    title character varying(100) NOT NULL,
    user_id bigint NOT NULL,
    dept_id bigint,
    post_id bigint,
    data jsonb,
    release_id bigint NOT NULL,
    form_data json,
    status smallint,
    remark character varying(500),
    cause character varying(1000),
    type character varying(100),
    icon character varying(255)
);


--
-- Name: TABLE lf_process; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.lf_process IS '流程管理';


--
-- Name: COLUMN lf_process.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_process.id IS '主键';


--
-- Name: COLUMN lf_process.create_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_process.create_user IS '创建人';


--
-- Name: COLUMN lf_process.create_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_process.create_time IS '创建时间';


--
-- Name: COLUMN lf_process.update_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_process.update_user IS '修改人';


--
-- Name: COLUMN lf_process.update_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_process.update_time IS '修改时间';


--
-- Name: COLUMN lf_process.is_deleted; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_process.is_deleted IS '是否已删除';


--
-- Name: COLUMN lf_process.design_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_process.design_id IS '流程图 id（可以知道当前流程是基于什么原始设计运行的）';


--
-- Name: COLUMN lf_process.title; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_process.title IS '流程标题';


--
-- Name: COLUMN lf_process.user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_process.user_id IS '流程发起人 id';


--
-- Name: COLUMN lf_process.dept_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_process.dept_id IS '发起部门';


--
-- Name: COLUMN lf_process.post_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_process.post_id IS '岗位';


--
-- Name: COLUMN lf_process.data; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_process.data IS '流程实时数据(方便实时查看流程走向)';


--
-- Name: COLUMN lf_process.release_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_process.release_id IS '流程发布 id（可以知道当前流程是基于什么版本的设计在运行的）';


--
-- Name: COLUMN lf_process.form_data; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_process.form_data IS '流程运行过程中的所有表单数据';


--
-- Name: COLUMN lf_process.status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_process.status IS '状态（1、流程进行中 0、流程已经完成 2、流程已归档 -1、流程中止）';


--
-- Name: COLUMN lf_process.remark; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_process.remark IS '备注';


--
-- Name: COLUMN lf_process.cause; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_process.cause IS '流程中止等原因';


--
-- Name: COLUMN lf_process.type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_process.type IS '流程类型（字典项 lf_process_type）';


--
-- Name: COLUMN lf_process.icon; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_process.icon IS '图标';


--
-- Name: lf_release; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.lf_release (
    id bigint NOT NULL,
    create_user bigint,
    create_time timestamp(6) without time zone,
    update_user bigint,
    update_time timestamp(6) without time zone,
    is_deleted smallint DEFAULT 0,
    design_id bigint NOT NULL,
    name character varying(64) NOT NULL,
    status smallint NOT NULL,
    description character varying(255),
    data jsonb NOT NULL,
    version bigint NOT NULL,
    type character varying(100),
    icon character varying(255)
);


--
-- Name: TABLE lf_release; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.lf_release IS '流程发布表';


--
-- Name: COLUMN lf_release.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_release.id IS '主键';


--
-- Name: COLUMN lf_release.create_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_release.create_user IS '创建人';


--
-- Name: COLUMN lf_release.create_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_release.create_time IS '创建时间';


--
-- Name: COLUMN lf_release.update_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_release.update_user IS '修改人';


--
-- Name: COLUMN lf_release.update_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_release.update_time IS '修改时间';


--
-- Name: COLUMN lf_release.is_deleted; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_release.is_deleted IS '是否已删除';


--
-- Name: COLUMN lf_release.design_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_release.design_id IS '流程图 id';


--
-- Name: COLUMN lf_release.name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_release.name IS '发布名称';


--
-- Name: COLUMN lf_release.status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_release.status IS '状态(0 关闭 1 打开)';


--
-- Name: COLUMN lf_release.description; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_release.description IS '备注说明';


--
-- Name: COLUMN lf_release.data; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_release.data IS '数据（每个版本的数据）';


--
-- Name: COLUMN lf_release.version; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_release.version IS '版本号（yyyyMMddHHmmss）';


--
-- Name: COLUMN lf_release.type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_release.type IS '流程类型（字典项 lf_process_type）';


--
-- Name: COLUMN lf_release.icon; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_release.icon IS '图标';


--
-- Name: lf_release_permissions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.lf_release_permissions (
    id bigint NOT NULL,
    release_id bigint NOT NULL,
    user_id bigint,
    dept_id bigint
);


--
-- Name: TABLE lf_release_permissions; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.lf_release_permissions IS '流程发布权限表，用于关联指定流程，可以被哪些角色或者用户看到';


--
-- Name: COLUMN lf_release_permissions.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_release_permissions.id IS '主键';


--
-- Name: COLUMN lf_release_permissions.release_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_release_permissions.release_id IS '流程发布 id';


--
-- Name: COLUMN lf_release_permissions.user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_release_permissions.user_id IS '用户id';


--
-- Name: COLUMN lf_release_permissions.dept_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_release_permissions.dept_id IS '部门id';


--
-- Name: lf_todo; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.lf_todo (
    id bigint NOT NULL,
    node_id character varying(36) NOT NULL,
    role_id bigint,
    user_id bigint,
    dept_id bigint,
    create_time timestamp(6) without time zone,
    process_id bigint NOT NULL,
    status smallint NOT NULL,
    type character varying(100),
    todo_status smallint,
    done_status smallint,
    design_id bigint,
    todo_type character varying(100)
);


--
-- Name: TABLE lf_todo; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.lf_todo IS '待办、已办';


--
-- Name: COLUMN lf_todo.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_todo.id IS '主键';


--
-- Name: COLUMN lf_todo.node_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_todo.node_id IS '节点 id';


--
-- Name: COLUMN lf_todo.role_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_todo.role_id IS '角色 id';


--
-- Name: COLUMN lf_todo.user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_todo.user_id IS '用户id';


--
-- Name: COLUMN lf_todo.dept_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_todo.dept_id IS '部门id';


--
-- Name: COLUMN lf_todo.create_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_todo.create_time IS '创建时间';


--
-- Name: COLUMN lf_todo.process_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_todo.process_id IS '流程 id';


--
-- Name: COLUMN lf_todo.status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_todo.status IS '状态（1、待办、0、已办）';


--
-- Name: COLUMN lf_todo.type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_todo.type IS '流程类型（字典项 lf_process_type）';


--
-- Name: COLUMN lf_todo.todo_status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_todo.todo_status IS '待办状态（1、待处理 2、待阅 3、驳回）';


--
-- Name: COLUMN lf_todo.done_status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_todo.done_status IS '已办状态（这个可以行写自动处理 bean 去自定义状态）';


--
-- Name: COLUMN lf_todo.design_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_todo.design_id IS '流程图 id（这里主要是用来查询分类，不用发布 id，是因为发布有版本限制不同版本的 发布 id 是不一样的，但是类型是不变的）';


--
-- Name: COLUMN lf_todo.todo_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.lf_todo.todo_type IS '待办类型（1、任务待办 2、抄送待办 ...其他类型自定义）';


--
-- Name: oauth2_authorization; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.oauth2_authorization (
    id character varying(100) NOT NULL,
    registered_client_id character varying(100) NOT NULL,
    principal_name character varying(200) NOT NULL,
    authorization_grant_type character varying(100) NOT NULL,
    authorized_scopes character varying(1000) DEFAULT NULL::character varying,
    attributes character varying,
    state character varying(500) DEFAULT NULL::character varying,
    authorization_code_value character varying,
    authorization_code_issued_at timestamp(6) without time zone,
    authorization_code_expires_at timestamp(6) without time zone,
    authorization_code_metadata character varying,
    access_token_value character varying,
    access_token_issued_at timestamp(6) without time zone,
    access_token_expires_at timestamp(6) without time zone,
    access_token_metadata character varying,
    access_token_type character varying(100) DEFAULT NULL::character varying,
    access_token_scopes character varying(1000) DEFAULT NULL::character varying,
    oidc_id_token_value character varying,
    oidc_id_token_issued_at timestamp(6) without time zone,
    oidc_id_token_expires_at timestamp(6) without time zone,
    oidc_id_token_metadata character varying,
    refresh_token_value character varying,
    refresh_token_issued_at timestamp(6) without time zone,
    refresh_token_expires_at timestamp(6) without time zone,
    refresh_token_metadata character varying,
    user_code_value character varying,
    user_code_issued_at timestamp(6) without time zone,
    user_code_expires_at timestamp(6) without time zone,
    user_code_metadata character varying,
    device_code_value character varying,
    device_code_issued_at timestamp(6) without time zone,
    device_code_expires_at timestamp(6) without time zone,
    device_code_metadata character varying
);


--
-- Name: TABLE oauth2_authorization; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.oauth2_authorization IS '登录管理-记录各个 token 的状态，刷新 token 的在线状态 信息等';


--
-- Name: oauth2_authorization_consent; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.oauth2_authorization_consent (
    registered_client_id character varying(100) NOT NULL,
    principal_name character varying(200) NOT NULL,
    authorities character varying(1000) NOT NULL
);


--
-- Name: TABLE oauth2_authorization_consent; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.oauth2_authorization_consent IS 'oauth2 授权管理表';


--
-- Name: oauth2_registered_client; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.oauth2_registered_client (
    id character varying(100) NOT NULL,
    client_id character varying(100) NOT NULL,
    client_id_issued_at timestamp(6) without time zone NOT NULL,
    client_secret character varying(200),
    client_secret_expires_at timestamp(6) without time zone,
    client_name character varying(200) NOT NULL,
    client_authentication_methods character varying(1000) NOT NULL,
    authorization_grant_types character varying(1000) NOT NULL,
    redirect_uris character varying(1000),
    scopes character varying(1000) NOT NULL,
    client_settings character varying(2000) NOT NULL,
    token_settings character varying(2000) NOT NULL,
    post_logout_redirect_uris character varying(1000)
);


--
-- Name: TABLE oauth2_registered_client; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.oauth2_registered_client IS 'oauth2 客户端表';


--
-- Name: scheduled_log; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.scheduled_log (
    id bigint NOT NULL,
    tenant_id character varying(34),
    task_key character varying(64) NOT NULL,
    description character varying(255) NOT NULL,
    params text,
    message text,
    status smallint NOT NULL,
    exception_info text,
    start_time timestamp(6) without time zone NOT NULL,
    stop_time timestamp(6) without time zone NOT NULL,
    update_time timestamp(6) without time zone,
    uni_key character varying(64)
);


--
-- Name: TABLE scheduled_log; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.scheduled_log IS '调度日志';


--
-- Name: COLUMN scheduled_log.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.scheduled_log.id IS '主键';


--
-- Name: COLUMN scheduled_log.tenant_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.scheduled_log.tenant_id IS '租户id';


--
-- Name: COLUMN scheduled_log.task_key; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.scheduled_log.task_key IS '任务键';


--
-- Name: COLUMN scheduled_log.description; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.scheduled_log.description IS '任务描述';


--
-- Name: COLUMN scheduled_log.params; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.scheduled_log.params IS '任务启动参数';


--
-- Name: COLUMN scheduled_log.message; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.scheduled_log.message IS '日志信息';


--
-- Name: COLUMN scheduled_log.status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.scheduled_log.status IS '状态(1 正常 0 失败)';


--
-- Name: COLUMN scheduled_log.exception_info; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.scheduled_log.exception_info IS '异常信息';


--
-- Name: COLUMN scheduled_log.start_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.scheduled_log.start_time IS '任务开始执行时间';


--
-- Name: COLUMN scheduled_log.stop_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.scheduled_log.stop_time IS '任务结束执行时间';


--
-- Name: COLUMN scheduled_log.update_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.scheduled_log.update_time IS '修改时间';


--
-- Name: COLUMN scheduled_log.uni_key; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.scheduled_log.uni_key IS '唯一键';


--
-- Name: scheduled_log_centralized; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.scheduled_log_centralized (
    id bigint NOT NULL,
    success_time timestamp(6) without time zone,
    run_id character varying(255),
    module_name character varying(255),
    method_name character varying(255),
    status character varying(255),
    log text,
    insert_time timestamp(6) without time zone,
    parent_run_id character varying(255),
    execution_time bigint
);


--
-- Name: TABLE scheduled_log_centralized; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.scheduled_log_centralized IS '定时任务控制台日志管理';


--
-- Name: COLUMN scheduled_log_centralized.success_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.scheduled_log_centralized.success_time IS '生成日志时间';


--
-- Name: COLUMN scheduled_log_centralized.run_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.scheduled_log_centralized.run_id IS '本次运行id';


--
-- Name: COLUMN scheduled_log_centralized.module_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.scheduled_log_centralized.module_name IS '模块名称';


--
-- Name: COLUMN scheduled_log_centralized.method_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.scheduled_log_centralized.method_name IS '方法名称';


--
-- Name: COLUMN scheduled_log_centralized.status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.scheduled_log_centralized.status IS '是否成功';


--
-- Name: COLUMN scheduled_log_centralized.log; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.scheduled_log_centralized.log IS '日志内容';


--
-- Name: COLUMN scheduled_log_centralized.insert_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.scheduled_log_centralized.insert_time IS '插入时间';


--
-- Name: COLUMN scheduled_log_centralized.parent_run_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.scheduled_log_centralized.parent_run_id IS '父级调用runId';


--
-- Name: COLUMN scheduled_log_centralized.execution_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.scheduled_log_centralized.execution_time IS '执行耗时（毫秒）';


--
-- Name: scheduled_task; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.scheduled_task (
    id bigint NOT NULL,
    create_user bigint,
    create_time timestamp(6) without time zone,
    update_user bigint,
    update_time timestamp(6) without time zone,
    is_deleted smallint,
    tenant_id character varying(34),
    unique_key bigint,
    task_key character varying(64) NOT NULL,
    description character varying(255) NOT NULL,
    cron character varying(32) NOT NULL,
    auto_start smallint NOT NULL,
    sort integer NOT NULL,
    params text
);


--
-- Name: TABLE scheduled_task; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.scheduled_task IS '调度任务';


--
-- Name: COLUMN scheduled_task.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.scheduled_task.id IS '主键';


--
-- Name: COLUMN scheduled_task.create_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.scheduled_task.create_user IS '创建人';


--
-- Name: COLUMN scheduled_task.create_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.scheduled_task.create_time IS '创建时间';


--
-- Name: COLUMN scheduled_task.update_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.scheduled_task.update_user IS '修改人';


--
-- Name: COLUMN scheduled_task.update_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.scheduled_task.update_time IS '修改时间';


--
-- Name: COLUMN scheduled_task.is_deleted; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.scheduled_task.is_deleted IS '是否已删除';


--
-- Name: COLUMN scheduled_task.tenant_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.scheduled_task.tenant_id IS '租户id';


--
-- Name: COLUMN scheduled_task.unique_key; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.scheduled_task.unique_key IS '逻辑唯一键';


--
-- Name: COLUMN scheduled_task.task_key; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.scheduled_task.task_key IS '任务键';


--
-- Name: COLUMN scheduled_task.description; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.scheduled_task.description IS '任务描述';


--
-- Name: COLUMN scheduled_task.cron; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.scheduled_task.cron IS 'cron 表达式';


--
-- Name: COLUMN scheduled_task.auto_start; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.scheduled_task.auto_start IS '是否自动启动(1 是 0 否)';


--
-- Name: COLUMN scheduled_task.sort; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.scheduled_task.sort IS '排序';


--
-- Name: COLUMN scheduled_task.params; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.scheduled_task.params IS '任务启动参数';


--
-- Name: sys_dept; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sys_dept (
    id bigint NOT NULL,
    create_user bigint NOT NULL,
    create_time timestamp(6) without time zone NOT NULL,
    update_user bigint,
    update_time timestamp(6) without time zone,
    is_deleted smallint NOT NULL,
    tenant_id character varying(34) NOT NULL,
    unique_key bigint DEFAULT 0,
    name character varying(64) NOT NULL,
    sort integer,
    remark character varying(255),
    full_name character varying(100),
    code character varying(100) NOT NULL,
    pid bigint,
    pid_all character varying(1000),
    type character varying(100)
);


--
-- Name: TABLE sys_dept; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.sys_dept IS '部门';


--
-- Name: COLUMN sys_dept.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dept.id IS '主键';


--
-- Name: COLUMN sys_dept.create_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dept.create_user IS '创建人';


--
-- Name: COLUMN sys_dept.create_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dept.create_time IS '创建时间';


--
-- Name: COLUMN sys_dept.update_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dept.update_user IS '修改人';


--
-- Name: COLUMN sys_dept.update_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dept.update_time IS '修改时间';


--
-- Name: COLUMN sys_dept.is_deleted; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dept.is_deleted IS '是否已删除';


--
-- Name: COLUMN sys_dept.tenant_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dept.tenant_id IS '租户id';


--
-- Name: COLUMN sys_dept.unique_key; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dept.unique_key IS '逻辑唯一键';


--
-- Name: COLUMN sys_dept.name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dept.name IS '部门名';


--
-- Name: COLUMN sys_dept.sort; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dept.sort IS '排序';


--
-- Name: COLUMN sys_dept.remark; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dept.remark IS '备注';


--
-- Name: COLUMN sys_dept.full_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dept.full_name IS '全称';


--
-- Name: COLUMN sys_dept.code; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dept.code IS '部门，组织机构代码';


--
-- Name: COLUMN sys_dept.pid; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dept.pid IS '父 id';


--
-- Name: COLUMN sys_dept.pid_all; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dept.pid_all IS '所有的父 id（可以多级）';


--
-- Name: COLUMN sys_dept.type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dept.type IS '部门类型';


--
-- Name: sys_dict; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sys_dict (
    id bigint NOT NULL,
    create_user bigint,
    create_time timestamp(6) without time zone,
    update_user bigint,
    update_time timestamp(6) without time zone,
    is_deleted smallint,
    dict_code character varying(128) NOT NULL,
    dict_key character varying(128) NOT NULL,
    dict_val character varying(128) NOT NULL,
    status smallint NOT NULL,
    remark character varying(255),
    sort integer,
    css_class character varying(128),
    status_class character varying(128),
    unique_key bigint
);


--
-- Name: TABLE sys_dict; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.sys_dict IS '字典';


--
-- Name: COLUMN sys_dict.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dict.id IS '主键';


--
-- Name: COLUMN sys_dict.create_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dict.create_user IS '创建人';


--
-- Name: COLUMN sys_dict.create_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dict.create_time IS '创建时间';


--
-- Name: COLUMN sys_dict.update_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dict.update_user IS '修改人';


--
-- Name: COLUMN sys_dict.update_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dict.update_time IS '修改时间';


--
-- Name: COLUMN sys_dict.is_deleted; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dict.is_deleted IS '是否已删除';


--
-- Name: COLUMN sys_dict.dict_code; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dict.dict_code IS '类型';


--
-- Name: COLUMN sys_dict.dict_key; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dict.dict_key IS '键 例：1';


--
-- Name: COLUMN sys_dict.dict_val; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dict.dict_val IS '值 例：男';


--
-- Name: COLUMN sys_dict.status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dict.status IS '是否可用 1可用、0不可用';


--
-- Name: COLUMN sys_dict.remark; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dict.remark IS '备注';


--
-- Name: COLUMN sys_dict.sort; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dict.sort IS '排序';


--
-- Name: COLUMN sys_dict.css_class; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dict.css_class IS '样式名';


--
-- Name: COLUMN sys_dict.status_class; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dict.status_class IS '状态类型';


--
-- Name: COLUMN sys_dict.unique_key; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dict.unique_key IS '逻辑唯一键';


--
-- Name: sys_dict_type; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sys_dict_type (
    id bigint NOT NULL,
    create_user bigint,
    create_time timestamp(6) without time zone,
    update_user bigint,
    update_time timestamp(6) without time zone,
    is_deleted smallint,
    title character varying(128) NOT NULL,
    dict_code character varying(128) NOT NULL,
    status smallint NOT NULL,
    remark character varying(255),
    unique_key bigint
);


--
-- Name: TABLE sys_dict_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.sys_dict_type IS '字段类型';


--
-- Name: COLUMN sys_dict_type.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dict_type.id IS '主键';


--
-- Name: COLUMN sys_dict_type.create_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dict_type.create_user IS '创建人';


--
-- Name: COLUMN sys_dict_type.create_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dict_type.create_time IS '创建时间';


--
-- Name: COLUMN sys_dict_type.update_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dict_type.update_user IS '修改人';


--
-- Name: COLUMN sys_dict_type.update_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dict_type.update_time IS '修改时间';


--
-- Name: COLUMN sys_dict_type.is_deleted; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dict_type.is_deleted IS '是否已删除';


--
-- Name: COLUMN sys_dict_type.title; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dict_type.title IS '标题';


--
-- Name: COLUMN sys_dict_type.dict_code; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dict_type.dict_code IS '代码';


--
-- Name: COLUMN sys_dict_type.status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dict_type.status IS '是否可用 1可用、0不可用';


--
-- Name: COLUMN sys_dict_type.remark; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dict_type.remark IS '备注';


--
-- Name: COLUMN sys_dict_type.unique_key; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_dict_type.unique_key IS '逻辑唯一键';


--
-- Name: sys_file; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sys_file (
    id bigint NOT NULL,
    path character varying(1000) NOT NULL,
    upload_time timestamp(6) without time zone NOT NULL,
    upload_user bigint,
    update_time timestamp(6) without time zone NOT NULL,
    linked smallint NOT NULL,
    linked_table character varying(100),
    linked_table_id bigint,
    is_deleted smallint NOT NULL,
    manage_type character varying(50) NOT NULL,
    file_type character varying(255),
    update_user bigint,
    tenant_id character varying(34)
);


--
-- Name: TABLE sys_file; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.sys_file IS '文件管理';


--
-- Name: COLUMN sys_file.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_file.id IS '主键';


--
-- Name: COLUMN sys_file.path; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_file.path IS '文件名（路径）';


--
-- Name: COLUMN sys_file.upload_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_file.upload_time IS '上传时间';


--
-- Name: COLUMN sys_file.upload_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_file.upload_user IS '上传人';


--
-- Name: COLUMN sys_file.update_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_file.update_time IS '更新时间';


--
-- Name: COLUMN sys_file.linked; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_file.linked IS '是否在使用中';


--
-- Name: COLUMN sys_file.linked_table; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_file.linked_table IS '关联的表';


--
-- Name: COLUMN sys_file.linked_table_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_file.linked_table_id IS '关联的表的 id';


--
-- Name: COLUMN sys_file.is_deleted; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_file.is_deleted IS '是否已删除';


--
-- Name: COLUMN sys_file.manage_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_file.manage_type IS '文件管理服务器类型（local,oss,fdfs,minio）';


--
-- Name: COLUMN sys_file.file_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_file.file_type IS '文件类型';


--
-- Name: COLUMN sys_file.update_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_file.update_user IS '更新人';


--
-- Name: COLUMN sys_file.tenant_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_file.tenant_id IS '租户id';


--
-- Name: sys_history_record; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sys_history_record (
    id bigint NOT NULL,
    create_user bigint,
    create_time timestamp(6) without time zone,
    table_name character varying(100),
    primary_key character varying(32),
    json_data json,
    operate_type smallint,
    primary_value character varying(50)
);


--
-- Name: TABLE sys_history_record; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.sys_history_record IS '历史记录表';


--
-- Name: COLUMN sys_history_record.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_history_record.id IS '主键id';


--
-- Name: COLUMN sys_history_record.create_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_history_record.create_user IS '创建人';


--
-- Name: COLUMN sys_history_record.create_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_history_record.create_time IS '创建时间';


--
-- Name: COLUMN sys_history_record.table_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_history_record.table_name IS '表名';


--
-- Name: COLUMN sys_history_record.primary_key; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_history_record.primary_key IS '主键名';


--
-- Name: COLUMN sys_history_record.json_data; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_history_record.json_data IS '历史记录（JSON）';


--
-- Name: COLUMN sys_history_record.operate_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_history_record.operate_type IS '操作类型（修改2，删除3）';


--
-- Name: COLUMN sys_history_record.primary_value; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_history_record.primary_value IS '主键值';


--
-- Name: sys_menu; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sys_menu (
    id bigint NOT NULL,
    name character varying(64) NOT NULL,
    parent_id bigint,
    always_show smallint,
    props character varying(500),
    sort integer,
    route_name character varying(32),
    route_path character varying(255),
    component character varying(255),
    redirect character varying(255),
    is_cache smallint,
    menu_type character(1),
    hidden smallint,
    status smallint,
    icon character varying(100),
    is_blank smallint,
    create_user bigint,
    create_time timestamp(6) without time zone,
    update_user bigint,
    update_time timestamp(6) without time zone,
    is_deleted smallint
);


--
-- Name: TABLE sys_menu; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.sys_menu IS '菜单表';


--
-- Name: COLUMN sys_menu.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_menu.id IS '主键id';


--
-- Name: COLUMN sys_menu.name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_menu.name IS '菜单名';


--
-- Name: COLUMN sys_menu.parent_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_menu.parent_id IS '父级菜单';


--
-- Name: COLUMN sys_menu.always_show; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_menu.always_show IS '是否收缩子菜单（当所有子菜单只有一个时，1、收缩，0不收缩）';


--
-- Name: COLUMN sys_menu.props; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_menu.props IS '路由参数,JSON 字符串';


--
-- Name: COLUMN sys_menu.sort; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_menu.sort IS '排序';


--
-- Name: COLUMN sys_menu.route_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_menu.route_name IS '路由名';


--
-- Name: COLUMN sys_menu.route_path; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_menu.route_path IS '路由路径';


--
-- Name: COLUMN sys_menu.component; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_menu.component IS '组件路径';


--
-- Name: COLUMN sys_menu.redirect; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_menu.redirect IS '外链地址';


--
-- Name: COLUMN sys_menu.is_cache; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_menu.is_cache IS '是否缓存（1缓存 0不缓存）';


--
-- Name: COLUMN sys_menu.menu_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_menu.menu_type IS '菜单类型（M目录 C菜单 L外部连接）';


--
-- Name: COLUMN sys_menu.hidden; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_menu.hidden IS '菜单状态（0显示 1隐藏）';


--
-- Name: COLUMN sys_menu.status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_menu.status IS '菜单状态（1正常 0停用）';


--
-- Name: COLUMN sys_menu.icon; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_menu.icon IS '菜单图标';


--
-- Name: COLUMN sys_menu.is_blank; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_menu.is_blank IS '是否新开窗口 1 是 0 否';


--
-- Name: COLUMN sys_menu.create_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_menu.create_user IS '创建人';


--
-- Name: COLUMN sys_menu.create_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_menu.create_time IS '创建时间';


--
-- Name: COLUMN sys_menu.update_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_menu.update_user IS '修改人';


--
-- Name: COLUMN sys_menu.update_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_menu.update_time IS '修改时间';


--
-- Name: COLUMN sys_menu.is_deleted; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_menu.is_deleted IS '是否已删除';


--
-- Name: sys_notice; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sys_notice (
    id bigint NOT NULL,
    create_user bigint,
    create_time timestamp(6) without time zone,
    update_user bigint,
    update_time timestamp(6) without time zone,
    is_deleted smallint,
    title character varying(100) NOT NULL,
    message text NOT NULL,
    level character varying(100),
    positive smallint NOT NULL,
    data jsonb,
    topic character varying(100),
    sub_type character varying(100),
    from_user bigint,
    from_user_name character varying(255),
    from_user_avatar character varying(255)
);


--
-- Name: TABLE sys_notice; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.sys_notice IS '消息通知';


--
-- Name: COLUMN sys_notice.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_notice.id IS '主键id';


--
-- Name: COLUMN sys_notice.create_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_notice.create_user IS '创建人';


--
-- Name: COLUMN sys_notice.create_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_notice.create_time IS '创建时间';


--
-- Name: COLUMN sys_notice.update_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_notice.update_user IS '修改人';


--
-- Name: COLUMN sys_notice.update_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_notice.update_time IS '修改时间';


--
-- Name: COLUMN sys_notice.is_deleted; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_notice.is_deleted IS '是否已删除';


--
-- Name: COLUMN sys_notice.title; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_notice.title IS '标题';


--
-- Name: COLUMN sys_notice.message; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_notice.message IS '通知消息';


--
-- Name: COLUMN sys_notice.level; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_notice.level IS '级别(字典 notice_level)';


--
-- Name: COLUMN sys_notice.positive; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_notice.positive IS '是否是确定指定的通知(1是 0 否)';


--
-- Name: COLUMN sys_notice.data; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_notice.data IS '通知数据';


--
-- Name: COLUMN sys_notice.topic; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_notice.topic IS '通知类型（订阅主题）';


--
-- Name: COLUMN sys_notice.sub_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_notice.sub_type IS '子类型';


--
-- Name: COLUMN sys_notice.from_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_notice.from_user IS '发送人';


--
-- Name: COLUMN sys_notice.from_user_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_notice.from_user_name IS '发送人名称';


--
-- Name: COLUMN sys_notice.from_user_avatar; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_notice.from_user_avatar IS '发送人头像';


--
-- Name: sys_notice_user; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sys_notice_user (
    notice_id bigint NOT NULL,
    related_id bigint NOT NULL,
    notice_type character varying(100) NOT NULL,
    status smallint NOT NULL
);


--
-- Name: TABLE sys_notice_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.sys_notice_user IS '通知用户关联表
删除消息通知，只能是把 status 指定为 0 ，因为还有其他类型的消息通知，直接删除是不行的';


--
-- Name: COLUMN sys_notice_user.notice_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_notice_user.notice_id IS '通知 id';


--
-- Name: COLUMN sys_notice_user.related_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_notice_user.related_id IS '用于关联的 id，可能是用户，角色，租户 等 id';


--
-- Name: COLUMN sys_notice_user.notice_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_notice_user.notice_type IS '通知类型(字典 notice_type)1是用户，其他的不管';


--
-- Name: COLUMN sys_notice_user.status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_notice_user.status IS '状态(0不可见 1 已读 2待办)';


--
-- Name: sys_oauth2_client; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sys_oauth2_client (
    id bigint NOT NULL,
    create_user bigint,
    create_time timestamp(6) without time zone,
    update_user bigint,
    update_time timestamp(6) without time zone,
    is_deleted smallint,
    client_id character varying(100) NOT NULL,
    client_secret character varying(200) NOT NULL,
    resource_ids character varying(500),
    scope character varying(200),
    authorized_grant_types character varying(200) NOT NULL,
    web_server_redirect_uri character varying(1000),
    authorities character varying(2000),
    access_token_validity integer,
    refresh_token_validity integer,
    additional_information character varying(255),
    auto_approve character varying(10),
    unique_key bigint,
    client_name character varying(200) NOT NULL
);


--
-- Name: TABLE sys_oauth2_client; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.sys_oauth2_client IS '客户端';


--
-- Name: COLUMN sys_oauth2_client.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_oauth2_client.id IS '主键id';


--
-- Name: COLUMN sys_oauth2_client.create_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_oauth2_client.create_user IS '创建人';


--
-- Name: COLUMN sys_oauth2_client.create_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_oauth2_client.create_time IS '创建时间';


--
-- Name: COLUMN sys_oauth2_client.update_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_oauth2_client.update_user IS '修改人';


--
-- Name: COLUMN sys_oauth2_client.update_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_oauth2_client.update_time IS '修改时间';


--
-- Name: COLUMN sys_oauth2_client.is_deleted; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_oauth2_client.is_deleted IS '是否已删除';


--
-- Name: COLUMN sys_oauth2_client.client_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_oauth2_client.client_id IS '客户端 id';


--
-- Name: COLUMN sys_oauth2_client.client_secret; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_oauth2_client.client_secret IS '客户端密钥';


--
-- Name: COLUMN sys_oauth2_client.resource_ids; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_oauth2_client.resource_ids IS '资源id列表';


--
-- Name: COLUMN sys_oauth2_client.scope; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_oauth2_client.scope IS '域逗号隔开';


--
-- Name: COLUMN sys_oauth2_client.authorized_grant_types; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_oauth2_client.authorized_grant_types IS '授权模式';


--
-- Name: COLUMN sys_oauth2_client.web_server_redirect_uri; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_oauth2_client.web_server_redirect_uri IS '回调地址';


--
-- Name: COLUMN sys_oauth2_client.authorities; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_oauth2_client.authorities IS '权限列表';


--
-- Name: COLUMN sys_oauth2_client.access_token_validity; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_oauth2_client.access_token_validity IS '认证令牌时效';


--
-- Name: COLUMN sys_oauth2_client.refresh_token_validity; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_oauth2_client.refresh_token_validity IS '刷新令牌时效';


--
-- Name: COLUMN sys_oauth2_client.additional_information; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_oauth2_client.additional_information IS '扩展信息';


--
-- Name: COLUMN sys_oauth2_client.auto_approve; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_oauth2_client.auto_approve IS '是否自动放行';


--
-- Name: COLUMN sys_oauth2_client.unique_key; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_oauth2_client.unique_key IS '逻辑唯一键';


--
-- Name: COLUMN sys_oauth2_client.client_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_oauth2_client.client_name IS '客户端名,可以描述客户端信息';


--
-- Name: sys_params; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sys_params (
    id bigint NOT NULL,
    create_user bigint,
    create_time timestamp(6) without time zone,
    update_user bigint,
    update_time timestamp(6) without time zone,
    is_deleted smallint,
    type character varying(128),
    title character varying(128),
    params_key character varying(128),
    params_val character varying(128),
    status smallint,
    remark character varying(255),
    unique_key bigint
);


--
-- Name: TABLE sys_params; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.sys_params IS '系统参数';


--
-- Name: COLUMN sys_params.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_params.id IS '主键';


--
-- Name: COLUMN sys_params.create_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_params.create_user IS '创建人';


--
-- Name: COLUMN sys_params.create_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_params.create_time IS '创建时间';


--
-- Name: COLUMN sys_params.update_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_params.update_user IS '修改人';


--
-- Name: COLUMN sys_params.update_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_params.update_time IS '修改时间';


--
-- Name: COLUMN sys_params.is_deleted; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_params.is_deleted IS '是否已删除';


--
-- Name: COLUMN sys_params.type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_params.type IS '类型（字典-系统参数类型）';


--
-- Name: COLUMN sys_params.title; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_params.title IS '标题：系统标题';


--
-- Name: COLUMN sys_params.params_key; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_params.params_key IS '键 例：title';


--
-- Name: COLUMN sys_params.params_val; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_params.params_val IS '值 例：冠宣';


--
-- Name: COLUMN sys_params.status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_params.status IS '是否可用 1可用、0不可用';


--
-- Name: COLUMN sys_params.remark; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_params.remark IS '备注';


--
-- Name: COLUMN sys_params.unique_key; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_params.unique_key IS '逻辑唯一键';


--
-- Name: sys_permission; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sys_permission (
    id bigint NOT NULL,
    group_id bigint,
    name character varying(64) NOT NULL,
    menu_id bigint,
    url_perm character varying(128) NOT NULL,
    btn_perm character varying(64),
    create_user bigint,
    create_time timestamp(6) without time zone,
    update_user bigint,
    update_time timestamp(6) without time zone
);


--
-- Name: TABLE sys_permission; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.sys_permission IS '权限管理表';


--
-- Name: COLUMN sys_permission.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_permission.id IS '主键id';


--
-- Name: COLUMN sys_permission.group_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_permission.group_id IS '分组';


--
-- Name: COLUMN sys_permission.name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_permission.name IS '权限名';


--
-- Name: COLUMN sys_permission.menu_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_permission.menu_id IS '菜单id';


--
-- Name: COLUMN sys_permission.url_perm; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_permission.url_perm IS 'url 权限';


--
-- Name: COLUMN sys_permission.btn_perm; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_permission.btn_perm IS '按钮权限';


--
-- Name: COLUMN sys_permission.create_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_permission.create_user IS '创建人';


--
-- Name: COLUMN sys_permission.create_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_permission.create_time IS '创建时间';


--
-- Name: COLUMN sys_permission.update_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_permission.update_user IS '修改人';


--
-- Name: COLUMN sys_permission.update_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_permission.update_time IS '修改时间';


--
-- Name: sys_permission_group; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sys_permission_group (
    id bigint NOT NULL,
    name character varying(64) NOT NULL,
    create_user bigint,
    create_time timestamp(6) without time zone,
    update_user bigint,
    update_time timestamp(6) without time zone
);


--
-- Name: TABLE sys_permission_group; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.sys_permission_group IS '权限分组';


--
-- Name: COLUMN sys_permission_group.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_permission_group.id IS '主键id';


--
-- Name: COLUMN sys_permission_group.name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_permission_group.name IS '组名';


--
-- Name: COLUMN sys_permission_group.create_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_permission_group.create_user IS '创建人';


--
-- Name: COLUMN sys_permission_group.create_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_permission_group.create_time IS '创建时间';


--
-- Name: COLUMN sys_permission_group.update_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_permission_group.update_user IS '修改人';


--
-- Name: COLUMN sys_permission_group.update_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_permission_group.update_time IS '修改时间';


--
-- Name: sys_role; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sys_role (
    id bigint NOT NULL,
    name character varying(64) NOT NULL,
    code character varying(32) NOT NULL,
    sort integer,
    status smallint NOT NULL,
    create_user bigint,
    create_time timestamp(6) without time zone,
    update_user bigint,
    update_time timestamp(6) without time zone,
    is_deleted smallint,
    tenant_id character varying(34),
    unique_key bigint
);


--
-- Name: TABLE sys_role; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.sys_role IS '角色';


--
-- Name: COLUMN sys_role.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_role.id IS '主键';


--
-- Name: COLUMN sys_role.name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_role.name IS '角色名';


--
-- Name: COLUMN sys_role.code; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_role.code IS '角色代码';


--
-- Name: COLUMN sys_role.sort; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_role.sort IS '排序';


--
-- Name: COLUMN sys_role.status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_role.status IS '状态(1 有效 0 无效  2 冻结)';


--
-- Name: COLUMN sys_role.create_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_role.create_user IS '创建人';


--
-- Name: COLUMN sys_role.create_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_role.create_time IS '创建时间';


--
-- Name: COLUMN sys_role.update_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_role.update_user IS '修改人';


--
-- Name: COLUMN sys_role.update_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_role.update_time IS '修改时间';


--
-- Name: COLUMN sys_role.is_deleted; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_role.is_deleted IS '是否已删除';


--
-- Name: COLUMN sys_role.tenant_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_role.tenant_id IS '租户id';


--
-- Name: COLUMN sys_role.unique_key; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_role.unique_key IS '逻辑唯一键';


--
-- Name: sys_role_dept; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sys_role_dept (
    id bigint NOT NULL,
    role_id bigint NOT NULL,
    dept_id bigint NOT NULL
);


--
-- Name: TABLE sys_role_dept; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.sys_role_dept IS '角色部门关联表，可以知道角色有多少部门，也可以知道部门有多少角色';


--
-- Name: COLUMN sys_role_dept.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_role_dept.id IS '主键';


--
-- Name: COLUMN sys_role_dept.role_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_role_dept.role_id IS '角色 id';


--
-- Name: COLUMN sys_role_dept.dept_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_role_dept.dept_id IS '部门 id';


--
-- Name: sys_role_menu; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sys_role_menu (
    role_id bigint NOT NULL,
    menu_id bigint NOT NULL,
    checked smallint
);


--
-- Name: TABLE sys_role_menu; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.sys_role_menu IS '角色菜单关联表';


--
-- Name: COLUMN sys_role_menu.role_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_role_menu.role_id IS '角色id';


--
-- Name: COLUMN sys_role_menu.menu_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_role_menu.menu_id IS '菜单id';


--
-- Name: COLUMN sys_role_menu.checked; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_role_menu.checked IS '是否选中，因为有上下级关系，这里要确定是否是选中的，没选中的说明是上级（半选/全选）';


--
-- Name: sys_role_permission; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sys_role_permission (
    role_id bigint NOT NULL,
    permission_id bigint NOT NULL
);


--
-- Name: TABLE sys_role_permission; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.sys_role_permission IS '角色权限关联表';


--
-- Name: COLUMN sys_role_permission.role_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_role_permission.role_id IS '角色id';


--
-- Name: COLUMN sys_role_permission.permission_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_role_permission.permission_id IS '权限id';


--
-- Name: sys_tenant; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sys_tenant (
    id bigint NOT NULL,
    tenant_id character varying(34) NOT NULL,
    tenant_name character varying(50) NOT NULL,
    tenant_manager character varying(100) NOT NULL,
    create_user bigint,
    create_time timestamp(6) without time zone,
    update_user bigint,
    update_time timestamp(6) without time zone,
    is_deleted smallint,
    unique_key numeric(20,0),
    icon character varying(255),
    remark character varying(255),
    status smallint NOT NULL,
    sort integer
);


--
-- Name: TABLE sys_tenant; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.sys_tenant IS '租户表';


--
-- Name: COLUMN sys_tenant.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_tenant.id IS '主键 id';


--
-- Name: COLUMN sys_tenant.tenant_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_tenant.tenant_id IS '租户 id';


--
-- Name: COLUMN sys_tenant.tenant_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_tenant.tenant_name IS '租户名';


--
-- Name: COLUMN sys_tenant.tenant_manager; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_tenant.tenant_manager IS '租户管理员';


--
-- Name: COLUMN sys_tenant.create_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_tenant.create_user IS '创建人';


--
-- Name: COLUMN sys_tenant.create_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_tenant.create_time IS '创建时间';


--
-- Name: COLUMN sys_tenant.update_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_tenant.update_user IS '修改人';


--
-- Name: COLUMN sys_tenant.update_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_tenant.update_time IS '修改时间';


--
-- Name: COLUMN sys_tenant.is_deleted; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_tenant.is_deleted IS '是否已删除';


--
-- Name: COLUMN sys_tenant.unique_key; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_tenant.unique_key IS '逻辑唯一键';


--
-- Name: COLUMN sys_tenant.icon; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_tenant.icon IS '图标';


--
-- Name: COLUMN sys_tenant.remark; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_tenant.remark IS '备注';


--
-- Name: COLUMN sys_tenant.status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_tenant.status IS '状态（1 启动 0 禁用）';


--
-- Name: COLUMN sys_tenant.sort; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_tenant.sort IS '排序';


--
-- Name: sys_user; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sys_user (
    id bigint NOT NULL,
    username character varying(64) NOT NULL,
    real_name character varying(64),
    nickname character varying(64) NOT NULL,
    gender character varying(32) NOT NULL,
    password character varying(1000) NOT NULL,
    avatar character varying(255),
    phone character varying(32),
    email character varying(255),
    user_type character varying(2),
    login_ip character varying(128),
    login_date timestamp(6) without time zone,
    status smallint NOT NULL,
    create_user bigint,
    create_time timestamp(6) without time zone,
    update_user bigint,
    update_time timestamp(6) without time zone,
    is_deleted smallint,
    openid character varying(50),
    unique_key numeric(20,0),
    new_col character varying(100),
    passwd_time timestamp(6) without time zone
);


--
-- Name: TABLE sys_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.sys_user IS '用户';


--
-- Name: COLUMN sys_user.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user.id IS '主键id';


--
-- Name: COLUMN sys_user.username; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user.username IS '登录用户名';


--
-- Name: COLUMN sys_user.real_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user.real_name IS '真实姓名';


--
-- Name: COLUMN sys_user.nickname; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user.nickname IS '昵称';


--
-- Name: COLUMN sys_user.gender; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user.gender IS '性别';


--
-- Name: COLUMN sys_user.password; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user.password IS '密码';


--
-- Name: COLUMN sys_user.avatar; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user.avatar IS '头像';


--
-- Name: COLUMN sys_user.phone; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user.phone IS '电话';


--
-- Name: COLUMN sys_user.email; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user.email IS '邮箱';


--
-- Name: COLUMN sys_user.user_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user.user_type IS '用户类型（00系统用户）';


--
-- Name: COLUMN sys_user.login_ip; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user.login_ip IS '最后登录IP';


--
-- Name: COLUMN sys_user.login_date; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user.login_date IS '最后登录时间';


--
-- Name: COLUMN sys_user.status; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user.status IS '状态(1 有效 0 无效  2 冻结)';


--
-- Name: COLUMN sys_user.create_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user.create_user IS '创建人';


--
-- Name: COLUMN sys_user.create_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user.create_time IS '创建时间';


--
-- Name: COLUMN sys_user.update_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user.update_user IS '修改人';


--
-- Name: COLUMN sys_user.update_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user.update_time IS '修改时间';


--
-- Name: COLUMN sys_user.is_deleted; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user.is_deleted IS '是否已删除';


--
-- Name: COLUMN sys_user.openid; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user.openid IS '微信小程序 openid';


--
-- Name: COLUMN sys_user.unique_key; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user.unique_key IS '逻辑唯一键';


--
-- Name: COLUMN sys_user.new_col; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user.new_col IS '新字段';


--
-- Name: COLUMN sys_user.passwd_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user.passwd_time IS '密码更新时间';


--
-- Name: sys_user_dept; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sys_user_dept (
    id bigint NOT NULL,
    user_id bigint NOT NULL,
    dept_id bigint NOT NULL
);


--
-- Name: TABLE sys_user_dept; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.sys_user_dept IS '用户部门关联表，可以知道用户有多少部门，也可以知道部门有多少用户';


--
-- Name: COLUMN sys_user_dept.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user_dept.id IS '主键';


--
-- Name: COLUMN sys_user_dept.user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user_dept.user_id IS '用户 id';


--
-- Name: COLUMN sys_user_dept.dept_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user_dept.dept_id IS '部门 id';


--
-- Name: sys_user_online; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sys_user_online (
    id bigint NOT NULL,
    jti character varying(50) NOT NULL,
    ip character varying(20),
    client_id character varying(100) NOT NULL,
    user_name character varying(255),
    login_time timestamp(6) without time zone NOT NULL,
    exp bigint NOT NULL,
    exp_time timestamp(6) without time zone,
    user_id bigint,
    create_user bigint,
    create_time timestamp(6) without time zone,
    update_user bigint,
    update_time timestamp(6) without time zone,
    tenant_id character varying(34),
    auth_method character varying(100),
    access_token_value character varying
);


--
-- Name: TABLE sys_user_online; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.sys_user_online IS '在线用户';


--
-- Name: COLUMN sys_user_online.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user_online.id IS '主键';


--
-- Name: COLUMN sys_user_online.jti; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user_online.jti IS 'jwt token id';


--
-- Name: COLUMN sys_user_online.ip; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user_online.ip IS 'ip 地址';


--
-- Name: COLUMN sys_user_online.client_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user_online.client_id IS '客户端 id';


--
-- Name: COLUMN sys_user_online.user_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user_online.user_name IS '用户名';


--
-- Name: COLUMN sys_user_online.login_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user_online.login_time IS '登录时间';


--
-- Name: COLUMN sys_user_online.exp; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user_online.exp IS '超时时间';


--
-- Name: COLUMN sys_user_online.exp_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user_online.exp_time IS '在什么时候超时';


--
-- Name: COLUMN sys_user_online.user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user_online.user_id IS '用户 id';


--
-- Name: COLUMN sys_user_online.create_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user_online.create_user IS '创建人';


--
-- Name: COLUMN sys_user_online.create_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user_online.create_time IS '创建时间';


--
-- Name: COLUMN sys_user_online.update_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user_online.update_user IS '修改人';


--
-- Name: COLUMN sys_user_online.update_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user_online.update_time IS '修改时间';


--
-- Name: COLUMN sys_user_online.tenant_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user_online.tenant_id IS '租户id';


--
-- Name: COLUMN sys_user_online.auth_method; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user_online.auth_method IS '认证方式';


--
-- Name: COLUMN sys_user_online.access_token_value; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user_online.access_token_value IS '访问的 token 值';


--
-- Name: sys_user_role; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sys_user_role (
    user_id bigint NOT NULL,
    role_id bigint NOT NULL
);


--
-- Name: TABLE sys_user_role; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.sys_user_role IS '用户角色关联表';


--
-- Name: COLUMN sys_user_role.user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user_role.user_id IS '用户id';


--
-- Name: COLUMN sys_user_role.role_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user_role.role_id IS '角色id';


--
-- Name: sys_user_tenant; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.sys_user_tenant (
    user_id bigint NOT NULL,
    tenant_id character varying(34) NOT NULL
);


--
-- Name: TABLE sys_user_tenant; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.sys_user_tenant IS '用户_租户关联';


--
-- Name: COLUMN sys_user_tenant.user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user_tenant.user_id IS '用户id';


--
-- Name: COLUMN sys_user_tenant.tenant_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.sys_user_tenant.tenant_id IS '租户id';


--
-- Name: t_online_doc; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.t_online_doc (
    id bigint NOT NULL,
    create_user bigint,
    create_time timestamp(6) without time zone,
    update_user bigint,
    update_time timestamp(6) without time zone,
    is_deleted smallint,
    unique_key bigint,
    name character varying(255) NOT NULL,
    share smallint,
    unique_field character varying(255),
    properties jsonb,
    dept_id bigint,
    dept_name character varying(255),
    data jsonb,
    create_user_name character varying(255),
    update_user_name character varying(255)
);


--
-- Name: TABLE t_online_doc; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.t_online_doc IS '在线文档';


--
-- Name: COLUMN t_online_doc.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.t_online_doc.id IS '主键';


--
-- Name: COLUMN t_online_doc.create_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.t_online_doc.create_user IS '创建人';


--
-- Name: COLUMN t_online_doc.create_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.t_online_doc.create_time IS '创建时间';


--
-- Name: COLUMN t_online_doc.update_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.t_online_doc.update_user IS '修改人';


--
-- Name: COLUMN t_online_doc.update_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.t_online_doc.update_time IS '修改时间';


--
-- Name: COLUMN t_online_doc.is_deleted; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.t_online_doc.is_deleted IS '是否已删除';


--
-- Name: COLUMN t_online_doc.unique_key; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.t_online_doc.unique_key IS '逻辑唯一键';


--
-- Name: COLUMN t_online_doc.name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.t_online_doc.name IS '表单名称';


--
-- Name: COLUMN t_online_doc.share; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.t_online_doc.share IS '表单是否共享';


--
-- Name: COLUMN t_online_doc.unique_field; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.t_online_doc.unique_field IS '唯一字段';


--
-- Name: COLUMN t_online_doc.properties; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.t_online_doc.properties IS '表单属性设置（字段等）';


--
-- Name: COLUMN t_online_doc.dept_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.t_online_doc.dept_id IS '所属部门id';


--
-- Name: COLUMN t_online_doc.dept_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.t_online_doc.dept_name IS '所属部门名称';


--
-- Name: COLUMN t_online_doc.data; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.t_online_doc.data IS '数据';


--
-- Name: COLUMN t_online_doc.create_user_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.t_online_doc.create_user_name IS '创建人姓名';


--
-- Name: COLUMN t_online_doc.update_user_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.t_online_doc.update_user_name IS '修改人姓名';


--
-- Name: t_online_doc_permit; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.t_online_doc_permit (
    id bigint NOT NULL,
    doc_id bigint NOT NULL,
    dept_id bigint NOT NULL,
    user_id bigint,
    permissions jsonb,
    is_admin smallint
);


--
-- Name: TABLE t_online_doc_permit; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.t_online_doc_permit IS '在线文档操作权限';


--
-- Name: COLUMN t_online_doc_permit.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.t_online_doc_permit.id IS '主键';


--
-- Name: COLUMN t_online_doc_permit.doc_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.t_online_doc_permit.doc_id IS '表单id';


--
-- Name: COLUMN t_online_doc_permit.dept_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.t_online_doc_permit.dept_id IS '部门id';


--
-- Name: COLUMN t_online_doc_permit.user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.t_online_doc_permit.user_id IS '用户id';


--
-- Name: COLUMN t_online_doc_permit.permissions; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.t_online_doc_permit.permissions IS '文档的操作权限';


--
-- Name: COLUMN t_online_doc_permit.is_admin; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.t_online_doc_permit.is_admin IS '是否是管理员';


--
-- Name: t_vue_template; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.t_vue_template (
    id bigint NOT NULL,
    create_user bigint NOT NULL,
    create_time timestamp(6) without time zone NOT NULL,
    update_user bigint,
    update_time timestamp(6) without time zone,
    is_deleted smallint NOT NULL,
    string character varying(200) NOT NULL,
    number_int integer,
    number_long bigint,
    date date,
    date_time timestamp(6) without time zone,
    number_byte smallint,
    bool_type boolean,
    text_type text,
    json_type json,
    float_type real,
    double_type double precision
);


--
-- Name: TABLE t_vue_template; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.t_vue_template IS '前端通用模板';


--
-- Name: COLUMN t_vue_template.id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.t_vue_template.id IS '主键';


--
-- Name: COLUMN t_vue_template.create_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.t_vue_template.create_user IS '创建人';


--
-- Name: COLUMN t_vue_template.create_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.t_vue_template.create_time IS '创建时间';


--
-- Name: COLUMN t_vue_template.update_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.t_vue_template.update_user IS '修改人';


--
-- Name: COLUMN t_vue_template.update_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.t_vue_template.update_time IS '修改时间';


--
-- Name: COLUMN t_vue_template.is_deleted; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.t_vue_template.is_deleted IS '是否已删除';


--
-- Name: COLUMN t_vue_template.string; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.t_vue_template.string IS '字符串类型';


--
-- Name: COLUMN t_vue_template.number_int; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.t_vue_template.number_int IS '整数类型';


--
-- Name: COLUMN t_vue_template.number_long; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.t_vue_template.number_long IS '长整数类型';


--
-- Name: COLUMN t_vue_template.date; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.t_vue_template.date IS '日期类型';


--
-- Name: COLUMN t_vue_template.date_time; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.t_vue_template.date_time IS '日期时间类型';


--
-- Name: COLUMN t_vue_template.number_byte; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.t_vue_template.number_byte IS '字节类型';


--
-- Name: COLUMN t_vue_template.bool_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.t_vue_template.bool_type IS '布尔类型';


--
-- Name: COLUMN t_vue_template.text_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.t_vue_template.text_type IS '长文本类型';


--
-- Name: COLUMN t_vue_template.json_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.t_vue_template.json_type IS 'JSON 类型';


--
-- Name: COLUMN t_vue_template.float_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.t_vue_template.float_type IS '单精度浮点类型';


--
-- Name: COLUMN t_vue_template.double_type; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON COLUMN public.t_vue_template.double_type IS '双精度浮点类型';


--
-- Name: undo_log; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.undo_log (
    id bigint NOT NULL,
    branch_id bigint NOT NULL,
    xid character varying(100) NOT NULL,
    context character varying(128) NOT NULL,
    rollback_info bytea NOT NULL,
    log_status integer NOT NULL,
    log_created timestamp(6) without time zone NOT NULL,
    log_modified timestamp(6) without time zone NOT NULL,
    ext character varying(100)
);


--
-- Name: users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.users (
    username character varying(100) NOT NULL,
    password character varying(500) NOT NULL,
    enabled smallint NOT NULL
);


--
-- Name: TABLE users; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON TABLE public.users IS 'spring security 用户表';


--
-- Data for Name: api_log; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- Data for Name: authorities; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- Data for Name: lf_design; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.lf_design VALUES (1968238470464376834, 1, '2025-09-17 16:59:54.11852', 1, '2025-10-11 17:24:00.757762', 0, '请假流程', 1, NULL, '{"edges": [{"id": "e7b489a08442403f9b152354a066c666", "type": "custom-edge-line", "endPoint": {"x": -290, "y": -330}, "pointsList": [{"x": -370, "y": -330}, {"x": -290, "y": -330}], "properties": {}, "startPoint": {"x": -370, "y": -330}, "sourceNodeId": "4b4ed343e6bb46c4a5d93b1f80c3903d", "targetNodeId": "c5fc27d82cc148b9b1f578e03b91dceb"}, {"id": "fb78119e22594a66ae18ce43d869e141", "type": "custom-edge-line", "endPoint": {"x": -110, "y": -330}, "pointsList": [{"x": -190, "y": -330}, {"x": -110, "y": -330}], "properties": {}, "startPoint": {"x": -190, "y": -330}, "sourceNodeId": "c5fc27d82cc148b9b1f578e03b91dceb", "targetNodeId": "64f28d65b09849999052cb9075e693be"}, {"id": "d5fe54d720f1422b8525b0891450e865", "text": {"x": 0, "y": -330, "value": "不予批准"}, "type": "custom-edge-line", "endPoint": {"x": 50, "y": -330, "id": "-100--370"}, "pointsList": [{"x": -50, "y": -330}, {"x": 50, "y": -330}], "properties": {"condition": "SpEL", "expression": "!#node_c5fc27d82cc148b9b1f578e03b91dceb_approve_$$historyId$$"}, "startPoint": {"x": -50, "y": -330, "id": "-200--370"}, "sourceNodeId": "64f28d65b09849999052cb9075e693be", "targetNodeId": "f9156ceea6b64afba948251df990c8fa"}, {"id": "14715d7893a14edcbc61aaf8c00e31bf", "text": {"x": -80, "y": -230, "value": "准予通过"}, "type": "custom-edge-line", "endPoint": {"x": -80, "y": -180, "id": "-230--220"}, "pointsList": [{"x": -80, "y": -280}, {"x": -80, "y": -180}], "properties": {"condition": "SpEL", "expression": "#node_c5fc27d82cc148b9b1f578e03b91dceb_approve_$$historyId$$", "documentation": ""}, "startPoint": {"x": -80, "y": -280, "id": "-230--320"}, "sourceNodeId": "64f28d65b09849999052cb9075e693be", "targetNodeId": "a1960c98cef541ec9736d2d0830a54ab"}, {"id": "1990705cc0694e42b94044cad6861125", "type": "custom-edge-line", "endPoint": {"x": 70, "y": -140, "id": "-80--180"}, "pointsList": [{"x": -30, "y": -140}, {"x": 70, "y": -140}], "properties": {}, "startPoint": {"x": -30, "y": -140, "id": "-180--180"}, "sourceNodeId": "a1960c98cef541ec9736d2d0830a54ab", "targetNodeId": "d256a21fdbf64171a50e84b9bfae6f1e"}, {"id": "b1169e25d3454e4bab53e81677a15c3e", "text": {"x": 175, "y": -140, "value": "不予批准"}, "type": "custom-edge-line", "endPoint": {"x": 220, "y": -140, "id": "70--180"}, "pointsList": [{"x": 130, "y": -140}, {"x": 220, "y": -140}], "properties": {"condition": "SpEL", "expression": "!#node_a1960c98cef541ec9736d2d0830a54ab_approve_$$historyId$$"}, "startPoint": {"x": 130, "y": -140, "id": "-20--180"}, "sourceNodeId": "d256a21fdbf64171a50e84b9bfae6f1e", "targetNodeId": "00a4d5f8588c450aa0df7b3132677a6a"}, {"id": "2b21609bc3e14e6bb304e7668cbc0e66", "text": {"x": 100, "y": -40, "value": "准予通过"}, "type": "custom-edge-line", "endPoint": {"x": 100, "y": 10, "id": "-50--30"}, "pointsList": [{"x": 100, "y": -90}, {"x": 100, "y": 10}], "properties": {"condition": "SpEL", "expression": "#node_a1960c98cef541ec9736d2d0830a54ab_approve_$$historyId$$", "documentation": ""}, "startPoint": {"x": 100, "y": -90, "id": "-50--130"}, "sourceNodeId": "d256a21fdbf64171a50e84b9bfae6f1e", "targetNodeId": "bd986a38799f4c82b265170f359764d0"}], "nodes": [{"x": -420, "y": -330, "id": "4b4ed343e6bb46c4a5d93b1f80c3903d", "text": {"x": -420, "y": -331, "value": "提交请假申请"}, "type": "custom-node-start", "properties": {"fields": [{"key": "fe7329fc03a30431797da48b3cfbc4eb7", "name": "name", "sort": 0, "type": "STRING", "title": "姓名", "value": "", "disabled": false, "readonly": false}, {"key": "f884e56cbf5584885b77ed08aa66b165c", "name": "kind", "sort": "0", "type": "STRING", "title": "请假类型", "value": "", "disabled": false, "readonly": false}, {"key": "fb7f6bdd80a9040e79d0f64742b282c53", "name": "reason", "sort": 1, "type": "STRING", "title": "请假理由", "value": "", "disabled": false, "readonly": false}, {"key": "f3a5feb6e4e864e798b47b1e204f593f9", "name": "howLong", "sort": 2, "type": "NUMBER", "title": "时长", "disabled": false, "readonly": false}, {"key": "fe62e78c6f79e462db435526424aab7c7", "name": "timeUnit", "sort": 3, "type": "STRING", "title": "时间单位", "value": "", "disabled": false, "readonly": false}], "formBind": {"id": "1968263061492568065", "name": "请假流程开始表单.release.20250917183731"}, "documentation": "请假流程"}}, {"x": -240, "y": -330, "id": "c5fc27d82cc148b9b1f578e03b91dceb", "text": {"x": -240, "y": -330, "value": "小组长审批"}, "type": "custom-node-user", "properties": {"fields": [{"key": "f78a4356b26964ed4901f6b5e7a0ce2fe", "name": "approve", "sort": 0, "type": "STRING", "title": "是否批准", "value": "", "disabled": false, "readonly": false}, {"key": "f1e8d0c1daf6a475295655e23884f0e45", "name": "reason", "sort": 1, "type": "STRING", "title": "理由", "value": "", "disabled": false, "readonly": false}], "approved": false, "formBind": {"id": "1968260048388460545", "name": "是否审批通过表单.release.20250917182529"}, "userIdList": [{"id": "1963080001398505474", "name": "小组长"}], "autoExecute": false}}, {"x": -80, "y": -330, "id": "64f28d65b09849999052cb9075e693be", "text": {"x": -80, "y": -330, "value": "条件判断"}, "type": "custom-node-judgment", "properties": {"approved": false, "autoExecute": false}}, {"x": 100, "y": -330, "id": "f9156ceea6b64afba948251df990c8fa", "text": {"x": 100, "y": -330, "value": "结束"}, "type": "custom-node-end", "properties": {"topic": "flowProcessAutoDealReject", "success": false, "condition": "topic", "autoExecute": true}}, {"x": -80, "y": -140, "id": "a1960c98cef541ec9736d2d0830a54ab", "text": {"x": -80, "y": -140, "value": "领导审批"}, "type": "custom-node-user", "properties": {"roles": [], "fields": [{"key": "f78a4356b26964ed4901f6b5e7a0ce2fe", "name": "approve", "sort": 0, "type": "STRING", "title": "是否批准", "value": "", "disabled": false, "readonly": false}, {"key": "f1e8d0c1daf6a475295655e23884f0e45", "name": "reason", "sort": 1, "type": "STRING", "title": "理由", "value": "", "disabled": false, "readonly": false}], "approved": false, "formBind": {"id": "1968260048388460545", "name": "是否审批通过表单.release.20250917182529"}, "deptIdList": [], "userIdList": [{"id": "1963084850613714945", "name": "部门领导"}, {"id": "1963085401439076353", "name": "总经理"}], "autoExecute": false, "isCountersign": true}}, {"x": 100, "y": -140, "id": "d256a21fdbf64171a50e84b9bfae6f1e", "text": {"x": 100, "y": -140, "value": "条件判断"}, "type": "custom-node-judgment", "properties": {"approved": false, "autoExecute": false}}, {"x": 270, "y": -140, "id": "00a4d5f8588c450aa0df7b3132677a6a", "text": {"x": 270, "y": -140, "value": "结束"}, "type": "custom-node-end", "properties": {"topic": "flowProcessAutoDealReject", "success": false, "condition": "topic", "autoExecute": true}}, {"x": 100, "y": 60, "id": "bd986a38799f4c82b265170f359764d0", "text": {"x": 100, "y": 60, "value": "结束"}, "type": "custom-node-end", "properties": {"topic": "flowAlarmArchived", "success": true, "condition": "topic", "autoExecute": true}}]}', 'normal', 'ep:avatar', 20251011172400);


--
-- Data for Name: lf_design_permissions; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.lf_design_permissions VALUES (1968238470464376835, 1968238470464376834, 1, NULL, 1, 1, 1, 1);


--
-- Data for Name: lf_edges; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- Data for Name: lf_form; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.lf_form VALUES (1968239272096534529, 1, '2025-09-17 17:03:05.250565', 1, '2025-09-17 18:37:37.102214', 0, '请假流程开始表单', 1, NULL, '{"rule": "[{\"type\":\"LfFormTodoInfo\",\"field\":\"flowInfo\",\"title\":\"\",\"info\":\"请不要修改字段 ID (flowInfo)，仅展示流程信息\",\"_fc_id\":\"id_F6oxmfnrnywlazc\",\"name\":\"ref_Fr63mfnrnywlb0c\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"LfFormTodoInfo\"},{\"type\":\"select\",\"field\":\"kind\",\"title\":\"请假类型\",\"info\":\"\",\"effect\":{\"fetch\":\"\"},\"$required\":true,\"options\":[{\"label\":\"自己请假\",\"value\":\"1\"},{\"label\":\"帮助同事\",\"value\":\"2\"}],\"_fc_id\":\"id_F39tmfnr9f9zafc\",\"name\":\"ref_Fvftmfnr9f9zagc\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"select\"},{\"type\":\"select\",\"field\":\"type\",\"title\":\"假期类型\",\"info\":\"\",\"effect\":{\"fetch\":\"\"},\"$required\":true,\"options\":[{\"label\":\"事假\",\"value\":\"1\"},{\"label\":\"病假\",\"value\":\"2\"},{\"label\":\"年假\",\"value\":\"3\"},{\"label\":\"婚假\",\"value\":\"4\"},{\"label\":\"丧葬\",\"value\":\"5\"}],\"_fc_id\":\"id_F0b5mfnuhx8oacc\",\"name\":\"ref_Fmcomfnuhx8oadc\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"select\"},{\"type\":\"input\",\"field\":\"name\",\"title\":\"姓名\",\"info\":\"也可以代为他人请假，多个人按逗号隔开\",\"$required\":true,\"_fc_id\":\"id_F65smfnr80h5acc\",\"name\":\"ref_Frjqmfnr80h5adc\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"input\"},{\"type\":\"input\",\"field\":\"reason\",\"title\":\"请假理由\",\"info\":\"\",\"$required\":\"必须填写请假理由\",\"props\":{\"type\":\"textarea\"},\"_fc_id\":\"id_Fgs1mfnrb2k5aic\",\"name\":\"ref_Fx65mfnrb2k5ajc\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"textarea\"},{\"type\":\"fcRow\",\"children\":[{\"type\":\"col\",\"props\":{\"span\":12},\"children\":[{\"type\":\"input\",\"field\":\"howLong\",\"title\":\"时长\",\"info\":\"\",\"$required\":true,\"props\":{\"type\":\"number\",\"min\":0.5},\"_fc_id\":\"id_Fzkpmfnrd1ujalc\",\"name\":\"ref_Flo5mfnrd1ujamc\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"input\",\"_fc_store\":{\"props_keys\":[\"min\"]}}],\"_fc_id\":\"id_F8k6mfnrdmgxapc\",\"name\":\"ref_Fin2mfnrdmgxaqc\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"col\"},{\"type\":\"col\",\"props\":{\"span\":12},\"children\":[{\"type\":\"radio\",\"field\":\"timeUnit\",\"title\":\"\",\"info\":\"\",\"effect\":{\"fetch\":\"\"},\"$required\":false,\"options\":[{\"label\":\"小时\",\"value\":\"h\"},{\"label\":\"天\",\"value\":\"d\"}],\"_fc_id\":\"id_F2tymfnrh87iaxc\",\"name\":\"ref_Fkmqmfnrh87iayc\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"radio\",\"style\":{\"marginLeft\":\"20px\"}}],\"_fc_id\":\"id_Fbe7mfnrdmgxarc\",\"name\":\"ref_Ffaamfnrdmgxasc\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"col\"}],\"_fc_id\":\"id_Fxvhmfnrdmgxanc\",\"name\":\"ref_Ffp1mfnrdmgxaoc\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"fcRow\"}]", "options": "{\"form\":{\"inline\":false,\"hideRequiredAsterisk\":false,\"labelPosition\":\"right\",\"size\":\"default\",\"labelWidth\":\"125px\"},\"resetBtn\":{\"show\":false,\"innerText\":\"重置\"},\"submitBtn\":{\"show\":true,\"innerText\":\"提交\"},\"formData\":{\"kind\":\"1\",\"howLong\":\"4\",\"timeUnit\":\"h\"}}"}', 'form', NULL, 20250917183737);
INSERT INTO public.lf_form VALUES (1968257092406579202, 1, '2025-09-17 18:13:53.945459', 1, '2025-09-17 18:25:38.732638', 0, '是否审批通过表单', 1, NULL, '{"rule": "[{\"type\":\"LfFormTodoInfo\",\"field\":\"flowInfo\",\"title\":\"\",\"info\":\"请不要修改字段 ID (flowInfo)，仅展示流程信息\",\"_fc_id\":\"id_Fh3mmfntr3xlabc\",\"name\":\"ref_Fht4mfntr3xlacc\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"LfFormTodoInfo\"},{\"type\":\"switch\",\"field\":\"approve\",\"title\":\"批准\",\"info\":\"\",\"$required\":true,\"props\":{\"activeValue\":true,\"inactiveValue\":false},\"_fc_id\":\"id_Fwdymfntr8apaec\",\"name\":\"ref_Fmatmfntr8apafc\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"switch\",\"value\":true,\"control\":[{\"method\":\"if\",\"condition\":\"==\",\"value\":false,\"rule\":[\"reason\"]}]},{\"type\":\"input\",\"field\":\"reason\",\"title\":\"理由\",\"info\":\"\",\"$required\":true,\"props\":{\"type\":\"textarea\"},\"_fc_id\":\"id_Fq7nmfntrx56ahc\",\"name\":\"ref_Fipemfntrx56aic\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"textarea\"}]", "options": "{\"form\":{\"inline\":false,\"hideRequiredAsterisk\":false,\"labelPosition\":\"right\",\"size\":\"default\",\"labelWidth\":\"125px\"},\"resetBtn\":{\"show\":false,\"innerText\":\"重置\"},\"submitBtn\":{\"show\":true,\"innerText\":\"提交\"},\"formData\":{\"aprove\":true}}"}', 'form', NULL, 20250917182538);


--
-- Data for Name: lf_form_release; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.lf_form_release VALUES (1968242302338568193, 1, '2025-09-17 17:15:07.723058', 1, '2025-09-17 17:15:07.723058', 0, 1968239272096534529, '请假流程开始表单.release.20250917171501', 1, '请假流程开始', '{"rule": "[{\"type\":\"select\",\"field\":\"kind\",\"title\":\"请假类型\",\"info\":\"\",\"effect\":{\"fetch\":\"\"},\"$required\":true,\"options\":[{\"label\":\"自己请假\",\"value\":\"1\"},{\"label\":\"帮助同事\",\"value\":\"2\"}],\"_fc_id\":\"id_F39tmfnr9f9zafc\",\"name\":\"ref_Fvftmfnr9f9zagc\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"select\"},{\"type\":\"input\",\"field\":\"name\",\"title\":\"姓名\",\"info\":\"也可以代为他人请假，多个人按逗号隔开\",\"$required\":true,\"_fc_id\":\"id_F65smfnr80h5acc\",\"name\":\"ref_Frjqmfnr80h5adc\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"input\"},{\"type\":\"input\",\"field\":\"reason\",\"title\":\"请假理由\",\"info\":\"\",\"$required\":\"必须填写请假理由\",\"props\":{\"type\":\"textarea\"},\"_fc_id\":\"id_Fgs1mfnrb2k5aic\",\"name\":\"ref_Fx65mfnrb2k5ajc\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"textarea\"},{\"type\":\"fcRow\",\"children\":[{\"type\":\"col\",\"props\":{\"span\":12},\"children\":[{\"type\":\"input\",\"field\":\"howLong\",\"title\":\"时长\",\"info\":\"\",\"$required\":true,\"props\":{\"type\":\"number\",\"min\":0.5},\"_fc_id\":\"id_Fzkpmfnrd1ujalc\",\"name\":\"ref_Flo5mfnrd1ujamc\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"input\",\"_fc_store\":{\"props_keys\":[\"min\"]}}],\"_fc_id\":\"id_F8k6mfnrdmgxapc\",\"name\":\"ref_Fin2mfnrdmgxaqc\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"col\"},{\"type\":\"col\",\"props\":{\"span\":12},\"children\":[{\"type\":\"radio\",\"field\":\"timeUnit\",\"title\":\"\",\"info\":\"\",\"effect\":{\"fetch\":\"\"},\"$required\":false,\"options\":[{\"label\":\"小时\",\"value\":\"h\"},{\"label\":\"天\",\"value\":\"d\"}],\"_fc_id\":\"id_F2tymfnrh87iaxc\",\"name\":\"ref_Fkmqmfnrh87iayc\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"radio\",\"style\":{\"marginLeft\":\"20px\"}}],\"_fc_id\":\"id_Fbe7mfnrdmgxarc\",\"name\":\"ref_Ffaamfnrdmgxasc\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"col\"}],\"_fc_id\":\"id_Fxvhmfnrdmgxanc\",\"name\":\"ref_Ffp1mfnrdmgxaoc\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"fcRow\"}]", "options": "{\"form\":{\"inline\":false,\"hideRequiredAsterisk\":false,\"labelPosition\":\"right\",\"size\":\"default\",\"labelWidth\":\"125px\"},\"resetBtn\":{\"show\":false,\"innerText\":\"重置\"},\"submitBtn\":{\"show\":true,\"innerText\":\"提交\"},\"formData\":{\"kind\":\"1\",\"howLong\":\"4\",\"timeUnit\":\"h\"}}"}', 20250917171507, 'form', NULL);
INSERT INTO public.lf_form_release VALUES (1968242557142536193, 1, '2025-09-17 17:16:08.458339', 1, '2025-09-17 17:16:08.458339', 0, 1968239272096534529, '请假流程开始表单.release.20250917171556', 1, '可以查看流程信息', '{"rule": "[{\"type\":\"LfFormTodoInfo\",\"field\":\"flowInfo\",\"title\":\"\",\"info\":\"请不要修改字段 ID (flowInfo)，仅展示流程信息\",\"_fc_id\":\"id_F6oxmfnrnywlazc\",\"name\":\"ref_Fr63mfnrnywlb0c\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"LfFormTodoInfo\"},{\"type\":\"select\",\"field\":\"kind\",\"title\":\"请假类型\",\"info\":\"\",\"effect\":{\"fetch\":\"\"},\"$required\":true,\"options\":[{\"label\":\"自己请假\",\"value\":\"1\"},{\"label\":\"帮助同事\",\"value\":\"2\"}],\"_fc_id\":\"id_F39tmfnr9f9zafc\",\"name\":\"ref_Fvftmfnr9f9zagc\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"select\"},{\"type\":\"input\",\"field\":\"name\",\"title\":\"姓名\",\"info\":\"也可以代为他人请假，多个人按逗号隔开\",\"$required\":true,\"_fc_id\":\"id_F65smfnr80h5acc\",\"name\":\"ref_Frjqmfnr80h5adc\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"input\"},{\"type\":\"input\",\"field\":\"reason\",\"title\":\"请假理由\",\"info\":\"\",\"$required\":\"必须填写请假理由\",\"props\":{\"type\":\"textarea\"},\"_fc_id\":\"id_Fgs1mfnrb2k5aic\",\"name\":\"ref_Fx65mfnrb2k5ajc\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"textarea\"},{\"type\":\"fcRow\",\"children\":[{\"type\":\"col\",\"props\":{\"span\":12},\"children\":[{\"type\":\"input\",\"field\":\"howLong\",\"title\":\"时长\",\"info\":\"\",\"$required\":true,\"props\":{\"type\":\"number\",\"min\":0.5},\"_fc_id\":\"id_Fzkpmfnrd1ujalc\",\"name\":\"ref_Flo5mfnrd1ujamc\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"input\",\"_fc_store\":{\"props_keys\":[\"min\"]}}],\"_fc_id\":\"id_F8k6mfnrdmgxapc\",\"name\":\"ref_Fin2mfnrdmgxaqc\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"col\"},{\"type\":\"col\",\"props\":{\"span\":12},\"children\":[{\"type\":\"radio\",\"field\":\"timeUnit\",\"title\":\"\",\"info\":\"\",\"effect\":{\"fetch\":\"\"},\"$required\":false,\"options\":[{\"label\":\"小时\",\"value\":\"h\"},{\"label\":\"天\",\"value\":\"d\"}],\"_fc_id\":\"id_F2tymfnrh87iaxc\",\"name\":\"ref_Fkmqmfnrh87iayc\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"radio\",\"style\":{\"marginLeft\":\"20px\"}}],\"_fc_id\":\"id_Fbe7mfnrdmgxarc\",\"name\":\"ref_Ffaamfnrdmgxasc\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"col\"}],\"_fc_id\":\"id_Fxvhmfnrdmgxanc\",\"name\":\"ref_Ffp1mfnrdmgxaoc\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"fcRow\"}]", "options": "{\"form\":{\"inline\":false,\"hideRequiredAsterisk\":false,\"labelPosition\":\"right\",\"size\":\"default\",\"labelWidth\":\"125px\"},\"resetBtn\":{\"show\":false,\"innerText\":\"重置\"},\"submitBtn\":{\"show\":true,\"innerText\":\"提交\"},\"formData\":{\"kind\":\"1\",\"howLong\":\"4\",\"timeUnit\":\"h\"}}"}', 20250917171608, 'form', NULL);
INSERT INTO public.lf_form_release VALUES (1968258988353622017, 1, '2025-09-17 18:21:25.971315', 1, '2025-09-17 18:21:25.971315', 0, 1968257092406579202, '是否审批通过表单.release.20250917182119', 1, '批准表单', '{"rule": "[{\"type\":\"LfFormTodoInfo\",\"field\":\"flowInfo\",\"title\":\"\",\"info\":\"请不要修改字段 ID (flowInfo)，仅展示流程信息\",\"_fc_id\":\"id_Fh3mmfntr3xlabc\",\"name\":\"ref_Fht4mfntr3xlacc\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"LfFormTodoInfo\"},{\"type\":\"switch\",\"field\":\"aprove\",\"title\":\"批准\",\"info\":\"\",\"$required\":true,\"props\":{\"activeValue\":true,\"inactiveValue\":false},\"_fc_id\":\"id_Fwdymfntr8apaec\",\"name\":\"ref_Fmatmfntr8apafc\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"switch\",\"control\":[{\"method\":\"if\",\"condition\":\"==\",\"value\":false,\"rule\":[\"reason\"]}]},{\"type\":\"input\",\"field\":\"reason\",\"title\":\"理由\",\"info\":\"\",\"$required\":true,\"props\":{\"type\":\"textarea\"},\"_fc_id\":\"id_Fq7nmfntrx56ahc\",\"name\":\"ref_Fipemfntrx56aic\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"textarea\"}]", "options": "{\"form\":{\"inline\":false,\"hideRequiredAsterisk\":false,\"labelPosition\":\"right\",\"size\":\"default\",\"labelWidth\":\"125px\"},\"resetBtn\":{\"show\":false,\"innerText\":\"重置\"},\"submitBtn\":{\"show\":true,\"innerText\":\"提交\"},\"formData\":{\"aprove\":true}}"}', 20250917182125, 'form', NULL);
INSERT INTO public.lf_form_release VALUES (1968260048388460545, 1, '2025-09-17 18:25:38.708638', 1, '2025-09-17 18:25:38.708638', 0, 1968257092406579202, '是否审批通过表单.release.20250917182529', 1, '单词拼错了', '{"rule": "[{\"type\":\"LfFormTodoInfo\",\"field\":\"flowInfo\",\"title\":\"\",\"info\":\"请不要修改字段 ID (flowInfo)，仅展示流程信息\",\"_fc_id\":\"id_Fh3mmfntr3xlabc\",\"name\":\"ref_Fht4mfntr3xlacc\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"LfFormTodoInfo\"},{\"type\":\"switch\",\"field\":\"approve\",\"title\":\"批准\",\"info\":\"\",\"$required\":true,\"props\":{\"activeValue\":true,\"inactiveValue\":false},\"_fc_id\":\"id_Fwdymfntr8apaec\",\"name\":\"ref_Fmatmfntr8apafc\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"switch\",\"value\":true,\"control\":[{\"method\":\"if\",\"condition\":\"==\",\"value\":false,\"rule\":[\"reason\"]}]},{\"type\":\"input\",\"field\":\"reason\",\"title\":\"理由\",\"info\":\"\",\"$required\":true,\"props\":{\"type\":\"textarea\"},\"_fc_id\":\"id_Fq7nmfntrx56ahc\",\"name\":\"ref_Fipemfntrx56aic\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"textarea\"}]", "options": "{\"form\":{\"inline\":false,\"hideRequiredAsterisk\":false,\"labelPosition\":\"right\",\"size\":\"default\",\"labelWidth\":\"125px\"},\"resetBtn\":{\"show\":false,\"innerText\":\"重置\"},\"submitBtn\":{\"show\":true,\"innerText\":\"提交\"},\"formData\":{\"aprove\":true}}"}', 20250917182538, 'form', NULL);
INSERT INTO public.lf_form_release VALUES (1968263061492568065, 1, '2025-09-17 18:37:37.081432', 1, '2025-09-17 18:37:37.081432', 0, 1968239272096534529, '请假流程开始表单.release.20250917183731', 1, '添加了请假类型', '{"rule": "[{\"type\":\"LfFormTodoInfo\",\"field\":\"flowInfo\",\"title\":\"\",\"info\":\"请不要修改字段 ID (flowInfo)，仅展示流程信息\",\"_fc_id\":\"id_F6oxmfnrnywlazc\",\"name\":\"ref_Fr63mfnrnywlb0c\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"LfFormTodoInfo\"},{\"type\":\"select\",\"field\":\"kind\",\"title\":\"请假类型\",\"info\":\"\",\"effect\":{\"fetch\":\"\"},\"$required\":true,\"options\":[{\"label\":\"自己请假\",\"value\":\"1\"},{\"label\":\"帮助同事\",\"value\":\"2\"}],\"_fc_id\":\"id_F39tmfnr9f9zafc\",\"name\":\"ref_Fvftmfnr9f9zagc\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"select\"},{\"type\":\"select\",\"field\":\"type\",\"title\":\"假期类型\",\"info\":\"\",\"effect\":{\"fetch\":\"\"},\"$required\":true,\"options\":[{\"label\":\"事假\",\"value\":\"1\"},{\"label\":\"病假\",\"value\":\"2\"},{\"label\":\"年假\",\"value\":\"3\"},{\"label\":\"婚假\",\"value\":\"4\"},{\"label\":\"丧葬\",\"value\":\"5\"}],\"_fc_id\":\"id_F0b5mfnuhx8oacc\",\"name\":\"ref_Fmcomfnuhx8oadc\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"select\"},{\"type\":\"input\",\"field\":\"name\",\"title\":\"姓名\",\"info\":\"也可以代为他人请假，多个人按逗号隔开\",\"$required\":true,\"_fc_id\":\"id_F65smfnr80h5acc\",\"name\":\"ref_Frjqmfnr80h5adc\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"input\"},{\"type\":\"input\",\"field\":\"reason\",\"title\":\"请假理由\",\"info\":\"\",\"$required\":\"必须填写请假理由\",\"props\":{\"type\":\"textarea\"},\"_fc_id\":\"id_Fgs1mfnrb2k5aic\",\"name\":\"ref_Fx65mfnrb2k5ajc\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"textarea\"},{\"type\":\"fcRow\",\"children\":[{\"type\":\"col\",\"props\":{\"span\":12},\"children\":[{\"type\":\"input\",\"field\":\"howLong\",\"title\":\"时长\",\"info\":\"\",\"$required\":true,\"props\":{\"type\":\"number\",\"min\":0.5},\"_fc_id\":\"id_Fzkpmfnrd1ujalc\",\"name\":\"ref_Flo5mfnrd1ujamc\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"input\",\"_fc_store\":{\"props_keys\":[\"min\"]}}],\"_fc_id\":\"id_F8k6mfnrdmgxapc\",\"name\":\"ref_Fin2mfnrdmgxaqc\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"col\"},{\"type\":\"col\",\"props\":{\"span\":12},\"children\":[{\"type\":\"radio\",\"field\":\"timeUnit\",\"title\":\"\",\"info\":\"\",\"effect\":{\"fetch\":\"\"},\"$required\":false,\"options\":[{\"label\":\"小时\",\"value\":\"h\"},{\"label\":\"天\",\"value\":\"d\"}],\"_fc_id\":\"id_F2tymfnrh87iaxc\",\"name\":\"ref_Fkmqmfnrh87iayc\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"radio\",\"style\":{\"marginLeft\":\"20px\"}}],\"_fc_id\":\"id_Fbe7mfnrdmgxarc\",\"name\":\"ref_Ffaamfnrdmgxasc\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"col\"}],\"_fc_id\":\"id_Fxvhmfnrdmgxanc\",\"name\":\"ref_Ffp1mfnrdmgxaoc\",\"display\":true,\"hidden\":false,\"_fc_drag_tag\":\"fcRow\"}]", "options": "{\"form\":{\"inline\":false,\"hideRequiredAsterisk\":false,\"labelPosition\":\"right\",\"size\":\"default\",\"labelWidth\":\"125px\"},\"resetBtn\":{\"show\":false,\"innerText\":\"重置\"},\"submitBtn\":{\"show\":true,\"innerText\":\"提交\"},\"formData\":{\"kind\":\"1\",\"howLong\":\"4\",\"timeUnit\":\"h\"}}"}', 20250917183737, 'form', NULL);


--
-- Data for Name: lf_history; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- Data for Name: lf_nodes; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- Data for Name: lf_present_process; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- Data for Name: lf_process; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- Data for Name: lf_release; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.lf_release VALUES (1976941568435253249, 1, '2025-10-11 17:22:54.373141', 1, '2025-10-11 17:22:54.373141', 0, 1968238470464376834, '请假流程.release.20251011172246', 1, '请假审批', '{"edges": [{"id": "e7b489a08442403f9b152354a066c666", "type": "custom-edge-line", "endPoint": {"x": -290, "y": -330}, "pointsList": [{"x": -370, "y": -330}, {"x": -290, "y": -330}], "properties": {}, "startPoint": {"x": -370, "y": -330}, "sourceNodeId": "4b4ed343e6bb46c4a5d93b1f80c3903d", "targetNodeId": "c5fc27d82cc148b9b1f578e03b91dceb"}, {"id": "fb78119e22594a66ae18ce43d869e141", "type": "custom-edge-line", "endPoint": {"x": -110, "y": -330}, "pointsList": [{"x": -190, "y": -330}, {"x": -110, "y": -330}], "properties": {}, "startPoint": {"x": -190, "y": -330}, "sourceNodeId": "c5fc27d82cc148b9b1f578e03b91dceb", "targetNodeId": "64f28d65b09849999052cb9075e693be"}, {"id": "d5fe54d720f1422b8525b0891450e865", "text": {"x": 0, "y": -330, "value": "不予批准"}, "type": "custom-edge-line", "endPoint": {"x": 50, "y": -330, "id": "-100--370"}, "pointsList": [{"x": -50, "y": -330}, {"x": 50, "y": -330}], "properties": {"condition": "SpEL", "expression": "!#node_c5fc27d82cc148b9b1f578e03b91dceb_approve_$$historyId$$"}, "startPoint": {"x": -50, "y": -330, "id": "-200--370"}, "sourceNodeId": "64f28d65b09849999052cb9075e693be", "targetNodeId": "f9156ceea6b64afba948251df990c8fa"}, {"id": "14715d7893a14edcbc61aaf8c00e31bf", "text": {"x": -80, "y": -230, "value": "准予通过"}, "type": "custom-edge-line", "endPoint": {"x": -80, "y": -180, "id": "-230--220"}, "pointsList": [{"x": -80, "y": -280}, {"x": -80, "y": -180}], "properties": {"condition": "SpEL", "expression": "#node_c5fc27d82cc148b9b1f578e03b91dceb_approve_$$historyId$$", "documentation": ""}, "startPoint": {"x": -80, "y": -280, "id": "-230--320"}, "sourceNodeId": "64f28d65b09849999052cb9075e693be", "targetNodeId": "a1960c98cef541ec9736d2d0830a54ab"}, {"id": "1990705cc0694e42b94044cad6861125", "type": "custom-edge-line", "endPoint": {"x": 70, "y": -140, "id": "-80--180"}, "pointsList": [{"x": -30, "y": -140}, {"x": 70, "y": -140}], "properties": {}, "startPoint": {"x": -30, "y": -140, "id": "-180--180"}, "sourceNodeId": "a1960c98cef541ec9736d2d0830a54ab", "targetNodeId": "d256a21fdbf64171a50e84b9bfae6f1e"}, {"id": "b1169e25d3454e4bab53e81677a15c3e", "text": {"x": 175, "y": -140, "value": "不予批准"}, "type": "custom-edge-line", "endPoint": {"x": 220, "y": -140, "id": "70--180"}, "pointsList": [{"x": 130, "y": -140}, {"x": 220, "y": -140}], "properties": {"condition": "SpEL", "expression": "!#node_a1960c98cef541ec9736d2d0830a54ab_approve_$$historyId$$"}, "startPoint": {"x": 130, "y": -140, "id": "-20--180"}, "sourceNodeId": "d256a21fdbf64171a50e84b9bfae6f1e", "targetNodeId": "00a4d5f8588c450aa0df7b3132677a6a"}, {"id": "2b21609bc3e14e6bb304e7668cbc0e66", "text": {"x": 100, "y": -40, "value": "准予通过"}, "type": "custom-edge-line", "endPoint": {"x": 100, "y": 10, "id": "-50--30"}, "pointsList": [{"x": 100, "y": -90}, {"x": 100, "y": 10}], "properties": {"condition": "SpEL", "expression": "#node_a1960c98cef541ec9736d2d0830a54ab_approve_$$historyId$$", "documentation": ""}, "startPoint": {"x": 100, "y": -90, "id": "-50--130"}, "sourceNodeId": "d256a21fdbf64171a50e84b9bfae6f1e", "targetNodeId": "bd986a38799f4c82b265170f359764d0"}], "nodes": [{"x": -420, "y": -330, "id": "4b4ed343e6bb46c4a5d93b1f80c3903d", "text": {"x": -420, "y": -331, "value": "提交请假申请"}, "type": "custom-node-start", "properties": {"fields": [{"key": "fe7329fc03a30431797da48b3cfbc4eb7", "name": "name", "sort": 0, "type": "STRING", "title": "姓名", "value": "", "disabled": false, "readonly": false}, {"key": "f884e56cbf5584885b77ed08aa66b165c", "name": "kind", "sort": "0", "type": "STRING", "title": "请假类型", "value": "", "disabled": false, "readonly": false}, {"key": "fb7f6bdd80a9040e79d0f64742b282c53", "name": "reason", "sort": 1, "type": "STRING", "title": "请假理由", "value": "", "disabled": false, "readonly": false}, {"key": "f3a5feb6e4e864e798b47b1e204f593f9", "name": "howLong", "sort": 2, "type": "NUMBER", "title": "时长", "disabled": false, "readonly": false}, {"key": "fe62e78c6f79e462db435526424aab7c7", "name": "timeUnit", "sort": 3, "type": "STRING", "title": "时间单位", "value": "", "disabled": false, "readonly": false}], "formBind": {"id": "1968242557142536193", "name": "请假流程开始表单.release.20250917171556"}, "documentation": "请假流程"}}, {"x": -240, "y": -330, "id": "c5fc27d82cc148b9b1f578e03b91dceb", "text": {"x": -240, "y": -330, "value": "小组长审批"}, "type": "custom-node-user", "properties": {"fields": [{"key": "f78a4356b26964ed4901f6b5e7a0ce2fe", "name": "approve", "sort": 0, "type": "STRING", "title": "是否批准", "value": "", "disabled": false, "readonly": false}, {"key": "f1e8d0c1daf6a475295655e23884f0e45", "name": "reason", "sort": 1, "type": "STRING", "title": "理由", "value": "", "disabled": false, "readonly": false}], "approved": false, "formBind": {"id": "1968260048388460545", "name": "是否审批通过表单.release.20250917182529"}, "userIdList": [{"id": "1963080001398505474", "name": "小组长"}], "autoExecute": false}}, {"x": -80, "y": -330, "id": "64f28d65b09849999052cb9075e693be", "text": {"x": -80, "y": -330, "value": "条件判断"}, "type": "custom-node-judgment", "properties": {"approved": false, "autoExecute": false}}, {"x": 100, "y": -330, "id": "f9156ceea6b64afba948251df990c8fa", "text": {"x": 100, "y": -330, "value": "结束"}, "type": "custom-node-end", "properties": {"topic": "flowProcessAutoDealReject", "success": false, "condition": "topic", "autoExecute": true}}, {"x": -80, "y": -140, "id": "a1960c98cef541ec9736d2d0830a54ab", "text": {"x": -80, "y": -140, "value": "领导审批"}, "type": "custom-node-user", "properties": {"roles": [], "fields": [{"key": "f78a4356b26964ed4901f6b5e7a0ce2fe", "name": "approve", "sort": 0, "type": "STRING", "title": "是否批准", "value": "", "disabled": false, "readonly": false}, {"key": "f1e8d0c1daf6a475295655e23884f0e45", "name": "reason", "sort": 1, "type": "STRING", "title": "理由", "value": "", "disabled": false, "readonly": false}], "approved": false, "formBind": {"id": "1968260048388460545", "name": "是否审批通过表单.release.20250917182529"}, "deptIdList": [], "userIdList": [{"id": "1963084850613714945", "name": "部门领导"}, {"id": "1963085401439076353", "name": "总经理"}], "autoExecute": false, "isCountersign": true}}, {"x": 100, "y": -140, "id": "d256a21fdbf64171a50e84b9bfae6f1e", "text": {"x": 100, "y": -140, "value": "条件判断"}, "type": "custom-node-judgment", "properties": {"approved": false, "autoExecute": false}}, {"x": 270, "y": -140, "id": "00a4d5f8588c450aa0df7b3132677a6a", "text": {"x": 270, "y": -140, "value": "结束"}, "type": "custom-node-end", "properties": {"topic": "flowProcessAutoDealReject", "success": false, "condition": "topic", "autoExecute": true}}, {"x": 100, "y": 60, "id": "bd986a38799f4c82b265170f359764d0", "text": {"x": 100, "y": 60, "value": "结束"}, "type": "custom-node-end", "properties": {"topic": "flowAlarmArchived", "success": true, "condition": "topic", "autoExecute": true}}]}', 20251011172254, 'normal', 'ep:avatar');
INSERT INTO public.lf_release VALUES (1976941846643437569, 1, '2025-10-11 17:24:00.700696', 1, '2025-10-11 17:24:00.700696', 0, 1968238470464376834, '请假流程.release.20251011172349', 1, '请假审批（可选请假类型）', '{"edges": [{"id": "e7b489a08442403f9b152354a066c666", "type": "custom-edge-line", "endPoint": {"x": -290, "y": -330}, "pointsList": [{"x": -370, "y": -330}, {"x": -290, "y": -330}], "properties": {}, "startPoint": {"x": -370, "y": -330}, "sourceNodeId": "4b4ed343e6bb46c4a5d93b1f80c3903d", "targetNodeId": "c5fc27d82cc148b9b1f578e03b91dceb"}, {"id": "fb78119e22594a66ae18ce43d869e141", "type": "custom-edge-line", "endPoint": {"x": -110, "y": -330}, "pointsList": [{"x": -190, "y": -330}, {"x": -110, "y": -330}], "properties": {}, "startPoint": {"x": -190, "y": -330}, "sourceNodeId": "c5fc27d82cc148b9b1f578e03b91dceb", "targetNodeId": "64f28d65b09849999052cb9075e693be"}, {"id": "d5fe54d720f1422b8525b0891450e865", "text": {"x": 0, "y": -330, "value": "不予批准"}, "type": "custom-edge-line", "endPoint": {"x": 50, "y": -330, "id": "-100--370"}, "pointsList": [{"x": -50, "y": -330}, {"x": 50, "y": -330}], "properties": {"condition": "SpEL", "expression": "!#node_c5fc27d82cc148b9b1f578e03b91dceb_approve_$$historyId$$"}, "startPoint": {"x": -50, "y": -330, "id": "-200--370"}, "sourceNodeId": "64f28d65b09849999052cb9075e693be", "targetNodeId": "f9156ceea6b64afba948251df990c8fa"}, {"id": "14715d7893a14edcbc61aaf8c00e31bf", "text": {"x": -80, "y": -230, "value": "准予通过"}, "type": "custom-edge-line", "endPoint": {"x": -80, "y": -180, "id": "-230--220"}, "pointsList": [{"x": -80, "y": -280}, {"x": -80, "y": -180}], "properties": {"condition": "SpEL", "expression": "#node_c5fc27d82cc148b9b1f578e03b91dceb_approve_$$historyId$$", "documentation": ""}, "startPoint": {"x": -80, "y": -280, "id": "-230--320"}, "sourceNodeId": "64f28d65b09849999052cb9075e693be", "targetNodeId": "a1960c98cef541ec9736d2d0830a54ab"}, {"id": "1990705cc0694e42b94044cad6861125", "type": "custom-edge-line", "endPoint": {"x": 70, "y": -140, "id": "-80--180"}, "pointsList": [{"x": -30, "y": -140}, {"x": 70, "y": -140}], "properties": {}, "startPoint": {"x": -30, "y": -140, "id": "-180--180"}, "sourceNodeId": "a1960c98cef541ec9736d2d0830a54ab", "targetNodeId": "d256a21fdbf64171a50e84b9bfae6f1e"}, {"id": "b1169e25d3454e4bab53e81677a15c3e", "text": {"x": 175, "y": -140, "value": "不予批准"}, "type": "custom-edge-line", "endPoint": {"x": 220, "y": -140, "id": "70--180"}, "pointsList": [{"x": 130, "y": -140}, {"x": 220, "y": -140}], "properties": {"condition": "SpEL", "expression": "!#node_a1960c98cef541ec9736d2d0830a54ab_approve_$$historyId$$"}, "startPoint": {"x": 130, "y": -140, "id": "-20--180"}, "sourceNodeId": "d256a21fdbf64171a50e84b9bfae6f1e", "targetNodeId": "00a4d5f8588c450aa0df7b3132677a6a"}, {"id": "2b21609bc3e14e6bb304e7668cbc0e66", "text": {"x": 100, "y": -40, "value": "准予通过"}, "type": "custom-edge-line", "endPoint": {"x": 100, "y": 10, "id": "-50--30"}, "pointsList": [{"x": 100, "y": -90}, {"x": 100, "y": 10}], "properties": {"condition": "SpEL", "expression": "#node_a1960c98cef541ec9736d2d0830a54ab_approve_$$historyId$$", "documentation": ""}, "startPoint": {"x": 100, "y": -90, "id": "-50--130"}, "sourceNodeId": "d256a21fdbf64171a50e84b9bfae6f1e", "targetNodeId": "bd986a38799f4c82b265170f359764d0"}], "nodes": [{"x": -420, "y": -330, "id": "4b4ed343e6bb46c4a5d93b1f80c3903d", "text": {"x": -420, "y": -331, "value": "提交请假申请"}, "type": "custom-node-start", "properties": {"fields": [{"key": "fe7329fc03a30431797da48b3cfbc4eb7", "name": "name", "sort": 0, "type": "STRING", "title": "姓名", "value": "", "disabled": false, "readonly": false}, {"key": "f884e56cbf5584885b77ed08aa66b165c", "name": "kind", "sort": "0", "type": "STRING", "title": "请假类型", "value": "", "disabled": false, "readonly": false}, {"key": "fb7f6bdd80a9040e79d0f64742b282c53", "name": "reason", "sort": 1, "type": "STRING", "title": "请假理由", "value": "", "disabled": false, "readonly": false}, {"key": "f3a5feb6e4e864e798b47b1e204f593f9", "name": "howLong", "sort": 2, "type": "NUMBER", "title": "时长", "disabled": false, "readonly": false}, {"key": "fe62e78c6f79e462db435526424aab7c7", "name": "timeUnit", "sort": 3, "type": "STRING", "title": "时间单位", "value": "", "disabled": false, "readonly": false}], "formBind": {"id": "1968263061492568065", "name": "请假流程开始表单.release.20250917183731"}, "documentation": "请假流程"}}, {"x": -240, "y": -330, "id": "c5fc27d82cc148b9b1f578e03b91dceb", "text": {"x": -240, "y": -330, "value": "小组长审批"}, "type": "custom-node-user", "properties": {"fields": [{"key": "f78a4356b26964ed4901f6b5e7a0ce2fe", "name": "approve", "sort": 0, "type": "STRING", "title": "是否批准", "value": "", "disabled": false, "readonly": false}, {"key": "f1e8d0c1daf6a475295655e23884f0e45", "name": "reason", "sort": 1, "type": "STRING", "title": "理由", "value": "", "disabled": false, "readonly": false}], "approved": false, "formBind": {"id": "1968260048388460545", "name": "是否审批通过表单.release.20250917182529"}, "userIdList": [{"id": "1963080001398505474", "name": "小组长"}], "autoExecute": false}}, {"x": -80, "y": -330, "id": "64f28d65b09849999052cb9075e693be", "text": {"x": -80, "y": -330, "value": "条件判断"}, "type": "custom-node-judgment", "properties": {"approved": false, "autoExecute": false}}, {"x": 100, "y": -330, "id": "f9156ceea6b64afba948251df990c8fa", "text": {"x": 100, "y": -330, "value": "结束"}, "type": "custom-node-end", "properties": {"topic": "flowProcessAutoDealReject", "success": false, "condition": "topic", "autoExecute": true}}, {"x": -80, "y": -140, "id": "a1960c98cef541ec9736d2d0830a54ab", "text": {"x": -80, "y": -140, "value": "领导审批"}, "type": "custom-node-user", "properties": {"roles": [], "fields": [{"key": "f78a4356b26964ed4901f6b5e7a0ce2fe", "name": "approve", "sort": 0, "type": "STRING", "title": "是否批准", "value": "", "disabled": false, "readonly": false}, {"key": "f1e8d0c1daf6a475295655e23884f0e45", "name": "reason", "sort": 1, "type": "STRING", "title": "理由", "value": "", "disabled": false, "readonly": false}], "approved": false, "formBind": {"id": "1968260048388460545", "name": "是否审批通过表单.release.20250917182529"}, "deptIdList": [], "userIdList": [{"id": "1963084850613714945", "name": "部门领导"}, {"id": "1963085401439076353", "name": "总经理"}], "autoExecute": false, "isCountersign": true}}, {"x": 100, "y": -140, "id": "d256a21fdbf64171a50e84b9bfae6f1e", "text": {"x": 100, "y": -140, "value": "条件判断"}, "type": "custom-node-judgment", "properties": {"approved": false, "autoExecute": false}}, {"x": 270, "y": -140, "id": "00a4d5f8588c450aa0df7b3132677a6a", "text": {"x": 270, "y": -140, "value": "结束"}, "type": "custom-node-end", "properties": {"topic": "flowProcessAutoDealReject", "success": false, "condition": "topic", "autoExecute": true}}, {"x": 100, "y": 60, "id": "bd986a38799f4c82b265170f359764d0", "text": {"x": 100, "y": 60, "value": "结束"}, "type": "custom-node-end", "properties": {"topic": "flowAlarmArchived", "success": true, "condition": "topic", "autoExecute": true}}]}', 20251011172400, 'normal', 'ep:avatar');


--
-- Data for Name: lf_release_permissions; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.lf_release_permissions VALUES (1976941568498167809, 1976941568435253249, 1, NULL);
INSERT INTO public.lf_release_permissions VALUES (1976941846706352130, 1976941846643437569, 1, NULL);


--
-- Data for Name: lf_todo; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- Data for Name: oauth2_authorization; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.oauth2_authorization VALUES ('c0de9d02-ece1-46f9-9805-d9d2cf29235a', '1', 'root', 'taybct', 'all', '{"@class":"java.util.Collections$UnmodifiableMap"}', NULL, NULL, NULL, NULL, NULL, 'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImFkZTVmODY2Mjg2NzQyMTlhNzIzZTAzZDhiNDRjNzJlIiwia2lkIjoiYmI4ZWQ5N2Q5ZDhlNGU0N2I4NzYyZjYxMjA5MWFmYTgifQ.eyJ1aWQiOiIxIiwibmJmIjoxNzk3OTMwMjY5LCJncmFudF90eXBlIjoidGF5YmN0IiwidXNlcl9uYW1lIjoicm9vdCIsInNjb3BlIjpbImFsbCJdLCJhdG0iOiJ1c2VybmFtZSIsImV4cCI6MTc5NzkzMzg2OSwiaWF0IjoxNzk3OTMwMjY5LCJqdGkiOiJlNWM2YmI1OS00YzU4LTRiMWItOTQ5Zi03MWI5N2JkMTVhN2EiLCJjbGllbnRfaWQiOiJ0YXliY3RfcGMiLCJhdXRob3JpdGllcyI6WyIwMDAwMDA6Uk9PVCJdfQ.wvmlmMUFHpFW4z0WzFaV4yrqtTCX6hClLES8-iIAGTCQvZNZTIEw5FGwS6F1XWyjJJ1T5E8oKSZuXx_1N3osAAzrSrjEWT0ruYEH97sIPwUsggSr3DZVaGsYADVBCg1J43kwFEmOqQubhr60TZHsKcBfMqDCR0faR0lRohFnlALEfA14a4L9aSWoLJ9ZYiQJLfhOyyQLd2g4SUFaOxhMKk5G620MaOGvyc_JGZdO-7UMOHCK5SNrH00dlLf93kt6UXDZJOM5GukJccS4XiIBtlcy5AYntl9DIYzBMFIpWUrot28th1tCpucpzBcePkIwC1Y0SB1kwpHVH0ImYIIveQ', '2026-12-22 17:04:29.703365', '2026-12-22 18:04:29.703365', '{"@class":"java.util.Collections$UnmodifiableMap","metadata.token.claims":{"@class":"java.util.Collections$UnmodifiableMap","uid":"1","nbf":["java.time.Instant",1797930269.703365300],"grant_type":"taybct","user_name":"root","scope":["java.util.Collections$UnmodifiableSet",["all"]],"atm":"username","exp":["java.time.Instant",1797933869.703365300],"iat":["java.time.Instant",1797930269.703365300],"jti":"e5c6bb59-4c58-4b1b-949f-71b97bd15a7a","client_id":"taybct_pc","authorities":["java.util.ArrayList",["000000:ROOT"]]},"metadata.token.invalidated":false}', 'Bearer', 'all', NULL, NULL, NULL, NULL, '4xQVytI-KcmoI70ScWgsjcI2xEQCLjiCcMkUif2vJgQPxx7x6tJE7Rqg353NzeBlL57Y-lwsLfCrIPOwNAxsHGM9Gjw1_YLrFUCf0OrXkEydFOHcrlCuIt8-cvFbBDMq', '2026-12-22 17:04:29.774108', '2026-12-23 17:04:29.774108', '{"@class":"java.util.Collections$UnmodifiableMap","metadata.token.invalidated":false}', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);


--
-- Data for Name: oauth2_authorization_consent; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- Data for Name: oauth2_registered_client; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.oauth2_registered_client VALUES ('1', 'taybct_pc', '2023-01-03 10:14:24', '$2a$10$MOJpMmMoEcgQ.dMobC294uakWMSB68bw.vOifVq/YzwbRvf/MbQja', NULL, 'taybct_pc', 'client_secret_basic', 'taybct_refresh,refresh_token,password,client_credentials,authorization_code,taybct,sms,wechat_qr_code,pki', 'https://www.baidu.com', 'all', '{"@class":"java.util.Collections$UnmodifiableMap","settings.client.require-proof-key":false,"settings.client.require-authorization-consent":false}', '{"@class":"java.util.Collections$UnmodifiableMap","settings.token.reuse-refresh-tokens":true,"settings.token.id-token-signature-algorithm":["org.springframework.security.oauth2.jose.jws.SignatureAlgorithm","RS256"],"settings.token.access-token-time-to-live":["java.time.Duration",3600.000000000],"settings.token.access-token-format":{"@class":"org.springframework.security.oauth2.server.authorization.settings.OAuth2TokenFormat","value":"self-contained"},"settings.token.refresh-token-time-to-live":["java.time.Duration",86400.000000000],"settings.token.authorization-code-time-to-live":["java.time.Duration",300.000000000],"settings.token.device-code-time-to-live":["java.time.Duration",300.000000000]}', '');
INSERT INTO public.oauth2_registered_client VALUES ('1947936658897342465', 'test', '2025-07-23 16:27:45.498924', '$2a$10$BHWwbuqCvSdTCno9LBPI.OqsUDo4L8Ac8HqUoLbutGXif5uZy.5s6', NULL, 'test', 'client_secret_basic', 'code', 'https://www.baidu.com', 'all', '{"@class":"java.util.Collections$UnmodifiableMap","settings.client.require-proof-key":false,"settings.client.require-authorization-consent":false}', '{"@class":"java.util.Collections$UnmodifiableMap","settings.token.reuse-refresh-tokens":true,"settings.token.id-token-signature-algorithm":["org.springframework.security.oauth2.jose.jws.SignatureAlgorithm","RS256"],"settings.token.access-token-time-to-live":["java.time.Duration",3600.000000000],"settings.token.access-token-format":{"@class":"org.springframework.security.oauth2.server.authorization.settings.OAuth2TokenFormat","value":"self-contained"},"settings.token.refresh-token-time-to-live":["java.time.Duration",604800.000000000],"settings.token.authorization-code-time-to-live":["java.time.Duration",300.000000000],"settings.token.device-code-time-to-live":["java.time.Duration",300.000000000]}', '');


--
-- Data for Name: scheduled_log; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- Data for Name: scheduled_log_centralized; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- Data for Name: scheduled_task; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.scheduled_task VALUES (1972125945096101889, 1, '2025-09-28 10:27:20.302424', 1, '2025-09-29 14:11:18.253906', 0, '000000', 1972125945096101889, 'demo1', '测试任务1', '0/30 * * * * ?', 0, 1, '{
    "tenantId": "000000",
    "toUserId": "1",
    "message": "测试消息"
}');
INSERT INTO public.scheduled_task VALUES (1972199489284993025, 1, '2025-09-28 15:19:34.608932', 1, '2025-09-29 14:11:20.046253', 0, '000000', 0, 'demo2', '测试任务2', '0/15 * * * * ?', 0, 2, '{
    "tenantId": "000000",
    "toUserId": "1",
    "message": "测试消息"
}');


--
-- Data for Name: sys_dept; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.sys_dept VALUES (0, 1, '2024-08-31 15:52:34', NULL, '2024-08-31 15:52:38', 0, '000000', 0, '占位', 0, '占位', '占位', '0', NULL, NULL, '1');
INSERT INTO public.sys_dept VALUES (1, 1, '2024-08-31 15:52:34', NULL, '2024-08-31 15:52:38', 0, '000000', 0, '顶级部门', 0, '顶级部门', '顶级部门', '1', 0, '0', '1');
INSERT INTO public.sys_dept VALUES (2, 1, '2024-08-31 15:52:34', NULL, '2024-08-31 15:52:38', 0, '000000', 0, '二级部门', 0, '二级部门', '二级部门', '2', 1, '0,1', '3');
INSERT INTO public.sys_dept VALUES (3, 1, '2024-08-31 15:52:34', NULL, '2024-08-31 15:52:38', 0, '000000', 0, '三级部门', 0, '三级部门', '三级部门', '3', 2, '0,1,2', '3');
INSERT INTO public.sys_dept VALUES (4, 1, '2024-08-31 15:52:34', NULL, '2024-08-31 15:52:38', 0, '000000', 0, '四级部门', 0, '四级部门', '四级部门', '4', 3, '0,1,2,3', '3');
INSERT INTO public.sys_dept VALUES (5, 1, '2024-08-31 15:52:34', NULL, '2024-08-31 15:52:38', 0, '000000', 0, '五级部门', 0, '五级部门', '五级部门', '5', 4, '0,1,2,3,4', '3');
INSERT INTO public.sys_dept VALUES (6, 1, '2024-08-31 15:52:34', NULL, '2024-08-31 15:52:38', 0, '000000', 0, '六级部门', 0, '六级部门', '六级部门', '6', 5, '0,1,2,3,4,5', '3');
INSERT INTO public.sys_dept VALUES (1943511731406491650, 1, '2025-07-11 11:24:40.134908', 1, '2025-07-11 11:57:22.056', 1, '000000', 1943511731406491650, '三级二', 1, '三级第二个部门', '三级第二个部门', '0302', 2, '0,1,2', '3');
INSERT INTO public.sys_dept VALUES (1943519889076113410, 1, '2025-07-11 11:57:05.069084', 1, '2025-07-11 11:57:13.724', 1, '000000', 1943519889076113410, 'ggg', 0, 'ggg', 'ggg', 'ggg', 1943511912596230146, '0,1,2,1943511731406491650,1943511912596230146', '3');
INSERT INTO public.sys_dept VALUES (1943511912596230146, 1, '2025-07-11 11:25:23.32695', 1, '2025-07-11 11:25:23.32695', 1, '000000', 0, '三级二一', 0, '第级第二个部门的第一个子部门', '第级第二个部门的第一个子部门', '030201', 1943511731406491650, '0,1,2,1943511731406491650', '3');


--
-- Data for Name: sys_dict; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.sys_dict VALUES (1539854335129067522, 1, '2022-06-23 14:14:17', 1, '2022-09-23 16:29:22', 1, 'system-gender', '0', '男', 1, '', 0, '', '', 1573228430524596226);
INSERT INTO public.sys_dict VALUES (1539854373901213697, 1, '2022-06-23 14:14:27', 1, '2022-09-23 16:29:27', 1, 'system-gender', '1', '女', 1, '', 1, '', '', 1573228450313322497);
INSERT INTO public.sys_dict VALUES (1539854964199170050, 1, '2022-06-23 14:16:47', 1, '2022-09-23 16:26:11', 0, 'authorized-grant-type', 'authorization_code', '授权码', 1, '', 0, '', '', 0);
INSERT INTO public.sys_dict VALUES (1539855052321497090, 1, '2022-06-23 14:17:08', 1, '2022-09-23 16:26:11', 0, 'authorized-grant-type', 'implicit', '简化模式', 1, '', 1, '', '', 0);
INSERT INTO public.sys_dict VALUES (1539855691554398210, 1, '2022-06-23 14:19:41', 1, '2022-09-23 16:26:11', 0, 'authorized-grant-type', 'password', '密码模式', 1, '', 2, '', '', 0);
INSERT INTO public.sys_dict VALUES (1539855762152923138, 1, '2022-06-23 14:19:57', 1, '2022-09-23 16:26:11', 0, 'authorized-grant-type', 'client_credentials', '客户端模式', 1, '', 3, '', '', 0);
INSERT INTO public.sys_dict VALUES (1539855829513445377, 1, '2022-06-23 14:20:14', 1, '2022-09-23 16:26:11', 0, 'authorized-grant-type', 'refresh_token', '刷新 token 令牌', 1, '', 4, '', '', 0);
INSERT INTO public.sys_dict VALUES (1539855965161431041, 1, '2022-06-23 14:20:46', 1, '2022-09-23 16:26:11', 0, 'authorized-grant-type', 'wechat_qr_code', '微信二维码', 1, '', 6, '', '', 0);
INSERT INTO public.sys_dict VALUES (1539856069738012673, 1, '2022-06-23 14:21:11', 1, '2022-09-23 16:26:11', 0, 'authorized-grant-type', 'sms', '手机号(短信)', 1, '', 7, '', '', 0);
INSERT INTO public.sys_dict VALUES (1570619878492454913, 1, '2022-09-16 11:45:34', 1, '2022-09-23 16:26:11', 0, 'user-type', '00', '系统用户', 1, '', 0, '', '', 0);
INSERT INTO public.sys_dict VALUES (1571756343934873601, 1, '2022-09-19 15:01:29', 1, '2022-09-23 16:26:11', 0, 'menu-type', 'M', '目录', 1, '', 0, '', '', 0);
INSERT INTO public.sys_dict VALUES (1571756398519545858, 1, '2022-09-19 15:01:42', 1, '2022-09-23 16:26:11', 0, 'menu-type', 'C', '菜单', 1, '', 1, '', '', 0);
INSERT INTO public.sys_dict VALUES (1572496927817646082, 1, '2022-09-21 16:04:18', 1, '2022-09-23 16:26:11', 0, 'system-is', 'true', '是', 1, '', 0, '', '', 0);
INSERT INTO public.sys_dict VALUES (1572497045488844801, 1, '2022-09-21 16:04:46', 1, '2022-09-23 16:26:11', 0, 'system-is', 'false', '否', 1, '', 1, '', '', 0);
INSERT INTO public.sys_dict VALUES (1573228332004589570, 1, '2022-09-23 16:30:38', 1, '2022-09-23 16:29:04', 1, 'system-gender', '3', '未知', 1, '', 0, '', '', 1573228352636370946);
INSERT INTO public.sys_dict VALUES (1573228535860346881, 1, '2022-09-23 16:31:27', 1, '2022-09-23 16:31:27', 0, 'system-gender', '1', '男', 1, '', 0, '', '', 0);
INSERT INTO public.sys_dict VALUES (1573229306135887873, 1, '2022-09-23 16:34:30', 1, '2022-09-23 16:34:30', 0, 'system-gender', '2', '女', 1, '', 0, '', '', 0);
INSERT INTO public.sys_dict VALUES (1579411248996839425, 1, '2022-10-10 17:59:20', 1, '2022-10-10 18:35:54', 0, 'notice-type', '1', 'userId', 1, '使用 userId 关联了用户的数据', 0, '', 'warning', 0);
INSERT INTO public.sys_dict VALUES (1579412543744929794, 1, '2022-10-10 18:04:29', 1, '2022-10-10 18:36:04', 0, 'notice-type', '2', 'roleId', 1, '使用了 roleId 参数关联了角色的数据', 0, '', '', 0);
INSERT INTO public.sys_dict VALUES (1640961624411418625, 1, '2023-03-29 14:18:33.507', 1, '2023-03-29 14:18:33.508', 0, 'user-type', '03', '微信用户', 1, '', 0, ' ', ' ', 0);
INSERT INTO public.sys_dict VALUES (1570619926655647745, 1, '2022-09-16 11:45:46', 1, '2023-03-29 14:21:39.053', 0, 'user-type', '01', '临时用户', 1, '', 1, '', '', 0);
INSERT INTO public.sys_dict VALUES (1640968617578713090, 1, '2023-03-29 14:46:20.806', 1, '2023-03-29 14:46:20.807', 0, 'user-type', '04', '外来用户', 1, '', 0, ' ', ' ', 0);
INSERT INTO public.sys_dict VALUES (1668869050355597314, 1, '2023-06-14 14:32:42.348', 1, '2023-06-14 14:32:42.348', 0, 'is', '1', '是', 1, '', 0, ' ', ' ', 0);
INSERT INTO public.sys_dict VALUES (1668869084832776194, 1, '2023-06-14 14:32:50.568', 1, '2023-06-14 14:32:50.568', 0, 'is', '0', '否', 1, '', 1, ' ', ' ', 0);
INSERT INTO public.sys_dict VALUES (1678652455565914113, 1, '2023-07-11 14:28:27.92', 1, '2023-07-11 14:28:27.92', 0, 'lf_node_type', 'custom-node-start', '开始节点', 1, '', 0, ' ', ' ', 0);
INSERT INTO public.sys_dict VALUES (1678652511895416834, 1, '2023-07-11 14:28:41.349', 1, '2023-07-11 14:28:41.349', 0, 'lf_node_type', 'custom-node-user', '用户任务', 1, '', 1, ' ', ' ', 0);
INSERT INTO public.sys_dict VALUES (1678652564928196609, 1, '2023-07-11 14:28:53.992', 1, '2023-07-11 14:28:53.992', 0, 'lf_node_type', 'custom-node-service', '系统任务', 1, '', 2, ' ', ' ', 0);
INSERT INTO public.sys_dict VALUES (1678652638152355842, 1, '2023-07-11 14:29:11.451', 1, '2023-07-11 14:29:11.451', 0, 'lf_node_type', 'custom-node-judgment', '条件判断', 1, '', 3, ' ', ' ', 0);
INSERT INTO public.sys_dict VALUES (1678652695337496577, 1, '2023-07-11 14:29:25.085', 1, '2023-07-11 14:29:25.085', 0, 'lf_node_type', 'custom-node-end', '结束节点', 1, '', 4, ' ', ' ', 0);
INSERT INTO public.sys_dict VALUES (1678652766699384834, 1, '2023-07-11 14:29:42.099', 1, '2023-07-11 14:29:42.099', 0, 'lf_node_type', 'custom-group', '分组', 1, '', 5, ' ', ' ', 0);
INSERT INTO public.sys_dict VALUES (1539855889231945730, 1, '2022-06-23 14:20:28', 1, '2022-09-23 16:26:11', 0, 'authorized-grant-type', 'taybct', '同步密码模式', 1, '', 5, '', '', 0);
INSERT INTO public.sys_dict VALUES (1633006373893042178, 1, '2023-03-07 15:27:13.981285', 1, '2023-03-07 15:27:13.982937', 0, 'authorized-grant-type', 'taybct_refresh', 'taybct_refresh', 1, '', 0, '', '', 0);
INSERT INTO public.sys_dict VALUES (1679680520972615681, 1, '2023-07-14 10:33:37.811', 1, '2025-07-17 16:52:35.030509', 0, 'lf_process_type', 'normal', '普通流程', 1, '', 0, ' ', ' ', 0);
INSERT INTO public.sys_dict VALUES (1538729077403729921, 1, '2022-06-20 11:42:55', 1, '2025-07-18 11:52:39.294871', 0, 'system-status', '0', '禁用', 1, '', 1, '', 'danger', 0);
INSERT INTO public.sys_dict VALUES (1538729015877484545, 1, '2022-06-20 11:42:40', 1, '2025-07-18 11:52:45.974772', 0, 'system-status', '1', '启用', 1, '', 0, '', 'success', 0);
INSERT INTO public.sys_dict VALUES (1964007849411747841, 1, '2025-09-06 00:48:55.458958', 1, '2025-09-06 00:48:55.459958', 0, 'lf_form_type', 'form', '表单', 1, NULL, 0, ' ', ' ', 0);
INSERT INTO public.sys_dict VALUES (1960154603698368513, 1, '2025-08-26 09:37:30.095657', 1, '2025-08-26 09:37:30.095657', 0, 'notice-topic', 'SYS_NOTICE', '系统通知', 1, NULL, 0, ' ', ' ', 0);
INSERT INTO public.sys_dict VALUES (1960154704332304385, 1, '2025-08-26 09:37:54.096884', 1, '2025-08-26 09:38:01.372155', 0, 'notice-topic', 'SYS_MESSAGE', '系统消息', 1, NULL, 0, ' ', ' ', 0);
INSERT INTO public.sys_dict VALUES (1960154806581047297, 1, '2025-08-26 09:38:18.467045', 1, '2025-08-26 09:38:18.467045', 0, 'notice-topic', 'SYS_TODO', '系统待办', 1, NULL, 0, ' ', ' ', 0);
INSERT INTO public.sys_dict VALUES (1964008370499493889, 1, '2025-09-06 00:50:59.696286', 1, '2025-09-08 14:33:08.52568', 0, 'lf_form_type', 'component', '组件', 1, NULL, 0, ' ', ' ', 0);


--
-- Data for Name: sys_dict_type; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.sys_dict_type VALUES (1539853897667354625, 1, '2022-06-23 14:12:33', 1, '2022-09-23 16:26:04', 0, '性别', 'system-gender', 1, '', 0);
INSERT INTO public.sys_dict_type VALUES (1539854788155842562, 1, '2022-06-23 14:16:05', 1, '2022-09-23 16:26:04', 0, '客户端授权模式', 'authorized-grant-type', 1, '', 0);
INSERT INTO public.sys_dict_type VALUES (1570614325850521601, 1, '2022-09-16 11:23:31', 1, '2022-09-23 16:26:04', 0, '用户类型', 'user-type', 1, '', 0);
INSERT INTO public.sys_dict_type VALUES (1571756222585270273, 1, '2022-09-19 15:01:00', 1, '2022-09-23 16:26:04', 0, '菜单类型', 'menu-type', 1, '', 0);
INSERT INTO public.sys_dict_type VALUES (1572496669654040577, 1, '2022-09-21 16:03:16', 1, '2022-09-23 16:26:04', 0, '系统断言', 'system-is', 1, '', 0);
INSERT INTO public.sys_dict_type VALUES (1579408522250448898, 1, '2022-10-10 17:48:30', 1, '2022-10-10 17:48:30', 0, '通知类型', 'notice-type', 1, '通知类型', 0);
INSERT INTO public.sys_dict_type VALUES (1668869003685576706, 1, '2023-06-14 14:32:31.218', 1, '2023-06-14 14:32:31.218', 0, '是否', 'is', 1, '', 0);
INSERT INTO public.sys_dict_type VALUES (1678652327878717442, 1, '2023-07-11 14:27:57.476', 1, '2023-07-11 14:27:57.476', 0, '流程节点类型', 'lf_node_type', 1, '', 0);
INSERT INTO public.sys_dict_type VALUES (1679680386712944641, 1, '2023-07-14 10:33:05.801', 1, '2025-07-17 16:52:35.04473', 0, '流程类型', 'lf_process_type', 1, '', 0);
INSERT INTO public.sys_dict_type VALUES (1537328288877662209, 1, '2022-06-16 14:56:41', 1, '2025-07-18 11:52:39.299656', 0, '系统状态', 'system-status', 1, '', 0);
INSERT INTO public.sys_dict_type VALUES (1960154447280189441, 1, '2025-08-26 09:36:52.80263', 1, '2025-08-26 09:36:52.80263', 0, '通知主题（类型）', 'notice-topic', 1, '区分通知/消息/待办等通知的类型', 0);
INSERT INTO public.sys_dict_type VALUES (1964007608625143810, 1, '2025-09-06 00:47:58.051979', 1, '2025-09-06 00:47:58.051979', 0, '流程表单类型', 'lf_form_type', 1, NULL, 0);


--
-- Data for Name: sys_file; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.sys_file VALUES (1968197430646771713, '/2025/09/17/7cde326c747b4708b26d55810ab6b58b.png', '2025-09-17 14:16:49.477207', 1, '2025-09-17 14:16:49.477207', 0, NULL, NULL, 0, 'local', 'png', 1, NULL);
INSERT INTO public.sys_file VALUES (1968197620992675841, '/2025/09/17/3f3d0e9ea16b40ea90543e85dfa2b7fa.png', '2025-09-17 14:17:34.848572', 1, '2025-09-17 14:17:34.848572', 0, NULL, NULL, 0, 'local', 'png', 1, NULL);
INSERT INTO public.sys_file VALUES (1969954430866968578, '/2025/09/22/559ee50d2d3640ddbb2f468612d22323.docx', '2025-09-22 10:38:30.973013', 1, '2025-09-22 10:38:30.977184', 0, NULL, NULL, 0, 'local', NULL, 1, NULL);
INSERT INTO public.sys_file VALUES (1969958015533072385, '/2025/09/22/68b86331dd154e22a0cf98562838abb0.docx', '2025-09-22 10:52:45.619617', 1, '2025-09-22 10:52:45.619617', 0, NULL, NULL, 0, 'local', 'zip', 1, NULL);
INSERT INTO public.sys_file VALUES (1980928625595760641, '/2025/10/22/b885903c47934d2d9761acc1fd3a463f.png', '2025-10-22 17:26:02.880162', 1, '2025-10-22 17:26:02.881673', 0, NULL, NULL, 0, 'local', 'png', 1, NULL);
INSERT INTO public.sys_file VALUES (2029041219371835394, '2026/03/04/31e360154477492caaaa0cd879d280df.jpg', '2026-03-04 11:48:19.123413', 1945059926271860737, '2026-03-04 11:48:19.125945', 0, NULL, NULL, 0, 'rustfs', 'jpg', 1945059926271860737, NULL);


--
-- Data for Name: sys_history_record; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- Data for Name: sys_menu; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.sys_menu VALUES (1529380639935463426, '百度AI', 0, 1, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":1,"transition":{}}', 1001, 'BaiduAI', 'baidu-ai', 'https://chat.baidu.com/', '', 1, 'C', 0, 1, 'ri:baidu-fill', 0, 1, '2022-06-25 12:08:43', 1, '2025-09-17 15:29:02.799588', 1);
INSERT INTO public.sys_menu VALUES (1963544670945005572, '我提交的', 1961000320654487554, 0, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":0,"transition":{},"params":{}}', 5, 'FlowSubmitted', '/lf/process/userRequestList', 'lf/process/me', NULL, 1, 'C', 0, 1, 'ion:push', 1, 1, '2025-09-04 18:08:25.108724', 1, '2025-09-15 16:21:06.469596', 0);
INSERT INTO public.sys_menu VALUES (6, '角色管理', 4, 1, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":0,"transition":{}, "routeCountConfig":{"name":"role", "params":{}}}', 1, 'role', 'role', 'system/role/index', NULL, 1, 'C', 0, 1, 'carbon:user-role', 0, NULL, NULL, 1, '2022-08-24 16:06:27', 0);
INSERT INTO public.sys_menu VALUES (1475197863846027266, '客户端管理', 4, 1, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":0,"transition":{}}', 7, 'client', 'client', 'system/client/index', NULL, 1, 'C', 0, 1, 'gridicons:share-computer', 0, 1, '2022-06-17 10:39:06', 1, '2022-09-21 16:18:12', 0);
INSERT INTO public.sys_menu VALUES (1572500323467444226, '字典信息', 4, 0, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":0,"transition":{}}', 5, 'dict', 'dict/:dictCode', 'system/dict/index', NULL, 0, 'C', 1, 1, 'arcticons:colordict', 0, 1, '2022-09-21 16:17:47', 1, '2022-10-10 17:51:59', 0);
INSERT INTO public.sys_menu VALUES (1537625854055940097, '参数管理', 4, 1, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":0,"transition":{}}', 6, 'config', 'config', 'system/config/index', NULL, 1, 'C', 0, 1, 'icon-park-solid:config', 0, 1, '2022-06-17 10:39:06', 1, '2022-09-21 16:18:02', 0);
INSERT INTO public.sys_menu VALUES (1575299088586797058, '租户管理', 4, 1, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":0,"transition":{}}', 8, 'tenant', 'tenant', 'system/tenant/index', NULL, 1, 'C', 0, 1, 'fa-solid:house-user', 0, 1, '2022-09-29 09:39:05', 1, '2022-09-29 09:39:05', 0);
INSERT INTO public.sys_menu VALUES (4, '系统管理', 0, 0, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":0,"transition":{}}', 99, 'system', '/system', 'Layout', '/system/user', 1, 'M', 0, 1, 'grommet-icons:system', 0, NULL, NULL, 1, '2023-06-28 13:49:36.402', 0);
INSERT INTO public.sys_menu VALUES (1563061288516792322, '日志管理', 1627485035375833090, 0, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":0,"transition":{}}', 10, 'adminLog', 'admin-log', 'system/log/index', NULL, 1, 'C', 0, 1, 'bx:log-in', 0, 1, '2022-08-26 15:10:26', 1, '2022-09-29 09:39:14', 0);
INSERT INTO public.sys_menu VALUES (1627485035375833090, '系统监控', 0, 1, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":0,"transition":{}}', 99, 'monitoring', '/monitoring', 'Layout', '/monitoring/scheduling-task', 1, 'M', 0, 1, 'eos-icons:monitoring', 0, 1, '2023-02-20 09:47:24', 1, '2023-06-14 16:04:56.904', 0);
INSERT INTO public.sys_menu VALUES (1631227390958325762, '任务调度日志', 1627485035375833090, 0, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":0,"transition":{}}', 1, 'SchedulingTaskLog', 'scheduling-task-log', 'scheduling/log', NULL, 1, 'C', 0, 1, 'icon-park-solid:log', 0, 1, '2023-03-02 17:38:11.406762', 1, '2023-03-02 17:38:29.894264', 0);
INSERT INTO public.sys_menu VALUES (1547818807554617346, '二级菜单2', 1547787400883089410, 1, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":0,"transition":{}}', 0, 'ceshi2', 'ceshi2-2', 'nested/menu2/index', NULL, 1, 'C', 0, 1, 'bx:menu-alt-left', 0, 1, '2022-07-15 13:42:15', 1, '2022-08-26 11:44:51', 0);
INSERT INTO public.sys_menu VALUES (1547835699233173505, '二级菜单1', 1547787400883089410, 1, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":0,"transition":{}}', 0, 'ceshi1', 'ceshi2-1', 'Layout', NULL, 1, 'M', 0, 1, 'bx:menu-alt-left', 0, 1, '2022-07-15 14:49:23', 1, '2022-08-26 14:04:50', 0);
INSERT INTO public.sys_menu VALUES (7, '用户管理', 4, 1, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":0,"transition":{},"routeCountConfig":{"name":"user","params":{}}}', 0, 'user', 'user', 'system/user/index', NULL, 1, 'C', 0, 1, 'bxs:user', 0, NULL, NULL, 1, '2026-01-27 18:30:39.966857', 0);
INSERT INTO public.sys_menu VALUES (1547787400883089410, '一级菜单', 0, 1, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":0,"transition":{}}', 97, 'ceshi', '/ceshi', 'Layout', NULL, 1, 'M', 0, 1, 'bx:menu-alt-left', 0, 1, '2022-07-15 11:37:28', 1, '2022-08-26 14:26:03', 0);
INSERT INTO public.sys_menu VALUES (5, '菜单管理', 4, 1, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":0,"transition":{}}', 2, 'menu', 'menu', 'system/menu/index', NULL, 1, 'C', 0, 1, 'bi:menu-button-fill', 0, NULL, NULL, 1, '2022-08-24 16:08:14', 0);
INSERT INTO public.sys_menu VALUES (1795660210988138497, '部门管理', 4, 0, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":0,"transition":{}}', 2, 'Dept', 'dept', 'system/dept/index', NULL, 1, 'C', 0, 1, 'eos-icons:organization', 0, 1, '2024-05-29 11:35:30.712', 1, '2024-05-29 11:35:30.712', 0);
INSERT INTO public.sys_menu VALUES (1962731950251192321, '流程发布列表', 1961000320654487554, 0, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":0,"transition":{}}', 2, 'FlowDesignRL', '/lf/rl/:id', 'lf/release/index', NULL, 0, 'C', 1, 1, NULL, 1, 1, '2025-09-02 12:18:57.395281', 1, '2025-09-04 18:04:03.318503', 0);
INSERT INTO public.sys_menu VALUES (1963542266031755265, '我收到的', 1961000320654487554, 0, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":0,"transition":{}}', 4, 'FlowReceived', '/lf/received', 'Layout', NULL, 1, 'M', 0, 1, 'material-symbols:call-received', 1, 1, '2025-09-04 17:58:51.730793', 1, '2025-09-04 18:04:16.398395', 0);
INSERT INTO public.sys_menu VALUES (1963544670945005570, '已办', 1963542266031755265, 0, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":0,"transition":{}}', 2, 'FlowDone', '/lf/received/done', 'lf/received/done', NULL, 1, 'C', 0, 1, 'ant-design:file-done-outlined', 1, 1, '2025-09-04 18:08:25.108724', 1, '2025-09-04 18:09:00.294234', 0);
INSERT INTO public.sys_menu VALUES (1963544670945005569, '待办', 1963542266031755265, 0, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":0,"transition":{}}', 1, 'FlowTodo', '/lf/received/todo', 'lf/received/todo', NULL, 1, 'C', 0, 1, 'wpf:todo-list', 1, 1, '2025-09-04 18:08:25.108724', 1, '2025-09-04 18:09:00.294234', 0);
INSERT INTO public.sys_menu VALUES (1963544670945005571, '抄送', 1963542266031755265, 0, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":0,"transition":{}}', 3, 'FlowCC', '/lf/received/cc', 'lf/received/cc', NULL, 1, 'C', 0, 1, 'lucide:rotate-ccw-square', 1, 1, '2025-09-04 18:08:25.108724', 1, '2025-09-04 18:09:00.294234', 0);
INSERT INTO public.sys_menu VALUES (1961001205065428993, '流程设计', 1961000320654487554, 0, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":0,"transition":{}}', 1, 'FlowDesign', '/lf/design', 'lf/design/index', NULL, 1, 'C', 0, 1, 'iconoir:design-nib', 1, 1, '2025-08-28 17:41:35.587189', 1, '2025-09-04 11:51:31.391115', 0);
INSERT INTO public.sys_menu VALUES (1963450958801895426, '发起申请', 1963450958801895425, 0, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":0,"transition":{}}', 1, 'FlowProcessInitiate', '/lf/process/initiate', 'lf/process/initiate', NULL, 1, 'C', 0, 1, 'lucide:send', 1, 1, '2025-09-04 11:56:02.39554', 1, '2025-09-04 18:04:10.983161', 0);
INSERT INTO public.sys_menu VALUES (1963450958801895425, '流程申请', 1961000320654487554, 0, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":0,"transition":{}}', 3, 'FlowProcess', '/lf/process', 'Layout', NULL, 1, 'M', 0, 1, 'carbon:ibm-event-processing', 1, 1, '2025-09-04 11:56:02.39554', 1, '2025-09-04 18:04:10.983161', 0);
INSERT INTO public.sys_menu VALUES (1964010182879223809, '表单设计', 1961000320654487554, 0, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":0,"transition":{}}', 2, 'FlowFormDesign', '/lf/form/design', 'lf/form/design/index', NULL, 1, 'C', 0, 1, 'fluent:form-sparkle-20-regular', 1, 1, '2025-09-06 00:58:11.800388', 1, '2025-09-06 00:58:25.561666', 0);
INSERT INTO public.sys_menu VALUES (1962731950251192333, '表单发布列表', 1961000320654487554, 0, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":0,"transition":{}}', 2, 'FlowFormDesignRL', '/lf/frl/:id', 'lf/form/release/index', NULL, 0, 'C', 1, 1, NULL, 1, 1, '2025-09-02 12:18:57.395281', 1, '2025-09-04 18:04:03.318503', 0);
INSERT INTO public.sys_menu VALUES (0, 'Layout', NULL, 1, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":0,"transition":{}}', 0, 'Layout', 'Layout', 'Layout', NULL, 1, 'M', 1, 0, NULL, 0, NULL, NULL, NULL, '2022-06-22 09:14:06', 0);
INSERT INTO public.sys_menu VALUES (1961000320654487554, '流程管理', 0, 0, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":0,"transition":{}}', 100, 'flow-manage', '/flow-manage', 'Layout', NULL, 1, 'M', 0, 1, 'ri:flow-chart', 1, 1, '2025-08-28 17:38:04.730677', 1, '2025-08-28 17:40:36.577463', 0);
INSERT INTO public.sys_menu VALUES (1572502356924743682, '个人中心', 4, 0, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":0,"transition":{}}', 97, 'personal', 'personal', 'system/personal/index', NULL, 1, 'C', 1, 1, 'akar-icons:laptop-device', 0, 1, '2022-09-21 16:25:52', 1, '2022-09-21 16:25:52', 0);
INSERT INTO public.sys_menu VALUES (1962440040961822722, '流程图设计', 1961000320654487554, 0, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":0,"transition":{}}', 2, 'FlowDesignD', '/lf/d/:source/:id', 'lf/design/components/flow-designer/index', NULL, 0, 'C', 1, 1, NULL, 1, 1, '2025-09-01 16:59:00.804062', 1, '2025-09-04 18:03:58.897567', 0);
INSERT INTO public.sys_menu VALUES (1963450958801895427, '申请列表', 1963450958801895425, 0, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":0,"transition":{},"params":{},"extraIcon":""}', 2, 'FlowProcessList', '/lf/process/list', 'lf/process/list', NULL, 1, 'C', 0, 1, 'lucide:list-start', 1, 1, '2025-09-04 11:56:02.39554', 1, '2025-09-15 16:30:54.462305', 0);
INSERT INTO public.sys_menu VALUES (1475111131305844738, '权限管理', 4, 1, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":0,"transition":{}}', 3, 'permission', 'permission', 'system/permission/index', NULL, 1, 'C', 0, 1, 'icon-park-twotone:permissions', 0, NULL, NULL, 1, '2022-08-24 16:09:04', 0);
INSERT INTO public.sys_menu VALUES (1537320455847165953, '字典管理', 4, 1, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":0,"transition":{}}', 4, 'dictType', 'dict-type', 'system/dict-type/index', NULL, 1, 'C', 0, 1, 'arcticons:colordict', 0, 1, '2022-06-16 14:25:33', 1, '2022-08-26 16:42:41', 0);
INSERT INTO public.sys_menu VALUES (1537698325769674753, '在线用户', 1627485035375833090, 1, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":0,"transition":{}}', 9, 'onlineUser', 'online-user', 'system/online-user/index', NULL, 1, 'C', 0, 1, 'carbon:user-online', 0, 1, '2022-06-17 15:27:05', 1, '2022-09-29 09:39:11', 0);
INSERT INTO public.sys_menu VALUES (1627485430827397122, '任务调度', 1627485035375833090, 1, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":0,"transition":{}}', 0, 'SchedulingTask', 'scheduling-task', 'scheduling/index', NULL, 1, 'C', 0, 1, 'material-symbols:schedule-outline', 0, 1, '2023-02-20 09:48:59', 1, '2023-02-20 09:53:16', 0);
INSERT INTO public.sys_menu VALUES (1547835850341363713, '三级菜单', 1547835699233173505, 1, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":0,"transition":{}}', 0, 'ceshi3', 'ceshi3', 'nested/menu1/menu1-1/index', '', 0, 'C', 0, 1, 'bx:menu-alt-left', 0, 1, '2022-07-15 14:49:59', 1, '2022-08-26 13:54:16', 0);
INSERT INTO public.sys_menu VALUES (1964010182879223810, '自定义表单组件', 1961000320654487554, 0, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":0,"transition":{}}', 2, 'FlowFormCustomComponents', '/lf/form/custom-components', 'lf/form/custom-components/index', NULL, 1, 'C', 0, 1, 'uiw:component', 1, 1, '2025-09-06 00:58:11.800388', 1, '2025-09-06 00:58:25.561666', 0);
INSERT INTO public.sys_menu VALUES (1964010182879223811, '动态表单设计', 1961000320654487554, 0, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":0,"transition":{}}', 2, 'FlowFormDesignD', '/lf/fd/:source/:id', 'lf/form/components/form-designer/index', NULL, 0, 'C', 1, 1, NULL, 1, 1, '2025-09-01 16:59:00.804062', 1, '2025-09-04 18:03:58.897567', 0);
INSERT INTO public.sys_menu VALUES (1631227390958325768, 'mangocrisp', 0, 1, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":2,"transition":{}}', 999, 'mangocrisp', NULL, 'https://mangocrisp.github.io', NULL, 1, 'C', 0, 1, 'entypo-social:github-with-circle', 1, 1, '2023-03-02 17:38:11.406762', 1, '2025-09-17 15:48:18.828784', 1);
INSERT INTO public.sys_menu VALUES (1631227390958325769, '后端接口文档', 0, 1, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":2,"transition":{}}', 999, 'RequestApi', NULL, 'http://127.0.0.1:9102/doc.html', NULL, 1, 'C', 0, 1, 'carbon:api', 1, 1, '2023-03-02 17:38:11.406762', 1, '2025-09-17 15:48:18.828784', 1);
INSERT INTO public.sys_menu VALUES (1944928279526395906, '豆包', 0, 1, '{"hiddenTag":false,"fixedTag":false,"menuType":1,"transition":{"enterTransition":"tada","leaveTransition":"swing"},"frameLoading":true}', 1000, 'Doubao', 'doubao', 'https://www.doubao.com/chat', NULL, 1, 'C', 0, 1, 'hugeicons:ai-search', 1, 1, '2025-07-15 09:13:31.528387', 1, '2025-09-17 15:47:17.818072', 1);
INSERT INTO public.sys_menu VALUES (1969941885586255873, '在线文档', 0, 0, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"transition":{},"menuType":0}', 96, 'OnlineDocument', '/onlineDoc', 'Layout', NULL, 1, 'C', 0, 1, 'ep:document', 1, 1, '2025-09-22 09:48:39.944954', 1, '2025-09-23 10:45:05.86194', 0);
INSERT INTO public.sys_menu VALUES (1969942162087358465, '在线文档', 1969941885586255873, 0, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"transition":{},"menuType":0}', 0, 'OnlyOffice', '/online-doc', 'online-doc/index.vue', NULL, 1, 'C', 0, 1, 'ep:document-copy', 1, 1, '2025-09-22 09:49:45.854123', 1, '2025-09-23 10:49:04.148867', 0);
INSERT INTO public.sys_menu VALUES (2101558593198845954, '后端接口', 0, 1, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"menuType":2,"transition":{}}', 1000, 'RequestAPI', 'requestapi', 'http://127.0.0.1:9102/doc.html', '', 1, 'C', 0, 1, 'ri:link', 1, 1, '2026-09-20 14:26:28.350421', 1, '2026-09-20 14:29:56.444721', 1);
INSERT INTO public.sys_menu VALUES (1968222484428328962, 'PureAdmin', 0, 1, '{"frameLoading":true,"hiddenTag":false,"fixedTag":false,"transition":{},"menuType":2}', 998, 'pureadmin', NULL, 'https://pure-admin.cn', NULL, 1, 'C', 0, 0, 'ep:link', 1, 1, '2025-09-17 15:56:22.760388', 1, '2025-09-17 15:56:22.761899', 1);


--
-- Data for Name: sys_notice; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.sys_notice VALUES (1960231481448706050, 1945059926271860737, '2025-08-26 14:42:59.182269', 1945059926271860737, '2025-08-26 14:42:59.182269', 0, '通知', '通知18', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960231496460120066, 1945059926271860737, '2025-08-26 14:43:02.755458', 1945059926271860737, '2025-08-26 14:43:02.756965', 0, '通知', '通知19', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960155764673327106, 1945059926271860737, '2025-08-26 09:42:06.897135', 1945059926271860737, '2025-08-26 09:42:06.897135', 0, '简单消息', '如果是发给指定的人', '1', 0, '{"extra": "消息", "status": "success"}', 'SYS_MESSAGE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960156433891307522, 1945059926271860737, '2025-08-26 09:44:46.444202', 1945059926271860737, '2025-08-26 09:44:46.444202', 0, '消息啊', '消息2', '1', 0, '{"extra": "消息", "status": "success"}', 'SYS_MESSAGE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960156852499623937, 1945059926271860737, '2025-08-26 09:46:26.249796', 1945059926271860737, '2025-08-26 09:46:26.249796', 0, '消息啊', '消息3', '1', 0, '{"extra": "消息", "status": "success"}', 'SYS_MESSAGE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960156901019332610, 1945059926271860737, '2025-08-26 09:46:37.818572', 1945059926271860737, '2025-08-26 09:46:37.818572', 0, '消息啊', '消息4', '1', 0, '{"extra": "消息", "status": "success"}', 'SYS_MESSAGE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960231518476021762, 1945059926271860737, '2025-08-26 14:43:08.011074', 1945059926271860737, '2025-08-26 14:43:08.011074', 0, '通知', '通知20', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960159873002483713, 1945059926271860737, '2025-08-26 09:58:26.395391', 1945059926271860737, '2025-08-26 09:58:26.395391', 0, '通知', '通知6', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960159614281035778, 1945059926271860737, '2025-08-26 09:57:24.719685', 1945059926271860737, '2025-08-26 09:57:24.719685', 0, '通知', '通知4', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960159686263681026, 1945059926271860737, '2025-08-26 09:57:41.875542', 1945059926271860737, '2025-08-26 09:57:41.875542', 0, '通知', '通知5', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1, 1, '2025-08-25 18:03:48', NULL, NULL, 0, '消息通知', '简单的消息通知', '1', 1, '{"extra": "简单消息", "status": "primary"}', 'SYS_NOTICE', NULL, 1, 'Amy', NULL);
INSERT INTO public.sys_notice VALUES (1960158885201948673, 1945059926271860737, '2025-08-26 09:54:30.888896', 1945059926271860737, '2025-08-26 09:54:30.888896', 0, '通知', '通知2', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960159400845488130, 1945059926271860737, '2025-08-26 09:56:33.824181', 1945059926271860737, '2025-08-26 09:56:33.825701', 0, '通知', '通知3', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960231289991311361, 1945059926271860737, '2025-08-26 14:42:13.538897', 1945059926271860737, '2025-08-26 14:42:13.538897', 0, '通知', '通知7', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960231311231266817, 1945059926271860737, '2025-08-26 14:42:18.605283', 1945059926271860737, '2025-08-26 14:42:18.605283', 0, '通知', '通知8', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960231331154210817, 1945059926271860737, '2025-08-26 14:42:23.353111', 1945059926271860737, '2025-08-26 14:42:23.353111', 0, '通知', '通知9', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960231351681134594, 1945059926271860737, '2025-08-26 14:42:28.248826', 1945059926271860737, '2025-08-26 14:42:28.248826', 0, '通知', '通知10', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960231369402068994, 1945059926271860737, '2025-08-26 14:42:32.469361', 1945059926271860737, '2025-08-26 14:42:32.469361', 0, '通知', '通知11', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960231383738200065, 1945059926271860737, '2025-08-26 14:42:35.880347', 1945059926271860737, '2025-08-26 14:42:35.880347', 0, '通知', '通知12', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960231398535704578, 1945059926271860737, '2025-08-26 14:42:39.421711', 1945059926271860737, '2025-08-26 14:42:39.421711', 0, '通知', '通知13', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960231412779560961, 1945059926271860737, '2025-08-26 14:42:42.805826', 1945059926271860737, '2025-08-26 14:42:42.805826', 0, '通知', '通知14', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960231430857011202, 1945059926271860737, '2025-08-26 14:42:47.114455', 1945059926271860737, '2025-08-26 14:42:47.114455', 0, '通知', '通知15', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960231447034441729, 1945059926271860737, '2025-08-26 14:42:50.975516', 1945059926271860737, '2025-08-26 14:42:50.97704', 0, '通知', '通知16', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960236790028283905, 1945059926271860737, '2025-08-26 15:04:04.847517', 1945059926271860737, '2025-08-26 15:04:04.847517', 0, '通知', '通知21', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960237341302435842, 1945059926271860737, '2025-08-26 15:06:16.282814', 1945059926271860737, '2025-08-26 15:06:16.284327', 0, '通知', '通知22', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960239443273605121, 1945059926271860737, '2025-08-26 15:14:37.423255', 1945059926271860737, '2025-08-26 15:14:37.423255', 0, '通知', '通知23', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960240011853455362, 1945059926271860737, '2025-08-26 15:16:52.981861', 1945059926271860737, '2025-08-26 15:16:52.981861', 0, '通知', '通知24', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960240127318450177, 1945059926271860737, '2025-08-26 15:17:20.523879', 1945059926271860737, '2025-08-26 15:17:20.524881', 0, '通知', '通知25', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960240153931309058, 1945059926271860737, '2025-08-26 15:17:26.870125', 1945059926271860737, '2025-08-26 15:17:26.870125', 0, '通知', '通知26', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960240211116449793, 1945059926271860737, '2025-08-26 15:17:40.500352', 1945059926271860737, '2025-08-26 15:17:40.500352', 0, '通知', '通知27', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960240238505254914, 1945059926271860737, '2025-08-26 15:17:47.02666', 1945059926271860737, '2025-08-26 15:17:47.02666', 0, '通知', '通知28', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960158444405764097, 1945059926271860737, '2025-08-26 09:52:45.792064', 1945059926271860737, '2025-08-26 09:52:45.792064', 0, '待办', '待办2', '1', 1, '{"extra": "加快处理", "status": "danger"}', 'SYS_TODO', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960158286964174850, 1945059926271860737, '2025-08-26 09:52:08.254074', 1945059926271860737, '2025-08-26 09:52:08.254074', 0, '待办', '待办1', '1', 1, '{"extra": "加快处理", "status": "danger"}', 'SYS_TODO', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960159235019485186, 1945059926271860737, '2025-08-26 09:55:54.286552', 1945059926271860737, '2025-08-26 09:55:54.286552', 0, '消息', '消息6', '1', 1, '{"extra": "你的朋友", "status": "info"}', 'SYS_MESSAGE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960240270616846338, 1945059926271860737, '2025-08-26 15:17:54.688669', 1945059926271860737, '2025-08-26 15:17:54.688669', 0, '通知', '通知29', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960241197428006913, 1945059926271860737, '2025-08-26 15:21:35.655874', 1945059926271860737, '2025-08-26 15:21:35.655874', 0, '通知', '通知30', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960241245045940225, 1945059926271860737, '2025-08-26 15:21:47.00945', 1945059926271860737, '2025-08-26 15:21:47.01045', 0, '通知', '通知31', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960243192352235521, 1945059926271860737, '2025-08-26 15:29:31.27971', 1945059926271860737, '2025-08-26 15:29:31.27971', 0, '通知', '通知32', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960243596582477826, 1945059926271860737, '2025-08-26 15:31:07.661129', 1945059926271860737, '2025-08-26 15:31:07.661129', 0, '通知', '通知33', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960243745857757185, 1945059926271860737, '2025-08-26 15:31:43.249057', 1945059926271860737, '2025-08-26 15:31:43.249057', 0, '通知', '通知34', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960243792578109442, 1945059926271860737, '2025-08-26 15:31:54.384645', 1945059926271860737, '2025-08-26 15:31:54.384645', 0, '通知', '通知35', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960244721427701761, 1945059926271860737, '2025-08-26 15:35:35.845782', 1945059926271860737, '2025-08-26 15:35:35.845782', 0, '通知', '通知36', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960244808342069250, 1945059926271860737, '2025-08-26 15:35:56.553912', 1945059926271860737, '2025-08-26 15:35:56.553912', 0, '通知', '通知37', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960244894014922753, 1945059926271860737, '2025-08-26 15:36:16.984018', 1945059926271860737, '2025-08-26 15:36:16.984018', 0, '通知', '通知38', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960245059492798466, 1945059926271860737, '2025-08-26 15:36:56.439966', 1945059926271860737, '2025-08-26 15:36:56.439966', 0, '通知', '通知39', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960245221158051841, 1945059926271860737, '2025-08-26 15:37:34.987826', 1945059926271860737, '2025-08-26 15:37:34.987826', 0, '通知', '通知40', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960245553665695746, 1945059926271860737, '2025-08-26 15:38:54.264237', 1945059926271860737, '2025-08-26 15:38:54.264237', 0, '通知', '通知41', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960245852543410177, 1945059926271860737, '2025-08-26 15:40:05.522775', 1945059926271860737, '2025-08-26 15:40:05.522775', 0, '通知', '通知42', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960245985095999490, 1945059926271860737, '2025-08-26 15:40:37.124283', 1945059926271860737, '2025-08-26 15:40:37.124283', 0, '通知', '通知43', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960246291875782657, 1945059926271860737, '2025-08-26 15:41:50.267203', 1945059926271860737, '2025-08-26 15:41:50.267203', 0, '通知', '通知44', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960247299297271809, 1945059926271860737, '2025-08-26 15:45:50.455613', 1945059926271860737, '2025-08-26 15:45:50.455613', 0, '通知', '通知45', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960247364053131265, 1945059926271860737, '2025-08-26 15:46:05.8978', 1945059926271860737, '2025-08-26 15:46:05.8978', 0, '通知', '通知46', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960247608039989250, 1945059926271860737, '2025-08-26 15:47:04.067792', 1945059926271860737, '2025-08-26 15:47:04.067792', 0, '通知', '通知47', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960247750356918274, 1945059926271860737, '2025-08-26 15:47:37.98635', 1945059926271860737, '2025-08-26 15:47:37.98635', 0, '通知', '通知48', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960249944787410945, 1945059926271860737, '2025-08-26 15:56:21.191178', 1945059926271860737, '2025-08-26 15:56:21.191178', 0, '通知', '通知49', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960250154607468545, 1945059926271860737, '2025-08-26 15:57:11.204084', 1945059926271860737, '2025-08-26 15:57:11.204084', 0, '通知', '通知 50', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960250346253606914, 1945059926271860737, '2025-08-26 15:57:56.901039', 1945059926271860737, '2025-08-26 15:57:56.901039', 0, '通知', '通知 51', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960250645693358081, 1945059926271860737, '2025-08-26 15:59:08.287758', 1945059926271860737, '2025-08-26 15:59:08.287758', 0, '通知', '通知 52', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960250751977021442, 1945059926271860737, '2025-08-26 15:59:33.634256', 1945059926271860737, '2025-08-26 15:59:33.634256', 0, '通知', '通知 53', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960250988036644865, 1945059926271860737, '2025-08-26 16:00:29.912961', 1945059926271860737, '2025-08-26 16:00:29.912961', 0, '通知', '通知 54', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960251421174030337, 1945059926271860737, '2025-08-26 16:02:13.18802', 1945059926271860737, '2025-08-26 16:02:13.18802', 0, '通知', '通知 55', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960251564753444865, 1945059926271860737, '2025-08-26 16:02:47.417926', 1945059926271860737, '2025-08-26 16:02:47.417926', 0, '通知', '通知 56', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960285147794882562, 1, '2025-08-26 18:16:14.236622', 1, '2025-08-26 18:16:14.236622', 0, '消息', '消息8', '1', 1, '{"extra": "你的朋友", "status": "info"}', 'SYS_MESSAGE', NULL, 1, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960285192837513218, 1, '2025-08-26 18:16:24.972765', 1, '2025-08-26 18:16:24.972765', 0, '消息', '消息9', '1', 1, '{"extra": "你的朋友", "status": "info"}', 'SYS_MESSAGE', NULL, 1, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960159482667970561, 1945059926271860737, '2025-08-26 09:56:53.33684', 1945059926271860737, '2025-08-26 09:56:53.33684', 0, '待办', '待办3', '1', 1, '{"extra": "加快处理", "status": "danger"}', 'SYS_TODO', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960285053746003969, 1945059926271860737, '2025-08-26 18:15:51.821015', 1945059926271860737, '2025-08-26 18:15:51.823014', 0, '消息', '消息7', '1', 1, '{"extra": "你的朋友", "status": "info"}', 'SYS_MESSAGE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960524845255610369, 1945059926271860737, '2025-08-27 10:08:42.570315', 1945059926271860737, '2025-08-27 10:08:42.570315', 0, '来自你的朋友的一条私发消息', '这里是内容', '1', 1, '{"extra": "我是普通用户啊", "status": "info"}', 'SYS_MESSAGE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960251716956348417, 1945059926271860737, '2025-08-26 16:03:23.698357', 1945059926271860737, '2025-08-26 16:03:23.698357', 0, '通知通知通知通知通知通知通知通知通知通知通知通知通知通知', '通知 57通知 57通知 57通知 57通知 57通知 57通知 57通知 57', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960524962998112258, 1945059926271860737, '2025-08-27 10:09:10.634832', 1945059926271860737, '2025-08-27 10:09:10.634832', 0, '待办', '待办4', '1', 1, '{"extra": "这里发一个待办给你看看吧", "status": "danger"}', 'SYS_TODO', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960552633870118913, 1945059926271860737, '2025-08-27 11:59:07.880244', 1945059926271860737, '2025-08-27 11:59:07.880244', 0, '通知', '通知58', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960231465065754625, 1945059926271860737, '2025-08-26 14:42:55.268135', 1945059926271860737, '2025-08-26 14:42:55.268135', 0, '通知', '通知17', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960552680502390786, 1945059926271860737, '2025-08-27 11:59:19.007001', 1945059926271860737, '2025-08-27 11:59:19.008527', 0, '通知', '通知59', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960552716476936193, 1945059926271860737, '2025-08-27 11:59:27.586425', 1945059926271860737, '2025-08-27 11:59:27.586939', 0, '通知', '通知60', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960879554160050177, 1945059926271860737, '2025-08-28 09:38:11.752674', 1945059926271860737, '2025-08-28 09:38:11.752674', 0, '通知', '通知6', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960879599261401090, 1945059926271860737, '2025-08-28 09:38:22.502428', 1945059926271860737, '2025-08-28 09:38:22.502428', 0, '来自你的朋友的一条私发消息', '这里是内容', '1', 1, '{"extra": "我是普通用户啊", "status": "info"}', 'SYS_MESSAGE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960879622615285762, 1945059926271860737, '2025-08-28 09:38:28.084487', 1945059926271860737, '2025-08-28 09:38:28.085005', 0, '待办', '待办4', '1', 1, '{"extra": "这里发一个待办给你看看吧", "status": "danger"}', 'SYS_TODO', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1960885095737413634, 1945059926271860737, '2025-08-28 10:00:12.965705', 1945059926271860737, '2025-08-28 10:00:12.967219', 0, '待办', '待办4', '1', 1, '{"extra": "这里发一个待办给你看看吧", "status": "danger"}', 'SYS_TODO', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1993870796783120386, 1945059926271860737, '2025-11-27 10:33:36.94391', 1945059926271860737, '2025-11-27 10:33:36.94391', 0, '通知', '通知6', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1993870995312111617, 1945059926271860737, '2025-11-27 10:34:24.281549', 1945059926271860737, '2025-11-27 10:34:24.282057', 0, '来自你的朋友的一条私发消息', '这里是内容', '1', 1, '{"extra": "我是普通用户啊", "status": "info"}', 'SYS_MESSAGE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1993871033677410306, 1945059926271860737, '2025-11-27 10:34:33.428517', 1945059926271860737, '2025-11-27 10:34:33.430034', 0, '来自你的朋友的一条私发消息', '这里是内容', '1', 1, '{"extra": "我是普通用户啊", "status": "info"}', 'SYS_MESSAGE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1993871146890063874, 1945059926271860737, '2025-11-27 10:35:00.420907', 1945059926271860737, '2025-11-27 10:35:00.422415', 0, '待办', '待办4', '1', 1, '{"extra": "这里发一个待办给你看看吧", "status": "danger"}', 'SYS_TODO', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1993871218528776193, 1945059926271860737, '2025-11-27 10:35:17.500434', 1945059926271860737, '2025-11-27 10:35:17.501946', 0, '通知', '通知6', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1993871252066430978, 1945059926271860737, '2025-11-27 10:35:25.496827', 1945059926271860737, '2025-11-27 10:35:25.497336', 0, '来自你的朋友的一条私发消息', '这里是内容', '1', 1, '{"extra": "我是普通用户啊", "status": "info"}', 'SYS_MESSAGE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1993871267216257025, 1945059926271860737, '2025-11-27 10:35:29.105784', 1945059926271860737, '2025-11-27 10:35:29.107294', 0, '待办', '待办4', '1', 1, '{"extra": "这里发一个待办给你看看吧", "status": "danger"}', 'SYS_TODO', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1993871337613455362, 1945059926271860737, '2025-11-27 10:35:45.891743', 1945059926271860737, '2025-11-27 10:35:45.892254', 0, '通知', '通知6', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1993871879609806849, 1945059926271860737, '2025-11-27 10:37:55.117289', 1945059926271860737, '2025-11-27 10:37:55.118798', 0, '来自你的朋友的一条私发消息', '这里是内容', '1', 1, '{"extra": "我是普通用户啊", "status": "info"}', 'SYS_MESSAGE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1993871901248221185, 1945059926271860737, '2025-11-27 10:38:00.275868', 1945059926271860737, '2025-11-27 10:38:00.275868', 0, '待办', '待办4', '1', 1, '{"extra": "这里发一个待办给你看看吧", "status": "danger"}', 'SYS_TODO', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1993873762168631297, 1945059926271860737, '2025-11-27 10:45:23.95269', 1945059926271860737, '2025-11-27 10:45:23.954209', 0, '通知', '通知6', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1993875203176296450, 1945059926271860737, '2025-11-27 10:51:07.505317', 1945059926271860737, '2025-11-27 10:51:07.505317', 0, '通知', '通知6', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (1993875219483750402, 1945059926271860737, '2025-11-27 10:51:11.407347', 1945059926271860737, '2025-11-27 10:51:11.407347', 0, '通知', '通知6', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (2036738371955052546, 1945059926271860737, '2026-03-25 17:34:03.311997', 1945059926271860737, '2026-03-25 17:34:03.313661', 0, '来自你的朋友的一条私发消息', '这里是内容', '1', 1, '{"extra": "我是普通用户啊", "status": "info"}', 'SYS_MESSAGE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (2036739780503007233, 1945059926271860737, '2026-03-25 17:39:39.132619', 1945059926271860737, '2026-03-25 17:39:39.135144', 0, '来自你的朋友的一条私发消息', '这里是内容', '1', 1, '{"extra": "我是普通用户啊", "status": "info"}', 'SYS_MESSAGE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (2036739849679663106, 1945059926271860737, '2026-03-25 17:39:55.625006', 1945059926271860737, '2026-03-25 17:39:55.625006', 0, '来自你的朋友的一条私发消息', '这里是内容', '1', 1, '{"extra": "我是普通用户啊", "status": "info"}', 'SYS_MESSAGE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (2036739937357393921, 1945059926271860737, '2026-03-25 17:40:16.526648', 1945059926271860737, '2026-03-25 17:40:16.527653', 0, '来自你的朋友的一条私发消息', '这里是内容', '1', 1, '{"extra": "我是普通用户啊", "status": "info"}', 'SYS_MESSAGE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (2036739960828719106, 1945059926271860737, '2026-03-25 17:40:22.125078', 1945059926271860737, '2026-03-25 17:40:22.125078', 0, '通知', '通知6', '1', 0, '{"extra": "通知", "status": "warning"}', 'SYS_NOTICE', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (2036739981888319490, 1945059926271860737, '2026-03-25 17:40:27.155622', 1945059926271860737, '2026-03-25 17:40:27.156147', 0, '待办', '待办4', '1', 1, '{"extra": "这里发一个待办给你看看吧", "status": "danger"}', 'SYS_TODO', NULL, 1945059926271860737, NULL, NULL);
INSERT INTO public.sys_notice VALUES (2036749452144398338, 1945059926271860737, '2026-03-25 18:18:05.034345', 1945059926271860737, '2026-03-25 18:18:05.035869', 0, '来自你的朋友的一条私发消息', '这里是内容', '1', 1, '{"extra": "我是普通用户啊", "status": "info"}', 'SYS_MESSAGE', NULL, 1945059926271860737, NULL, NULL);


--
-- Data for Name: sys_notice_user; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.sys_notice_user VALUES (1, 1, '1', 2);
INSERT INTO public.sys_notice_user VALUES (1960158286964174850, 1, '1', 2);
INSERT INTO public.sys_notice_user VALUES (1960158444405764097, 1, '1', 2);
INSERT INTO public.sys_notice_user VALUES (1960159235019485186, 1, '1', 2);
INSERT INTO public.sys_notice_user VALUES (1960159482667970561, 1, '1', 2);
INSERT INTO public.sys_notice_user VALUES (1960285053746003969, 1, '1', 2);
INSERT INTO public.sys_notice_user VALUES (1960285147794882562, 1, '1', 2);
INSERT INTO public.sys_notice_user VALUES (1960285192837513218, 1, '1', 2);
INSERT INTO public.sys_notice_user VALUES (1960524845255610369, 1, '1', 2);
INSERT INTO public.sys_notice_user VALUES (1960524962998112258, 1, '1', 2);
INSERT INTO public.sys_notice_user VALUES (1960879599261401090, 1, '1', 2);
INSERT INTO public.sys_notice_user VALUES (1960879622615285762, 1, '1', 2);
INSERT INTO public.sys_notice_user VALUES (1960885095737413634, 1, '1', 2);
INSERT INTO public.sys_notice_user VALUES (1993870995312111617, 1, '1', 2);
INSERT INTO public.sys_notice_user VALUES (1993871033677410306, 1, '1', 2);
INSERT INTO public.sys_notice_user VALUES (1993871146890063874, 1, '1', 2);
INSERT INTO public.sys_notice_user VALUES (1993871252066430978, 1, '1', 2);
INSERT INTO public.sys_notice_user VALUES (1993871267216257025, 1, '1', 2);
INSERT INTO public.sys_notice_user VALUES (1993871879609806849, 1, '1', 2);
INSERT INTO public.sys_notice_user VALUES (1993871901248221185, 1, '1', 2);
INSERT INTO public.sys_notice_user VALUES (2036738371955052546, 1, '1', 2);
INSERT INTO public.sys_notice_user VALUES (2036739780503007233, 1, '1', 2);
INSERT INTO public.sys_notice_user VALUES (2036739849679663106, 1, '1', 2);
INSERT INTO public.sys_notice_user VALUES (2036739937357393921, 1, '1', 2);
INSERT INTO public.sys_notice_user VALUES (2036739981888319490, 1, '1', 2);
INSERT INTO public.sys_notice_user VALUES (2036749452144398338, 1, '1', 2);


--
-- Data for Name: sys_oauth2_client; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.sys_oauth2_client VALUES (1947936658897342465, 1, '2025-07-23 16:27:45.061381', 1, '2025-07-23 17:36:18.3107', 0, 'test', 'db979badee0415662c82b59953f0dc07', NULL, 'all', 'code', 'https://www.baidu.com', NULL, 3600, 604800, NULL, 'true', 0, 'test');
INSERT INTO public.sys_oauth2_client VALUES (1, 1, '2023-04-21 14:02:23.49', 1, '2025-08-25 18:02:13.569695', 0, 'taybct_pc', 'e10adc3949ba59abbe56e057f20f883e', NULL, 'all', 'authorization_code,taybct,password,refresh_token,sms,wechat_qr_code,client_credentials,pki,taybct_refresh', 'https://www.baidu.com', NULL, 3600, 86400, NULL, 'true', 0, 'taybct_pc');


--
-- Data for Name: sys_params; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.sys_params VALUES (1570681338925006849, 1, '2022-09-16 15:49:48', 1, '2022-12-07 15:32:30', 0, 'STRING', '重置密码', 'user_passwd', '123456', 1, '', 0);
INSERT INTO public.sys_params VALUES (1600420241626038273, 1, '2022-12-07 17:21:35', 1, '2022-12-07 17:21:35', 0, 'STRING', '默认角色，游客', 'user_role', 'TOURIST', 1, '', 0);
INSERT INTO public.sys_params VALUES (1600420305106829314, 1, '2022-12-07 17:21:50', 1, '2022-12-07 17:21:50', 0, 'NUMBER', '默认的游客角色 id', 'user_role_id', '5', 1, '', 0);
INSERT INTO public.sys_params VALUES (1600420365202817025, 1, '2022-12-07 17:22:04', 1, '2022-12-07 17:22:04', 0, 'NUMBER', '用户默认状态', 'user_status', '1', 1, '', 0);
INSERT INTO public.sys_params VALUES (1600420452104601602, 1, '2022-12-07 17:22:25', 1, '2022-12-07 17:22:25', 0, 'STRING', '默认租户 id', 'tenant_id', '000000', 1, '', 0);
INSERT INTO public.sys_params VALUES (1600420622523367425, 1, '2022-12-07 17:23:05', 1, '2022-12-07 17:55:42', 0, 'STRING', '验证码的类型', 'captcha_type', 'GIF', 1, '可以查看枚举：io.github.mangocrisp.spring.taybct.common.constants.CaptchaType。
可选：CIRCLE，GIF，LINE，SHEAR，默认 GIF', 0);
INSERT INTO public.sys_params VALUES (1573217163437035523, 1, '2022-09-23 15:46:15', 1, '2023-03-01 12:14:47.857079', 0, 'BOOLEAN', '是否允许重复登录同一个客户端', 'allow_multiple_token_one_client', 'true', 1, '这个配置，如果不配置，或者是禁用，默认系统是允许重复登录同一个客户端的', 0);
INSERT INTO public.sys_params VALUES (1600420532530380801, 1, '2022-12-07 17:22:44', 1, '2023-03-09 10:12:58.866714', 0, 'BOOLEAN', '是否需要验证码登录', 'enable_captcha', 'false', 1, '', 0);
INSERT INTO public.sys_params VALUES (1600419490103230466, 1, '2022-12-07 17:18:35', 1, '2022-12-07 17:16:55', 1, 'NUMBER', '菜单默认的 Layout', 'menu_layout', '0', 1, '', 1600420040123285505);
INSERT INTO public.sys_params VALUES (1600419754042392578, 1, '2022-12-07 17:19:38', 1, '2022-12-07 17:16:55', 1, 'NUMBER', '默认的 ROOT 角色 id', 'role_root_id', '1', 1, '', 1600420040123285505);
INSERT INTO public.sys_params VALUES (1537637376811536386, 1, '2022-06-17 11:24:53', 1, '2025-07-18 11:50:49.191031', 0, 'STRING', '系统标题', 'sys_title', 'TayBct平台', 1, '', 0);


--
-- Data for Name: sys_permission; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.sys_permission VALUES (1572824840752533505, NULL, '权限批量删除', 1475111131305844738, 'DELETE:/system/{version}/permission/{ids}/batch', 'system:permission:del:batch', 1, '2022-09-22 13:47:18', 1, '2022-09-22 13:47:18');
INSERT INTO public.sys_permission VALUES (1572155394710884355, 1580491239876640770, '菜单删除', 5, 'DELETE:/system/{version}/menu', 'system:menu:del', NULL, NULL, 1, '2022-10-13 17:31:28');
INSERT INTO public.sys_permission VALUES (1572153139278434306, NULL, '角色编辑', 6, 'PUT:/system/{version}/role', 'system:role:edit', NULL, NULL, 1, '2023-01-13 17:03:10');
INSERT INTO public.sys_permission VALUES (1572155394710884354, 1580491239876640770, '菜单新增', 5, 'POST:/system/{version}/menu', 'system:menu:add', NULL, NULL, 1, '2022-10-13 17:31:20');
INSERT INTO public.sys_permission VALUES (1572155394710884356, 1580491239876640770, '菜单关联权限', 5, 'POST:/system/{version}/permission/batch', 'system:menuPerm:batch', NULL, NULL, 1, '2022-10-13 17:31:33');
INSERT INTO public.sys_permission VALUES (1572155394710884357, 1580491239876640770, '菜单关联角色', 5, 'POST:/system/{version}/roleMenu/batch', 'system:menuRole:batch', NULL, NULL, 1, '2022-10-13 17:31:40');
INSERT INTO public.sys_permission VALUES (1572141139009785858, NULL, '用户删除', 7, 'DELETE:/system/user', 'system:user:del', NULL, '2023-06-02 17:03:02.515', 1660854347478024193, '2023-06-02 17:03:02.52');
INSERT INTO public.sys_permission VALUES (1572141139009785859, NULL, '用户新增', 7, 'POST:/system/{version}/user', 'system:user:add', NULL, '2023-06-02 17:03:02.515', 1660854347478024193, '2023-06-02 17:03:02.52');
INSERT INTO public.sys_permission VALUES (1572141139009785860, NULL, '用户编辑', 7, 'PUT:/system/{version}/user', 'system:user:edit', NULL, '2023-06-02 17:03:02.515', 1660854347478024193, '2023-06-02 17:03:02.52');
INSERT INTO public.sys_permission VALUES (1572141139009785861, NULL, '用户重置密码', 7, 'PUT:/system/{version}/user/passwd', 'system:user:passwd', NULL, '2023-06-02 17:03:02.515', 1660854347478024193, '2023-06-02 17:03:02.52');
INSERT INTO public.sys_permission VALUES (1572153139278434305, NULL, '角色新增', 6, 'POST:/system/{version}/role', 'system:role:add', NULL, NULL, 1, '2023-01-13 17:03:10');
INSERT INTO public.sys_permission VALUES (1572155394710884358, 1580491239876640770, '菜单编辑', 5, 'PUT:/system/{version}/menu', 'system:menu:edit', NULL, NULL, 1, '2022-10-13 17:30:58');
INSERT INTO public.sys_permission VALUES (1572157879118778369, NULL, '权限新增', 1475111131305844738, 'POST:/system/{version}/permission', 'system:permission:add', NULL, NULL, 1660854347478024193, '2023-06-05 09:57:44.901');
INSERT INTO public.sys_permission VALUES (1572157879118778370, NULL, '权限编辑', 1475111131305844738, 'PUT:/system/{version}/permission', 'system:permission:edit', NULL, NULL, 1660854347478024193, '2023-06-05 09:58:03.626');
INSERT INTO public.sys_permission VALUES (1572157879118778371, 1633718264189677569, '权限删除', 1475111131305844738, 'DELETE:/system/{version}/permission', 'system:permission:del', NULL, NULL, 1664579188647510018, '2023-06-02 18:55:37.807');
INSERT INTO public.sys_permission VALUES (1572158818093420546, NULL, '权限关联角色', 1475111131305844738, 'POST:/system/{version}/rolePerm/batch', 'system:permRole:batch', NULL, NULL, 1, '2022-09-22 13:47:18');
INSERT INTO public.sys_permission VALUES (1572824375696494593, NULL, '用户批量删除', 7, 'DELETE:/system/{version}/user/{ids}/batch', 'system:user:del:batch', 1, '2023-06-02 17:03:02.515', 1660854347478024193, '2023-06-02 17:03:02.52');
INSERT INTO public.sys_permission VALUES (1572824564767330306, NULL, '角色批量删除', 6, 'DELETE:/system/{version}/role/{ids}/batch', 'system:role:del:batch', 1, '2022-09-22 13:46:13', 1, '2023-01-13 17:03:10');
INSERT INTO public.sys_permission VALUES (1572825466106482689, NULL, '字典类型删除', 1537320455847165953, 'DELETE:/system/{version}/dictType', 'system:dict-type:del', 1, '2022-09-22 13:49:47', 1, '2022-09-22 13:49:47');
INSERT INTO public.sys_permission VALUES (1572825466106482690, NULL, '字典类型批量删除', 1537320455847165953, 'DELETE:/system/{version}/dictType/{ids}/batch', 'system:dict-type:del:batch', 1, '2022-09-22 13:49:47', 1, '2022-09-22 13:49:47');
INSERT INTO public.sys_permission VALUES (1572825466114871297, NULL, '字典类型编辑', 1537320455847165953, 'PUT:/system/{version}/dictType', 'system:dict-type:edit', 1, '2022-09-22 13:49:47', 1, '2022-09-22 13:49:47');
INSERT INTO public.sys_permission VALUES (1572825466114871298, NULL, '字典类型新增', 1537320455847165953, 'POST:/system/{version}/dictType', 'system:dict-type:add', 1, '2022-09-22 13:49:47', 1, '2022-09-22 13:49:47');
INSERT INTO public.sys_permission VALUES (1572825926288740353, NULL, '字典信息新增', 1572500323467444226, 'POST:/system/{version}/dict', 'system:dict:add', 1, '2023-06-02 16:51:28.675', 1660854347478024193, '2023-06-02 16:51:28.68');
INSERT INTO public.sys_permission VALUES (1572825926288740354, NULL, '字典信息删除', 1572500323467444226, 'DELETE:/system/{version}/dict', 'system:dict:del', 1, '2023-06-02 16:51:28.675', 1660854347478024193, '2023-06-02 16:51:28.68');
INSERT INTO public.sys_permission VALUES (1572825926288740355, NULL, '字典信息编辑', 1572500323467444226, 'PUT:/system/{version}/dict', 'system:dict:edit', 1, '2023-06-02 16:51:28.675', 1660854347478024193, '2023-06-02 16:51:28.68');
INSERT INTO public.sys_permission VALUES (1572825926288740356, NULL, '字典信息批量删除', 1572500323467444226, 'DELETE:/system/{version}/dict/{ids}/batch', 'system:dict:del:batch', 1, '2023-06-02 16:51:28.675', 1660854347478024193, '2023-06-02 16:51:28.68');
INSERT INTO public.sys_permission VALUES (1572826445522604033, NULL, '参数编辑', 1537625854055940097, 'PUT:/system/{version}/params', 'system:params:edit', 1, '2022-09-22 13:53:41', 1, '2022-09-22 13:53:41');
INSERT INTO public.sys_permission VALUES (1572826445522604034, NULL, '参数删除', 1537625854055940097, 'DELETE:/system/{version}/params', 'system:params:del', 1, '2022-09-22 13:53:41', 1, '2022-09-22 13:53:41');
INSERT INTO public.sys_permission VALUES (1572826445522604035, NULL, '参数批量删除', 1537625854055940097, 'DELETE:/system/{version}/params/{ids}/batch', 'system:params:del:batch', 1, '2022-09-22 13:53:41', 1, '2022-09-22 13:53:41');
INSERT INTO public.sys_permission VALUES (1572826445522604036, NULL, '参数新增', 1537625854055940097, 'POST:/system/{version}/params', 'system:params:add', 1, '2022-09-22 13:53:41', 1, '2022-09-22 13:53:41');
INSERT INTO public.sys_permission VALUES (1572827171908947969, NULL, '客户端新增', 1475197863846027266, 'POST:/system/{version}/oauth2Client', 'system:client:add', 1, '2022-09-22 13:56:34', 1, '2022-09-22 13:56:34');
INSERT INTO public.sys_permission VALUES (1572827171917336578, NULL, '客户端设置密钥', 1475197863846027266, 'PATCH:/system/{version}/oauth2Client', 'system:client:secret', 1, '2022-09-22 13:56:34', 1, '2022-09-22 13:56:34');
INSERT INTO public.sys_permission VALUES (1572827171917336579, NULL, '客户端删除', 1475197863846027266, 'DELETE:/system/{version}/oauth2Client', 'system:client:del', 1, '2022-09-22 13:56:34', 1, '2022-09-22 13:56:34');
INSERT INTO public.sys_permission VALUES (1572827171917336580, NULL, '客户端批量删除', 1475197863846027266, 'DELETE:/system/{version}/oauth2Client/{ids}/batch', 'system:client:del:batch', 1, '2022-09-22 13:56:34', 1, '2022-09-22 13:56:34');
INSERT INTO public.sys_permission VALUES (1572827171917336581, NULL, '客户端编辑', 1475197863846027266, 'PUT:/system/{version}/oauth2Client', 'system:client:edit', 1, '2022-09-22 13:56:34', 1, '2022-09-22 13:56:34');
INSERT INTO public.sys_permission VALUES (1572827421113520129, NULL, '用户强制下线', 1537698325769674753, 'PUT:/system/{version}/user/forceAll', 'system:user:force-all', 1, '2022-09-22 13:57:34', 1, '2022-09-22 13:57:34');
INSERT INTO public.sys_permission VALUES (1572827619025948673, NULL, '清空日志', 1563061288516792322, 'DELETE:/admin/{version}-log/apiLog/all', 'admin-log:api-log:del:all', 1, '2022-09-22 13:58:21', 1, '2022-09-23 17:26:50');
INSERT INTO public.sys_permission VALUES (1578999516344270849, NULL, '租户批量删除', 1575299088586797058, 'DELETE:/system/{version}/tenant/{ids}/batch', 'system:tenant:del:batch', 1, '2022-10-09 14:43:16', 1, '2022-10-13 17:28:26');
INSERT INTO public.sys_permission VALUES (1578999516344270850, NULL, '租户编辑', 1575299088586797058, 'PUT:/system/{version}/tenant', 'system:tenant:edit', 1, '2022-10-09 14:43:16', 1, '2022-10-13 17:28:26');
INSERT INTO public.sys_permission VALUES (1578999516344270851, NULL, '租户新增', 1575299088586797058, 'POST:/system/{version}/tenant', 'system:tenant:add', 1, '2022-10-09 14:43:16', 1, '2022-10-13 17:28:26');
INSERT INTO public.sys_permission VALUES (1578999516344270852, NULL, '租户删除', 1575299088586797058, 'DELETE:/system/{version}/tenant', 'system:tenant:del', 1, '2022-10-09 14:43:16', 1, '2022-10-13 17:28:26');
INSERT INTO public.sys_permission VALUES (1631122862690881537, 1631121175154610177, '启动', 1627485430827397122, 'PUT:/scheduling/{version}/scheduling/start', 'scheduling:task:start', 1, '2023-03-02 10:42:49.901605', 1, '2023-03-02 10:42:49.901605');
INSERT INTO public.sys_permission VALUES (1631122862690881538, 1631121175154610177, '新增', 1627485430827397122, 'POST:/scheduling/{version}/scheduling', 'scheduling:task:add', 1, '2023-03-02 10:42:49.901605', 1, '2023-03-02 10:42:49.901605');
INSERT INTO public.sys_permission VALUES (1631122862690881539, 1631121175154610177, '重启', 1627485430827397122, 'PUT:/scheduling/{version}/scheduling/restart', 'scheduling:task:restart', 1, '2023-03-02 10:42:49.901605', 1, '2023-03-02 10:42:49.901605');
INSERT INTO public.sys_permission VALUES (1631122862690881540, 1631121175154610177, '编辑', 1627485430827397122, 'PATCH:/scheduling/{version}/scheduling', 'scheduling:task:edit', 1, '2023-03-02 10:42:49.901605', 1, '2023-03-02 10:42:49.901605');
INSERT INTO public.sys_permission VALUES (1631122862690881541, 1631121175154610177, '批量删除', 1627485430827397122, 'DELETE:/scheduling/{version}/scheduling/batch', 'scheduling:task:del:batch', 1, '2023-03-02 10:42:49.901605', 1, '2023-03-02 10:42:49.901605');
INSERT INTO public.sys_permission VALUES (1631122862690881542, 1631121175154610177, '删除', 1627485430827397122, 'DELETE:/scheduling/{version}/scheduling/{id}', 'scheduling:task:del', 1, '2023-03-02 10:42:49.901605', 1, '2023-03-02 10:42:49.901605');
INSERT INTO public.sys_permission VALUES (1631122862690881543, 1631121175154610177, '停止', 1627485430827397122, 'PUT:/scheduling/{version}/scheduling/stop', 'scheduling:task:stop', 1, '2023-03-02 10:42:49.901605', 1, '2023-03-02 10:42:49.901605');
INSERT INTO public.sys_permission VALUES (1572153139278434307, NULL, '角色删除', 6, 'DELETE:/system/{version}/role', 'system:role:del', NULL, NULL, 1, '2023-01-13 17:03:10');
INSERT INTO public.sys_permission VALUES (1983377231607078913, NULL, '查看权限', 7, 'GET:/system/{version}/user/page', 'system:user:view', 1, '2025-10-29 11:35:56.052505', 1, '2025-10-29 11:35:56.052505');
INSERT INTO public.sys_permission VALUES (1983455586268340225, NULL, '查看权限', 6, 'GET:/system/{version}/role/page', 'system:role:view', 1, '2025-10-29 16:47:17.252401', 1, '2025-10-29 16:47:17.252401');
INSERT INTO public.sys_permission VALUES (1983455959573979137, NULL, '查看权限', 5, 'GET:/system/{version}/menu/page', 'system:menu:view', 1, '2025-10-29 16:48:46.251938', 1, '2025-10-29 16:48:46.251938');
INSERT INTO public.sys_permission VALUES (1983456190478802945, NULL, '查看权限', 1475111131305844738, 'GET:/system/{version}/permission/page', 'system:permission:view', 1, '2025-10-29 16:49:41.304908', 1, '2025-10-29 16:49:41.304908');
INSERT INTO public.sys_permission VALUES (1983456367839141890, NULL, '查看权限', 1537320455847165953, 'GET:/system/{version}/dictType/page', 'system:dict-type:view', 1, '2025-10-29 16:50:23.592954', 1, '2025-10-29 16:50:23.592954');
INSERT INTO public.sys_permission VALUES (1983456528782974978, NULL, '查看权限', 1572500323467444226, 'GET:/system/{version}/dict/page', 'system:dict:view', 1, '2025-10-29 16:51:01.972585', 1, '2025-10-29 16:51:01.972585');
INSERT INTO public.sys_permission VALUES (1983456654364631042, NULL, '查看权限', 1537625854055940097, 'GET:/system/{version}/params/page', 'system:params:view', 1, '2025-10-29 16:51:31.913435', 1, '2025-10-29 16:51:31.913435');
INSERT INTO public.sys_permission VALUES (1983456775877812225, NULL, '查看权限', 1475197863846027266, 'GET:/system/{version}/oauth2Client/page', 'system:client:view', 1, '2025-10-29 16:52:00.873565', 1, '2025-10-29 16:52:00.873565');
INSERT INTO public.sys_permission VALUES (1983456905938984961, NULL, '查看权限', 1575299088586797058, 'GET:/system/{version}/tenant/page', 'system:tenant:view', 1, '2025-10-29 16:52:31.888094', 1, '2025-10-29 16:52:31.888094');
INSERT INTO public.sys_permission VALUES (1983457171165798401, NULL, '查看权限', 1627485430827397122, 'GET:/scheduling/{version}/scheduling/page', 'scheduling:task:view', 1, '2025-10-29 16:53:35.130466', 1, '2025-10-29 16:53:35.130466');
INSERT INTO public.sys_permission VALUES (1983457516885499906, NULL, '查看权限', 1537698325769674753, 'GET:/system/{version}/user/online/page', 'system:user-online:view', 1, '2025-10-29 16:54:57.549062', 1, '2025-10-29 16:54:57.549062');
INSERT INTO public.sys_permission VALUES (1983457782821150721, NULL, '查看权限', 1563061288516792322, 'GET:/admin/{version}-log/apiLog/page', 'admin-log:api-log:view', 1, '2025-10-29 16:56:00.946591', 1, '2025-10-29 16:56:00.946591');
INSERT INTO public.sys_permission VALUES (1580490637109018626, NULL, '租户分配到用户', 7, 'POST:/system/{version}/tenant/user', 'system:tenant:user:allot', 1, '2022-10-13 17:28:26', 1, '2022-10-13 17:28:26');


--
-- Data for Name: sys_permission_group; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.sys_permission_group VALUES (1580491239876640770, '菜单管理', 1, '2022-10-13 17:30:50', 1, '2022-10-13 17:30:50');
INSERT INTO public.sys_permission_group VALUES (1581928598270799873, '用户管理', 1, '2022-10-17 16:42:23', 1, '2022-10-17 16:42:23');
INSERT INTO public.sys_permission_group VALUES (1631121175154610177, '任务调度', 1, '2023-03-02 10:36:07.581031', 1, '2023-03-02 10:36:07.581031');
INSERT INTO public.sys_permission_group VALUES (1633718264189677569, '测试测试', 1, '2023-03-09 14:36:01.857', 1, '2023-03-09 14:36:01.857');


--
-- Data for Name: sys_role; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.sys_role VALUES (1, '超级管理员', 'ROOT', 0, 1, 1, '2021-12-26 22:02:26', 1, '2022-10-13 16:15:51', 0, '000000', 0);
INSERT INTO public.sys_role VALUES (2, '管理员', 'ADMIN', 0, 1, 1, '2022-12-15 14:01:22', 1, '2023-05-31 16:15:26.754', 0, '000000', 0);
INSERT INTO public.sys_role VALUES (5, '游客', 'TOURIST', 5, 1, 1, '2022-12-15 14:01:22', 1, '2022-10-19 15:37:36', 0, '000000', 0);
INSERT INTO public.sys_role VALUES (4, '普通用户', 'NORMAL', 4, 1, 1, '2022-12-15 14:01:22', 1, '2023-06-05 14:18:08', 0, '000000', 0);
INSERT INTO public.sys_role VALUES (1963080442572177409, '流程角色1', 'FLOW_1', 6, 1, 1, '2025-09-03 11:23:44.450037', 1, '2025-09-03 11:23:59.502755', 0, '000000', 0);
INSERT INTO public.sys_role VALUES (1983103536934162433, '管理员（示例）', 'admin', 0, 1, 1, '2025-10-28 17:28:22.147276', 1, '2025-10-29 10:11:55.681358', 0, '000000', 0);
INSERT INTO public.sys_role VALUES (1983103578566823938, '普通用户（示例）', 'common', 0, 1, 1, '2025-10-28 17:28:32.080979', 1, '2025-10-29 10:12:03.275069', 0, '000000', 0);
INSERT INTO public.sys_role VALUES (2016688995991932929, 'demo1', 'demo1', 0, 1, 1, '2026-01-29 09:44:59.573868', 1, '2026-01-29 09:44:59.573868', 0, '000000', 0);
INSERT INTO public.sys_role VALUES (2016689079974481922, 'A1', 'A1', 0, 1, 1, '2026-01-29 09:45:19.60151', 1, '2026-01-29 09:45:19.60151', 0, '000000', 0);
INSERT INTO public.sys_role VALUES (2016689188611149825, 'A2', 'A2', 0, 1, 1, '2026-01-29 09:45:45.500313', 1, '2026-01-29 09:45:45.501821', 0, '000000', 0);
INSERT INTO public.sys_role VALUES (2016690579899514881, 'A3', 'A3', 0, 1, 1, '2026-01-29 09:51:17.205999', 1, '2026-01-29 09:51:17.207005', 0, '000000', 0);
INSERT INTO public.sys_role VALUES (2016693871723421697, 'A5', 'A5', 0, 1, 1, '2026-01-29 10:04:22.03893', 1, '2026-01-29 10:04:22.039929', 0, '000000', 0);
INSERT INTO public.sys_role VALUES (2016695705783623682, 'B1', 'B1', 0, 1, 1, '2026-01-29 10:11:39.313301', 1, '2026-01-29 10:11:39.314302', 0, '000000', 0);
INSERT INTO public.sys_role VALUES (2016698505997443073, 'B4', 'B4', 0, 1, 1, '2026-01-29 10:22:46.94986', 1, '2026-01-29 10:22:46.950865', 0, '000000', 0);
INSERT INTO public.sys_role VALUES (2016700040940728322, 'B5', 'B5', 0, 1, 1, '2026-01-29 10:28:52.896438', 1, '2026-01-29 10:28:52.897438', 0, '000000', 0);


--
-- Data for Name: sys_role_dept; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- Data for Name: sys_role_menu; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.sys_role_menu VALUES (1963080442572177409, 1961000320654487554, 1);
INSERT INTO public.sys_role_menu VALUES (1963080442572177409, 1963544670945005572, 1);
INSERT INTO public.sys_role_menu VALUES (1963080442572177409, 1964010182879223809, 1);
INSERT INTO public.sys_role_menu VALUES (1963080442572177409, 1963450958801895425, 1);
INSERT INTO public.sys_role_menu VALUES (1963080442572177409, 1963450958801895427, 1);
INSERT INTO public.sys_role_menu VALUES (1963080442572177409, 1963544670945005569, 1);
INSERT INTO public.sys_role_menu VALUES (1963080442572177409, 1963450958801895426, 1);
INSERT INTO public.sys_role_menu VALUES (1963080442572177409, 1963544670945005570, 1);
INSERT INTO public.sys_role_menu VALUES (1963080442572177409, 1962440040961822722, 1);
INSERT INTO public.sys_role_menu VALUES (1963080442572177409, 0, 1);
INSERT INTO public.sys_role_menu VALUES (1963080442572177409, 1961001205065428993, 1);
INSERT INTO public.sys_role_menu VALUES (1963080442572177409, 1962731950251192321, 1);
INSERT INTO public.sys_role_menu VALUES (1963080442572177409, 1963544670945005571, 1);
INSERT INTO public.sys_role_menu VALUES (1963080442572177409, 1964010182879223810, 1);
INSERT INTO public.sys_role_menu VALUES (1963080442572177409, 1962731950251192333, 1);
INSERT INTO public.sys_role_menu VALUES (1963080442572177409, 1964010182879223811, 1);
INSERT INTO public.sys_role_menu VALUES (1963080442572177409, 1963542266031755265, 1);
INSERT INTO public.sys_role_menu VALUES (4, 1572502356924743682, 1);
INSERT INTO public.sys_role_menu VALUES (4, 1631227390958325768, 1);
INSERT INTO public.sys_role_menu VALUES (4, 1963542266031755265, 1);
INSERT INTO public.sys_role_menu VALUES (4, 1963544670945005570, 1);
INSERT INTO public.sys_role_menu VALUES (4, 1944928279526395906, 1);
INSERT INTO public.sys_role_menu VALUES (4, 1547835699233173505, 1);
INSERT INTO public.sys_role_menu VALUES (4, 1963544670945005571, 1);
INSERT INTO public.sys_role_menu VALUES (4, 1547835850341363713, 1);
INSERT INTO public.sys_role_menu VALUES (4, 1963450958801895426, 1);
INSERT INTO public.sys_role_menu VALUES (4, 1969941885586255873, 1);
INSERT INTO public.sys_role_menu VALUES (4, 1969942162087358465, 1);
INSERT INTO public.sys_role_menu VALUES (4, 0, 1);
INSERT INTO public.sys_role_menu VALUES (4, 1547818807554617346, 1);
INSERT INTO public.sys_role_menu VALUES (4, 1963450958801895427, 1);
INSERT INTO public.sys_role_menu VALUES (4, 1968222484428328962, 1);
INSERT INTO public.sys_role_menu VALUES (4, 4, 0);
INSERT INTO public.sys_role_menu VALUES (4, 1961000320654487554, 0);
INSERT INTO public.sys_role_menu VALUES (4, 1963544670945005569, 1);
INSERT INTO public.sys_role_menu VALUES (4, 1547787400883089410, 1);
INSERT INTO public.sys_role_menu VALUES (4, 1529380639935463426, 1);
INSERT INTO public.sys_role_menu VALUES (4, 1963544670945005572, 1);
INSERT INTO public.sys_role_menu VALUES (4, 1963450958801895425, 1);
INSERT INTO public.sys_role_menu VALUES (4, 1964010182879223810, 1);
INSERT INTO public.sys_role_menu VALUES (2, 1547787400883089410, 1);
INSERT INTO public.sys_role_menu VALUES (2, 1963450958801895425, 1);
INSERT INTO public.sys_role_menu VALUES (2, 1963544670945005572, 1);
INSERT INTO public.sys_role_menu VALUES (2, 1475197863846027266, 1);
INSERT INTO public.sys_role_menu VALUES (2, 1963544670945005570, 1);
INSERT INTO public.sys_role_menu VALUES (2, 1795660210988138497, 1);
INSERT INTO public.sys_role_menu VALUES (2, 1963542266031755265, 1);
INSERT INTO public.sys_role_menu VALUES (2, 7, 0);
INSERT INTO public.sys_role_menu VALUES (2, 1547818807554617346, 1);
INSERT INTO public.sys_role_menu VALUES (2, 1572502356924743682, 1);
INSERT INTO public.sys_role_menu VALUES (2, 1572500323467444226, 1);
INSERT INTO public.sys_role_menu VALUES (2, 1547835699233173505, 1);
INSERT INTO public.sys_role_menu VALUES (2, 1963544670945005571, 1);
INSERT INTO public.sys_role_menu VALUES (2, 1563061288516792322, 1);
INSERT INTO public.sys_role_menu VALUES (2, 6, 1);
INSERT INTO public.sys_role_menu VALUES (2, 1963544670945005569, 1);
INSERT INTO public.sys_role_menu VALUES (2, 1631227390958325768, 1);
INSERT INTO public.sys_role_menu VALUES (5, 0, 1);
INSERT INTO public.sys_role_menu VALUES (5, 1944928279526395906, 1);
INSERT INTO public.sys_role_menu VALUES (5, 1547818807554617346, 1);
INSERT INTO public.sys_role_menu VALUES (5, 1572502356924743682, 1);
INSERT INTO public.sys_role_menu VALUES (5, 1547835699233173505, 1);
INSERT INTO public.sys_role_menu VALUES (5, 1631227390958325768, 1);
INSERT INTO public.sys_role_menu VALUES (5, 1547787400883089410, 1);
INSERT INTO public.sys_role_menu VALUES (5, 1529380639935463426, 1);
INSERT INTO public.sys_role_menu VALUES (5, 1968222484428328962, 1);
INSERT INTO public.sys_role_menu VALUES (5, 1547835850341363713, 1);
INSERT INTO public.sys_role_menu VALUES (5, 4, 0);
INSERT INTO public.sys_role_menu VALUES (2, 5, 1);
INSERT INTO public.sys_role_menu VALUES (2, 1537698325769674753, 1);
INSERT INTO public.sys_role_menu VALUES (2, 1968222484428328962, 1);
INSERT INTO public.sys_role_menu VALUES (2, 1529380639935463426, 1);
INSERT INTO public.sys_role_menu VALUES (2, 4, 0);
INSERT INTO public.sys_role_menu VALUES (2, 1961000320654487554, 1);
INSERT INTO public.sys_role_menu VALUES (2, 1627485430827397122, 1);
INSERT INTO public.sys_role_menu VALUES (2, 1964010182879223809, 1);
INSERT INTO public.sys_role_menu VALUES (2, 1537625854055940097, 1);
INSERT INTO public.sys_role_menu VALUES (2, 1962731950251192333, 1);
INSERT INTO public.sys_role_menu VALUES (2, 1964010182879223810, 1);
INSERT INTO public.sys_role_menu VALUES (2, 1964010182879223811, 1);
INSERT INTO public.sys_role_menu VALUES (2, 1627485035375833090, 1);
INSERT INTO public.sys_role_menu VALUES (2, 1944928279526395906, 1);
INSERT INTO public.sys_role_menu VALUES (2, 1963450958801895426, 1);
INSERT INTO public.sys_role_menu VALUES (2, 1631227390958325762, 1);
INSERT INTO public.sys_role_menu VALUES (2, 1475111131305844738, 1);
INSERT INTO public.sys_role_menu VALUES (2, 0, 1);
INSERT INTO public.sys_role_menu VALUES (2, 1962731950251192321, 1);
INSERT INTO public.sys_role_menu VALUES (2, 1961001205065428993, 1);
INSERT INTO public.sys_role_menu VALUES (2, 1547835850341363713, 1);
INSERT INTO public.sys_role_menu VALUES (2, 1537320455847165953, 1);
INSERT INTO public.sys_role_menu VALUES (2, 1962440040961822722, 1);
INSERT INTO public.sys_role_menu VALUES (2, 1963450958801895427, 1);
INSERT INTO public.sys_role_menu VALUES (2, 1969942162087358465, 1);
INSERT INTO public.sys_role_menu VALUES (2, 1969941885586255873, 1);


--
-- Data for Name: sys_role_permission; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.sys_role_permission VALUES (2, 1572826445522604036);
INSERT INTO public.sys_role_permission VALUES (2, 1572826445522604035);
INSERT INTO public.sys_role_permission VALUES (2, 1572826445522604034);
INSERT INTO public.sys_role_permission VALUES (2, 1572158818093420546);
INSERT INTO public.sys_role_permission VALUES (2, 1572824564767330306);
INSERT INTO public.sys_role_permission VALUES (2, 1983456367839141890);
INSERT INTO public.sys_role_permission VALUES (2, 1572153139278434307);
INSERT INTO public.sys_role_permission VALUES (2, 1983455586268340225);
INSERT INTO public.sys_role_permission VALUES (2, 1983457516885499906);
INSERT INTO public.sys_role_permission VALUES (2, 1572157879118778370);
INSERT INTO public.sys_role_permission VALUES (2, 1983456654364631042);
INSERT INTO public.sys_role_permission VALUES (2, 1572155394710884358);
INSERT INTO public.sys_role_permission VALUES (2, 1631122862690881537);
INSERT INTO public.sys_role_permission VALUES (2, 1572155394710884357);
INSERT INTO public.sys_role_permission VALUES (2, 1983455959573979137);
INSERT INTO public.sys_role_permission VALUES (2, 1983377231607078913);
INSERT INTO public.sys_role_permission VALUES (2, 1572155394710884354);
INSERT INTO public.sys_role_permission VALUES (2, 1572157879118778371);
INSERT INTO public.sys_role_permission VALUES (2, 1572155394710884356);
INSERT INTO public.sys_role_permission VALUES (2, 1572155394710884355);
INSERT INTO public.sys_role_permission VALUES (2, 1572157879118778369);
INSERT INTO public.sys_role_permission VALUES (2, 1572141139009785860);
INSERT INTO public.sys_role_permission VALUES (2, 1631122862690881542);
INSERT INTO public.sys_role_permission VALUES (2, 1631122862690881543);
INSERT INTO public.sys_role_permission VALUES (2, 1631122862690881540);
INSERT INTO public.sys_role_permission VALUES (2, 1572826445522604033);
INSERT INTO public.sys_role_permission VALUES (2, 1572141139009785859);
INSERT INTO public.sys_role_permission VALUES (2, 1631122862690881541);
INSERT INTO public.sys_role_permission VALUES (2, 1631122862690881538);
INSERT INTO public.sys_role_permission VALUES (2, 1572141139009785861);
INSERT INTO public.sys_role_permission VALUES (2, 1631122862690881539);
INSERT INTO public.sys_role_permission VALUES (2, 1572141139009785858);
INSERT INTO public.sys_role_permission VALUES (2, 1572824840752533505);
INSERT INTO public.sys_role_permission VALUES (2, 1983456528782974978);
INSERT INTO public.sys_role_permission VALUES (2, 1572825926288740353);
INSERT INTO public.sys_role_permission VALUES (2, 1572825926288740354);
INSERT INTO public.sys_role_permission VALUES (2, 1572825926288740355);
INSERT INTO public.sys_role_permission VALUES (2, 1572825926288740356);
INSERT INTO public.sys_role_permission VALUES (2, 1572827619025948673);
INSERT INTO public.sys_role_permission VALUES (2, 1983457171165798401);
INSERT INTO public.sys_role_permission VALUES (2, 1572824375696494593);
INSERT INTO public.sys_role_permission VALUES (2, 1572825466106482690);
INSERT INTO public.sys_role_permission VALUES (2, 1572825466114871298);
INSERT INTO public.sys_role_permission VALUES (2, 1572825466114871297);
INSERT INTO public.sys_role_permission VALUES (2, 1572825466106482689);
INSERT INTO public.sys_role_permission VALUES (2, 1572827421113520129);
INSERT INTO public.sys_role_permission VALUES (2, 1572827171917336578);
INSERT INTO public.sys_role_permission VALUES (2, 1572153139278434305);
INSERT INTO public.sys_role_permission VALUES (2, 1572153139278434306);
INSERT INTO public.sys_role_permission VALUES (2, 1983457782821150721);
INSERT INTO public.sys_role_permission VALUES (2, 1572827171917336580);
INSERT INTO public.sys_role_permission VALUES (2, 1572827171917336581);
INSERT INTO public.sys_role_permission VALUES (2, 1572827171917336579);
INSERT INTO public.sys_role_permission VALUES (2, 1572827171908947969);
INSERT INTO public.sys_role_permission VALUES (2, 1983456775877812225);
INSERT INTO public.sys_role_permission VALUES (2, 1983456190478802945);


--
-- Data for Name: sys_tenant; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.sys_tenant VALUES (1, '000000', '系统默认租户', 'root', 1, '2022-08-17 03:09:45', 1, '2022-10-18 17:48:20', 0, 0, 'ant-design:cloud-server-outlined', NULL, 1, 0);


--
-- Data for Name: sys_user; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.sys_user VALUES (1963080001398505474, 'leader2', '', '小组长', '1', 'G1l7pDflJ8GyWTm5BzsMY/I0ZBHtY+J7mqfKNuCD4Ub9v5rPZUhCtW2zotJBjsKH39CXjvjC8ysGg/bukgtF35XEJczveNHI8+q2hpuOvDQ=', NULL, '13888880001', NULL, '00', ' ', NULL, 1, 1, '2025-09-03 11:21:59.261628', 1, '2025-09-17 14:17:34.874101', 0, NULL, 0, NULL, '2025-09-03 11:21:59.260117');
INSERT INTO public.sys_user VALUES (1945059926271860737, 'user', '用户', '普通用户', '1', 'G1l7pDflJ8GyWTm5BzsMY/I0ZBHtY+J7mqfKNuCD4Ub9v5rPZUhCtW2zotJBjsKH39CXjvjC8ysGg/bukgtF35XEJczveNHI8+q2hpuOvDQ=', NULL, '13636360636', 'user@taybct.com', '00', ' ', NULL, 1, 1, '2025-07-15 17:56:38.553154', 1, '2025-10-22 17:26:02.975257', 0, NULL, 0, NULL, '2025-07-16 11:38:36.340245');
INSERT INTO public.sys_user VALUES (2, 'admin', '管*员', 'Admin', '1', 'G1l7pDflJ8GyWTm5BzsMY/I0ZBHtY+J7mqfKNuCD4Ub9v5rPZUhCtW2zotJBjsKH39CXjvjC8ysGg/bukgtF35XEJczveNHI8+q2hpuOvDQ=', NULL, '13737370337', 'admin@taybct.com', '00', NULL, NULL, 1, 0, '2022-01-02 10:50:06', 1, '2025-07-16 11:36:24.517958', 0, NULL, 0, NULL, '2022-01-02 10:50:06');
INSERT INTO public.sys_user VALUES (1, 'root', '艾米', 'Amy', '2', 'G1l7pDflJ8GyWTm5BzsMY/I0ZBHtY+J7mqfKNuCD4Ub9v5rPZUhCtW2zotJBjsKH39CXjvjC8ysGg/bukgtF35XEJczveNHI8+q2hpuOvDQ=', NULL, '13838380438', 'amy@taybct.com', '00', NULL, NULL, 1, 0, '2022-01-02 10:50:06', 1, '2025-09-06 00:07:01.252278', 0, NULL, 0, NULL, '2025-07-24 17:33:13.933135');
INSERT INTO public.sys_user VALUES (1963085401439076353, 'boos', NULL, '总经理', '1', 'G1l7pDflJ8GyWTm5BzsMY/I0ZBHtY+J7mqfKNuCD4Ub9v5rPZUhCtW2zotJBjsKH39CXjvjC8ysGg/bukgtF35XEJczveNHI8+q2hpuOvDQ=', NULL, '13888880003', NULL, '00', ' ', NULL, 1, 1, '2025-09-03 11:43:26.736085', 1, '2025-09-03 11:43:59.675314', 0, NULL, 0, NULL, '2025-09-03 11:43:26.736085');
INSERT INTO public.sys_user VALUES (1963084850613714945, 'leader1', NULL, '部门领导', '1', 'G1l7pDflJ8GyWTm5BzsMY/I0ZBHtY+J7mqfKNuCD4Ub9v5rPZUhCtW2zotJBjsKH39CXjvjC8ysGg/bukgtF35XEJczveNHI8+q2hpuOvDQ=', NULL, '13888880002', NULL, '00', ' ', NULL, 1, 1, '2025-09-03 11:41:15.407096', 1, '2025-09-03 11:43:35.200496', 0, NULL, 0, NULL, '2025-09-03 11:41:15.405578');
INSERT INTO public.sys_user VALUES (2081642555833409537, '测试', NULL, '测试', '1', 'G1l7pDflJ8GyWTm5BzsMY/I0ZBHtY+J7mqfKNuCD4Ub9v5rPZUhCtW2zotJBjsKH39CXjvjC8ysGg/bukgtF35XEJczveNHI8+q2hpuOvDQ=', NULL, '13533155548', NULL, '00', ' ', NULL, 1, 1, '2026-07-27 15:27:15.03208', 1, '2026-07-27 15:42:10.018', 0, NULL, 2081642555833409537, NULL, '2026-07-27 15:27:15.030016');


--
-- Data for Name: sys_user_dept; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.sys_user_dept VALUES (1945059926527713281, 1945059926271860737, 2);
INSERT INTO public.sys_user_dept VALUES (1945294810911367169, 2, 1);
INSERT INTO public.sys_user_dept VALUES (1963080001792770050, 1963080001398505474, 2);
INSERT INTO public.sys_user_dept VALUES (1963085437195517953, 1963084850613714945, 3);
INSERT INTO public.sys_user_dept VALUES (1963085539876274177, 1963085401439076353, 4);
INSERT INTO public.sys_user_dept VALUES (1963080001792770051, 1963080001398505474, 3);
INSERT INTO public.sys_user_dept VALUES (1963080001792770052, 1963080001398505474, 4);


--
-- Data for Name: sys_user_online; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.sys_user_online VALUES (2135300435341864961, 'ade5f86628674219a723e03d8b44c72e', '172.23.208.1', 'taybct_pc', 'root', '2026-12-22 17:04:30.40641', 1797933869000, '2026-12-22 18:04:29.390896', 1, 1, '2026-12-22 17:04:30.40641', 1, '2026-12-22 17:04:30.40641', '000000', 'username', 'eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6ImFkZTVmODY2Mjg2NzQyMTlhNzIzZTAzZDhiNDRjNzJlIiwia2lkIjoiYmI4ZWQ5N2Q5ZDhlNGU0N2I4NzYyZjYxMjA5MWFmYTgifQ.eyJ1aWQiOiIxIiwibmJmIjoxNzk3OTMwMjY5LCJncmFudF90eXBlIjoidGF5YmN0IiwidXNlcl9uYW1lIjoicm9vdCIsInNjb3BlIjpbImFsbCJdLCJhdG0iOiJ1c2VybmFtZSIsImV4cCI6MTc5NzkzMzg2OSwiaWF0IjoxNzk3OTMwMjY5LCJqdGkiOiJlNWM2YmI1OS00YzU4LTRiMWItOTQ5Zi03MWI5N2JkMTVhN2EiLCJjbGllbnRfaWQiOiJ0YXliY3RfcGMiLCJhdXRob3JpdGllcyI6WyIwMDAwMDA6Uk9PVCJdfQ.wvmlmMUFHpFW4z0WzFaV4yrqtTCX6hClLES8-iIAGTCQvZNZTIEw5FGwS6F1XWyjJJ1T5E8oKSZuXx_1N3osAAzrSrjEWT0ruYEH97sIPwUsggSr3DZVaGsYADVBCg1J43kwFEmOqQubhr60TZHsKcBfMqDCR0faR0lRohFnlALEfA14a4L9aSWoLJ9ZYiQJLfhOyyQLd2g4SUFaOxhMKk5G620MaOGvyc_JGZdO-7UMOHCK5SNrH00dlLf93kt6UXDZJOM5GukJccS4XiIBtlcy5AYntl9DIYzBMFIpWUrot28th1tCpucpzBcePkIwC1Y0SB1kwpHVH0ImYIIveQ');


--
-- Data for Name: sys_user_role; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.sys_user_role VALUES (1, 1);
INSERT INTO public.sys_user_role VALUES (1963080001398505474, 1963080442572177409);
INSERT INTO public.sys_user_role VALUES (1963084850613714945, 1963080442572177409);
INSERT INTO public.sys_user_role VALUES (1963085401439076353, 1963080442572177409);
INSERT INTO public.sys_user_role VALUES (1945059926271860737, 4);
INSERT INTO public.sys_user_role VALUES (1945059926271860737, 1983103578566823938);
INSERT INTO public.sys_user_role VALUES (2, 2);
INSERT INTO public.sys_user_role VALUES (2, 1983103536934162433);


--
-- Data for Name: sys_user_tenant; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.sys_user_tenant VALUES (1, '000000');
INSERT INTO public.sys_user_tenant VALUES (2, '000000');
INSERT INTO public.sys_user_tenant VALUES (1945059926271860737, '000000');
INSERT INTO public.sys_user_tenant VALUES (1963080001398505474, '000000');
INSERT INTO public.sys_user_tenant VALUES (1963084850613714945, '000000');
INSERT INTO public.sys_user_tenant VALUES (1963085401439076353, '000000');
INSERT INTO public.sys_user_tenant VALUES (2081642555833409537, '000000');


--
-- Data for Name: t_online_doc; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.t_online_doc VALUES (1970036619021402113, 1, '2025-09-22 16:05:06.310317', 1, '2025-09-22 16:05:06.311836', 0, 0, 'cccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc', 0, NULL, NULL, NULL, NULL, '{"url": "/2025/09/22/28989f3e3d4743bbb36787293ac1d389.xlsx", "title": "test.xlsx", "fileType": "xlsx", "originalUrl": "/2025/09/22/28989f3e3d4743bbb36787293ac1d389.xlsx", "documentType": "cell"}', '艾米', '艾米');
INSERT INTO public.t_online_doc VALUES (1969953734679613442, 1, '2025-09-22 10:35:45.157617', 1, '2025-10-23 11:02:42.994048', 0, 0, 'xxx', 0, NULL, NULL, NULL, NULL, '{"url": "/2025/10/23/45b9162d8def49b084a6ccb159b47d99.docx", "title": "docker 相关操作.docx", "fileType": "docx", "historyData": [{"key": "1969953734679613442_1758508545000", "url": "/2025/10/23/45b9162d8def49b084a6ccb159b47d99.docx", "error": null, "token": "", "version": "20251023110242", "fileType": "docx", "previous": {"key": "1969953734679613442_1758508545000", "url": "/2025/10/23/45b9162d8def49b084a6ccb159b47d99.docx", "fileType": "docx"}, "changesUrl": null}], "originalUrl": "/2025/09/22/68b86331dd154e22a0cf98562838abb0.docx", "documentType": "word", "refreshHistoryDTO": {"error": null, "history": [{"key": "1969953734679613442_1758508545000", "user": {"id": "1", "name": "艾米"}, "changes": null, "created": "2025-10-23 11:02:42", "version": "20251023110242", "serverVersion": null}], "currentVersion": "20251023110242"}}', '艾米', '艾米');


--
-- Data for Name: t_online_doc_permit; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- Data for Name: t_vue_template; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.t_vue_template VALUES (1819664597403734017, 1819664597403734017, '2024-12-03 16:44:20', 1819664597403734017, '2024-12-03 16:44:22', 0, '字符串', 12345678, 1819664597403734017, '2024-12-03', '2024-12-03 16:44:42', 1, false, 'fff', '{"name":"张三"}', 1.2, 1.234567891);
INSERT INTO public.t_vue_template VALUES (6, 1819664597403734017, '2024-12-03 16:44:20', 1819664597403734017, '2024-12-03 16:44:22', 0, '字符串', 12345678, 1819664597403734017, '2024-12-03', '2024-12-03 16:44:42', 1, false, 'fff', '{"name":"张三"}', 1.2, 1.234567891);
INSERT INTO public.t_vue_template VALUES (7, 1819664597403734017, '2024-12-03 16:44:20', 1819664597403734017, '2024-12-03 16:44:22', 0, '字符串', 12345678, 1819664597403734017, '2024-12-03', '2024-12-03 16:44:42', 1, false, 'fff', '{"name":"张三"}', 1.2, 1.234567891);
INSERT INTO public.t_vue_template VALUES (8, 1819664597403734017, '2024-12-03 16:44:20', 1819664597403734017, '2024-12-03 16:44:22', 0, '字符串', 12345678, 1819664597403734017, '2024-12-03', '2024-12-03 16:44:42', 1, false, 'fff', '{"name":"张三"}', 1.2, 1.234567891);
INSERT INTO public.t_vue_template VALUES (9, 1819664597403734017, '2024-12-03 16:44:20', 1819664597403734017, '2024-12-03 16:44:22', 0, '字符串', 12345678, 1819664597403734017, '2024-12-03', '2024-12-03 16:44:42', 1, false, 'fff', '{"name":"张三"}', 1.2, 1.234567891);
INSERT INTO public.t_vue_template VALUES (10, 1819664597403734017, '2024-12-03 16:44:20', 1819664597403734017, '2024-12-03 16:44:22', 0, '字符串', 12345678, 1819664597403734017, '2024-12-03', '2024-12-03 16:44:42', 1, false, 'fff', '{"name":"张三"}', 1.2, 1.234567891);
INSERT INTO public.t_vue_template VALUES (11, 1819664597403734017, '2024-12-03 16:44:20', 1819664597403734017, '2024-12-03 16:44:22', 0, '字符串', 12345678, 1819664597403734017, '2024-12-03', '2024-12-03 16:44:42', 1, false, 'fff', '{"name":"张三"}', 1.2, 1.234567891);
INSERT INTO public.t_vue_template VALUES (12, 1819664597403734017, '2024-12-03 16:44:20', 1819664597403734017, '2024-12-03 16:44:22', 0, '字符串', 12345678, 1819664597403734017, '2024-12-03', '2024-12-03 16:44:42', 1, false, 'fff', '{"name":"张三"}', 1.2, 1.234567891);
INSERT INTO public.t_vue_template VALUES (2, 1819664597403734017, '2024-12-03 16:44:20', 1819664597403734017, '2024-12-03 16:44:22', 0, '字符串', 12345678, 1819664597403734017, '2024-12-03', '2024-12-03 16:44:42', 1, false, 'fff', '{"name":"张三"}', 1.2, 1.234567891);
INSERT INTO public.t_vue_template VALUES (3, 1819664597403734017, '2024-12-03 16:44:20', 1819664597403734017, '2024-12-03 16:44:22', 0, '字符串', 12345678, 1819664597403734017, '2024-12-03', '2024-12-03 16:44:42', 1, false, 'fff', '{"name":"张三"}', 1.2, 1.234567891);
INSERT INTO public.t_vue_template VALUES (4, 1819664597403734017, '2024-12-03 16:44:20', 1, '2024-12-06 11:44:56.876249', 0, '字符串fff', 12345678, 1819664597403734017, '2024-12-03', '2024-12-03 16:44:42', 1, false, '繁繁繁繁繁繁繁繁繁繁繁繁繁繁繁繁繁繁繁繁繁繁繁繁繁繁繁繁繁繁繁繁', '{"name":"张三"}', 1.2, 1.234567891);
INSERT INTO public.t_vue_template VALUES (5, 1819664597403734017, '2024-12-03 16:44:20', 1, '2024-12-06 11:45:42.608236', 0, '字符串fff', 12345678, 1819664597403734017, '2024-12-03', '2024-12-03 16:44:42', 1, false, '我这一生好吃懒做九死一生', '{"name":"张三"}', 1.2, 1.234567891);
INSERT INTO public.t_vue_template VALUES (1864881528770252801, 1, '2024-12-06 11:56:18.947714', 1, '2024-12-06 11:56:18.947714', 0, 'fff', NULL, NULL, NULL, NULL, NULL, false, NULL, NULL, NULL, NULL);
INSERT INTO public.t_vue_template VALUES (1864965168116023298, 1, '2024-12-06 17:28:40.115064', 1, '2024-12-06 17:28:40.115064', 0, 'fsadfasdf', 11122, 23344, '2024-12-06', '2024-12-06 17:22:00', 1, false, '体体体体体体体体体体体体体体', '{"name":"李四"}', 3.1, 3.14159265);
INSERT INTO public.t_vue_template VALUES (1864965218049212418, 1, '2024-12-06 17:28:52.027903', 1, '2025-08-18 09:29:33.815', 0, 'fsadfasdf', 11122, 23344, '2024-12-06', '2024-12-06 17:22:00', 1, false, '体体体体体体体体体体体体体体', '{"name":"李四"}', 3.1, 3.14159265);
INSERT INTO public.t_vue_template VALUES (1956285340134690817, 1, '2025-08-15 17:22:25.773192', 1, '2025-08-18 09:29:33.815', 0, 'test', 11, 22, '2025-08-15', '2025-08-15 17:22:04', 33, false, '44', '{"name":"demo","age":31}', 55, 66);
INSERT INTO public.t_vue_template VALUES (1957300498730598402, 1, '2025-08-18 12:36:18.446456', 1, '2025-08-18 12:36:24.52', 1, '1', 2, 3, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);


--
-- Data for Name: undo_log; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- Name: api_log api_log_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.api_log
    ADD CONSTRAINT api_log_pkey PRIMARY KEY (id);


--
-- Name: scheduled_log_centralized custom_scheduled_log_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.scheduled_log_centralized
    ADD CONSTRAINT custom_scheduled_log_pkey PRIMARY KEY (id);


--
-- Name: lf_design_permissions lf_design_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lf_design_permissions
    ADD CONSTRAINT lf_design_permissions_pkey PRIMARY KEY (id);


--
-- Name: lf_design lf_design_pk; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lf_design
    ADD CONSTRAINT lf_design_pk PRIMARY KEY (id);


--
-- Name: lf_edges lf_edges_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lf_edges
    ADD CONSTRAINT lf_edges_pkey PRIMARY KEY (id);


--
-- Name: lf_form lf_form_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lf_form
    ADD CONSTRAINT lf_form_pkey PRIMARY KEY (id);


--
-- Name: lf_form_release lf_form_release_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lf_form_release
    ADD CONSTRAINT lf_form_release_pkey PRIMARY KEY (id);


--
-- Name: lf_history lf_history_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lf_history
    ADD CONSTRAINT lf_history_pkey PRIMARY KEY (id);


--
-- Name: lf_nodes lf_nodes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lf_nodes
    ADD CONSTRAINT lf_nodes_pkey PRIMARY KEY (id);


--
-- Name: lf_present_process lf_present_process_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lf_present_process
    ADD CONSTRAINT lf_present_process_pkey PRIMARY KEY (process_id, node_id);


--
-- Name: lf_process lf_process_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lf_process
    ADD CONSTRAINT lf_process_pkey PRIMARY KEY (id);


--
-- Name: lf_todo lf_release_permissions_copy1_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lf_todo
    ADD CONSTRAINT lf_release_permissions_copy1_pkey PRIMARY KEY (id);


--
-- Name: lf_release_permissions lf_release_permissions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lf_release_permissions
    ADD CONSTRAINT lf_release_permissions_pkey PRIMARY KEY (id);


--
-- Name: lf_release lf_release_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lf_release
    ADD CONSTRAINT lf_release_pkey PRIMARY KEY (id);


--
-- Name: oauth2_authorization_consent oac_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.oauth2_authorization_consent
    ADD CONSTRAINT oac_pkey PRIMARY KEY (principal_name, registered_client_id);


--
-- Name: oauth2_authorization oauth2_authorization_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.oauth2_authorization
    ADD CONSTRAINT oauth2_authorization_pkey PRIMARY KEY (id);


--
-- Name: oauth2_registered_client oauth2_registered_client_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.oauth2_registered_client
    ADD CONSTRAINT oauth2_registered_client_pkey PRIMARY KEY (id);


--
-- Name: scheduled_log scheduled_log_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.scheduled_log
    ADD CONSTRAINT scheduled_log_pkey PRIMARY KEY (id);


--
-- Name: scheduled_task scheduled_task_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.scheduled_task
    ADD CONSTRAINT scheduled_task_pkey PRIMARY KEY (id);


--
-- Name: sys_dept sys_dept_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_dept
    ADD CONSTRAINT sys_dept_pkey PRIMARY KEY (id);


--
-- Name: sys_dict sys_dict_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_dict
    ADD CONSTRAINT sys_dict_pkey PRIMARY KEY (id);


--
-- Name: sys_dict_type sys_dict_type_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_dict_type
    ADD CONSTRAINT sys_dict_type_pkey PRIMARY KEY (id);


--
-- Name: sys_file sys_file_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_file
    ADD CONSTRAINT sys_file_pkey PRIMARY KEY (id);


--
-- Name: sys_history_record sys_history_record_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_history_record
    ADD CONSTRAINT sys_history_record_pkey PRIMARY KEY (id);


--
-- Name: sys_menu sys_menu_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_menu
    ADD CONSTRAINT sys_menu_pkey PRIMARY KEY (id);


--
-- Name: sys_notice sys_notice_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_notice
    ADD CONSTRAINT sys_notice_pkey PRIMARY KEY (id);


--
-- Name: sys_notice_user sys_notice_user_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_notice_user
    ADD CONSTRAINT sys_notice_user_pkey PRIMARY KEY (notice_id, related_id, notice_type);


--
-- Name: sys_oauth2_client sys_oauth2_client_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_oauth2_client
    ADD CONSTRAINT sys_oauth2_client_pkey PRIMARY KEY (id);


--
-- Name: sys_params sys_params_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_params
    ADD CONSTRAINT sys_params_pkey PRIMARY KEY (id);


--
-- Name: sys_permission_group sys_permission_group_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_permission_group
    ADD CONSTRAINT sys_permission_group_pkey PRIMARY KEY (id);


--
-- Name: sys_permission sys_permission_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_permission
    ADD CONSTRAINT sys_permission_pkey PRIMARY KEY (id);


--
-- Name: sys_role_dept sys_role_dept_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_role_dept
    ADD CONSTRAINT sys_role_dept_pkey PRIMARY KEY (id);


--
-- Name: sys_role_menu sys_role_menu_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_role_menu
    ADD CONSTRAINT sys_role_menu_pkey PRIMARY KEY (role_id, menu_id);


--
-- Name: sys_role_permission sys_role_permission_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_role_permission
    ADD CONSTRAINT sys_role_permission_pkey PRIMARY KEY (role_id, permission_id);


--
-- Name: sys_role sys_role_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_role
    ADD CONSTRAINT sys_role_pkey PRIMARY KEY (id);


--
-- Name: sys_tenant sys_tenant_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_tenant
    ADD CONSTRAINT sys_tenant_pkey PRIMARY KEY (id);


--
-- Name: sys_user_online sys_user_online_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_user_online
    ADD CONSTRAINT sys_user_online_pkey PRIMARY KEY (id);


--
-- Name: sys_user sys_user_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_user
    ADD CONSTRAINT sys_user_pkey PRIMARY KEY (id);


--
-- Name: sys_user_role sys_user_role_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_user_role
    ADD CONSTRAINT sys_user_role_pkey PRIMARY KEY (user_id, role_id);


--
-- Name: sys_user_tenant sys_user_tenant_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_user_tenant
    ADD CONSTRAINT sys_user_tenant_pkey PRIMARY KEY (user_id, tenant_id);


--
-- Name: t_online_doc t_investigation_form_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.t_online_doc
    ADD CONSTRAINT t_investigation_form_pkey PRIMARY KEY (id);


--
-- Name: t_online_doc_permit t_investigation_form_share_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.t_online_doc_permit
    ADD CONSTRAINT t_investigation_form_share_pkey PRIMARY KEY (id);


--
-- Name: t_vue_template t_vue_template_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.t_vue_template
    ADD CONSTRAINT t_vue_template_pkey PRIMARY KEY (id);


--
-- Name: sys_role_dept uk_role_dept_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_role_dept
    ADD CONSTRAINT uk_role_dept_id UNIQUE (role_id, dept_id);


--
-- Name: CONSTRAINT uk_role_dept_id ON sys_role_dept; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON CONSTRAINT uk_role_dept_id ON public.sys_role_dept IS '一个角色只能关联一个部门一次';


--
-- Name: sys_tenant uk_tenant_tenant_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_tenant
    ADD CONSTRAINT uk_tenant_tenant_id UNIQUE (tenant_id);


--
-- Name: CONSTRAINT uk_tenant_tenant_id ON sys_tenant; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON CONSTRAINT uk_tenant_tenant_id ON public.sys_tenant IS '租户名不能重复';


--
-- Name: sys_user_dept uk_user_dept_id; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_user_dept
    ADD CONSTRAINT uk_user_dept_id UNIQUE (user_id, dept_id);


--
-- Name: CONSTRAINT uk_user_dept_id ON sys_user_dept; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON CONSTRAINT uk_user_dept_id ON public.sys_user_dept IS '一个用户和一个部门只能关联一次';


--
-- Name: sys_dept un_dept_code; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_dept
    ADD CONSTRAINT un_dept_code UNIQUE (tenant_id, unique_key, code);


--
-- Name: undo_log undo_log_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.undo_log
    ADD CONSTRAINT undo_log_pkey PRIMARY KEY (id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (username);


--
-- Name: sys_user_dept 用户部门关联表_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_user_dept
    ADD CONSTRAINT "用户部门关联表_pkey" PRIMARY KEY (id);


--
-- Name: fk_pid; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX fk_pid ON public.sys_menu USING btree (parent_id);


--
-- Name: idx_api_log_module; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_api_log_module ON public.api_log USING btree (method);


--
-- Name: idx_api_log_title; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_api_log_title ON public.api_log USING btree (title);


--
-- Name: INDEX idx_api_log_title; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON INDEX public.idx_api_log_title IS '模块名';


--
-- Name: idx_api_log_username; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_api_log_username ON public.api_log USING btree (username);


--
-- Name: idx_create_time; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_create_time ON public.api_log USING btree (create_time);


--
-- Name: idx_dept_code; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dept_code ON public.sys_dept USING btree (code);


--
-- Name: idx_dept_name; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dept_name ON public.sys_dept USING btree (name);


--
-- Name: idx_dept_pid; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dept_pid ON public.sys_dept USING btree (pid);


--
-- Name: idx_dept_tenant_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dept_tenant_id ON public.sys_dept USING btree (tenant_id);


--
-- Name: idx_design_d_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_design_d_id ON public.lf_design_permissions USING btree (design_id);


--
-- Name: idx_design_name; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_design_name ON public.lf_design USING btree (name);


--
-- Name: idx_dict_code; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_dict_code ON public.sys_dict USING btree (dict_code);


--
-- Name: idx_edges_process_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_edges_process_id ON public.lf_edges USING btree (process_id);


--
-- Name: idx_edges_s_node_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_edges_s_node_id ON public.lf_edges USING btree (source_node_id);


--
-- Name: idx_edges_t_node_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_edges_t_node_id ON public.lf_edges USING btree (target_node_id);


--
-- Name: idx_form_release_f_i; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_form_release_f_i ON public.lf_form_release USING btree (form_id);


--
-- Name: idx_form_release_name; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_form_release_name ON public.lf_form_release USING btree (name);


--
-- Name: idx_history_dept_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_history_dept_id ON public.lf_history USING btree (dept_id);


--
-- Name: idx_history_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_history_user_id ON public.lf_history USING btree (user_id);


--
-- Name: idx_lf_form_name; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_lf_form_name ON public.lf_form USING btree (name);


--
-- Name: idx_linked_table; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_linked_table ON public.sys_file USING btree (linked_table);


--
-- Name: idx_linked_table_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_linked_table_id ON public.sys_file USING btree (linked_table_id);


--
-- Name: idx_node_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_node_id ON public.lf_history USING btree (node_id);


--
-- Name: idx_nodes_process_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_nodes_process_id ON public.lf_nodes USING btree (process_id);


--
-- Name: idx_online_username; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_online_username ON public.sys_user_online USING btree (user_name);


--
-- Name: INDEX idx_online_username; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON INDEX public.idx_online_username IS '用户名，会用来查询';


--
-- Name: idx_operator; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_operator ON public.sys_history_record USING btree (create_user);


--
-- Name: idx_parent_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_parent_id ON public.sys_menu USING btree (parent_id);


--
-- Name: idx_perm_menuid; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_perm_menuid ON public.sys_permission USING btree (menu_id);


--
-- Name: idx_present_n_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_present_n_id ON public.lf_present_process USING btree (node_id);


--
-- Name: idx_present_p_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_present_p_id ON public.lf_present_process USING btree (process_id);


--
-- Name: idx_process_dept_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_process_dept_id ON public.lf_process USING btree (dept_id);


--
-- Name: INDEX idx_process_dept_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON INDEX public.idx_process_dept_id IS '部门 id';


--
-- Name: idx_process_design_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_process_design_id ON public.lf_process USING btree (design_id);


--
-- Name: INDEX idx_process_design_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON INDEX public.idx_process_design_id IS '流程设计图 id';


--
-- Name: idx_process_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_process_id ON public.lf_history USING btree (process_id);


--
-- Name: idx_process_release_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_process_release_id ON public.lf_process USING btree (release_id);


--
-- Name: INDEX idx_process_release_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON INDEX public.idx_process_release_id IS '流程版本 id';


--
-- Name: idx_process_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_process_status ON public.lf_process USING btree (status);


--
-- Name: idx_process_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_process_user_id ON public.lf_process USING btree (user_id);


--
-- Name: INDEX idx_process_user_id; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON INDEX public.idx_process_user_id IS '用户 id';


--
-- Name: idx_release_design_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_release_design_id ON public.lf_release USING btree (design_id);


--
-- Name: idx_release_name; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_release_name ON public.lf_release USING btree (name);


--
-- Name: idx_release_p_re_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_release_p_re_id ON public.lf_release_permissions USING btree (release_id);


--
-- Name: idx_role_dept_dept_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_role_dept_dept_id ON public.sys_role_dept USING btree (dept_id);


--
-- Name: idx_role_dept_role_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_role_dept_role_id ON public.sys_role_dept USING btree (role_id);


--
-- Name: idx_scheduled_log_centralized_method_name; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_scheduled_log_centralized_method_name ON public.scheduled_log_centralized USING btree (method_name);


--
-- Name: idx_scheduled_log_centralized_module_name; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_scheduled_log_centralized_module_name ON public.scheduled_log_centralized USING btree (module_name);


--
-- Name: idx_scheduled_log_centralized_parent_run_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_scheduled_log_centralized_parent_run_id ON public.scheduled_log_centralized USING btree (parent_run_id);


--
-- Name: idx_scheduled_log_centralized_run_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_scheduled_log_centralized_run_id ON public.scheduled_log_centralized USING btree (run_id);


--
-- Name: idx_scheduled_log_centralized_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_scheduled_log_centralized_status ON public.scheduled_log_centralized USING btree (status);


--
-- Name: idx_scheduled_log_centralized_success_time; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_scheduled_log_centralized_success_time ON public.scheduled_log_centralized USING btree (success_time);


--
-- Name: idx_scheduled_task; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_scheduled_task ON public.scheduled_task USING btree (tenant_id, unique_key, task_key);


--
-- Name: idx_sys_menu_name; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_sys_menu_name ON public.sys_menu USING btree (name);


--
-- Name: idx_sys_role_code; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_sys_role_code ON public.sys_role USING btree (code);


--
-- Name: idx_sys_user_phone; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_sys_user_phone ON public.sys_user USING btree (phone);


--
-- Name: idx_sys_user_username; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_sys_user_username ON public.sys_user USING btree (username);


--
-- Name: idx_table_name; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_table_name ON public.sys_history_record USING btree (table_name);


--
-- Name: idx_table_pk; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_table_pk ON public.sys_history_record USING btree (primary_key, primary_value);


--
-- Name: idx_task_key; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_task_key ON public.scheduled_log USING btree (task_key);


--
-- Name: idx_task_key_start_time; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_task_key_start_time ON public.scheduled_log USING btree (start_time);


--
-- Name: idx_tenant_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_tenant_id ON public.sys_role USING btree (tenant_id);


--
-- Name: idx_tenant_tenant_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_tenant_tenant_id ON public.sys_tenant USING btree (tenant_id);


--
-- Name: idx_tifs_form_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_tifs_form_id ON public.t_online_doc_permit USING btree (doc_id);


--
-- Name: idx_todo_d_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_todo_d_id ON public.lf_todo USING btree (design_id);


--
-- Name: idx_todo_n_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_todo_n_id ON public.lf_todo USING btree (node_id);


--
-- Name: idx_todo_p_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_todo_p_id ON public.lf_todo USING btree (process_id);


--
-- Name: idx_todo_process_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_todo_process_id ON public.lf_todo USING btree (process_id);


--
-- Name: idx_type_dict_code; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_type_dict_code ON public.sys_dict_type USING btree (dict_code);


--
-- Name: idx_user_dept_dept_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_user_dept_dept_id ON public.sys_user_dept USING btree (dept_id);


--
-- Name: idx_user_dept_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_user_dept_user_id ON public.sys_user_dept USING btree (user_id);


--
-- Name: idx_user_id_read_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_user_id_read_status ON public.sys_notice_user USING btree (status);


--
-- Name: idx_user_id_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_user_id_status ON public.lf_todo USING btree (status);


--
-- Name: idx_username; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_username ON public.sys_user USING btree (username);


--
-- Name: ix_auth_username; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX ix_auth_username ON public.authorities USING btree (username, authority);


--
-- Name: sys_oauth2_client_un; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX sys_oauth2_client_un ON public.sys_oauth2_client USING btree (client_id, unique_key);


--
-- Name: uk_dict_dict_code; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uk_dict_dict_code ON public.sys_dict USING btree (dict_code, dict_key, unique_key);


--
-- Name: uk_dict_type_dict_code; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uk_dict_type_dict_code ON public.sys_dict_type USING btree (dict_code, unique_key);


--
-- Name: uk_params_params_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uk_params_params_key ON public.sys_params USING btree (params_key, unique_key);


--
-- Name: uk_permission_group_name; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uk_permission_group_name ON public.sys_permission_group USING btree (name);


--
-- Name: uk_sys_file_path; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uk_sys_file_path ON public.sys_file USING btree (path);


--
-- Name: uk_sys_role_code; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uk_sys_role_code ON public.sys_role USING btree (code, tenant_id, unique_key);


--
-- Name: uk_sys_tenant_id; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uk_sys_tenant_id ON public.sys_tenant USING btree (tenant_id, unique_key);


--
-- Name: uk_sys_tenant_name; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uk_sys_tenant_name ON public.sys_tenant USING btree (tenant_name, unique_key);


--
-- Name: uk_tif_form_name; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uk_tif_form_name ON public.t_online_doc USING btree (unique_key, name);


--
-- Name: INDEX uk_tif_form_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON INDEX public.uk_tif_form_name IS '表单名是唯一的';


--
-- Name: uk_user_name; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uk_user_name ON public.sys_user USING btree (username, unique_key);


--
-- Name: INDEX uk_user_name; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON INDEX public.uk_user_name IS '用户名重复';


--
-- Name: uk_user_phone; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uk_user_phone ON public.sys_user USING btree (phone, unique_key);


--
-- Name: INDEX uk_user_phone; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON INDEX public.uk_user_phone IS '用户手机号重复';


--
-- Name: uk_user_tenant; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX uk_user_tenant ON public.sys_user_tenant USING btree (tenant_id, user_id);


--
-- Name: uni_online_jti; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX uni_online_jti ON public.sys_user_online USING btree (jti);


--
-- Name: INDEX uni_online_jti; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON INDEX public.uni_online_jti IS 'jwt token 只能有一个管理';


--
-- Name: ux_undo_log; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX ux_undo_log ON public.undo_log USING btree (xid, branch_id);


--
-- Name: api_log fk_api_log_tenid; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.api_log
    ADD CONSTRAINT fk_api_log_tenid FOREIGN KEY (tenant_id) REFERENCES public.sys_tenant(tenant_id) ON DELETE CASCADE;


--
-- Name: CONSTRAINT fk_api_log_tenid ON api_log; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON CONSTRAINT fk_api_log_tenid ON public.api_log IS '关联租户表';


--
-- Name: authorities fk_authorities_users; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.authorities
    ADD CONSTRAINT fk_authorities_users FOREIGN KEY (username) REFERENCES public.users(username);


--
-- Name: sys_dept fk_dept_pid; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_dept
    ADD CONSTRAINT fk_dept_pid FOREIGN KEY (pid) REFERENCES public.sys_dept(id) ON DELETE CASCADE;


--
-- Name: lf_design_permissions fk_design_d_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lf_design_permissions
    ADD CONSTRAINT fk_design_d_id FOREIGN KEY (design_id) REFERENCES public.lf_design(id) ON DELETE CASCADE;


--
-- Name: lf_process fk_design_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lf_process
    ADD CONSTRAINT fk_design_id FOREIGN KEY (design_id) REFERENCES public.lf_design(id) ON DELETE CASCADE;


--
-- Name: lf_edges fk_edges_process_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lf_edges
    ADD CONSTRAINT fk_edges_process_id FOREIGN KEY (process_id) REFERENCES public.lf_process(id) ON DELETE CASCADE;


--
-- Name: lf_edges fk_edges_s_node_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lf_edges
    ADD CONSTRAINT fk_edges_s_node_id FOREIGN KEY (source_node_id) REFERENCES public.lf_nodes(id) ON DELETE CASCADE;


--
-- Name: lf_edges fk_edges_t_node_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lf_edges
    ADD CONSTRAINT fk_edges_t_node_id FOREIGN KEY (target_node_id) REFERENCES public.lf_nodes(id) ON DELETE CASCADE;


--
-- Name: lf_form_release fk_form_release_f_i; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lf_form_release
    ADD CONSTRAINT fk_form_release_f_i FOREIGN KEY (form_id) REFERENCES public.lf_form(id) ON DELETE CASCADE;


--
-- Name: sys_menu fk_menu_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_menu
    ADD CONSTRAINT fk_menu_id FOREIGN KEY (parent_id) REFERENCES public.sys_menu(id) ON DELETE CASCADE;


--
-- Name: CONSTRAINT fk_menu_id ON sys_menu; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON CONSTRAINT fk_menu_id ON public.sys_menu IS '级联关联菜单表';


--
-- Name: lf_history fk_node_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lf_history
    ADD CONSTRAINT fk_node_id FOREIGN KEY (node_id) REFERENCES public.lf_nodes(id) ON DELETE CASCADE;


--
-- Name: lf_nodes fk_nodes_process_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lf_nodes
    ADD CONSTRAINT fk_nodes_process_id FOREIGN KEY (process_id) REFERENCES public.lf_process(id) ON DELETE CASCADE;


--
-- Name: sys_notice_user fk_notice_user_n_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_notice_user
    ADD CONSTRAINT fk_notice_user_n_id FOREIGN KEY (notice_id) REFERENCES public.sys_notice(id) ON DELETE CASCADE;


--
-- Name: CONSTRAINT fk_notice_user_n_id ON sys_notice_user; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON CONSTRAINT fk_notice_user_n_id ON public.sys_notice_user IS '关联通知表';


--
-- Name: lf_present_process fk_present_n_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lf_present_process
    ADD CONSTRAINT fk_present_n_id FOREIGN KEY (node_id) REFERENCES public.lf_nodes(id) ON DELETE CASCADE;


--
-- Name: lf_present_process fk_present_p_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lf_present_process
    ADD CONSTRAINT fk_present_p_id FOREIGN KEY (process_id) REFERENCES public.lf_process(id) ON DELETE CASCADE;


--
-- Name: lf_history fk_process_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lf_history
    ADD CONSTRAINT fk_process_id FOREIGN KEY (process_id) REFERENCES public.lf_process(id) ON DELETE CASCADE;


--
-- Name: lf_release fk_release_design_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lf_release
    ADD CONSTRAINT fk_release_design_id FOREIGN KEY (design_id) REFERENCES public.lf_design(id) ON DELETE CASCADE;


--
-- Name: lf_process fk_release_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lf_process
    ADD CONSTRAINT fk_release_id FOREIGN KEY (release_id) REFERENCES public.lf_release(id) ON DELETE CASCADE;


--
-- Name: lf_release_permissions fk_release_p_re_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lf_release_permissions
    ADD CONSTRAINT fk_release_p_re_id FOREIGN KEY (release_id) REFERENCES public.lf_release(id) ON DELETE CASCADE;


--
-- Name: sys_role_dept fk_role_dept_dept_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_role_dept
    ADD CONSTRAINT fk_role_dept_dept_id FOREIGN KEY (dept_id) REFERENCES public.sys_dept(id) ON DELETE CASCADE;


--
-- Name: CONSTRAINT fk_role_dept_dept_id ON sys_role_dept; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON CONSTRAINT fk_role_dept_dept_id ON public.sys_role_dept IS '关联部门表';


--
-- Name: sys_role_dept fk_role_dept_role_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_role_dept
    ADD CONSTRAINT fk_role_dept_role_id FOREIGN KEY (role_id) REFERENCES public.sys_role(id) ON DELETE CASCADE;


--
-- Name: CONSTRAINT fk_role_dept_role_id ON sys_role_dept; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON CONSTRAINT fk_role_dept_role_id ON public.sys_role_dept IS '关联角色表';


--
-- Name: sys_role_menu fk_role_menu_menu_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_role_menu
    ADD CONSTRAINT fk_role_menu_menu_id FOREIGN KEY (menu_id) REFERENCES public.sys_menu(id) ON DELETE CASCADE;


--
-- Name: CONSTRAINT fk_role_menu_menu_id ON sys_role_menu; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON CONSTRAINT fk_role_menu_menu_id ON public.sys_role_menu IS '关联菜单表';


--
-- Name: sys_role_menu fk_role_menu_role_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_role_menu
    ADD CONSTRAINT fk_role_menu_role_id FOREIGN KEY (role_id) REFERENCES public.sys_role(id) ON DELETE CASCADE;


--
-- Name: CONSTRAINT fk_role_menu_role_id ON sys_role_menu; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON CONSTRAINT fk_role_menu_role_id ON public.sys_role_menu IS '关联角色表';


--
-- Name: sys_role_permission fk_role_perm_permid; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_role_permission
    ADD CONSTRAINT fk_role_perm_permid FOREIGN KEY (permission_id) REFERENCES public.sys_permission(id) ON DELETE CASCADE;


--
-- Name: CONSTRAINT fk_role_perm_permid ON sys_role_permission; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON CONSTRAINT fk_role_perm_permid ON public.sys_role_permission IS '关联权限表';


--
-- Name: sys_role_permission fk_role_perm_roleid; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_role_permission
    ADD CONSTRAINT fk_role_perm_roleid FOREIGN KEY (role_id) REFERENCES public.sys_role(id) ON DELETE CASCADE;


--
-- Name: CONSTRAINT fk_role_perm_roleid ON sys_role_permission; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON CONSTRAINT fk_role_perm_roleid ON public.sys_role_permission IS '关联角色表';


--
-- Name: sys_role fk_role_tenantid; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_role
    ADD CONSTRAINT fk_role_tenantid FOREIGN KEY (tenant_id) REFERENCES public.sys_tenant(tenant_id) ON DELETE CASCADE;


--
-- Name: CONSTRAINT fk_role_tenantid ON sys_role; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON CONSTRAINT fk_role_tenantid ON public.sys_role IS '关联租户表';


--
-- Name: lf_todo fk_todo_d_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lf_todo
    ADD CONSTRAINT fk_todo_d_id FOREIGN KEY (design_id) REFERENCES public.lf_design(id) ON DELETE CASCADE;


--
-- Name: lf_todo fk_todo_n_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lf_todo
    ADD CONSTRAINT fk_todo_n_id FOREIGN KEY (node_id) REFERENCES public.lf_nodes(id) ON DELETE CASCADE;


--
-- Name: lf_todo fk_todo_p_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.lf_todo
    ADD CONSTRAINT fk_todo_p_id FOREIGN KEY (process_id) REFERENCES public.lf_process(id) ON DELETE CASCADE;


--
-- Name: sys_user_dept fk_user_dept_dept_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_user_dept
    ADD CONSTRAINT fk_user_dept_dept_id FOREIGN KEY (dept_id) REFERENCES public.sys_dept(id) ON DELETE CASCADE;


--
-- Name: CONSTRAINT fk_user_dept_dept_id ON sys_user_dept; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON CONSTRAINT fk_user_dept_dept_id ON public.sys_user_dept IS '关联部门表';


--
-- Name: sys_user_dept fk_user_dept_user_id; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_user_dept
    ADD CONSTRAINT fk_user_dept_user_id FOREIGN KEY (user_id) REFERENCES public.sys_user(id) ON DELETE CASCADE;


--
-- Name: CONSTRAINT fk_user_dept_user_id ON sys_user_dept; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON CONSTRAINT fk_user_dept_user_id ON public.sys_user_dept IS '关联用户表';


--
-- Name: sys_user_online fk_user_ol_tenid; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_user_online
    ADD CONSTRAINT fk_user_ol_tenid FOREIGN KEY (tenant_id) REFERENCES public.sys_tenant(tenant_id) ON DELETE CASCADE;


--
-- Name: CONSTRAINT fk_user_ol_tenid ON sys_user_online; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON CONSTRAINT fk_user_ol_tenid ON public.sys_user_online IS '关联租户表';


--
-- Name: sys_user_online fk_user_ol_userid; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_user_online
    ADD CONSTRAINT fk_user_ol_userid FOREIGN KEY (user_id) REFERENCES public.sys_user(id) ON DELETE CASCADE;


--
-- Name: CONSTRAINT fk_user_ol_userid ON sys_user_online; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON CONSTRAINT fk_user_ol_userid ON public.sys_user_online IS '关联用户表';


--
-- Name: sys_user_role fk_user_role_roleid; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_user_role
    ADD CONSTRAINT fk_user_role_roleid FOREIGN KEY (role_id) REFERENCES public.sys_role(id) ON DELETE CASCADE;


--
-- Name: CONSTRAINT fk_user_role_roleid ON sys_user_role; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON CONSTRAINT fk_user_role_roleid ON public.sys_user_role IS '关联角色表';


--
-- Name: sys_user_role fk_user_role_userid; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_user_role
    ADD CONSTRAINT fk_user_role_userid FOREIGN KEY (user_id) REFERENCES public.sys_user(id) ON DELETE CASCADE;


--
-- Name: CONSTRAINT fk_user_role_userid ON sys_user_role; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON CONSTRAINT fk_user_role_userid ON public.sys_user_role IS '关联用户表';


--
-- Name: sys_user_tenant fk_user_tenant_tenid; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_user_tenant
    ADD CONSTRAINT fk_user_tenant_tenid FOREIGN KEY (tenant_id) REFERENCES public.sys_tenant(tenant_id) ON DELETE CASCADE;


--
-- Name: CONSTRAINT fk_user_tenant_tenid ON sys_user_tenant; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON CONSTRAINT fk_user_tenant_tenid ON public.sys_user_tenant IS '关联租户表';


--
-- Name: sys_user_tenant fk_user_tenant_userid; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.sys_user_tenant
    ADD CONSTRAINT fk_user_tenant_userid FOREIGN KEY (user_id) REFERENCES public.sys_user(id) ON DELETE CASCADE;


--
-- Name: CONSTRAINT fk_user_tenant_userid ON sys_user_tenant; Type: COMMENT; Schema: public; Owner: -
--

COMMENT ON CONSTRAINT fk_user_tenant_userid ON public.sys_user_tenant IS '关联用户表';


--
-- PostgreSQL database dump complete
--

