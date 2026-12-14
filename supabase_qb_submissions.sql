-- 문제은행 학생 답 제출 표 (Supabase > SQL Editor 에 붙여 넣고 Run)
create table if not exists public.qb_submissions (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  book_id text not null,          -- 문제은행 문제집 id
  q text not null,                -- 문제 목록 코드 (QR 주소의 q)
  title text,
  student_name text not null,
  phone4 text not null,           -- 휴대폰 끝 4자리
  answers jsonb not null,         -- 학생 답 (문제 순서대로)
  marks jsonb not null,           -- 1 맞음, 0 틀림, 2 선생님 확인
  score int not null,
  total int not null
);
alter table public.qb_submissions enable row level security;
-- 학생(로그인 없음)은 넣기만 가능
create policy "qb submit insert" on public.qb_submissions for insert to anon with check (true);
-- 읽기는 로그인한 원장·선생님만
create policy "qb submit read" on public.qb_submissions for select to authenticated using (true);
