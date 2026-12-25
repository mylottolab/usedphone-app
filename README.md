# 🌱 중고폰 부활 - Used Phone Revival · 안드로이드 (com.weaveapp.usedphone) · 2026-12-25

와파 안드로이드 키트(wafa-app)를 그대로 복사해 이름 · 주소 · 아이콘만 바꾼 키트입니다.
화면은 https://wafa.kr/up/index.html 에서 불러옵니다. 계정 · 번호 · 통화 · 요금은 와파와 같습니다.

## 처음 한 번
1. `C:\wafa-app` 폴더를 통째로 복사해서 `C:\usedphone-app` 으로 이름을 바꿉니다.
2. Firebase(와파와 같은 프로젝트) → 프로젝트 설정 → 앱 추가 → Android → 패키지 이름 `com.weaveapp.usedphone`
   → `google-services.json` 을 받아 `C:\usedphone-app\android\app\` 에 넣습니다(와파 것은 덮어씁니다).
   (⚠ 이 파일은 채팅에 붙여 넣지 마세요)
3. 이 저장소를 받아(Code → Download ZIP) 풀고 `apply.bat` 를 두 번 눌러 실행합니다.
4. Android Studio 로 `C:\usedphone-app\android` 열기 → Sync → Build → Generate Signed App Bundle
   - 서명 키: 새 앱이므로 **Create new** → `C:\keys\usedphone-upload.jks` 로 저장. 비밀번호는 직접 보관하세요.
     (⚠ 와파 키와 섞지 마세요. 이 파일은 어디에도 올리지 마세요)

## 바뀐 것 (와파 → 중고폰 부활)
- applicationId `com.weaveapp.usedphone` · 버전 1 (1.0) · 앱 이름 「중고폰 부활」 · 아이콘 · 첫 화면 그림
- 첫 화면 `https://wafa.kr/up/index.html` · 아이콘을 누르면 큰 다이얼 · 주소 `usedphone://`
- 사용자 에이전트 끝에 `UsedPhoneRevival/1` → 서버가 이 앱의 결제인지 압니다
- 통화 알림 문구 「중고폰 부활 음성통화 · 영상통화」

## 플레이 콘솔에서 할 일
1. 새 앱 만들기: 「중고폰 부활 - Used Phone Revival」, 패키지 `com.weaveapp.usedphone`
2. 상품 — 값도 번호도 **와파와 똑같이** 만듭니다(구글은 앱마다 따로라 같은 번호를 써도 됩니다)
   - 구독 `wafa_plan` 안에 기본 요금제 `wafa-1m` 1,500 · `wafa-3m` 3,300 · `wafa-6mo` 5,500 · `wafa-12m` 9,900
   - 인앱 상품: `wafa_addon` 1,100(수량 여러 개 켜기) · `wafa_number_5` 110,000 · `wafa_number_4` 55,000 · `wafa_number_3` 11,000 · `wafa_number_extra` 3,300
3. 사용자 및 권한 → 와파 때 쓴 서비스 계정에 이 앱도 「재무 데이터 보기 · 주문 및 구독 관리」 권한
4. 수익 창출 설정 → 실시간 개발자 알림: 와파와 같은 Pub/Sub 주제(topic)를 넣습니다

## 서버 (이미 준비됨)
- wafa-verify · wafa-store-notify 가 두 앱을 모두 확인합니다(앱 이름이 다르면 그 앱으로 물어봄).
