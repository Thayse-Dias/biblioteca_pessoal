--
-- PostgreSQL database dump
--

-- Dumped from database version 17.5
-- Dumped by pg_dump version 17.5

-- Started on 2026-12-31 07:55:28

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
-- TOC entry 220 (class 1259 OID 419614)
-- Name: autores; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.autores (
    id integer NOT NULL,
    nome character varying(200) NOT NULL
);


--
-- TOC entry 219 (class 1259 OID 419613)
-- Name: autores_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.autores ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.autores_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 218 (class 1259 OID 419606)
-- Name: editoras; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.editoras (
    id integer NOT NULL,
    nome character varying(150) NOT NULL
);


--
-- TOC entry 217 (class 1259 OID 419605)
-- Name: editoras_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.editoras ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.editoras_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 223 (class 1259 OID 419633)
-- Name: livro_autores; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.livro_autores (
    livro_id integer NOT NULL,
    autor_id integer NOT NULL
);


--
-- TOC entry 222 (class 1259 OID 419622)
-- Name: livros; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.livros (
    id integer NOT NULL,
    titulo character varying(300) NOT NULL,
    editora_id integer,
    paginas integer,
    ano_publicacao integer,
    edicao character varying(50),
    CONSTRAINT livros_paginas_check CHECK ((paginas > 0))
);


--
-- TOC entry 221 (class 1259 OID 419621)
-- Name: livros_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

ALTER TABLE public.livros ALTER COLUMN id ADD GENERATED ALWAYS AS IDENTITY (
    SEQUENCE NAME public.livros_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1
);


--
-- TOC entry 4819 (class 0 OID 419614)
-- Dependencies: 220
-- Data for Name: autores; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.autores (id, nome) FROM stdin;
1	Napoleon Hill
2	Timothy Keller
3	Valter Hugo Mãe
4	Charles Duhigg
5	Sun Tzu
6	Dale Carnegie
7	Daniel Goleman
8	Goethe
9	George Orwell
10	Emily Brontë
11	Graciliano Ramos
12	Clarice Lispector
13	Chimamanda Ngozi Adichie
14	Jorge Forbes
15	Albert Einstein
16	Antoine de Saint-Exupéry
17	Stephen King
18	James C. Hunter
19	Khaled Hosseini
20	Caio Carneiro
21	Richarde Guerra
22	Eça de Queirós
23	Franz Kafka
24	Sêneca
25	Nassim Nicholas Taleb
26	Elisa Lucinda
27	Harvard Business Review
28	Fiódor Dostoiévski
29	Liev Tolstói
30	Marco Aurélio
31	Platão
32	Lao Tsé
33	Sandra Duarte de Souza
34	Luiz Alexandre Solano Rossi
35	Elaine Sartorelli
36	Frederico Pieper
37	Andrés Torres Queiruga
38	Helmut Renders
39	Ricardo Quadros Gouvêa
40	Ronaldo de Paula Cavalcante
41	Walter Sagardoy
42	Bradley Trevor Greive
43	Zygmunt Bauman
44	Spencer Johnson
45	Anne Frank
46	Martha Medeiros
47	Florbela Espanca
\.


--
-- TOC entry 4817 (class 0 OID 419606)
-- Dependencies: 218
-- Data for Name: editoras; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.editoras (id, nome) FROM stdin;
1	Citadel
2	Vida Nova
3	Biblioteca Azul
4	Objetiva
5	Martin Claret
6	Companhia Editora Nacional
7	Sextante
8	Zahar
9	Record
10	L&PM
11	Principis
12	Berith
13	Mauad
\.


--
-- TOC entry 4822 (class 0 OID 419633)
-- Dependencies: 223
-- Data for Name: livro_autores; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.livro_autores (livro_id, autor_id) FROM stdin;
1	1
2	2
3	3
4	4
5	5
6	6
7	7
8	8
9	9
10	10
11	11
12	12
13	13
14	14
15	15
16	16
20	17
19	17
18	17
17	17
22	17
21	17
23	18
25	19
24	19
26	20
27	21
28	22
29	23
30	24
31	25
32	26
33	27
34	28
36	29
35	29
37	30
38	31
39	32
40	33
42	11
41	41
43	42
44	43
45	44
46	45
47	46
49	47
48	47
\.


--
-- TOC entry 4821 (class 0 OID 419622)
-- Dependencies: 222
-- Data for Name: livros; Type: TABLE DATA; Schema: public; Owner: -
--

COPY public.livros (id, titulo, editora_id, paginas, ano_publicacao, edicao) FROM stdin;
9	1984	\N	\N	\N	\N
10	O Morro dos Ventos Uivantes	\N	\N	\N	\N
11	Vidas Secas	\N	\N	\N	\N
12	A Paixão Segundo G.H.	\N	\N	\N	\N
13	Sejamos Todos Feministas	\N	\N	\N	\N
14	Você Quer o Que Você Deseja	\N	\N	\N	\N
15	A Teoria da Relatividade	\N	\N	\N	\N
16	The Little Prince	\N	\N	\N	\N
17	Insônia	\N	\N	\N	\N
18	O Apanhador de Sonhos	\N	\N	\N	\N
19	O Bazar dos Sonhos Ruins	\N	\N	\N	\N
20	Doutor Sono	\N	\N	\N	\N
21	Misery	\N	\N	\N	\N
22	Revival	\N	\N	\N	\N
23	O Monge e o Executivo	\N	\N	\N	\N
24	O Caçador de Pipas	\N	\N	\N	\N
25	A Cidade do Sol	\N	\N	\N	\N
26	Seja Foda!	\N	\N	\N	\N
27	Desconforme-se	\N	\N	\N	\N
28	A Tragédia da Rua das Flores	\N	\N	\N	\N
30	Sobre a Brevidade da Vida	\N	\N	\N	\N
31	A Lógica do Cisne Negro	\N	\N	\N	\N
32	Fernando Pessoa, o Cavaleiro de Nada	\N	\N	\N	\N
33	Gerenciando Pessoas (10 Leituras Essenciais – HBR): Os melhores artigos da Harvard Business Review sobre como liderar equipes	\N	\N	\N	\N
1	Mais Esperto que o Diabo – versão de bolso	1	127	2023	10ª edição
2	Ego Transformado	2	48	2014	1ª edição
3	O Filho de Mil Homens	3	221	2024	3ª edição
47	Fora de Mim	4	136	2010	1ª edição
7	Liderança: A Inteligência Emocional na Formação do Líder de Sucesso	4	\N	\N	1ª edição
4	O Poder do Hábito	4	\N	\N	\N
5	A Arte da Guerra	5	155	2008	3ª edição
6	Como Fazer Amigos e Influenciar Pessoas	6	336	2016	53ª edição
43	Um Dia "Daqueles"	7	108	\N	1ª edição
44	Amor Líquido: Sobre a Fragilidade dos Laços Humanos	8	192	2004	1ª edição
46	O Diário de Anne Frank (Edição Oficial)	9	352	1995	106ª edição
45	Quem Mexeu no Meu Queijo?	9	112	2017	138ª edição
49	Poesia de Florbela Espanca – V. 2 (Volume 2)	10	160	2002	1ª edição - bolso
48	Poesia de Florbela Espanca – V. 1 (Volume 1)	10	168	2002	1ª edição - bolso
42	A Terra dos Meninos Pelados	11	96	2024	1ª edição
41	365 Ensinamentos da Filosofia Estoica: Descubra a sabedoria estoica para uma vida equilibrada	11	96	2024	\N
38	O Mito da Caverna	11	64	2026	\N
37	Meditações	11	126	\N	1ª edição
36	De Quanta Terra Precisa um Homem? e Outras Histórias	11	96	\N	\N
35	A Morte de Ivan Ilitch	11	96	\N	2ª edição
34	Gente Podre	11	160	\N	\N
40	O Livro de Enoque	12	134	2025	\N
39	Tao Te Ching: O Livro do Caminho da Virtude	13	144	1999	3ª edição
29	A Metamorfose	11	96	\N	\N
8	Os Sofrimentos do Jovem Werther	5	16	2011	1ª edição
\.


--
-- TOC entry 4828 (class 0 OID 0)
-- Dependencies: 219
-- Name: autores_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.autores_id_seq', 47, true);


--
-- TOC entry 4829 (class 0 OID 0)
-- Dependencies: 217
-- Name: editoras_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.editoras_id_seq', 13, true);


--
-- TOC entry 4830 (class 0 OID 0)
-- Dependencies: 221
-- Name: livros_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.livros_id_seq', 49, true);


--
-- TOC entry 4661 (class 2606 OID 419620)
-- Name: autores autores_nome_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.autores
    ADD CONSTRAINT autores_nome_key UNIQUE (nome);


--
-- TOC entry 4663 (class 2606 OID 419618)
-- Name: autores autores_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.autores
    ADD CONSTRAINT autores_pkey PRIMARY KEY (id);


--
-- TOC entry 4657 (class 2606 OID 419612)
-- Name: editoras editoras_nome_key; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.editoras
    ADD CONSTRAINT editoras_nome_key UNIQUE (nome);


--
-- TOC entry 4659 (class 2606 OID 419610)
-- Name: editoras editoras_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.editoras
    ADD CONSTRAINT editoras_pkey PRIMARY KEY (id);


--
-- TOC entry 4667 (class 2606 OID 419637)
-- Name: livro_autores livro_autores_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.livro_autores
    ADD CONSTRAINT livro_autores_pkey PRIMARY KEY (livro_id, autor_id);


--
-- TOC entry 4665 (class 2606 OID 419627)
-- Name: livros livros_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.livros
    ADD CONSTRAINT livros_pkey PRIMARY KEY (id);


--
-- TOC entry 4669 (class 2606 OID 419643)
-- Name: livro_autores livro_autores_autor_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.livro_autores
    ADD CONSTRAINT livro_autores_autor_id_fkey FOREIGN KEY (autor_id) REFERENCES public.autores(id);


--
-- TOC entry 4670 (class 2606 OID 419638)
-- Name: livro_autores livro_autores_livro_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.livro_autores
    ADD CONSTRAINT livro_autores_livro_id_fkey FOREIGN KEY (livro_id) REFERENCES public.livros(id);


--
-- TOC entry 4668 (class 2606 OID 419628)
-- Name: livros livros_editora_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.livros
    ADD CONSTRAINT livros_editora_id_fkey FOREIGN KEY (editora_id) REFERENCES public.editoras(id);


-- Completed on 2026-12-31 07:55:29

--
-- PostgreSQL database dump complete
--

