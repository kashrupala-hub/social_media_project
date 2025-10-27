
-Social Media Database 
============================

Overview
--------
This database is designed for a social media analytics application that tracks users, their posts, likes, and comments. 
It also includes automation and analytical views to measure engagement and rank top-performing posts.

Tables
-------

1. users
   - Stores user information.
   - Columns: user_id (PK), username, join_date

2. posts
   - Stores posts made by users.
   - Columns: post_id (PK), user_id (FK), content, post_date, like_count (auto-updated through triggers)

3. likes
   - Tracks which users liked which posts.
   - Columns: like_id (PK), user_id (FK), post_id (FK), like_date

4. comments
   - Stores comments made by users on posts.
   - Columns: comment_id (PK), post_id (FK), user_id (FK), comment_text, comment_date


Views
------

1. post_engagement
   - Calculates the engagement score for each post based on likes and comments.
   - Formula: engagement_score = total_like + total_comments
   - Columns: post_id, username, content, total_like, total_comments, engagement_score

2. top_posts_ranked
   - Ranks posts by engagement using SQL window functions.
   - Formula: engagement_score = (total_like * 1.0) + (total_comments * 2.0)
   - Columns: post_id, username, content, total_like, total_comments, engagement_score, rank_position


Triggers
---------

1. trg_after_like_insert
   - Triggered after a new like is inserted.
   - Updates posts.like_count = like_count + 1

2. trg_after_like_delete
   - Triggered after a like is deleted.
   - Updates posts.like_count = like_count - 1


Relationships
-------------
- One user can have many posts, likes, and comments.
- One post can have many likes and comments.
- Engagement metrics are dynamically updated and calculated using triggers and views.


