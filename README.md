<img src="docs/banner.png" width="100%" alt="Barça Store">

# Barça Store

<img src="https://img.shields.io/badge/Java-E76F00?style=flat-square&logo=openjdk&logoColor=white" alt="Java"> <img src="https://img.shields.io/badge/JSP%20%2F%20Servlet-3F6FB8?style=flat-square" alt="JSP / Servlet"> <img src="https://img.shields.io/badge/JavaScript-C9A400?style=flat-square&logo=javascript&logoColor=white" alt="JavaScript"> <img src="https://img.shields.io/badge/PostgreSQL-4169E1?style=flat-square&logo=postgresql&logoColor=white" alt="PostgreSQL">

[日本語](#日本語) | [한국어](#한국어)

## 日本語

JSP / Servlet で作った、サッカーグッズのオンラインショップです。フレームワークを使わず、MVC の流れを自分で組み立てて理解することを目的にしました。

| | |
|---|---|
| **練習した技術** | フレームワークなしの MVC、セッション、JDBC、単体テスト |
| **期間** | 2025.03.05 〜 2025.03.12（1週間）／ 2026.12 画面とテストを見直し |
| **人数** | 1名（社内研修の個人制作） |
| **技術** | Java 17, JSP / Servlet, JavaScript, PostgreSQL |

### 🙋 担当したこと

- 会員登録（IDの重複確認、パスワードの一致確認）
- ログイン・ログアウト
- カテゴリ別の商品一覧
- カートへの追加・削除、精算

### 💡 ポイント

- Servlet（受付）、Model（処理）、JSP（表示）で役割を分けています
- パスワードは PBKDF2 でハッシュ化して保存します
- SQL はすべて PreparedStatement で実行します
- カートの計算とパスワード照合には単体テストがあります（`./mvnw test`）

### 🖼️ 画面

| ログイン | 商品一覧 |
|---|---|
| ![ログイン](docs/login.png) | ![商品一覧](docs/products.png) |

| カート | 精算完了 |
|---|---|
| ![カート](docs/cart.png) | ![精算完了](docs/pay.png) |


### 🚀 動かし方

```bash
cp src/main/java/db.properties.example src/main/java/db.properties
./mvnw jetty:run-war
```

http://localhost:8082 を開き、会員登録してから利用します。初期設定では H2 を使うため、DB のインストールは不要です。PostgreSQL を使う場合は `db.properties` を書き換えてください。

### 📝 振り返り

- カートとサーブレットの一部は研修の教材を土台にし、会員登録・カテゴリ・DB 連携を加えました
- 商品画像は学習用です。クラブおよびメーカーとは関係ありません

---

## 한국어

JSP / Servlet으로 만든 축구 굿즈 온라인 쇼핑몰입니다. 프레임워크 없이 MVC 흐름을 직접 구성하며 이해하는 것이 목적이었습니다.

| | |
|---|---|
| **연습한 기술** | 프레임워크 없는 MVC, 세션, JDBC, 단위 테스트 |
| **기간** | 2025.03.05 ~ 2025.03.12 (1주일) / 2026.12 화면과 테스트 보완 |
| **인원** | 1명 (사내 연수 개인 제작) |
| **기술** | Java 17, JSP / Servlet, JavaScript, PostgreSQL |

### 🙋 담당한 부분

- 회원가입 (아이디 중복 확인, 비밀번호 일치 확인)
- 로그인·로그아웃
- 카테고리별 상품 목록
- 장바구니 담기·삭제, 결제

### 💡 포인트

- Servlet(요청), Model(처리), JSP(화면)로 역할을 나눴습니다
- 비밀번호는 PBKDF2로 해시해서 저장합니다
- SQL은 모두 PreparedStatement로 실행합니다
- 장바구니 계산과 비밀번호 확인에는 단위 테스트가 있습니다 (`./mvnw test`)

### 🖼️ 화면

| 로그인 | 상품 목록 |
|---|---|
| ![로그인](docs/login.png) | ![상품 목록](docs/products.png) |

| 장바구니 | 결제 완료 |
|---|---|
| ![장바구니](docs/cart.png) | ![결제 완료](docs/pay.png) |


### 🚀 실행 방법

```bash
cp src/main/java/db.properties.example src/main/java/db.properties
./mvnw jetty:run-war
```

http://localhost:8082 에서 회원가입 후 이용합니다. 기본 설정은 H2라서 DB를 설치하지 않아도 됩니다. PostgreSQL을 쓰려면 `db.properties`를 수정하세요.

### 📝 돌아보며

- 장바구니와 서블릿 일부는 연수 교재를 바탕으로 하고, 회원가입·카테고리·DB 연동을 더했습니다
- 상품 이미지는 학습용이며 구단·제조사와 관계가 없습니다
