CREATE TABLE users (
    id VARCHAR(36) PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    avatar VARCHAR(255),
    bio TEXT,
    created_at TIMESTAMP NOT NULL
);

CREATE TABLE posts (
    id VARCHAR(50) PRIMARY KEY,
    user_id VARCHAR(36) NOT NULL,
    content TEXT NOT NULL,
    image VARCHAR(255),
    created_at TIMESTAMP NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE followers (
    id VARCHAR(50) PRIMARY KEY,
    follower_id VARCHAR(36) NOT NULL,
    following_id VARCHAR(36) NOT NULL,
    created_at TIMESTAMP NOT NULL,
    FOREIGN KEY (follower_id) REFERENCES users(id),
    FOREIGN KEY (following_id) REFERENCES users(id)
);

CREATE TABLE messages (
    id VARCHAR(50) PRIMARY KEY,
    sender_id VARCHAR(36) NOT NULL,
    receiver_id VARCHAR(36) NOT NULL,
    content TEXT NOT NULL,
    created_at TIMESTAMP NOT NULL,
    is_read BOOLEAN NOT NULL,
    FOREIGN KEY (sender_id) REFERENCES users(id),
    FOREIGN KEY (receiver_id) REFERENCES users(id)
);

INSERT INTO users (id, username, email, avatar, bio, created_at)
 VALUES
('1c7a44e8-6c82-4a51-8e77-15bdfd5b8a01', 'bozhidar', 'bozhidar@example.com', '/avatars/u1.png', 'Backend developer • ASP.NET • Linux', '2024-12-01 09:10:00'),
('a6a7d7a9-43e5-4ad1-9c89-41287b4d3902', 'alex', 'alex@example.com', '/avatars/u2.png', 'Frontend dev • React', '2024-12-03 11:20:00');

INSERT INTO posts (id, user_id, content, image, created_at) 
VALUES('post-01-9f1b4d8a-21c0-4f5c-b102-a001', '1c7a44e8-6c82-4a51-8e77-15bdfd5b8a01', 'Started rebuilding my backend architecture today.', NULL, '2026-01-01 08:00:00');

INSERT INTO followers (id, follower_id, following_id, created_at) 
VALUES('follow-01-a81f', 'a6a7d7a9-43e5-4ad1-9c89-41287b4d3902', '1c7a44e8-6c82-4a51-8e77-15bdfd5b8a01', '2025-01-05 10:00:00');

INSERT INTO messages (id, sender_id, receiver_id, content, created_at, is_read) 
VALUES('msg-001-4a8f1b01', '1c7a44e8-6c82-4a51-8e77-15bdfd5b8a01', 'a6a7d7a9-43e5-4ad1-9c89-41287b4d3902', 'Hey, did you finish the API changes?', '2026-01-01 09:00:00', TRUE);
