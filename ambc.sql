--
-- PostgreSQL database dump
--

\restrict CTH2zeUs7LfHTlXGjbHiWXGUKheLyaJldx53I6mRs3iaEBFVpHYqrcVGeUoLghI

-- Dumped from database version 18.3
-- Dumped by pg_dump version 18.3

-- Started on 2026-04-08 21:55:37

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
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
-- TOC entry 239 (class 1259 OID 17059)
-- Name: associado; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.associado (
    id_pessoa integer NOT NULL,
    nome character varying(150) NOT NULL,
    data_nascimento date,
    email character varying(150),
    observacao text,
    logradouro character varying(200),
    numero character varying(10),
    complemento character varying(100),
    cep character(8),
    bairro character varying(100),
    cidade character varying(100),
    uf character(2),
    fk_estadocivil integer,
    fk_profissao integer,
    fk_categoria integer,
    fk_status integer,
    fk_genero integer,
    criado_em timestamp without time zone DEFAULT now(),
    atualizado_em timestamp without time zone DEFAULT now()
);


ALTER TABLE public.associado OWNER TO postgres;

--
-- TOC entry 238 (class 1259 OID 17058)
-- Name: associado_id_pessoa_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.associado_id_pessoa_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.associado_id_pessoa_seq OWNER TO postgres;

--
-- TOC entry 5268 (class 0 OID 0)
-- Dependencies: 238
-- Name: associado_id_pessoa_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.associado_id_pessoa_seq OWNED BY public.associado.id_pessoa;


--
-- TOC entry 224 (class 1259 OID 16973)
-- Name: categoria; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.categoria (
    id_categoria integer NOT NULL,
    descricao character varying(30) NOT NULL
);


ALTER TABLE public.categoria OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 16972)
-- Name: categoria_id_categoria_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.categoria_id_categoria_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.categoria_id_categoria_seq OWNER TO postgres;

--
-- TOC entry 5269 (class 0 OID 0)
-- Dependencies: 223
-- Name: categoria_id_categoria_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.categoria_id_categoria_seq OWNED BY public.categoria.id_categoria;


--
-- TOC entry 253 (class 1259 OID 17214)
-- Name: conta; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.conta (
    id_conta integer NOT NULL,
    fk_associado integer NOT NULL,
    fk_conta_regente integer,
    fk_conta_subordinada integer,
    fk_status_conta integer NOT NULL,
    descricao character varying(200),
    valor_total numeric(10,2) NOT NULL,
    data_lancamento date DEFAULT CURRENT_DATE NOT NULL,
    observacao text,
    criado_em timestamp without time zone DEFAULT now(),
    atualizado_em timestamp without time zone DEFAULT now()
);


ALTER TABLE public.conta OWNER TO postgres;

--
-- TOC entry 252 (class 1259 OID 17213)
-- Name: conta_id_conta_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.conta_id_conta_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.conta_id_conta_seq OWNER TO postgres;

--
-- TOC entry 5270 (class 0 OID 0)
-- Dependencies: 252
-- Name: conta_id_conta_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.conta_id_conta_seq OWNED BY public.conta.id_conta;


--
-- TOC entry 249 (class 1259 OID 17182)
-- Name: conta_regente; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.conta_regente (
    id_conta_regente integer NOT NULL,
    descricao character varying(100) NOT NULL,
    observacao text,
    criado_em timestamp without time zone DEFAULT now()
);


ALTER TABLE public.conta_regente OWNER TO postgres;

--
-- TOC entry 248 (class 1259 OID 17181)
-- Name: conta_regente_id_conta_regente_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.conta_regente_id_conta_regente_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.conta_regente_id_conta_regente_seq OWNER TO postgres;

--
-- TOC entry 5271 (class 0 OID 0)
-- Dependencies: 248
-- Name: conta_regente_id_conta_regente_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.conta_regente_id_conta_regente_seq OWNED BY public.conta_regente.id_conta_regente;


--
-- TOC entry 251 (class 1259 OID 17196)
-- Name: conta_subordinada; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.conta_subordinada (
    id_conta_subordinada integer NOT NULL,
    fk_conta_regente integer NOT NULL,
    descricao character varying(100) NOT NULL,
    observacao text,
    criado_em timestamp without time zone DEFAULT now()
);


ALTER TABLE public.conta_subordinada OWNER TO postgres;

--
-- TOC entry 250 (class 1259 OID 17195)
-- Name: conta_subordinada_id_conta_subordinada_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.conta_subordinada_id_conta_subordinada_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.conta_subordinada_id_conta_subordinada_seq OWNER TO postgres;

--
-- TOC entry 5272 (class 0 OID 0)
-- Dependencies: 250
-- Name: conta_subordinada_id_conta_subordinada_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.conta_subordinada_id_conta_subordinada_seq OWNED BY public.conta_subordinada.id_conta_subordinada;


--
-- TOC entry 243 (class 1259 OID 17118)
-- Name: dependente; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.dependente (
    id_dependente integer NOT NULL,
    fk_pessoa integer NOT NULL,
    nome character varying(150) NOT NULL,
    data_nascimento date,
    cpf character(11),
    observacao text,
    fk_parentesco integer,
    fk_genero integer
);


ALTER TABLE public.dependente OWNER TO postgres;

--
-- TOC entry 242 (class 1259 OID 17117)
-- Name: dependente_id_dependente_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.dependente_id_dependente_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.dependente_id_dependente_seq OWNER TO postgres;

--
-- TOC entry 5273 (class 0 OID 0)
-- Dependencies: 242
-- Name: dependente_id_dependente_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.dependente_id_dependente_seq OWNED BY public.dependente.id_dependente;


--
-- TOC entry 257 (class 1259 OID 17282)
-- Name: doacao; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.doacao (
    id_doacao integer NOT NULL,
    fk_parceiro integer NOT NULL,
    fk_tipo_doacao integer NOT NULL,
    fk_conta_regente integer,
    fk_conta_subordinada integer,
    descricao character varying(200),
    data_doacao date DEFAULT CURRENT_DATE NOT NULL,
    valor_dinheiro numeric(10,2),
    observacao text,
    criado_em timestamp without time zone DEFAULT now()
);


ALTER TABLE public.doacao OWNER TO postgres;

--
-- TOC entry 256 (class 1259 OID 17281)
-- Name: doacao_id_doacao_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.doacao_id_doacao_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.doacao_id_doacao_seq OWNER TO postgres;

--
-- TOC entry 5274 (class 0 OID 0)
-- Dependencies: 256
-- Name: doacao_id_doacao_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.doacao_id_doacao_seq OWNED BY public.doacao.id_doacao;


--
-- TOC entry 222 (class 1259 OID 16962)
-- Name: estado_civil; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.estado_civil (
    id_estadocivil integer NOT NULL,
    descricao character varying(30) NOT NULL
);


ALTER TABLE public.estado_civil OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16961)
-- Name: estado_civil_id_estadocivil_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.estado_civil_id_estadocivil_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.estado_civil_id_estadocivil_seq OWNER TO postgres;

--
-- TOC entry 5275 (class 0 OID 0)
-- Dependencies: 221
-- Name: estado_civil_id_estadocivil_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.estado_civil_id_estadocivil_seq OWNED BY public.estado_civil.id_estadocivil;


--
-- TOC entry 233 (class 1259 OID 17026)
-- Name: forma_pagamento; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.forma_pagamento (
    id_forma_pagamento integer NOT NULL,
    descricao character varying(30) NOT NULL
);


ALTER TABLE public.forma_pagamento OWNER TO postgres;

--
-- TOC entry 232 (class 1259 OID 17025)
-- Name: forma_pagamento_id_forma_pagamento_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.forma_pagamento_id_forma_pagamento_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.forma_pagamento_id_forma_pagamento_seq OWNER TO postgres;

--
-- TOC entry 5276 (class 0 OID 0)
-- Dependencies: 232
-- Name: forma_pagamento_id_forma_pagamento_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.forma_pagamento_id_forma_pagamento_seq OWNED BY public.forma_pagamento.id_forma_pagamento;


--
-- TOC entry 220 (class 1259 OID 16951)
-- Name: genero; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.genero (
    id_genero integer NOT NULL,
    descricao character varying(30) NOT NULL
);


ALTER TABLE public.genero OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16950)
-- Name: genero_id_genero_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.genero_id_genero_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.genero_id_genero_seq OWNER TO postgres;

--
-- TOC entry 5277 (class 0 OID 0)
-- Dependencies: 219
-- Name: genero_id_genero_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.genero_id_genero_seq OWNED BY public.genero.id_genero;


--
-- TOC entry 259 (class 1259 OID 17317)
-- Name: item_doacao; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.item_doacao (
    id_item_doacao integer NOT NULL,
    fk_doacao integer NOT NULL,
    descricao character varying(200) NOT NULL,
    quantidade numeric(10,2) NOT NULL,
    unidade character varying(20),
    observacao text
);


ALTER TABLE public.item_doacao OWNER TO postgres;

--
-- TOC entry 258 (class 1259 OID 17316)
-- Name: item_doacao_id_item_doacao_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.item_doacao_id_item_doacao_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.item_doacao_id_item_doacao_seq OWNER TO postgres;

--
-- TOC entry 5278 (class 0 OID 0)
-- Dependencies: 258
-- Name: item_doacao_id_item_doacao_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.item_doacao_id_item_doacao_seq OWNED BY public.item_doacao.id_item_doacao;


--
-- TOC entry 245 (class 1259 OID 17145)
-- Name: parceiro; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.parceiro (
    id_parceiro integer NOT NULL,
    nome_razao_social character varying(200) NOT NULL,
    cpf_cnpj character varying(14) NOT NULL,
    email character varying(150),
    logradouro character varying(200),
    numero character varying(10),
    complemento character varying(100),
    cep character(8),
    bairro character varying(100),
    cidade character varying(100),
    uf character(2),
    criado_em timestamp without time zone DEFAULT now(),
    atualizado_em timestamp without time zone DEFAULT now()
);


ALTER TABLE public.parceiro OWNER TO postgres;

--
-- TOC entry 244 (class 1259 OID 17144)
-- Name: parceiro_id_parceiro_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.parceiro_id_parceiro_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.parceiro_id_parceiro_seq OWNER TO postgres;

--
-- TOC entry 5279 (class 0 OID 0)
-- Dependencies: 244
-- Name: parceiro_id_parceiro_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.parceiro_id_parceiro_seq OWNED BY public.parceiro.id_parceiro;


--
-- TOC entry 255 (class 1259 OID 17251)
-- Name: parcela; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.parcela (
    id_parcela integer NOT NULL,
    fk_conta integer NOT NULL,
    fk_status_conta integer NOT NULL,
    fk_forma_pagamento integer,
    numero_parcela integer NOT NULL,
    total_parcelas integer NOT NULL,
    valor numeric(10,2) NOT NULL,
    data_vencimento date NOT NULL,
    data_pagamento date,
    valor_pago numeric(10,2),
    observacao text
);


ALTER TABLE public.parcela OWNER TO postgres;

--
-- TOC entry 254 (class 1259 OID 17250)
-- Name: parcela_id_parcela_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.parcela_id_parcela_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.parcela_id_parcela_seq OWNER TO postgres;

--
-- TOC entry 5280 (class 0 OID 0)
-- Dependencies: 254
-- Name: parcela_id_parcela_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.parcela_id_parcela_seq OWNED BY public.parcela.id_parcela;


--
-- TOC entry 230 (class 1259 OID 17006)
-- Name: parentesco; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.parentesco (
    id_parentesco integer NOT NULL,
    descricao character varying(30) NOT NULL,
    observacao text
);


ALTER TABLE public.parentesco OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 17005)
-- Name: parentesco_id_parentesco_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.parentesco_id_parentesco_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.parentesco_id_parentesco_seq OWNER TO postgres;

--
-- TOC entry 5281 (class 0 OID 0)
-- Dependencies: 229
-- Name: parentesco_id_parentesco_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.parentesco_id_parentesco_seq OWNED BY public.parentesco.id_parentesco;


--
-- TOC entry 228 (class 1259 OID 16995)
-- Name: profissao; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.profissao (
    id_profissao integer NOT NULL,
    descricao character varying(50) NOT NULL
);


ALTER TABLE public.profissao OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 16994)
-- Name: profissao_id_profissao_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.profissao_id_profissao_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.profissao_id_profissao_seq OWNER TO postgres;

--
-- TOC entry 5282 (class 0 OID 0)
-- Dependencies: 227
-- Name: profissao_id_profissao_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.profissao_id_profissao_seq OWNED BY public.profissao.id_profissao;


--
-- TOC entry 235 (class 1259 OID 17037)
-- Name: status_conta; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.status_conta (
    id_status_conta integer NOT NULL,
    descricao character varying(20) NOT NULL
);


ALTER TABLE public.status_conta OWNER TO postgres;

--
-- TOC entry 234 (class 1259 OID 17036)
-- Name: status_conta_id_status_conta_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.status_conta_id_status_conta_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.status_conta_id_status_conta_seq OWNER TO postgres;

--
-- TOC entry 5283 (class 0 OID 0)
-- Dependencies: 234
-- Name: status_conta_id_status_conta_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.status_conta_id_status_conta_seq OWNED BY public.status_conta.id_status_conta;


--
-- TOC entry 226 (class 1259 OID 16984)
-- Name: status_pessoa; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.status_pessoa (
    id_status integer NOT NULL,
    descricao character varying(20) NOT NULL
);


ALTER TABLE public.status_pessoa OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 16983)
-- Name: status_pessoa_id_status_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.status_pessoa_id_status_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.status_pessoa_id_status_seq OWNER TO postgres;

--
-- TOC entry 5284 (class 0 OID 0)
-- Dependencies: 225
-- Name: status_pessoa_id_status_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.status_pessoa_id_status_seq OWNED BY public.status_pessoa.id_status;


--
-- TOC entry 241 (class 1259 OID 17102)
-- Name: telefone; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.telefone (
    id_telefone integer NOT NULL,
    fk_pessoa integer NOT NULL,
    ddd character(2) NOT NULL,
    numero character varying(9) NOT NULL
);


ALTER TABLE public.telefone OWNER TO postgres;

--
-- TOC entry 240 (class 1259 OID 17101)
-- Name: telefone_id_telefone_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.telefone_id_telefone_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.telefone_id_telefone_seq OWNER TO postgres;

--
-- TOC entry 5285 (class 0 OID 0)
-- Dependencies: 240
-- Name: telefone_id_telefone_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.telefone_id_telefone_seq OWNED BY public.telefone.id_telefone;


--
-- TOC entry 247 (class 1259 OID 17166)
-- Name: telefone_parceiro; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.telefone_parceiro (
    id_telefone_parceiro integer NOT NULL,
    fk_parceiro integer NOT NULL,
    ddd character(2) NOT NULL,
    numero character varying(9) NOT NULL
);


ALTER TABLE public.telefone_parceiro OWNER TO postgres;

--
-- TOC entry 246 (class 1259 OID 17165)
-- Name: telefone_parceiro_id_telefone_parceiro_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.telefone_parceiro_id_telefone_parceiro_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.telefone_parceiro_id_telefone_parceiro_seq OWNER TO postgres;

--
-- TOC entry 5286 (class 0 OID 0)
-- Dependencies: 246
-- Name: telefone_parceiro_id_telefone_parceiro_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.telefone_parceiro_id_telefone_parceiro_seq OWNED BY public.telefone_parceiro.id_telefone_parceiro;


--
-- TOC entry 237 (class 1259 OID 17048)
-- Name: tipo_doacao; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tipo_doacao (
    id_tipo_doacao integer NOT NULL,
    descricao character varying(50) NOT NULL
);


ALTER TABLE public.tipo_doacao OWNER TO postgres;

--
-- TOC entry 236 (class 1259 OID 17047)
-- Name: tipo_doacao_id_tipo_doacao_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.tipo_doacao_id_tipo_doacao_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.tipo_doacao_id_tipo_doacao_seq OWNER TO postgres;

--
-- TOC entry 5287 (class 0 OID 0)
-- Dependencies: 236
-- Name: tipo_doacao_id_tipo_doacao_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.tipo_doacao_id_tipo_doacao_seq OWNED BY public.tipo_doacao.id_tipo_doacao;


--
-- TOC entry 231 (class 1259 OID 17018)
-- Name: uf; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.uf (
    sigla character(2) NOT NULL,
    nome character varying(30) NOT NULL
);


ALTER TABLE public.uf OWNER TO postgres;

--
-- TOC entry 4964 (class 2604 OID 17062)
-- Name: associado id_pessoa; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.associado ALTER COLUMN id_pessoa SET DEFAULT nextval('public.associado_id_pessoa_seq'::regclass);


--
-- TOC entry 4957 (class 2604 OID 16976)
-- Name: categoria id_categoria; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categoria ALTER COLUMN id_categoria SET DEFAULT nextval('public.categoria_id_categoria_seq'::regclass);


--
-- TOC entry 4977 (class 2604 OID 17217)
-- Name: conta id_conta; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.conta ALTER COLUMN id_conta SET DEFAULT nextval('public.conta_id_conta_seq'::regclass);


--
-- TOC entry 4973 (class 2604 OID 17185)
-- Name: conta_regente id_conta_regente; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.conta_regente ALTER COLUMN id_conta_regente SET DEFAULT nextval('public.conta_regente_id_conta_regente_seq'::regclass);


--
-- TOC entry 4975 (class 2604 OID 17199)
-- Name: conta_subordinada id_conta_subordinada; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.conta_subordinada ALTER COLUMN id_conta_subordinada SET DEFAULT nextval('public.conta_subordinada_id_conta_subordinada_seq'::regclass);


--
-- TOC entry 4968 (class 2604 OID 17121)
-- Name: dependente id_dependente; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dependente ALTER COLUMN id_dependente SET DEFAULT nextval('public.dependente_id_dependente_seq'::regclass);


--
-- TOC entry 4982 (class 2604 OID 17285)
-- Name: doacao id_doacao; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.doacao ALTER COLUMN id_doacao SET DEFAULT nextval('public.doacao_id_doacao_seq'::regclass);


--
-- TOC entry 4956 (class 2604 OID 16965)
-- Name: estado_civil id_estadocivil; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estado_civil ALTER COLUMN id_estadocivil SET DEFAULT nextval('public.estado_civil_id_estadocivil_seq'::regclass);


--
-- TOC entry 4961 (class 2604 OID 17029)
-- Name: forma_pagamento id_forma_pagamento; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.forma_pagamento ALTER COLUMN id_forma_pagamento SET DEFAULT nextval('public.forma_pagamento_id_forma_pagamento_seq'::regclass);


--
-- TOC entry 4955 (class 2604 OID 16954)
-- Name: genero id_genero; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.genero ALTER COLUMN id_genero SET DEFAULT nextval('public.genero_id_genero_seq'::regclass);


--
-- TOC entry 4985 (class 2604 OID 17320)
-- Name: item_doacao id_item_doacao; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.item_doacao ALTER COLUMN id_item_doacao SET DEFAULT nextval('public.item_doacao_id_item_doacao_seq'::regclass);


--
-- TOC entry 4969 (class 2604 OID 17148)
-- Name: parceiro id_parceiro; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.parceiro ALTER COLUMN id_parceiro SET DEFAULT nextval('public.parceiro_id_parceiro_seq'::regclass);


--
-- TOC entry 4981 (class 2604 OID 17254)
-- Name: parcela id_parcela; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.parcela ALTER COLUMN id_parcela SET DEFAULT nextval('public.parcela_id_parcela_seq'::regclass);


--
-- TOC entry 4960 (class 2604 OID 17009)
-- Name: parentesco id_parentesco; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.parentesco ALTER COLUMN id_parentesco SET DEFAULT nextval('public.parentesco_id_parentesco_seq'::regclass);


--
-- TOC entry 4959 (class 2604 OID 16998)
-- Name: profissao id_profissao; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.profissao ALTER COLUMN id_profissao SET DEFAULT nextval('public.profissao_id_profissao_seq'::regclass);


--
-- TOC entry 4962 (class 2604 OID 17040)
-- Name: status_conta id_status_conta; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.status_conta ALTER COLUMN id_status_conta SET DEFAULT nextval('public.status_conta_id_status_conta_seq'::regclass);


--
-- TOC entry 4958 (class 2604 OID 16987)
-- Name: status_pessoa id_status; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.status_pessoa ALTER COLUMN id_status SET DEFAULT nextval('public.status_pessoa_id_status_seq'::regclass);


--
-- TOC entry 4967 (class 2604 OID 17105)
-- Name: telefone id_telefone; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.telefone ALTER COLUMN id_telefone SET DEFAULT nextval('public.telefone_id_telefone_seq'::regclass);


--
-- TOC entry 4972 (class 2604 OID 17169)
-- Name: telefone_parceiro id_telefone_parceiro; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.telefone_parceiro ALTER COLUMN id_telefone_parceiro SET DEFAULT nextval('public.telefone_parceiro_id_telefone_parceiro_seq'::regclass);


--
-- TOC entry 4963 (class 2604 OID 17051)
-- Name: tipo_doacao id_tipo_doacao; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tipo_doacao ALTER COLUMN id_tipo_doacao SET DEFAULT nextval('public.tipo_doacao_id_tipo_doacao_seq'::regclass);


--
-- TOC entry 5025 (class 2606 OID 17070)
-- Name: associado associado_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.associado
    ADD CONSTRAINT associado_pkey PRIMARY KEY (id_pessoa);


--
-- TOC entry 4995 (class 2606 OID 16982)
-- Name: categoria categoria_descricao_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categoria
    ADD CONSTRAINT categoria_descricao_key UNIQUE (descricao);


--
-- TOC entry 4997 (class 2606 OID 16980)
-- Name: categoria categoria_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.categoria
    ADD CONSTRAINT categoria_pkey PRIMARY KEY (id_categoria);


--
-- TOC entry 5043 (class 2606 OID 17229)
-- Name: conta conta_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.conta
    ADD CONSTRAINT conta_pkey PRIMARY KEY (id_conta);


--
-- TOC entry 5037 (class 2606 OID 17194)
-- Name: conta_regente conta_regente_descricao_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.conta_regente
    ADD CONSTRAINT conta_regente_descricao_key UNIQUE (descricao);


--
-- TOC entry 5039 (class 2606 OID 17192)
-- Name: conta_regente conta_regente_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.conta_regente
    ADD CONSTRAINT conta_regente_pkey PRIMARY KEY (id_conta_regente);


--
-- TOC entry 5041 (class 2606 OID 17207)
-- Name: conta_subordinada conta_subordinada_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.conta_subordinada
    ADD CONSTRAINT conta_subordinada_pkey PRIMARY KEY (id_conta_subordinada);


--
-- TOC entry 5029 (class 2606 OID 17128)
-- Name: dependente dependente_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dependente
    ADD CONSTRAINT dependente_pkey PRIMARY KEY (id_dependente);


--
-- TOC entry 5047 (class 2606 OID 17295)
-- Name: doacao doacao_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.doacao
    ADD CONSTRAINT doacao_pkey PRIMARY KEY (id_doacao);


--
-- TOC entry 4991 (class 2606 OID 16971)
-- Name: estado_civil estado_civil_descricao_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estado_civil
    ADD CONSTRAINT estado_civil_descricao_key UNIQUE (descricao);


--
-- TOC entry 4993 (class 2606 OID 16969)
-- Name: estado_civil estado_civil_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.estado_civil
    ADD CONSTRAINT estado_civil_pkey PRIMARY KEY (id_estadocivil);


--
-- TOC entry 5013 (class 2606 OID 17035)
-- Name: forma_pagamento forma_pagamento_descricao_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.forma_pagamento
    ADD CONSTRAINT forma_pagamento_descricao_key UNIQUE (descricao);


--
-- TOC entry 5015 (class 2606 OID 17033)
-- Name: forma_pagamento forma_pagamento_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.forma_pagamento
    ADD CONSTRAINT forma_pagamento_pkey PRIMARY KEY (id_forma_pagamento);


--
-- TOC entry 4987 (class 2606 OID 16960)
-- Name: genero genero_descricao_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.genero
    ADD CONSTRAINT genero_descricao_key UNIQUE (descricao);


--
-- TOC entry 4989 (class 2606 OID 16958)
-- Name: genero genero_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.genero
    ADD CONSTRAINT genero_pkey PRIMARY KEY (id_genero);


--
-- TOC entry 5049 (class 2606 OID 17328)
-- Name: item_doacao item_doacao_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.item_doacao
    ADD CONSTRAINT item_doacao_pkey PRIMARY KEY (id_item_doacao);


--
-- TOC entry 5031 (class 2606 OID 17159)
-- Name: parceiro parceiro_cpf_cnpj_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.parceiro
    ADD CONSTRAINT parceiro_cpf_cnpj_key UNIQUE (cpf_cnpj);


--
-- TOC entry 5033 (class 2606 OID 17157)
-- Name: parceiro parceiro_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.parceiro
    ADD CONSTRAINT parceiro_pkey PRIMARY KEY (id_parceiro);


--
-- TOC entry 5045 (class 2606 OID 17265)
-- Name: parcela parcela_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.parcela
    ADD CONSTRAINT parcela_pkey PRIMARY KEY (id_parcela);


--
-- TOC entry 5007 (class 2606 OID 17017)
-- Name: parentesco parentesco_descricao_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.parentesco
    ADD CONSTRAINT parentesco_descricao_key UNIQUE (descricao);


--
-- TOC entry 5009 (class 2606 OID 17015)
-- Name: parentesco parentesco_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.parentesco
    ADD CONSTRAINT parentesco_pkey PRIMARY KEY (id_parentesco);


--
-- TOC entry 5003 (class 2606 OID 17004)
-- Name: profissao profissao_descricao_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.profissao
    ADD CONSTRAINT profissao_descricao_key UNIQUE (descricao);


--
-- TOC entry 5005 (class 2606 OID 17002)
-- Name: profissao profissao_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.profissao
    ADD CONSTRAINT profissao_pkey PRIMARY KEY (id_profissao);


--
-- TOC entry 5017 (class 2606 OID 17046)
-- Name: status_conta status_conta_descricao_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.status_conta
    ADD CONSTRAINT status_conta_descricao_key UNIQUE (descricao);


--
-- TOC entry 5019 (class 2606 OID 17044)
-- Name: status_conta status_conta_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.status_conta
    ADD CONSTRAINT status_conta_pkey PRIMARY KEY (id_status_conta);


--
-- TOC entry 4999 (class 2606 OID 16993)
-- Name: status_pessoa status_pessoa_descricao_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.status_pessoa
    ADD CONSTRAINT status_pessoa_descricao_key UNIQUE (descricao);


--
-- TOC entry 5001 (class 2606 OID 16991)
-- Name: status_pessoa status_pessoa_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.status_pessoa
    ADD CONSTRAINT status_pessoa_pkey PRIMARY KEY (id_status);


--
-- TOC entry 5035 (class 2606 OID 17175)
-- Name: telefone_parceiro telefone_parceiro_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.telefone_parceiro
    ADD CONSTRAINT telefone_parceiro_pkey PRIMARY KEY (id_telefone_parceiro);


--
-- TOC entry 5027 (class 2606 OID 17111)
-- Name: telefone telefone_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.telefone
    ADD CONSTRAINT telefone_pkey PRIMARY KEY (id_telefone);


--
-- TOC entry 5021 (class 2606 OID 17057)
-- Name: tipo_doacao tipo_doacao_descricao_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tipo_doacao
    ADD CONSTRAINT tipo_doacao_descricao_key UNIQUE (descricao);


--
-- TOC entry 5023 (class 2606 OID 17055)
-- Name: tipo_doacao tipo_doacao_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tipo_doacao
    ADD CONSTRAINT tipo_doacao_pkey PRIMARY KEY (id_tipo_doacao);


--
-- TOC entry 5011 (class 2606 OID 17024)
-- Name: uf uf_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.uf
    ADD CONSTRAINT uf_pkey PRIMARY KEY (sigla);


--
-- TOC entry 5050 (class 2606 OID 17086)
-- Name: associado associado_fk_categoria_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.associado
    ADD CONSTRAINT associado_fk_categoria_fkey FOREIGN KEY (fk_categoria) REFERENCES public.categoria(id_categoria);


--
-- TOC entry 5051 (class 2606 OID 17076)
-- Name: associado associado_fk_estadocivil_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.associado
    ADD CONSTRAINT associado_fk_estadocivil_fkey FOREIGN KEY (fk_estadocivil) REFERENCES public.estado_civil(id_estadocivil);


--
-- TOC entry 5052 (class 2606 OID 17096)
-- Name: associado associado_fk_genero_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.associado
    ADD CONSTRAINT associado_fk_genero_fkey FOREIGN KEY (fk_genero) REFERENCES public.genero(id_genero);


--
-- TOC entry 5053 (class 2606 OID 17081)
-- Name: associado associado_fk_profissao_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.associado
    ADD CONSTRAINT associado_fk_profissao_fkey FOREIGN KEY (fk_profissao) REFERENCES public.profissao(id_profissao);


--
-- TOC entry 5054 (class 2606 OID 17091)
-- Name: associado associado_fk_status_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.associado
    ADD CONSTRAINT associado_fk_status_fkey FOREIGN KEY (fk_status) REFERENCES public.status_pessoa(id_status);


--
-- TOC entry 5055 (class 2606 OID 17071)
-- Name: associado associado_uf_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.associado
    ADD CONSTRAINT associado_uf_fkey FOREIGN KEY (uf) REFERENCES public.uf(sigla);


--
-- TOC entry 5063 (class 2606 OID 17230)
-- Name: conta conta_fk_associado_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.conta
    ADD CONSTRAINT conta_fk_associado_fkey FOREIGN KEY (fk_associado) REFERENCES public.associado(id_pessoa);


--
-- TOC entry 5064 (class 2606 OID 17235)
-- Name: conta conta_fk_conta_regente_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.conta
    ADD CONSTRAINT conta_fk_conta_regente_fkey FOREIGN KEY (fk_conta_regente) REFERENCES public.conta_regente(id_conta_regente);


--
-- TOC entry 5065 (class 2606 OID 17240)
-- Name: conta conta_fk_conta_subordinada_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.conta
    ADD CONSTRAINT conta_fk_conta_subordinada_fkey FOREIGN KEY (fk_conta_subordinada) REFERENCES public.conta_subordinada(id_conta_subordinada);


--
-- TOC entry 5066 (class 2606 OID 17245)
-- Name: conta conta_fk_status_conta_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.conta
    ADD CONSTRAINT conta_fk_status_conta_fkey FOREIGN KEY (fk_status_conta) REFERENCES public.status_conta(id_status_conta);


--
-- TOC entry 5062 (class 2606 OID 17208)
-- Name: conta_subordinada conta_subordinada_fk_conta_regente_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.conta_subordinada
    ADD CONSTRAINT conta_subordinada_fk_conta_regente_fkey FOREIGN KEY (fk_conta_regente) REFERENCES public.conta_regente(id_conta_regente);


--
-- TOC entry 5057 (class 2606 OID 17139)
-- Name: dependente dependente_fk_genero_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dependente
    ADD CONSTRAINT dependente_fk_genero_fkey FOREIGN KEY (fk_genero) REFERENCES public.genero(id_genero);


--
-- TOC entry 5058 (class 2606 OID 17134)
-- Name: dependente dependente_fk_parentesco_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dependente
    ADD CONSTRAINT dependente_fk_parentesco_fkey FOREIGN KEY (fk_parentesco) REFERENCES public.parentesco(id_parentesco);


--
-- TOC entry 5059 (class 2606 OID 17129)
-- Name: dependente dependente_fk_pessoa_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dependente
    ADD CONSTRAINT dependente_fk_pessoa_fkey FOREIGN KEY (fk_pessoa) REFERENCES public.associado(id_pessoa) ON DELETE CASCADE;


--
-- TOC entry 5070 (class 2606 OID 17306)
-- Name: doacao doacao_fk_conta_regente_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.doacao
    ADD CONSTRAINT doacao_fk_conta_regente_fkey FOREIGN KEY (fk_conta_regente) REFERENCES public.conta_regente(id_conta_regente);


--
-- TOC entry 5071 (class 2606 OID 17311)
-- Name: doacao doacao_fk_conta_subordinada_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.doacao
    ADD CONSTRAINT doacao_fk_conta_subordinada_fkey FOREIGN KEY (fk_conta_subordinada) REFERENCES public.conta_subordinada(id_conta_subordinada);


--
-- TOC entry 5072 (class 2606 OID 17296)
-- Name: doacao doacao_fk_parceiro_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.doacao
    ADD CONSTRAINT doacao_fk_parceiro_fkey FOREIGN KEY (fk_parceiro) REFERENCES public.parceiro(id_parceiro);


--
-- TOC entry 5073 (class 2606 OID 17301)
-- Name: doacao doacao_fk_tipo_doacao_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.doacao
    ADD CONSTRAINT doacao_fk_tipo_doacao_fkey FOREIGN KEY (fk_tipo_doacao) REFERENCES public.tipo_doacao(id_tipo_doacao);


--
-- TOC entry 5074 (class 2606 OID 17329)
-- Name: item_doacao item_doacao_fk_doacao_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.item_doacao
    ADD CONSTRAINT item_doacao_fk_doacao_fkey FOREIGN KEY (fk_doacao) REFERENCES public.doacao(id_doacao) ON DELETE CASCADE;


--
-- TOC entry 5060 (class 2606 OID 17160)
-- Name: parceiro parceiro_uf_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.parceiro
    ADD CONSTRAINT parceiro_uf_fkey FOREIGN KEY (uf) REFERENCES public.uf(sigla);


--
-- TOC entry 5067 (class 2606 OID 17266)
-- Name: parcela parcela_fk_conta_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.parcela
    ADD CONSTRAINT parcela_fk_conta_fkey FOREIGN KEY (fk_conta) REFERENCES public.conta(id_conta) ON DELETE CASCADE;


--
-- TOC entry 5068 (class 2606 OID 17276)
-- Name: parcela parcela_fk_forma_pagamento_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.parcela
    ADD CONSTRAINT parcela_fk_forma_pagamento_fkey FOREIGN KEY (fk_forma_pagamento) REFERENCES public.forma_pagamento(id_forma_pagamento);


--
-- TOC entry 5069 (class 2606 OID 17271)
-- Name: parcela parcela_fk_status_conta_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.parcela
    ADD CONSTRAINT parcela_fk_status_conta_fkey FOREIGN KEY (fk_status_conta) REFERENCES public.status_conta(id_status_conta);


--
-- TOC entry 5056 (class 2606 OID 17112)
-- Name: telefone telefone_fk_pessoa_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.telefone
    ADD CONSTRAINT telefone_fk_pessoa_fkey FOREIGN KEY (fk_pessoa) REFERENCES public.associado(id_pessoa) ON DELETE CASCADE;


--
-- TOC entry 5061 (class 2606 OID 17176)
-- Name: telefone_parceiro telefone_parceiro_fk_parceiro_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.telefone_parceiro
    ADD CONSTRAINT telefone_parceiro_fk_parceiro_fkey FOREIGN KEY (fk_parceiro) REFERENCES public.parceiro(id_parceiro) ON DELETE CASCADE;


-- Completed on 2026-04-08 21:55:37

--
-- PostgreSQL database dump complete
--

\unrestrict CTH2zeUs7LfHTlXGjbHiWXGUKheLyaJldx53I6mRs3iaEBFVpHYqrcVGeUoLghI

