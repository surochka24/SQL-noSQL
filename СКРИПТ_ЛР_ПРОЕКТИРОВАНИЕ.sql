CREATE TABLE interns (
	id_interns SERIAL PRIMARY KEY,
	full_name VARCHAR(40) NOT NULL
);

CREATE TABLE respondents (
	id_respondents SERIAL PRIMARY KEY,
	full_name VARCHAR(40) NOT NULL
);

CREATE TABLE form (
	id_form SERIAL PRIMARY KEY,
	title VARCHAR(100) NOT NULL
);

CREATE TABLE questions (
    id_question SERIAL PRIMARY KEY,
    id_form INT NOT NULL,
    question_text TEXT NOT NULL,
    FOREIGN KEY (id_form)
        REFERENCES form(id_form)
        ON DELETE CASCADE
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
    id_form INT NOT NULL,
    time_slot_id INT NOT NULL,
    status VARCHAR(40) DEFAULT 'scheduled',
    FOREIGN KEY (id_interns)
        REFERENCES interns(id_interns),
    FOREIGN KEY (id_respondents)
        REFERENCES respondents(id_respondents),
    FOREIGN KEY (id_form)
        REFERENCES form(id_form),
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

INSERT INTO form (title)
VALUES ('Анкета участника эксперимента');

INSERT INTO questions (id_form, question_text) VALUES
(1, 'Сколько лет опыта работы у вас есть?'),
(1, 'Оцените работы стажёра');

INSERT INTO time_slots (id_respondents, start_time, end_time) VALUES
(1, '2026-01-12 10:00', '2026-01-12 11:00'),
(1, '2026-01-13 14:00', '2026-01-13 15:00');

INSERT INTO interviews (
    id_interns,
    id_respondents,
    id_form,
    time_slot_id,
    status
) VALUES (
    1,
    1,
    1,
    1,
    'completed'
);

INSERT INTO answers (id_interview, id_question, answer_text) VALUES
(1, 1, '5 лет'),
(1, 2, 'Стажёр проявил себя очень достойно');
