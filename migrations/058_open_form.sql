-- 새로 설치한 사이트에서 신청 양식을 바로 받을 수 있게 연다.
-- 관리자 계정이 있는 사이트와 안내를 직접 쓴 양식은 바꾸지 않는다.
UPDATE forms SET enabled=1,description='신청을 확인하고 이메일로 참가 방법을 안내합니다.',consent_text='이름, 이메일, 참가 방식을 행사 참가 안내에 사용하는 데 동의합니다.',updated_at=unixepoch()*1000
WHERE id='consultation' AND enabled=0 AND description='' AND consent_text='' AND NOT EXISTS(SELECT 1 FROM users);
