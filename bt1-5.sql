-- Bài 1
delimiter //
create procedure getPostsUser(in p_user_id int)
begin
    select post_id postid, content, created_at
    from posts
    where user_id = p_user_id;
end //
delimiter;
call getPostsUser(1);
drop procedure if exists getPostsUser;

-- Bài 2:
delimiter //
create procedure CalculatePostLikes(in p_post_id int, out total_likes int)
begin
    select count(*) into total_likes
    from likes
    where post_id = p_post_id;
end //
delimiter;
call CalculatePostLikes(101, @rs);
select @rs;
drop procedure if exists CalculatePostLikes;

-- Bài 3
delimiter //
create procedure CalculateBonusPoints(in p_user_id int,  inout p_bonus_points int)
begin
    declare total_posts int default 0;
    select count(*) into total_posts 
    from posts 
    where user_id = p_user_id;
    
    if total_posts >= 20 then
        set p_bonus_points = p_bonus_points + 100;
    elseif total_posts >= 10 then
        set p_bonus_points = p_bonus_points + 50;
    end if;
end //
delimiter;

set @aw = 100;
call CalculateBonusPoints(1, @aw);
select @aw
drop procedure if exists CalculateBonusPoints;
-- Bài 4
delimiter //
create procedure CreatePostWithValidation (in p_user_id int, in p_content text, out result_message varchar(255))
begin
    if char_length(p_content) < 5 then
        set result_message = 'noi dung ngan';
    else
        insert into posts (user_id, content) 
        values (p_user_id, p_content);
        set result_message = 'them thanh cong';
    end if;
end //
delimiter ;
call CreatePostWithValidation(1, '123', @thong_bao);
call CreatePostWithValidation(1, '123456', @thong_bao);
select @thong_bao;
drop procedure if exists CreatePostWithValidation;

-- Bìa 5
delimiter //
create procedure CalculateUserActivityScore (in p_user_id int, out activity_score int, out activity_level varchar(50))
begin
    declare total_posts int default 0;
    declare total_comments int default 0;
    declare total_likes int default 0;
-- đếm tổng các loại
    select count(*) into total_posts from posts where user_id = p_user_id;
    select count(*) into total_comments from comments where user_id = p_user_id;
    select count(*) into total_likes from likes l
    join posts p on l.post_id = p.post_id
    where p.user_id = p_user_id;

-- tính tổng
    set activity_score = (total_posts*10) + (total_comments*5) + (total_likes*3);
    if activity_score > 500 then 
        set activity_level = 'rat tich cuc';
    elseif activity_score >= 200 then 
        set activity_level = 'tich cuc';
    else 
        set activity_level = 'bthg';
    end if;
end //
delimiter ;
call CalculateUserActivityScore(1, @sc, @lv);
select @sc, @lv;
drop procedure if exists CalculateUserActivityScore;

