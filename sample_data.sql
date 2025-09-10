--
-- PostgreSQL database dump
--

\restrict hiLqpb7CRxozys7nAqXwQnUX7unaHWcuEHRY7URlmlLI6oVPg6qd1vLRNqlliq3

-- Dumped from database version 17.6
-- Dumped by pg_dump version 17.6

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

--
-- Data for Name: categories; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.categories VALUES ('f12bc421-703b-4806-97ad-9ab958c95929', 'Microcontrollers', 'Development boards and microcontroller units', '2025-08-29 12:24:42.943711', '2025-08-29 12:24:42.943711');
INSERT INTO public.categories VALUES ('e7c2105c-9786-4600-b91e-fab9b98d5a51', 'Sensors', 'Various sensors for data collection', '2025-08-29 12:24:42.943711', '2025-08-29 12:24:42.943711');
INSERT INTO public.categories VALUES ('fb6237cb-a72a-487f-a699-39e8199a2710', 'Tools', 'Development and debugging tools', '2025-08-29 12:24:42.943711', '2025-08-29 12:24:42.943711');
INSERT INTO public.categories VALUES ('74eb5d12-a1af-437f-acfc-3ec20a337bc2', 'Components', 'Electronic components and parts', '2025-08-29 12:24:42.943711', '2025-08-29 12:24:42.943711');
INSERT INTO public.categories VALUES ('04e48788-3815-4c79-9364-35d9649cb194', 'Accessories', 'Cables, connectors, and accessories', '2025-08-29 12:24:42.943711', '2025-08-29 12:24:42.943711');


--
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.products VALUES ('cd13d572-cf33-45c9-be3f-a46cc4dff844', 'resistor', NULL, '74eb5d12-a1af-437f-acfc-3ec20a337bc2', 'ff', 988, 100, true, 12.00, NULL, 0, NULL, '{}', '{}', 'active', '2025-09-09 14:06:23.312602', '2025-09-09 14:07:51.560569');


--
-- Data for Name: students; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.students VALUES ('3e3cd049-7451-45f3-a8e5-4de4539534f7', 'STUD2025001', 'Sarah Johnson

Student', 'stud2025001@student.local', NULL, 'Computer Science', 1, NULL, true, '2025-09-09 14:07:14.948113', '2025-09-09 14:07:14.948113');
INSERT INTO public.students VALUES ('0b589bb2-9ce8-448c-bd09-c3eabf0704d9', 'STU54321', 'Emma Wilson Department', 'stu54321@student.local', NULL, 'Biology', 1, NULL, true, '2025-09-09 14:07:15.092952', '2025-09-09 14:07:15.092952');


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

INSERT INTO public.users VALUES (31, 'Gugan K', 'guganasfr@gmail.com', '91e2216f254ee7fa2265f3a998cb2015207c04528ec4142c2eea8ecee005c31c', 'Gugan ', 'sub_admin', 'active', true, '2025-09-09 14:09:26.298761', '2025-09-09 14:09:26.298761');
INSERT INTO public.users VALUES (5, 'admin', 'admin@college.edu', '19a9efee010bdc16a8b8d756b50038434752cae3af85babc710ca71a0e7f717b', 'System Administrator', 'main_admin', 'active', true, '2025-09-02 22:39:48.404235', '2025-09-09 19:11:14.675702');


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 31, true);


--
-- PostgreSQL database dump complete
--

\unrestrict hiLqpb7CRxozys7nAqXwQnUX7unaHWcuEHRY7URlmlLI6oVPg6qd1vLRNqlliq3

