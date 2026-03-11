BEGIN;

CREATE EXTENSION IF NOT EXISTS pgcrypto;
SET client_min_messages TO WARNING;

-- =========================
-- MEDIA TYPES
-- =========================
INSERT INTO media_type ("id", "code", "isActive", "sortOrder")
VALUES
  (gen_random_uuid(), 'movie',  true, 10),
  (gen_random_uuid(), 'series', true, 20),
  (gen_random_uuid(), 'anime',  true, 30),
  (gen_random_uuid(), 'book',   true, 40),
  (gen_random_uuid(), 'game',   true, 50)
ON CONFLICT ("code") DO UPDATE
SET
  "isActive" = EXCLUDED."isActive",
  "sortOrder" = EXCLUDED."sortOrder";

WITH seed(code, locale, name, description) AS (
  VALUES
    ('movie',  'ru', 'Фильмы',  'Полнометражные фильмы'),
    ('movie',  'en', 'Movies',  'Feature films'),
    ('series', 'ru', 'Сериалы', 'Сериалы и многосерийные проекты'),
    ('series', 'en', 'Series',  'TV and streaming series'),
    ('anime',  'ru', 'Аниме',   'Аниме и анимационные сериалы'),
    ('anime',  'en', 'Anime',   'Anime and animated series'),
    ('book',   'ru', 'Книги',   'Художественная литература и книги'),
    ('book',   'en', 'Books',   'Books and literature'),
    ('game',   'ru', 'Игры',    'Видеоигры'),
    ('game',   'en', 'Games',   'Video games')
)
INSERT INTO media_type_translation ("id", "mediaTypeId", "locale", "name", "description")
SELECT
  gen_random_uuid(),
  mt.id,
  seed.locale,
  seed.name,
  seed.description
FROM seed
JOIN media_type mt ON mt."code" = seed.code
ON CONFLICT ("mediaTypeId", "locale") DO UPDATE
SET
  "name" = EXCLUDED."name",
  "description" = EXCLUDED."description";

-- =========================
-- GENRES
-- =========================
INSERT INTO genre ("id", "code", "isActive", "sortOrder", "isSensitiveGenre")
VALUES
  (gen_random_uuid(), 'action',    true, 10, false),
  (gen_random_uuid(), 'adventure', true, 20, false),
  (gen_random_uuid(), 'drama',     true, 30, false),
  (gen_random_uuid(), 'fantasy',   true, 40, false),
  (gen_random_uuid(), 'sci_fi',    true, 50, false),
  (gen_random_uuid(), 'thriller',  true, 60, false)
ON CONFLICT ("code") DO UPDATE
SET
  "isActive" = EXCLUDED."isActive",
  "sortOrder" = EXCLUDED."sortOrder",
  "isSensitiveGenre" = EXCLUDED."isSensitiveGenre";

WITH seed(code, locale, name, description) AS (
  VALUES
    ('action',    'ru', 'Экшен',        'Динамичные сцены и действие'),
    ('action',    'en', 'Action',       'Fast paced action'),
    ('adventure', 'ru', 'Приключения',  'Путешествия и открытия'),
    ('adventure', 'en', 'Adventure',    'Journeys and discoveries'),
    ('drama',     'ru', 'Драма',        'Эмоциональные и сюжетные конфликты'),
    ('drama',     'en', 'Drama',        'Emotional and story driven'),
    ('fantasy',   'ru', 'Фэнтези',      'Магия и вымышленные миры'),
    ('fantasy',   'en', 'Fantasy',      'Magic and imaginary worlds'),
    ('sci_fi',    'ru', 'Фантастика',   'Научная фантастика и технологии'),
    ('sci_fi',    'en', 'Sci-Fi',       'Science fiction and technology'),
    ('thriller',  'ru', 'Триллер',      'Напряжение и интрига'),
    ('thriller',  'en', 'Thriller',     'Suspense and tension')
)
INSERT INTO genre_translation ("id", "genreId", "locale", "name", "description")
SELECT
  gen_random_uuid(),
  g.id,
  seed.locale,
  seed.name,
  seed.description
FROM seed
JOIN genre g ON g."code" = seed.code
ON CONFLICT ("genreId", "locale") DO UPDATE
SET
  "name" = EXCLUDED."name",
  "description" = EXCLUDED."description";

-- =========================
-- TEMP SEED TABLE
-- =========================
CREATE TEMP TABLE seed_media (
  media_type_code      text NOT NULL,
  title_ru             text NOT NULL,
  title_en             text NOT NULL,
  short_ru             text NOT NULL,
  short_en             text NOT NULL,
  full_ru              text NOT NULL,
  full_en              text NOT NULL,
  release_year         integer NOT NULL,
  poster_url           text NOT NULL,
  average_rating       double precision NOT NULL,
  ratings_count        integer NOT NULL,
  comments_count       integer NOT NULL,
  popularity_score     double precision NOT NULL,
  primary_genre_code   text NOT NULL,
  secondary_genre_code text NOT NULL
) ON COMMIT DROP;

INSERT INTO seed_media (
  media_type_code, title_ru, title_en, short_ru, short_en, full_ru, full_en,
  release_year, poster_url, average_rating, ratings_count, comments_count,
  popularity_score, primary_genre_code, secondary_genre_code
)
VALUES
  ('movie',  'Последняя орбита',  'Last Orbit',      'Фильм о последней миссии на орбите.', 'A film about the final mission in orbit.', 'Экипаж орбитальной станции должен завершить миссию до катастрофы.', 'The crew of an orbital station must finish their mission before disaster strikes.', 2024, 'media/frames/1.jpg',  7.4, 120, 14, 91.0, 'sci_fi',   'drama'),
  ('movie',  'Стеклянная гавань', 'Glass Harbor',    'Триллер о городе у холодного моря.',   'A thriller about a city by the cold sea.',   'В тихом портовом городе одно исчезновение запускает цепочку тайн.', 'In a quiet harbor town, one disappearance starts a chain of mysteries.', 2023, 'media/frames/2.jpg',  7.1, 98,  11, 83.0, 'thriller', 'drama'),
  ('movie',  'Город искр',        'Ember City',      'Экшен о мегаполисе будущего.',          'An action film set in a city of the future.', 'Курьер оказывается в центре заговора, который меняет весь город.', 'A courier gets caught in a conspiracy that changes the whole city.', 2025, 'media/frames/3.jpg',  7.8, 143, 19, 95.0, 'action',   'adventure'),

  ('series', 'Северная линия',    'Northline',       'Драма о жизни на далёком севере.',      'A drama about life in the far north.',        'Жители изолированного города пытаются сохранить порядок в суровых условиях.', 'Residents of an isolated town try to keep order in harsh conditions.', 2024, 'media/frames/4.jpg',  8.0, 210, 26, 97.0, 'drama',    'thriller'),
  ('series', 'Чёрный архив',      'Black Archive',   'Фантастический сериал о закрытых делах.', 'A sci-fi series about sealed cases.',         'Команда аналитиков изучает архив событий, которые не должны были существовать.', 'A team of analysts studies archives of events that were never supposed to exist.', 2025, 'media/frames/5.jpg',  8.3, 260, 31, 99.0, 'sci_fi',   'thriller'),
  ('series', 'Безсолнечная бухта','Sunless Bay',     'Приключенческий сериал о затерянной бухте.', 'An adventure series about a lost bay.',    'Экспедиция прибывает в бухту, которой нет ни на одной карте.', 'An expedition reaches a bay that appears on no map.', 2023, 'media/frames/6.jpg',  7.6, 174, 17, 86.0, 'adventure','drama'),

  ('anime',  'Небесные фонари',   'Sky Lanterns',    'Аниме о городе, где небо оживает ночью.', 'Anime about a city where the sky wakes at night.', 'Подростки находят древний ритуал, способный изменить их судьбу.', 'Teenagers discover an ancient ritual that can change their fate.', 2024, 'media/frames/7.jpg',  8.1, 300, 35, 98.0, 'fantasy',  'adventure'),
  ('anime',  'Железный цветок',   'Iron Blossom',    'Экшен-аниме о механическом саде.',        'Action anime about a mechanical garden.',      'Девушка-пилот защищает город, выросший вокруг забытой машины.', 'A young pilot protects a city built around a forgotten machine.', 2025, 'media/frames/8.jpg',  8.4, 330, 41, 100.0,'action',   'fantasy'),
  ('anime',  'Лунный ретранслятор','Moon Relay',     'Фантастическое аниме о связи с Луной.',  'Sci-fi anime about communication with the moon.', 'После сигнала с Луны команда учеников собирает станцию заново.', 'After a signal from the moon, a group of students rebuilds an old relay station.', 2023, 'media/frames/9.jpg',  7.9, 190, 22, 88.0, 'sci_fi',   'drama'),

  ('book',   'Пепел зимы',        'Ashes of Winter', 'Роман о королевстве после долгой зимы.', 'A novel about a kingdom after a long winter.', 'Молодой хронист становится свидетелем распада старого мира.', 'A young chronicler witnesses the collapse of an old world.', 2022, 'media/frames/10.jpg', 7.5, 85,  9,  72.0, 'fantasy',  'drama'),
  ('book',   'Девятая карта',     'The Ninth Map',   'Приключенческий роман о затерянном маршруте.', 'An adventure novel about a lost route.', 'Герои отправляются на поиски карты, которая ведёт не только по суше.', 'The heroes search for a map that guides more than just a path on land.', 2024, 'media/frames/11.jpg', 7.7, 91,  10, 76.0, 'adventure','thriller'),
  ('book',   'Тихая библиотека',  'Silent Library',  'Мрачный роман о библиотеке без посетителей.', 'A dark novel about an empty library.',      'Каждая найденная книга раскрывает часть события, которое все забыли.', 'Every discovered book reveals part of an event that everyone forgot.', 2021, 'media/frames/12.jpg', 7.2, 64,  7,  68.0, 'thriller', 'fantasy'),

  ('game',   'Неоновый дрифт',    'Neon Drift',      'Гоночный экшен в городе будущего.',      'Racing action in a futuristic city.',         'Игрок сражается за контроль над районами мегаполиса через уличные турниры.', 'The player fights for control of city districts through underground tournaments.', 2025, 'media/frames/13.jpg', 8.2, 420, 53, 102.0,'action',   'sci_fi'),
  ('game',   'Провинция эха',     'Echo Province',   'Приключенческая игра о заброшенном крае.', 'Adventure game about an abandoned frontier.', 'Исследование старой провинции раскрывает историю пропавшей экспедиции.', 'Exploring an old province uncovers the story of a missing expedition.', 2024, 'media/frames/14.jpg', 7.8, 205, 21, 84.0, 'adventure','drama'),
  ('game',   'Протокол Титан',    'Titan Protocol',  'Фантастический шутер о боевых платформах.', 'Sci-fi shooter about battle platforms.',     'Оперативник должен остановить сеть автономных крепостей.', 'An operative must stop a network of autonomous fortresses.', 2023, 'media/frames/15.jpg', 8.0, 280, 29, 90.0, 'action',   'sci_fi');

DO $$
DECLARE
  r record;
  v_media_type_id uuid;
  v_media_id uuid;
  v_primary_genre_id uuid;
  v_secondary_genre_id uuid;
BEGIN
  FOR r IN SELECT * FROM seed_media LOOP
    SELECT id INTO v_media_type_id
    FROM media_type
    WHERE "code" = r.media_type_code;

    IF v_media_type_id IS NULL THEN
      RAISE EXCEPTION 'Missing media_type code: %', r.media_type_code;
    END IF;

    SELECT id INTO v_primary_genre_id
    FROM genre
    WHERE "code" = r.primary_genre_code;

    IF v_primary_genre_id IS NULL THEN
      RAISE EXCEPTION 'Missing primary genre code: %', r.primary_genre_code;
    END IF;

    SELECT id INTO v_secondary_genre_id
    FROM genre
    WHERE "code" = r.secondary_genre_code;

    IF v_secondary_genre_id IS NULL THEN
      RAISE EXCEPTION 'Missing secondary genre code: %', r.secondary_genre_code;
    END IF;

    SELECT mi.id
    INTO v_media_id
    FROM media_item mi
    LEFT JOIN media_translation mt_en
      ON mt_en."mediaId" = mi.id AND mt_en."locale" = 'en'
    LEFT JOIN media_translation mt_ru
      ON mt_ru."mediaId" = mi.id AND mt_ru."locale" = 'ru'
    WHERE mi."mediaTypeId" = v_media_type_id
      AND (
        mt_en."title" = r.title_en
        OR mt_ru."title" = r.title_ru
      )
    LIMIT 1;

    IF v_media_id IS NULL THEN
      INSERT INTO media_item (
        "id",
        "mediaTypeId",
        "defaultLocale",
        "releaseYear",
        "defaultAgeRatingMin",
        "trailerUrl",
        "posterUrl",
        "averageRating",
        "ratingsCount",
        "commentsCount",
        "popularityScore",
        "isPublished",
        "createdAt",
        "updatedAt"
      )
      VALUES (
        gen_random_uuid(),
        v_media_type_id,
        'en',
        r.release_year,
        0,
        NULL,
        r.poster_url,
        r.average_rating,
        r.ratings_count,
        r.comments_count,
        r.popularity_score,
        true,
        NOW(),
        NOW()
      )
      RETURNING id INTO v_media_id;
    ELSE
      UPDATE media_item
      SET
        "mediaTypeId" = v_media_type_id,
        "defaultLocale" = 'en',
        "releaseYear" = r.release_year,
        "defaultAgeRatingMin" = 0,
        "trailerUrl" = NULL,
        "posterUrl" = r.poster_url,
        "averageRating" = r.average_rating,
        "ratingsCount" = r.ratings_count,
        "commentsCount" = r.comments_count,
        "popularityScore" = r.popularity_score,
        "isPublished" = true,
        "updatedAt" = NOW()
      WHERE id = v_media_id;
    END IF;

    INSERT INTO media_translation (
      "id", "mediaId", "locale", "title", "shortDescription", "fullDescription"
    )
    VALUES (
      gen_random_uuid(), v_media_id, 'ru', r.title_ru, r.short_ru, r.full_ru
    )
    ON CONFLICT ("mediaId", "locale") DO UPDATE
    SET
      "title" = EXCLUDED."title",
      "shortDescription" = EXCLUDED."shortDescription",
      "fullDescription" = EXCLUDED."fullDescription";

    INSERT INTO media_translation (
      "id", "mediaId", "locale", "title", "shortDescription", "fullDescription"
    )
    VALUES (
      gen_random_uuid(), v_media_id, 'en', r.title_en, r.short_en, r.full_en
    )
    ON CONFLICT ("mediaId", "locale") DO UPDATE
    SET
      "title" = EXCLUDED."title",
      "shortDescription" = EXCLUDED."shortDescription",
      "fullDescription" = EXCLUDED."fullDescription";

    INSERT INTO media_genre (
      "id", "mediaId", "genreId", "isPrimary", "weight"
    )
    VALUES (
      gen_random_uuid(), v_media_id, v_primary_genre_id, true, 100
    )
    ON CONFLICT ("mediaId", "genreId") DO UPDATE
    SET
      "isPrimary" = EXCLUDED."isPrimary",
      "weight" = EXCLUDED."weight";

    INSERT INTO media_genre (
      "id", "mediaId", "genreId", "isPrimary", "weight"
    )
    VALUES (
      gen_random_uuid(), v_media_id, v_secondary_genre_id, false, 70
    )
    ON CONFLICT ("mediaId", "genreId") DO UPDATE
    SET
      "isPrimary" = EXCLUDED."isPrimary",
      "weight" = EXCLUDED."weight";
  END LOOP;
END $$;

COMMIT;
