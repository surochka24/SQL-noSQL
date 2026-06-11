CREATE TABLE interns (
	id_interns SERIAL PRIMARY KEY,
	full_name VARCHAR(40) NOT NULL
);

CREATE TABLE respondents (
	id_respondents SERIAL PRIMARY KEY,
	full_name VARCHAR(40) NOT NULL
);

CREATE TABLE questions (
    id_question SERIAL PRIMARY KEY,
    question_text TEXT NOT NULL
);

CREATE TABLE time_slots (
    time_slot_id SERIAL PRIMARY KEY,
    id_respondents INT NOT NULL,
    start_time TIMESTAMP NOT NULL,
    end_time TIMESTAMP NOT NULL,
    FOREIGN KEY (id_respondents)
        REFERENCES respondents(id_respondents)
        ON DELETE CASCADE
);

CREATE TABLE interviews (
    id_interview SERIAL PRIMARY KEY,
    id_interns INT NOT NULL,
    id_respondents INT NOT NULL,
    time_slot_id INT NOT NULL,
    status VARCHAR(40) DEFAULT 'scheduled',
    FOREIGN KEY (id_interns)
        REFERENCES interns(id_interns),
    FOREIGN KEY (time_slot_id)
        REFERENCES time_slots(time_slot_id)
);

CREATE TABLE answers (
	id_answer SERIAL PRIMARY KEY,
	id_interview INT NOT NULL,
	id_question INT NOT NULL,
	answer_text TEXT NOT NULL,
	FOREIGN KEY (id_interview)
		REFERENCES interviews(id_interview)
		ON DELETE CASCADE,
	FOREIGN KEY (id_question)
		REFERENCES questions(id_question)
		ON DELETE CASCADE
);

INSERT INTO interns (full_name) VALUES
('Андрыщак Никита'),
('Бондарчук Сергей'),
('Волосков Варфаламей'),
('Грядков Григорий'),
('Долматинцев Даниил'),
('Зверев Роман'),
('Корнеев Лев'),
('Лебедева Татьяна'),
('Матросова-Бросова Мария'),
('Щиткова Анастасия');

INSERT INTO respondents (full_name) VALUES
('Сидоров Алексей'),
('Замятин Антон'),
('Звездин Петр'),
('Беглов Михаил'),
('Кирсанов Алексей'),
('Дятлов Владимир'),
('Горлова Виктория'),
('Царицына Елизавета');

INSERT INTO questions (question_text) VALUES
('Сколько лет опыта работы у вас есть?'),
('Оцените работу стажёра');

INSERT INTO time_slots (id_respondents, start_time, end_time) VALUES
(1, '2026-01-12 12:00', '2026-01-12 13:00'),
(2, '2026-01-12 13:00', '2026-01-12 14:00'),
(3, '2026-01-12 14:00', '2026-01-12 15:00'),
(4, '2026-01-13 12:00', '2026-01-13 13:00'),
(5, '2026-01-13 13:00', '2026-01-13 14:00'),
(6, '2026-01-13 14:00', '2026-01-13 15:00'),
(7, '2026-01-14 12:00', '2026-01-14 13:00'),
(8, '2026-01-14 13:00', '2026-01-14 14:00');

INSERT INTO interviews (
    id_interns,
    id_respondents,
    time_slot_id,
    status
) 

VALUES (1,4,1,'completed'),
(2,8,2,'completed'),
(2,3,5,'booked'),
(4,6,8,'completed'),
(7,1,6,'in process'),
(9,2,3,'completed'),
(5,7,7,'booked'),
(5,5,4,'booked');

INSERT INTO answers (id_interview, id_question, answer_text) VALUES
(1, 1, '5 лет'),
(1, 2, 'Стажёр проявил себя очень достойно'),
(2, 1, '3 года'),
(2, 2, 'Хорошая работа'),
(3, 1, '7 месяцев'),
(3, 2, 'Стажёр подробно всё объяснил'),
(4, 1, '1 год'),
(4, 2, 'Немного растерялся, но потом собрался и всё сделал');
