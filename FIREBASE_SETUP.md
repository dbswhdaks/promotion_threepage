# Firebase 연결 가이드 (promotion-threepage)

## 1. Firebase 프로젝트 생성

1. [Firebase Console](https://console.firebase.google.com/) 접속
2. **프로젝트 추가** → 프로젝트 이름: `promotion-threepage` (또는 기존 프로젝트 사용)
3. Google Analytics 설정 (선택)

## 2. Firebase CLI 설치 및 로그인

```bash
npm install -g firebase-tools
firebase login
```

## 3. 프로젝트 ID 확인

프로젝트 ID가 `promotion-threepage`가 아닌 경우 `.firebaserc` 파일에서 수정:

```json
{
  "projects": {
    "default": "실제_프로젝트_ID"
  }
}
```

## 4. 웹 앱 등록 (Analytics 사용 시)

1. Firebase Console > **프로젝트 설정** > **일반**
2. **내 앱** > **</> 웹** 아이콘 클릭
3. 앱 닉네임 입력 후 **앱 등록**
4. `firebaseConfig` 객체 복사
5. `web/firebase-config.js` 파일에서 `YOUR_API_KEY` 등 값 교체

## 5. 배포

```bash
firebase deploy
```

배포 후 `https://promotion-threepage.web.app` 또는 `https://promotion-threepage.firebaseapp.com` 에서 확인 가능합니다.

## 6. 커스텀 도메인 (선택)

Firebase Console > Hosting > **도메인 추가**에서 `kboat.shop` 등 연결 가능
