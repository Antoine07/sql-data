-- The student creates separate analytical databases in the exam parts.
-- Global CREATE allows CREATE DATABASE. Schema-level grants permit
-- creating and loading objects in the star and snowflake schemas.
GRANT CREATE ON *.* TO 'atelier'@'%';
GRANT ALL PRIVILEGES ON geneve_analytics.* TO 'atelier'@'%';
GRANT ALL PRIVILEGES ON geneve_snowflake.* TO 'atelier'@'%';
