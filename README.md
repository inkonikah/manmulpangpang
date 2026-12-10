# 🎁 만물팡팡 추천템 모음 (링크 페이지)

만물팡팡 유튜브 쇼츠에 소개된 상품을 한곳에 모은 모바일 링크 페이지입니다.

- **주소**: https://inkonikah.github.io/manmulpangpang/
- **저장소**: `inkonikah/manmulpangpang` 의 **`main` 브랜치** (이 폴더가 그 체크아웃입니다)
- 만물팡팡 링크 페이지 전용 저장소입니다. (2026-12-11에 `inkonikah/dwave-designer` 의 임시 `gh-pages` 브랜치에서 이전)

## 파일

| 파일 | 설명 |
|---|---|
| `index.html` | 페이지 전체 (스타일·스크립트 포함, 외부 CDN 없음) |
| `img/p1.webp` ~ `p5.webp` | 상품 썸네일 (최대 320px) |
| `img/og.jpg` | 카카오톡·SNS 공유 미리보기 이미지 (1200×630) |
| `.nojekyll` | GitHub Pages 의 Jekyll 처리 건너뛰기 (지우지 마세요) |
| `deploy.sh` | 커밋 → 푸시 (반영까지 30~60초) |

## 새 회차(6호, 7호…) 추가하는 법

1. 쇼츠에 쓸 상품 이미지를 320px 정도로 줄여 `img/p6.webp` 처럼 저장합니다.
2. `index.html` 안의 `const PRODUCTS = [ ... ]` **맨 앞**에 아래 한 덩어리를 복사해 값을 채웁니다.
   (맨 앞에 넣으면 최신 회차가 페이지 위쪽에 옵니다.)

```js
{
  n: 6,
  name: "상품명 그대로",
  price: "12,900",              // 숫자만, 천 단위 콤마
  tags: [{ t: "로켓배송" }, { t: "15% 할인", c: "gold" }],  // 배지 여러 개 (없으면 [])
  isNew: true,                   // 가장 최신 회차에만 true
  buy: "https://link.coupang.com/a/XXXXXXX",     // 쿠팡 파트너스 링크
  shorts: "https://www.youtube.com/shorts/XXXX", // 해당 쇼츠 주소
  img: "img/p6.webp"
}
```

   `tags` 의 `c` 는 `""` | `"gold"` | `"blue"` 중 하나(색상)이고 생략할 수 있습니다.
3. 직전 회차의 `isNew: true` 는 지웁니다. (NEW 배지는 한 개만)
4. 번호 칩(`#6` 등)은 `PRODUCTS` 를 읽어 자동으로 생기므로 따로 손대지 않아도 됩니다.
   (검색창 안내 문구의 "번호(1~5)" 같은 표기만 같이 고쳐 주세요.)
5. 배포: `bash deploy.sh "6호 상품 추가"`

## 고정으로 유지해야 하는 것

- 상단 고정 **쿠팡 파트너스 대가성 고지** 문구 (`.notice`, 푸터에도 한 번 더)
- 모든 구매 링크: `target="_blank" rel="noopener noreferrer sponsored"`
- 가격·재고는 쿠팡에서 바뀔 수 있으므로 푸터의 "쿠팡에서 확인" 안내 유지
