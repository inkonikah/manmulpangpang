# 🎁 만물팡팡 추천템 모음 (링크 페이지)

만물팡팡 유튜브 쇼츠에 소개된 상품을 한곳에 모은 모바일 링크 페이지입니다.
이 폴더가 **원본(source of truth)** 이고, 배포는 GitHub Pages(`inkonikah/dwave-designer` 저장소의 `docs/manmulpangpang/`)로 나갑니다.

- 배포 주소: https://inkonikah.github.io/dwave-designer/manmulpangpang/
- 짧은 주소(리다이렉트): https://inkonikah.github.io/dwave-designer/

## 파일

| 파일 | 설명 |
|---|---|
| `index.html` | 페이지 전체 (스타일·스크립트 포함, 외부 CDN 없음) |
| `img/p1.webp` ~ `p4.webp` | 상품 썸네일 (320px 이하로 축소) |
| `deploy.sh` | 이 폴더를 GitHub Pages 저장소로 복사 → 커밋 → 푸시 |

## 새 회차(5호, 6호…) 추가하는 법

1. 쇼츠에 쓸 상품 이미지를 `img/`에 넣고 320px 정도로 줄여 `p5.webp` 같은 이름으로 저장합니다.
2. `index.html` 안의 `const PRODUCTS = [ ... ]` **맨 앞**에 아래 한 덩어리를 복사해 값을 채웁니다.
   (맨 앞에 넣으면 최신 회차가 페이지 위쪽에 옵니다.)

```js
{
  n: 5,
  name: "상품명 그대로",
  price: "12,900",              // 숫자만, 천 단위 콤마
  tag: "로켓배송",               // 배지 문구 (없으면 "" 로)
  tagClass: "",                  // "" | "gold" | "blue"
  isNew: true,                   // 가장 최신 회차에만 true
  buy: "https://link.coupang.com/a/XXXXXXX",   // 쿠팡 파트너스 링크
  shorts: "https://www.youtube.com/shorts/XXXX", // 해당 쇼츠 주소
  img: "img/p5.webp"
}
```

3. 직전 회차의 `isNew: true` 는 지웁니다. (NEW 배지는 한 개만)
4. 번호 칩(`#5` 등)은 `PRODUCTS` 를 읽어 자동으로 생기므로 따로 손대지 않아도 됩니다.
5. 배포: `bash deploy.sh` (커밋 메시지를 인자로 넘기면 그대로 사용)

```bash
bash deploy.sh "5호 상품 추가"
```

## 고정으로 유지해야 하는 것

- 상단 고정 **쿠팡 파트너스 대가성 고지** 문구 (`.notice`, 푸터에도 한 번 더)
- 모든 구매 링크: `target="_blank" rel="noopener noreferrer sponsored"`
- 가격·재고는 쿠팡에서 바뀔 수 있으므로 푸터에 "쿠팡에서 확인" 안내 유지
