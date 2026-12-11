# 🎁 만물팡팡 추천템 모음 (링크 페이지)

만물팡팡 유튜브 쇼츠에 소개된 상품을 한곳에 모은 모바일 링크 페이지입니다.

- **주소**: https://inkonikah.github.io/manmulpangpang/ (사용자 도메인 https://manmulpangpang.com/ 도 같이 연결됨, `CNAME`)
- **저장소**: `inkonikah/manmulpangpang` 의 **`main` 브랜치** (이 폴더가 그 체크아웃입니다)
- 만물팡팡 링크 페이지 전용 저장소입니다. (2026-12-11에 `inkonikah/dwave-designer` 의 임시 `gh-pages` 브랜치에서 이전)

## 파일

| 파일 | 설명 |
|---|---|
| `index.html` | 페이지 전체 (스타일·스크립트 포함, 외부 CDN 없음) |
| `img/p1.webp` ~ `p11.webp` | 상품 썸네일 (최대 320px) |
| `img/og.jpg` | 카카오톡·SNS 공유 미리보기 이미지 (1200×630) |
| `.nojekyll` | GitHub Pages 의 Jekyll 처리 건너뛰기 (지우지 마세요) |
| `deploy.sh` | 커밋 → 푸시 (반영까지 30~60초) |

## 등록된 회차

| 번호 | 상품 | 가격 | 쿠팡 링크 |
|---|---|---|---|
| #11 | 나비엔 숙면 DC 카본매트 EME520-QP (퀸) (44% 할인) | 275,080원 | `https://link.coupang.com/a/jo8RCzvroW` |
| #10 | 카밀 핸드 앤 네일 크림 클래식, 100ml, 2개 (60% 할인) | 5,660원 | `https://link.coupang.com/a/jonx90r0yi` |
| #9 | 락앤락 메트로 머그 텀블러 올드타운아이보리 600ml (41% 할인) | 20,360원 | `https://link.coupang.com/a/jnRsq4jVHo` |
| #8 | 하루온 군인핫팩 포켓용 대용량 핫팩 160g, 30개 (35% 할인) | 12,660원 | `https://link.coupang.com/a/jnKO2gI8gm` |
| #7 | 마른파이브 남성용 히트터치 기모 발열내의 세트 (38% 할인) | 15,890원 | `https://link.coupang.com/a/jnIH7e6qZw` |
| #6 | 코카콜라 오리지널 300ml × 24캔 (29% 할인) | 18,360원 | `https://link.coupang.com/a/jnz72nGQmG` |
| #5 | 자일렉 가정용 라면조리기 (ZL-262CH) (32% 할인) | 167,500원 | `https://link.coupang.com/a/jngNqC6m6u` |
| #4 | 설가드 자동차 스노우체인 케이블타이형 40개 | 13,580원 | `https://link.coupang.com/a/jncahyeMma` |
| #3 | 피제닉 접이식 원터치 크리스마스 트리 풀세트 (레드) | 120,190원 | `https://link.coupang.com/a/jm5Z0H3SQm` |
| #2 | 신일 팬히터 1200 (SFH-1200SV) | 486,500원 | `https://link.coupang.com/a/jmYdm71XCS` |
| #1 | 한경희생활과학 가열식 스팀 가습기 4L | 94,080원 | `https://link.coupang.com/a/jmWetrS9pA` |

## 새 회차(12호, 13호…) 추가하는 법

1. 쇼츠에 쓸 상품 이미지를 320px 정도로 줄여 `img/p12.webp` 처럼 저장합니다.
2. `index.html` 안의 `const PRODUCTS = [ ... ]` **맨 앞**에 아래 한 덩어리를 복사해 값을 채웁니다.
   (맨 앞에 넣으면 최신 회차가 페이지 위쪽에 옵니다.)

```js
{
  n: 12,
  name: "상품명 그대로",
  price: "12,900",              // 숫자만, 천 단위 콤마
  tags: [{ t: "로켓배송" }, { t: "15% 할인", c: "gold" }],  // 배지 여러 개 (없으면 [])
  isNew: true,                   // 가장 최신 회차에만 true
  buy: "https://link.coupang.com/a/XXXXXXX",     // 쿠팡 파트너스 링크
  shorts: "https://www.youtube.com/shorts/XXXX", // 해당 쇼츠 주소
  img: "img/p12.webp"
}
```

   `tags` 의 `c` 는 `""` | `"gold"` | `"blue"` 중 하나(색상)이고 생략할 수 있습니다.
3. 직전 회차의 `isNew: true` 는 지웁니다. (NEW 배지는 한 개만)
4. 번호 칩(`#12` 등)은 `PRODUCTS` 를 읽어 자동으로 생기므로 따로 손대지 않아도 됩니다.
   (검색창 안내 문구의 "번호(1~11)" 같은 표기만 같이 고쳐 주세요.)
5. 배포: `bash deploy.sh "12호 상품 추가"`

## 고정으로 유지해야 하는 것

- 상단 고정 **쿠팡 파트너스 대가성 고지** 문구 (`.notice`, 푸터에도 한 번 더)
- 모든 구매 링크: `target="_blank" rel="noopener noreferrer sponsored"`
- 가격·재고는 쿠팡에서 바뀔 수 있으므로 푸터의 "쿠팡에서 확인" 안내 유지
