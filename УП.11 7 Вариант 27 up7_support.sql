-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Хост: 127.0.0.1:3307
-- Время создания: Дек 17 2026 г., 17:56
-- Версия сервера: 8.4.6
-- Версия PHP: 8.4.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `up7_support`
--

-- --------------------------------------------------------

--
-- Структура таблицы `categories`
--

CREATE TABLE `categories` (
  `id` int UNSIGNED NOT NULL,
  `name` varchar(80) NOT NULL,
  `response_hours` int UNSIGNED NOT NULL
) ;

--
-- Дамп данных таблицы `categories`
--

INSERT INTO `categories` (`id`, `name`, `response_hours`) VALUES
(1, 'Доступ', 4),
(2, 'Оборудование', 8),
(3, 'Программы', 12),
(4, 'Сеть', 6);

-- --------------------------------------------------------

--
-- Структура таблицы `departments`
--

CREATE TABLE `departments` (
  `id` int UNSIGNED NOT NULL,
  `name` varchar(80) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `departments`
--

INSERT INTO `departments` (`id`, `name`) VALUES
(4, 'Архив'),
(1, 'Бухгалтерия'),
(2, 'Логистика'),
(3, 'Отдел продаж');

-- --------------------------------------------------------

--
-- Структура таблицы `employees`
--

CREATE TABLE `employees` (
  `id` int UNSIGNED NOT NULL,
  `department_id` int UNSIGNED NOT NULL,
  `full_name` varchar(90) NOT NULL,
  `email` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `employees`
--

INSERT INTO `employees` (`id`, `department_id`, `full_name`, `email`) VALUES
(1, 1, 'Анна Демина', 'anna@example.test'),
(2, 1, 'Пётр Корнев', 'petr@example.test'),
(3, 2, 'Ирина Мелова', 'irina@example.test'),
(4, 3, 'Олег Осин', 'oleg@example.test'),
(5, 3, 'Лия Смирнова', 'lia@example.test');

-- --------------------------------------------------------

--
-- Структура таблицы `resolutions`
--

CREATE TABLE `resolutions` (
  `ticket_id` int UNSIGNED NOT NULL,
  `closed_at` datetime NOT NULL,
  `resolution_text` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `resolutions`
--

INSERT INTO `resolutions` (`ticket_id`, `closed_at`, `resolution_text`) VALUES
(101, '2026-12-10 09:30:00', 'Настроены права группы'),
(102, '2026-12-10 11:45:00', 'Удалена зависшая очередь'),
(105, '2026-12-13 13:40:00', 'Обновлена конфигурация адаптера');

-- --------------------------------------------------------

--
-- Структура таблицы `tags`
--

CREATE TABLE `tags` (
  `id` int UNSIGNED NOT NULL,
  `name` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `tags`
--

INSERT INTO `tags` (`id`, `name`) VALUES
(4, 'Проверено'),
(2, 'Рабочее место'),
(3, 'Срочно'),
(1, 'Удалённо');

-- --------------------------------------------------------

--
-- Структура таблицы `tickets`
--

CREATE TABLE `tickets` (
  `id` int UNSIGNED NOT NULL,
  `employee_id` int UNSIGNED NOT NULL,
  `category_id` int UNSIGNED NOT NULL,
  `subject` varchar(150) NOT NULL,
  `opened_at` datetime NOT NULL,
  `priority` tinyint UNSIGNED NOT NULL DEFAULT '2',
  `status` enum('open','working','closed') NOT NULL DEFAULT 'open',
  `effort_minutes` int UNSIGNED NOT NULL DEFAULT '0'
) ;

--
-- Дамп данных таблицы `tickets`
--

INSERT INTO `tickets` (`id`, `employee_id`, `category_id`, `subject`, `opened_at`, `priority`, `status`, `effort_minutes`) VALUES
(101, 1, 1, 'Доступ к каталогу', '2026-12-10 09:00:00', 3, 'closed', 30),
(102, 2, 2, 'Не печатает принтер', '2026-12-10 11:00:00', 2, 'closed', 45),
(103, 3, 4, 'Нет сети у терминала', '2026-12-11 08:15:00', 3, 'working', 55),
(104, 4, 3, 'Не запускается редактор', '2026-12-12 12:05:00', 2, 'working', 0),
(105, 3, 4, 'Сбой Wi-Fi', '2026-12-13 13:15:00', 2, 'closed', 25),
(106, 5, 1, 'Запрос учётной записи', '2026-12-14 08:30:00', 1, 'open', 0),
(107, 1, 2, 'Медленно печатает принтер', '2026-12-14 11:00:00', 1, 'working', 20);

-- --------------------------------------------------------

--
-- Дублирующая структура для представления `ticket_overview`
-- (См. Ниже фактическое представление)
--
CREATE TABLE `ticket_overview` (
`ticket_id` int unsigned
,`subject` varchar(150)
,`full_name` varchar(90)
,`department` varchar(80)
,`category` varchar(80)
,`status` enum('open','working','closed')
,`priority` tinyint unsigned
);

-- --------------------------------------------------------

--
-- Структура таблицы `ticket_tags`
--

CREATE TABLE `ticket_tags` (
  `ticket_id` int UNSIGNED NOT NULL,
  `tag_id` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `ticket_tags`
--

INSERT INTO `ticket_tags` (`ticket_id`, `tag_id`) VALUES
(101, 1),
(104, 1),
(105, 1),
(102, 2),
(103, 2),
(107, 2),
(101, 3),
(103, 3),
(102, 4),
(105, 4);

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Индексы таблицы `departments`
--
ALTER TABLE `departments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Индексы таблицы `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `department_id` (`department_id`);

--
-- Индексы таблицы `resolutions`
--
ALTER TABLE `resolutions`
  ADD PRIMARY KEY (`ticket_id`);

--
-- Индексы таблицы `tags`
--
ALTER TABLE `tags`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Индексы таблицы `tickets`
--
ALTER TABLE `tickets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `employee_id` (`employee_id`),
  ADD KEY `category_id` (`category_id`);

--
-- Индексы таблицы `ticket_tags`
--
ALTER TABLE `ticket_tags`
  ADD PRIMARY KEY (`ticket_id`,`tag_id`),
  ADD KEY `tag_id` (`tag_id`);

-- --------------------------------------------------------

--
-- Структура для представления `ticket_overview`
--
DROP TABLE IF EXISTS `ticket_overview`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `ticket_overview`  AS SELECT `t`.`id` AS `ticket_id`, `t`.`subject` AS `subject`, `e`.`full_name` AS `full_name`, `d`.`name` AS `department`, `c`.`name` AS `category`, `t`.`status` AS `status`, `t`.`priority` AS `priority` FROM (((`tickets` `t` join `employees` `e` on((`e`.`id` = `t`.`employee_id`))) join `departments` `d` on((`d`.`id` = `e`.`department_id`))) join `categories` `c` on((`c`.`id` = `t`.`category_id`))) ;

--
-- Ограничения внешнего ключа сохраненных таблиц
--

--
-- Ограничения внешнего ключа таблицы `employees`
--
ALTER TABLE `employees`
  ADD CONSTRAINT `employees_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`);

--
-- Ограничения внешнего ключа таблицы `resolutions`
--
ALTER TABLE `resolutions`
  ADD CONSTRAINT `resolutions_ibfk_1` FOREIGN KEY (`ticket_id`) REFERENCES `tickets` (`id`);

--
-- Ограничения внешнего ключа таблицы `tickets`
--
ALTER TABLE `tickets`
  ADD CONSTRAINT `tickets_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`id`),
  ADD CONSTRAINT `tickets_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`);

--
-- Ограничения внешнего ключа таблицы `ticket_tags`
--
ALTER TABLE `ticket_tags`
  ADD CONSTRAINT `ticket_tags_ibfk_1` FOREIGN KEY (`ticket_id`) REFERENCES `tickets` (`id`),
  ADD CONSTRAINT `ticket_tags_ibfk_2` FOREIGN KEY (`tag_id`) REFERENCES `tags` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
