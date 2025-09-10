--
-- PostgreSQL database dump
--

\restrict 4dDO4q0bco9xffXrvqoVTH56ovqIHD3ji8xIDM3ByhuWMoFdKZp8ev4BolPyyY1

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
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.users VALUES (31, 'Gugan K', 'guganasfr@gmail.com', '91e2216f254ee7fa2265f3a998cb2015207c04528ec4142c2eea8ecee005c31c', 'Gugan ', 'sub_admin', 'active', true, '2025-09-09 14:09:26.298761', '2025-09-09 14:09:26.298761');
INSERT INTO public.users VALUES (5, 'admin', 'admin@college.edu', '19a9efee010bdc16a8b8d756b50038434752cae3af85babc710ca71a0e7f717b', 'System Administrator', 'main_admin', 'active', true, '2025-09-02 22:39:48.404235', '2025-09-09 19:11:14.675702');


--
-- Data for Name: audit_logs; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- Data for Name: categories; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.categories VALUES ('f12bc421-703b-4806-97ad-9ab958c95929', 'Microcontrollers', 'Development boards and microcontroller units', '2025-08-29 12:24:42.943711', '2025-08-29 12:24:42.943711');
INSERT INTO public.categories VALUES ('e7c2105c-9786-4600-b91e-fab9b98d5a51', 'Sensors', 'Various sensors for data collection', '2025-08-29 12:24:42.943711', '2025-08-29 12:24:42.943711');
INSERT INTO public.categories VALUES ('fb6237cb-a72a-487f-a699-39e8199a2710', 'Tools', 'Development and debugging tools', '2025-08-29 12:24:42.943711', '2025-08-29 12:24:42.943711');
INSERT INTO public.categories VALUES ('74eb5d12-a1af-437f-acfc-3ec20a337bc2', 'Components', 'Electronic components and parts', '2025-08-29 12:24:42.943711', '2025-08-29 12:24:42.943711');
INSERT INTO public.categories VALUES ('04e48788-3815-4c79-9364-35d9649cb194', 'Accessories', 'Cables, connectors, and accessories', '2025-08-29 12:24:42.943711', '2025-08-29 12:24:42.943711');


--
-- Data for Name: students; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.students VALUES ('3e3cd049-7451-45f3-a8e5-4de4539534f7', 'STUD2025001', 'Sarah Johnson

Student', 'stud2025001@student.local', NULL, 'Computer Science', 1, NULL, true, '2025-09-09 14:07:14.948113', '2025-09-09 14:07:14.948113');
INSERT INTO public.students VALUES ('0b589bb2-9ce8-448c-bd09-c3eabf0704d9', 'STU54321', 'Emma Wilson Department', 'stu54321@student.local', NULL, 'Biology', 1, NULL, true, '2025-09-09 14:07:15.092952', '2025-09-09 14:07:15.092952');


--
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.orders VALUES ('4f4eac59-997c-481f-b05a-851dae070c7d', 'ORD001', '0b589bb2-9ce8-448c-bd09-c3eabf0704d9', 'lending', 'approved', 12, 144.00, NULL, '2025-09-09 14:07:47.014532', '2025-09-09 14:07:51.553442', NULL, '2025-09-10 00:00:00', NULL, NULL, '2025-09-09 14:07:47.014532', '2025-09-09 14:07:51.553442');


--
-- Data for Name: invoices; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.invoices VALUES ('7ed5ffb9-629e-4f08-8b89-34208fb32f14', 'LEN001', NULL, '3e3cd049-7451-45f3-a8e5-4de4539534f7', 'lending', 'issued', 0, 0.00, 0.00, 0.00, 0.00, '2025-09-09 14:07:14.957091', NULL, NULL, false, false, NULL, NULL, 'Bulk OCR System', false, NULL, 'Bulk uploaded invoice. OCR confidence: 0.95', '2025-09-09 14:07:14.957091', '2025-09-09 14:07:14.957091', NULL, NULL, NULL, false);
INSERT INTO public.invoices VALUES ('6181a6a1-84d7-48b2-8083-006cd8806867', 'LEN002', NULL, '3e3cd049-7451-45f3-a8e5-4de4539534f7', 'lending', 'issued', 0, 0.00, 0.00, 0.00, 0.00, '2025-09-09 14:07:15.037205', NULL, NULL, false, false, NULL, NULL, 'Bulk OCR System', false, NULL, 'Bulk uploaded invoice. OCR confidence: 0.95', '2025-09-09 14:07:15.037205', '2025-09-09 14:07:15.037205', NULL, NULL, NULL, false);
INSERT INTO public.invoices VALUES ('f972d60f-c695-4ee6-aa59-341e4e614ade', 'LEN003', NULL, '0b589bb2-9ce8-448c-bd09-c3eabf0704d9', 'lending', 'issued', 0, 0.00, 0.00, 0.00, 0.00, '2025-09-09 14:07:15.094842', NULL, NULL, false, false, NULL, NULL, 'Bulk OCR System', false, NULL, 'Bulk uploaded invoice. OCR confidence: 0.95', '2025-09-09 14:07:15.094842', '2025-09-09 14:07:15.094842', NULL, NULL, NULL, false);
INSERT INTO public.invoices VALUES ('072b14d4-9441-418e-91d7-bdec13a8003f', 'LEN004', '4f4eac59-997c-481f-b05a-851dae070c7d', '0b589bb2-9ce8-448c-bd09-c3eabf0704d9', 'lending', 'issued', 12, 0.00, 0.00, 0.00, 0.00, '2025-09-09 14:07:51.553442', '2025-09-10 00:00:00', NULL, false, false, NULL, NULL, NULL, false, NULL, NULL, '2025-09-09 14:07:51.553442', '2025-09-09 14:07:51.553442', NULL, NULL, NULL, false);
INSERT INTO public.invoices VALUES ('5238336e-c46c-4fc6-8efb-9483c7c049e8', 'LEN005', '4f4eac59-997c-481f-b05a-851dae070c7d', '0b589bb2-9ce8-448c-bd09-c3eabf0704d9', 'lending', 'issued', 12, 0.00, 0.00, 0.00, 0.00, '2025-09-09 14:08:03.630475', '2025-09-10 00:00:00', NULL, false, false, NULL, NULL, 'System', false, NULL, 'Auto-generated invoice for approved order ORD001', '2025-09-09 14:08:03.630475', '2025-09-09 14:08:03.630475', NULL, NULL, NULL, false);
INSERT INTO public.invoices VALUES ('e0a9d419-c0fa-42af-8eb0-7d2fb408e509', 'LEN006', NULL, '0b589bb2-9ce8-448c-bd09-c3eabf0704d9', 'lending', 'issued', 0, 0.00, 0.00, 0.00, 0.00, '2025-09-09 14:08:03.652009', '2025-09-10 00:00:00', NULL, false, false, NULL, NULL, 'System', false, NULL, 'Auto-generated invoice for approved order ORD001', '2025-09-09 14:08:03.652009', '2025-09-09 14:08:03.652009', NULL, NULL, NULL, false);


--
-- Data for Name: invoice_images; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.products VALUES ('cd13d572-cf33-45c9-be3f-a46cc4dff844', 'resistor', NULL, '74eb5d12-a1af-437f-acfc-3ec20a337bc2', 'ff', 988, 100, true, 12.00, NULL, 0, NULL, '{}', '{}', 'active', '2025-09-09 14:06:23.312602', '2025-09-09 14:07:51.560569');


--
-- Data for Name: order_items; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.order_items VALUES ('b54b2673-1cf7-4247-a731-75def1d08cba', '4f4eac59-997c-481f-b05a-851dae070c7d', 'cd13d572-cf33-45c9-be3f-a46cc4dff844', 12, 12, 0, 12.00, 144.00, true, '2025-09-10 00:00:00', NULL, NULL, NULL, 'approved', '2025-09-09 14:07:47.018617', '2025-09-09 14:07:51.560569');


--
-- Data for Name: invoice_items; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- Data for Name: invoice_transactions; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.invoice_transactions VALUES ('b2e26a39-94c7-4cdd-91df-89c83b9e32f5', '7ed5ffb9-629e-4f08-8b89-34208fb32f14', 'created', NULL, 'issued', 'Bulk OCR System', 'Invoice created with auto-student creation for Sarah Johnson

Student', NULL, '2025-09-09 14:07:14.96784');
INSERT INTO public.invoice_transactions VALUES ('31a523f7-3c9f-4f2a-9d4f-8ddbd5334849', '6181a6a1-84d7-48b2-8083-006cd8806867', 'created', NULL, 'issued', 'Bulk OCR System', 'Invoice created with auto-student creation for Sarah Johnson
Student', NULL, '2025-09-09 14:07:15.041738');
INSERT INTO public.invoice_transactions VALUES ('fdd961ac-d7d9-4829-9823-635da346c53c', 'f972d60f-c695-4ee6-aa59-341e4e614ade', 'created', NULL, 'issued', 'Bulk OCR System', 'Invoice created with auto-student creation for Emma Wilson Department', NULL, '2025-09-09 14:07:15.098574');
INSERT INTO public.invoice_transactions VALUES ('8dcad916-aa04-4555-afdd-66511a4f0cc8', '072b14d4-9441-418e-91d7-bdec13a8003f', 'created', NULL, 'issued', NULL, 'Auto-generated lending invoice for approved order', NULL, '2025-09-09 14:07:51.553442');
INSERT INTO public.invoice_transactions VALUES ('dc8c59a9-8bef-4540-8eb6-d0909916dbc4', 'e0a9d419-c0fa-42af-8eb0-7d2fb408e509', 'created', NULL, 'issued', 'System', 'Invoice created with auto-student creation for Emma Wilson Department', NULL, '2025-09-09 14:08:03.65469');


--
-- Data for Name: notifications; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- Data for Name: product_transactions; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.product_transactions VALUES ('204b3180-8034-4cc9-bdd4-37612e28d346', 'cd13d572-cf33-45c9-be3f-a46cc4dff844', 'stock_in', 100, 0, 1000, 'manual', NULL, NULL, NULL, '2025-09-09 14:06:23.317172', 'system');
INSERT INTO public.product_transactions VALUES ('7045653f-84dd-494e-9932-680d2cd4eada', 'cd13d572-cf33-45c9-be3f-a46cc4dff844', 'stock_out', 0, 1000, 1000, 'order', '4f4eac59-997c-481f-b05a-851dae070c7d', NULL, NULL, '2025-09-09 14:07:47.018617', NULL);


--
-- Data for Name: student_acknowledgments; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- Data for Name: system_settings; Type: TABLE DATA; Schema: public; Owner: -
--

INSERT INTO public.system_settings VALUES (11, 'ocr', 'tesseract_path', 'C:\Program Files\Tesseract-OCR\tesseract.exe', 'string', NULL, false, '2025-09-01 11:02:03.173728', '2025-09-01 11:02:03.173728');
INSERT INTO public.system_settings VALUES (12, 'ocr', 'confidence_threshold', '0.7', 'float', NULL, false, '2025-09-01 11:02:03.17415', '2025-09-01 11:02:03.17415');
INSERT INTO public.system_settings VALUES (13, 'ocr', 'processing_timeout', '30', 'int', NULL, false, '2025-09-01 11:02:03.174598', '2025-09-01 11:02:03.174598');
INSERT INTO public.system_settings VALUES (14, 'ocr', 'max_image_size_mb', '10', 'int', NULL, false, '2025-09-01 11:02:03.175564', '2025-09-01 11:02:03.175564');
INSERT INTO public.system_settings VALUES (15, 'ocr', 'supported_formats', '["jpg", "jpeg", "png", "pdf", "tiff", "bmp"]', 'list', NULL, false, '2025-09-01 11:02:03.176034', '2025-09-01 11:02:03.176034');
INSERT INTO public.system_settings VALUES (16, 'ocr', 'ocr_language', 'eng', 'string', NULL, false, '2025-09-01 11:02:03.176499', '2025-09-01 11:02:03.176499');
INSERT INTO public.system_settings VALUES (17, 'ocr', 'enable_preprocessing', 'True', 'bool', NULL, false, '2025-09-01 11:02:03.176913', '2025-09-01 11:02:03.176913');
INSERT INTO public.system_settings VALUES (18, 'ocr', 'fallback_enabled', 'True', 'bool', NULL, false, '2025-09-01 11:02:03.177328', '2025-09-01 11:02:03.177328');
INSERT INTO public.system_settings VALUES (19, 'file_upload', 'max_file_size_mb', '10', 'int', NULL, false, '2025-09-01 11:02:03.177789', '2025-09-01 11:02:03.177789');
INSERT INTO public.system_settings VALUES (20, 'file_upload', 'upload_directory', 'uploads', 'string', NULL, false, '2025-09-01 11:02:03.178263', '2025-09-01 11:02:03.178263');
INSERT INTO public.system_settings VALUES (21, 'file_upload', 'allowed_image_formats', '["jpg", "jpeg", "png", "gif", "bmp", "tiff"]', 'list', NULL, false, '2025-09-01 11:02:03.178781', '2025-09-01 11:02:03.178781');
INSERT INTO public.system_settings VALUES (22, 'file_upload', 'allowed_document_formats', '["pdf", "doc", "docx", "xls", "xlsx"]', 'list', NULL, false, '2025-09-01 11:02:03.179209', '2025-09-01 11:02:03.179209');
INSERT INTO public.system_settings VALUES (23, 'file_upload', 'enable_virus_scan', 'False', 'bool', NULL, false, '2025-09-01 11:02:03.179601', '2025-09-01 11:02:03.179601');
INSERT INTO public.system_settings VALUES (24, 'file_upload', 'compress_images', 'True', 'bool', NULL, false, '2025-09-01 11:02:03.180076', '2025-09-01 11:02:03.180076');
INSERT INTO public.system_settings VALUES (25, 'file_upload', 'generate_thumbnails', 'True', 'bool', NULL, false, '2025-09-01 11:02:03.180701', '2025-09-01 11:02:03.180701');
INSERT INTO public.system_settings VALUES (26, 'file_upload', 'cleanup_temp_files', 'True', 'bool', NULL, false, '2025-09-01 11:02:03.181486', '2025-09-01 11:02:03.181486');
INSERT INTO public.system_settings VALUES (27, 'security', 'enable_cors', 'True', 'bool', NULL, false, '2025-09-01 11:02:03.182934', '2025-09-01 11:02:03.182934');
INSERT INTO public.system_settings VALUES (28, 'security', 'cors_origins', '["http://localhost:3000", "http://localhost:8000"]', 'list', NULL, false, '2025-09-01 11:02:03.183453', '2025-09-01 11:02:03.183453');
INSERT INTO public.system_settings VALUES (29, 'security', 'api_rate_limit', '100', 'int', NULL, false, '2025-09-01 11:02:03.183891', '2025-09-01 11:02:03.183891');
INSERT INTO public.system_settings VALUES (30, 'security', 'session_timeout_minutes', '60', 'int', NULL, false, '2025-09-01 11:02:03.184302', '2025-09-01 11:02:03.184302');
INSERT INTO public.system_settings VALUES (31, 'security', 'require_https', 'False', 'bool', NULL, false, '2025-09-01 11:02:03.184705', '2025-09-01 11:02:03.184705');
INSERT INTO public.system_settings VALUES (32, 'security', 'enable_api_keys', 'False', 'bool', NULL, true, '2025-09-01 11:02:03.185187', '2025-09-01 11:02:03.185187');
INSERT INTO public.system_settings VALUES (33, 'security', 'password_min_length', '8', 'int', NULL, true, '2025-09-01 11:02:03.185682', '2025-09-01 11:02:03.185682');
INSERT INTO public.system_settings VALUES (34, 'security', 'max_login_attempts', '5', 'int', NULL, false, '2025-09-01 11:02:03.186134', '2025-09-01 11:02:03.186134');
INSERT INTO public.system_settings VALUES (35, 'security', 'lockout_duration_minutes', '15', 'int', NULL, false, '2025-09-01 11:02:03.186563', '2025-09-01 11:02:03.186563');
INSERT INTO public.system_settings VALUES (47, 'notifications', 'email_enabled', 'False', 'bool', NULL, false, '2025-09-01 11:02:03.191548', '2025-09-01 11:02:03.191548');
INSERT INTO public.system_settings VALUES (48, 'notifications', 'smtp_server', '', 'string', NULL, false, '2025-09-01 11:02:03.191951', '2025-09-01 11:02:03.191951');
INSERT INTO public.system_settings VALUES (49, 'notifications', 'smtp_port', '587', 'int', NULL, false, '2025-09-01 11:02:03.19236', '2025-09-01 11:02:03.19236');
INSERT INTO public.system_settings VALUES (50, 'notifications', 'smtp_username', '', 'string', NULL, false, '2025-09-01 11:02:03.192767', '2025-09-01 11:02:03.192767');
INSERT INTO public.system_settings VALUES (51, 'notifications', 'smtp_password', '', 'string', NULL, true, '2025-09-01 11:02:03.193713', '2025-09-01 11:02:03.193713');
INSERT INTO public.system_settings VALUES (52, 'notifications', 'smtp_use_tls', 'True', 'bool', NULL, false, '2025-09-01 11:02:03.194793', '2025-09-01 11:02:03.194793');
INSERT INTO public.system_settings VALUES (53, 'notifications', 'admin_email', 'admin@university.edu', 'string', NULL, false, '2025-09-01 11:02:03.195247', '2025-09-01 11:02:03.195247');
INSERT INTO public.system_settings VALUES (54, 'notifications', 'log_level', 'INFO', 'string', NULL, false, '2025-09-01 11:02:03.195684', '2025-09-01 11:02:03.195684');
INSERT INTO public.system_settings VALUES (55, 'notifications', 'enable_console_logging', 'True', 'bool', NULL, false, '2025-09-01 11:02:03.196104', '2025-09-01 11:02:03.196104');
INSERT INTO public.system_settings VALUES (56, 'notifications', 'enable_file_logging', 'True', 'bool', NULL, false, '2025-09-01 11:02:03.196531', '2025-09-01 11:02:03.196531');
INSERT INTO public.system_settings VALUES (57, 'notifications', 'log_file_path', 'logs/application.log', 'string', NULL, false, '2025-09-01 11:02:03.197094', '2025-09-01 11:02:03.197094');
INSERT INTO public.system_settings VALUES (58, 'notifications', 'log_rotation_days', '30', 'int', NULL, false, '2025-09-01 11:02:03.19786', '2025-09-01 11:02:03.19786');
INSERT INTO public.system_settings VALUES (59, 'business', 'invoice_number_prefix', 'INV', 'string', NULL, false, '2025-09-01 11:02:03.19863', '2025-09-01 11:02:03.19863');
INSERT INTO public.system_settings VALUES (60, 'business', 'invoice_number_format', '{prefix}-{year}-{sequence:04d}', 'string', NULL, false, '2025-09-01 11:02:03.20001', '2025-09-01 11:02:03.20001');
INSERT INTO public.system_settings VALUES (61, 'business', 'default_departments', '["Computer Science", "Biology", "Chemistry", "Physics", "Engineering", "Mathematics", "Business", "Arts", "Medicine"]', 'list', NULL, false, '2025-09-01 11:02:03.200485', '2025-09-01 11:02:03.200485');
INSERT INTO public.system_settings VALUES (62, 'business', 'default_item_categories', '["Microscopes", "Laboratory Equipment", "Computer Hardware", "Scientific Instruments", "Audio Visual", "Tools", "Books"]', 'list', NULL, false, '2025-09-01 11:02:03.201025', '2025-09-01 11:02:03.201025');
INSERT INTO public.system_settings VALUES (63, 'business', 'default_invoice_type', 'lending', 'string', NULL, false, '2025-09-01 11:02:03.201465', '2025-09-01 11:02:03.201465');
INSERT INTO public.system_settings VALUES (64, 'business', 'auto_generate_barcodes', 'True', 'bool', NULL, false, '2025-09-01 11:02:03.201919', '2025-09-01 11:02:03.201919');
INSERT INTO public.system_settings VALUES (65, 'business', 'require_approval_over_amount', '1000.0', 'float', NULL, false, '2025-09-01 11:02:03.202409', '2025-09-01 11:02:03.202409');
INSERT INTO public.system_settings VALUES (66, 'business', 'default_loan_duration_days', '30', 'int', NULL, false, '2025-09-01 11:02:03.203325', '2025-09-01 11:02:03.203325');
INSERT INTO public.system_settings VALUES (67, 'business', 'enable_overdue_alerts', 'True', 'bool', NULL, false, '2025-09-01 11:02:03.203741', '2025-09-01 11:02:03.203741');
INSERT INTO public.system_settings VALUES (68, 'performance', 'enable_caching', 'True', 'bool', NULL, false, '2025-09-01 11:02:03.204158', '2025-09-01 11:02:03.204158');
INSERT INTO public.system_settings VALUES (69, 'performance', 'cache_ttl_seconds', '300', 'int', NULL, false, '2025-09-01 11:02:03.204566', '2025-09-01 11:02:03.204566');
INSERT INTO public.system_settings VALUES (70, 'performance', 'enable_compression', 'True', 'bool', NULL, false, '2025-09-01 11:02:03.204964', '2025-09-01 11:02:03.204964');
INSERT INTO public.system_settings VALUES (71, 'performance', 'max_batch_size', '1000', 'int', NULL, false, '2025-09-01 11:02:03.205363', '2025-09-01 11:02:03.205363');
INSERT INTO public.system_settings VALUES (72, 'performance', 'database_pool_size', '10', 'int', NULL, false, '2025-09-01 11:02:03.20576', '2025-09-01 11:02:03.20576');
INSERT INTO public.system_settings VALUES (73, 'performance', 'api_timeout_seconds', '30', 'int', NULL, false, '2025-09-01 11:02:03.206173', '2025-09-01 11:02:03.206173');
INSERT INTO public.system_settings VALUES (74, 'performance', 'enable_query_optimization', 'True', 'bool', NULL, false, '2025-09-01 11:02:03.206578', '2025-09-01 11:02:03.206578');
INSERT INTO public.system_settings VALUES (75, 'performance', 'background_task_workers', '2', 'int', NULL, false, '2025-09-01 11:02:03.206974', '2025-09-01 11:02:03.206974');
INSERT INTO public.system_settings VALUES (2, 'database', 'port', '5432', 'int', NULL, false, '2025-09-01 11:02:03.168753', '2025-09-03 13:43:06.385172');
INSERT INTO public.system_settings VALUES (3, 'database', 'database', 'inventory_management', 'string', NULL, false, '2025-09-01 11:02:03.169795', '2025-09-03 13:43:06.385751');
INSERT INTO public.system_settings VALUES (4, 'database', 'username', 'postgres', 'string', NULL, false, '2025-09-01 11:02:03.170732', '2025-09-03 13:43:06.386348');
INSERT INTO public.system_settings VALUES (5, 'database', 'password', 'gugan@2022', 'string', NULL, true, '2025-09-01 11:02:03.171207', '2025-09-03 13:43:06.386897');
INSERT INTO public.system_settings VALUES (6, 'database', 'connection_timeout', '30', 'int', NULL, false, '2025-09-01 11:02:03.171614', '2025-09-03 13:43:06.387926');
INSERT INTO public.system_settings VALUES (7, 'database', 'command_timeout', '60', 'int', NULL, false, '2025-09-01 11:02:03.172037', '2025-09-03 13:43:06.389093');
INSERT INTO public.system_settings VALUES (8, 'database', 'max_connections', '20', 'int', NULL, false, '2025-09-01 11:02:03.172445', '2025-09-03 13:43:06.390264');
INSERT INTO public.system_settings VALUES (9, 'database', 'ssl_mode', 'prefer', 'string', NULL, false, '2025-09-01 11:02:03.172849', '2025-09-03 13:43:06.390864');
INSERT INTO public.system_settings VALUES (10, 'database', 'enable_logging', 'True', 'bool', NULL, false, '2025-09-01 11:02:03.173293', '2025-09-03 13:43:06.392435');
INSERT INTO public.system_settings VALUES (36, 'application', 'app_name', 'Inventory Management System', 'string', NULL, false, '2025-09-01 11:02:03.187043', '2025-09-04 10:33:32.550156');
INSERT INTO public.system_settings VALUES (1, 'database', 'host', 'postgres', 'string', NULL, false, '2025-09-01 11:02:03.160369', '2025-09-03 13:43:06.384448');
INSERT INTO public.system_settings VALUES (37, 'application', 'app_version', '1.0.0', 'string', NULL, false, '2025-09-01 11:02:03.187469', '2025-09-04 10:33:32.557172');
INSERT INTO public.system_settings VALUES (38, 'application', 'company_name', 'University Equipment Center', 'string', NULL, false, '2025-09-01 11:02:03.187887', '2025-09-04 10:33:32.5578');
INSERT INTO public.system_settings VALUES (39, 'application', 'company_email', 'equipment@university.edu', 'string', NULL, false, '2025-09-01 11:02:03.188316', '2025-09-04 10:33:32.558285');
INSERT INTO public.system_settings VALUES (40, 'application', 'company_phone', '(555) 123-4567', 'string', NULL, false, '2025-09-01 11:02:03.188725', '2025-09-04 10:33:32.558747');
INSERT INTO public.system_settings VALUES (41, 'application', 'default_currency', 'INR', 'string', NULL, false, '2025-09-01 11:02:03.189128', '2025-09-04 10:33:32.559251');
INSERT INTO public.system_settings VALUES (42, 'application', 'date_format', '%Y-%m-%d', 'string', NULL, false, '2025-09-01 11:02:03.189529', '2025-09-04 10:33:32.559791');
INSERT INTO public.system_settings VALUES (43, 'application', 'time_format', '%H:%M:%S', 'string', NULL, false, '2025-09-01 11:02:03.189929', '2025-09-04 10:33:32.560859');
INSERT INTO public.system_settings VALUES (44, 'application', 'timezone', 'UTC', 'string', NULL, false, '2025-09-01 11:02:03.190325', '2025-09-04 10:33:32.562079');
INSERT INTO public.system_settings VALUES (45, 'application', 'items_per_page', '20', 'int', NULL, false, '2025-09-01 11:02:03.190739', '2025-09-04 10:33:32.563873');
INSERT INTO public.system_settings VALUES (46, 'application', 'enable_dark_theme', 'True', 'bool', NULL, false, '2025-09-01 11:02:03.19114', '2025-09-04 10:33:32.565016');


--
-- Data for Name: user_sessions; Type: TABLE DATA; Schema: public; Owner: -
--



--
-- Name: audit_logs_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.audit_logs_id_seq', 1, false);


--
-- Name: system_settings_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.system_settings_id_seq', 106, true);


--
-- Name: user_sessions_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.user_sessions_id_seq', 1, false);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: -
--

SELECT pg_catalog.setval('public.users_id_seq', 31, true);


--
-- PostgreSQL database dump complete
--

\unrestrict 4dDO4q0bco9xffXrvqoVTH56ovqIHD3ji8xIDM3ByhuWMoFdKZp8ev4BolPyyY1

