CREATE TABLE member123 (
    id     VARCHAR2(50) PRIMARY KEY,
    pass1  NUMBER,
    email  VARCHAR2(100),
    gender VARCHAR2(10),
    hobby  VARCHAR2(100)
);

CREATE TABLE post123 (
    num       NUMBER PRIMARY KEY,
    title     VARCHAR2(200),
    content   VARCHAR2(1000),
    writer    VARCHAR2(50),
    writedate DATE
);

INSERT INTO member123 VALUES ('user1', 1234, 'user1@test.com', '남', '독서,운동');
INSERT INTO member123 VALUES ('user2', 5678, 'user2@test.com', '여', '게임,영화');

INSERT INTO post123 VALUES (1, '첫 번째 글', '게시글 샘플 내용입니다.', 'user1', SYSDATE);
INSERT INTO post123 VALUES (2, '두 번째 글', 'JSP 게시판 테스트 글입니다.', 'user2', SYSDATE);
