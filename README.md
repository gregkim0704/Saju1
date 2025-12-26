# 🔮 블루윙즈 (BlueWings) - AI 사주 운세 앱

AI 기반 사주팔자 분석 및 개인 맞춤 운세 상담 서비스

![Version](https://img.shields.io/badge/version-1.0.0-blue)
![Python](https://img.shields.io/badge/python-3.8+-green)
![Node](https://img.shields.io/badge/node-18+-green)
![License](https://img.shields.io/badge/license-MIT-purple)

## ✨ 주요 기능

### 🎯 사주팔자 분석
- 천간/지지 기반 정밀 사주 분석
- 오행 분포도 시각화
- 일간(日干) 성격 분석

### 💬 AI 운세 상담
- GPT-4 기반 개인화 상담
- 연애운, 재물운, 건강운 등 카테고리별 운세
- 실시간 대화형 상담

### 🎯 개인 맞춤 컨설팅
- 고민 영역 분석 (직장, 연애, 재정 등)
- 사주 기반 구체적 해결책 제시
- 주간 액션 플랜 생성

### 🖼️ AI 이미지 생성
- 행운 카드 생성
- 디지털 부적 생성
- SNS 공유 기능

### ❤️ 궁합 분석
- 두 사람 사주 궁합 점수
- 상성 분석 및 조언

## 🚀 빠른 시작

### 요구사항
- Python 3.8+
- Node.js 18+
- npm 또는 yarn

### 설치

```bash
# 저장소 클론 또는 압축 해제 후
cd bluewings-saju

# 설치 스크립트 실행
chmod +x install.sh
./install.sh
```

### Windows
```bash
# Git Bash에서 실행
./install.sh

# 또는 수동 설치
cd backend
python -m venv venv
venv\Scripts\activate
pip install -r requirements.txt

cd ../frontend
npm install
```

### 실행

```bash
# Linux/Mac
./start.sh

# Windows
start.bat
```

- 프론트엔드: http://localhost:5173
- 백엔드 API: http://localhost:5000

## ⚙️ 환경 설정

`backend/.env` 파일을 편집하세요:

```env
# 필수
SECRET_KEY=your-secret-key

# AI 기능 (선택 - 없으면 목업 데이터 사용)
OPENAI_API_KEY=sk-your-api-key

# 데이터베이스
DATABASE_URL=sqlite:///bluewings.db

# 결제 (프로덕션용)
STRIPE_SECRET_KEY=sk_test_xxx
TOSS_SECRET_KEY=test_sk_xxx
```

> 💡 OpenAI API 키 없이도 목업 데이터로 모든 기능 테스트 가능!

## 📁 프로젝트 구조

```
bluewings-saju/
├── backend/
│   ├── app.py              # Flask 메인 앱
│   ├── saju_engine.py      # 사주 계산 엔진
│   ├── ai_consultant.py    # AI 상담 모듈
│   ├── image_generator.py  # 이미지 생성
│   └── requirements.txt
├── frontend/
│   ├── src/
│   │   ├── components/     # React 컴포넌트
│   │   ├── pages/          # 페이지 컴포넌트
│   │   ├── context/        # 상태 관리
│   │   └── utils/          # 유틸리티
│   └── package.json
├── install.sh              # 설치 스크립트
├── start.sh                # 실행 스크립트
└── README.md
```

## 🔌 API 엔드포인트

### 인증
| 엔드포인트 | 메서드 | 설명 |
|-----------|--------|------|
| `/api/auth/register` | POST | 회원가입 |
| `/api/auth/login` | POST | 로그인 |
| `/api/auth/me` | GET | 현재 사용자 |

### 사주 분석
| 엔드포인트 | 메서드 | 설명 |
|-----------|--------|------|
| `/api/saju/analyze` | POST | 사주 분석 |
| `/api/saju/compatibility` | POST | 궁합 분석 |

### AI 상담
| 엔드포인트 | 메서드 | 설명 |
|-----------|--------|------|
| `/api/fortune/reading` | POST | 운세 리딩 |
| `/api/fortune/chat` | POST | AI 채팅 |

### 컨설팅
| 엔드포인트 | 메서드 | 설명 |
|-----------|--------|------|
| `/api/consulting/detailed` | POST | 상세 컨설팅 |
| `/api/consulting/action-plan` | POST | 액션 플랜 |

### 이미지
| 엔드포인트 | 메서드 | 설명 |
|-----------|--------|------|
| `/api/image/luck-card` | POST | 행운 카드 |
| `/api/image/talisman` | POST | 부적 이미지 |

## 🎨 기술 스택

### Frontend
- React 18 + Vite
- Tailwind CSS
- Framer Motion
- Recharts
- React Router

### Backend
- Flask
- SQLAlchemy
- OpenAI API
- JWT 인증

### Database
- SQLite (개발)
- PostgreSQL (프로덕션 권장)

## 📱 스크린샷

```
┌─────────────────────────────────┐
│  🔮 블루윙즈 - AI 사주 분석     │
├─────────────────────────────────┤
│                                 │
│  ┌───┐ ┌───┐ ┌───┐ ┌───┐      │
│  │갑│ │을│ │병│ │정│  사주    │
│  │자│ │축│ │인│ │묘│  팔자    │
│  └───┘ └───┘ └───┘ └───┘      │
│                                 │
│  오행 분포                      │
│  ████████░░  목 40%            │
│  ██████░░░░  화 30%            │
│  ████░░░░░░  토 20%            │
│  ██░░░░░░░░  금 10%            │
│                                 │
└─────────────────────────────────┘
```

## 🔧 개발 가이드

### 백엔드 개발
```bash
cd backend
source venv/bin/activate  # Windows: venv\Scripts\activate
python app.py
```

### 프론트엔드 개발
```bash
cd frontend
npm run dev
```

### 빌드
```bash
cd frontend
npm run build
```

## 📄 라이선스

MIT License

## 🙏 크레딧

- 사주명리학 알고리즘 참조
- OpenAI GPT-4 API
- Pollinations AI (무료 이미지 생성)

---

<p align="center">
  Made with 💜 by BlueWings Team
</p>
