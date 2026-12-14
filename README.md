# qbank — 장재원 수학학원 답안 제출 페이지

시험지 QR → 이 페이지 → 이름·휴대폰 끝 4자리 → 답 입력 → 제출 → 점수·풀이 보기

## 올리는 법 (GitHub Pages)
1. GitHub에서 새 저장소 `qbank` 만들기 (Public)
2. 이 폴더의 `index.html`과 `data` 폴더를 그대로 올리기
3. Settings → Pages → Branch: main / (root) → Save
4. 몇 분 뒤 https://jangjjes.github.io/qbank/ 가 열리면 끝

## 서버(선생님께 전송) 켜기
1. Supabase > SQL Editor에 `supabase_qb_submissions.sql` 붙여 넣고 Run
2. `index.html` 맨 위 `SUPA_URL`, `SUPA_KEY`(anon public key)를 채워서 다시 올리기
   (비워 두면 연습용: 채점·풀이는 되지만 전송은 안 됨)

## 새 단원이 들어오면
`data` 폴더만 새로 받은 것으로 바꿔 올리기
