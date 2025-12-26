#!/bin/bash

# =========================================
# 블루윙즈 사주 앱 설치 스크립트
# Windows (Git Bash), Mac, Linux 지원
# =========================================

set -e

# 색상 정의
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# 로고 출력
echo -e "${PURPLE}"
echo "╔══════════════════════════════════════════════════════════╗"
echo "║                                                          ║"
echo "║        🔮 블루윙즈 사주 앱 설치 스크립트 🔮              ║"
echo "║                                                          ║"
echo "║        AI 기반 사주팔자 분석 & 운세 상담 서비스          ║"
echo "║                                                          ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo -e "${NC}"

# OS 감지
detect_os() {
    if [[ "$OSTYPE" == "linux-gnu"* ]]; then
        OS="linux"
    elif [[ "$OSTYPE" == "darwin"* ]]; then
        OS="mac"
    elif [[ "$OSTYPE" == "cygwin" ]] || [[ "$OSTYPE" == "msys" ]] || [[ "$OSTYPE" == "win32" ]]; then
        OS="windows"
    else
        OS="unknown"
    fi
    echo -e "${CYAN}감지된 OS: $OS${NC}"
}

# Python 확인
check_python() {
    echo -e "\n${BLUE}[1/5] Python 확인 중...${NC}"
    
    if command -v python3 &> /dev/null; then
        PYTHON_CMD="python3"
    elif command -v python &> /dev/null; then
        PYTHON_CMD="python"
    else
        echo -e "${RED}❌ Python이 설치되어 있지 않습니다.${NC}"
        echo "Python 3.8 이상을 설치해주세요: https://www.python.org/downloads/"
        exit 1
    fi
    
    PYTHON_VERSION=$($PYTHON_CMD --version 2>&1 | cut -d' ' -f2)
    echo -e "${GREEN}✓ Python $PYTHON_VERSION 발견${NC}"
}

# Node.js 확인
check_node() {
    echo -e "\n${BLUE}[2/5] Node.js 확인 중...${NC}"
    
    if command -v node &> /dev/null; then
        NODE_VERSION=$(node --version)
        echo -e "${GREEN}✓ Node.js $NODE_VERSION 발견${NC}"
    else
        echo -e "${RED}❌ Node.js가 설치되어 있지 않습니다.${NC}"
        echo "Node.js 18 이상을 설치해주세요: https://nodejs.org/"
        exit 1
    fi
    
    if command -v npm &> /dev/null; then
        NPM_VERSION=$(npm --version)
        echo -e "${GREEN}✓ npm $NPM_VERSION 발견${NC}"
    else
        echo -e "${RED}❌ npm이 설치되어 있지 않습니다.${NC}"
        exit 1
    fi
}

# 백엔드 설정
setup_backend() {
    echo -e "\n${BLUE}[3/5] 백엔드 설정 중...${NC}"
    
    cd backend
    
    # 가상환경 생성
    echo "  가상환경 생성 중..."
    $PYTHON_CMD -m venv venv
    
    # 가상환경 활성화
    if [[ "$OS" == "windows" ]]; then
        source venv/Scripts/activate
    else
        source venv/bin/activate
    fi
    
    # 의존성 설치
    echo "  Python 패키지 설치 중..."
    pip install --upgrade pip > /dev/null 2>&1
    pip install -r requirements.txt > /dev/null 2>&1
    
    # 환경 변수 파일 생성
    if [ ! -f ".env" ]; then
        cp ../.env.example .env
        echo -e "${YELLOW}⚠ .env 파일이 생성되었습니다. API 키를 설정해주세요.${NC}"
    fi
    
    cd ..
    echo -e "${GREEN}✓ 백엔드 설정 완료${NC}"
}

# 프론트엔드 설정
setup_frontend() {
    echo -e "\n${BLUE}[4/5] 프론트엔드 설정 중...${NC}"
    
    cd frontend
    
    echo "  npm 패키지 설치 중..."
    npm install > /dev/null 2>&1
    
    cd ..
    echo -e "${GREEN}✓ 프론트엔드 설정 완료${NC}"
}

# 데이터베이스 초기화
init_database() {
    echo -e "\n${BLUE}[5/5] 데이터베이스 초기화 중...${NC}"
    
    cd backend
    
    if [[ "$OS" == "windows" ]]; then
        source venv/Scripts/activate
    else
        source venv/bin/activate
    fi
    
    $PYTHON_CMD -c "from app import init_db; init_db()" 2>/dev/null || true
    
    cd ..
    echo -e "${GREEN}✓ 데이터베이스 초기화 완료${NC}"
}

# 실행 스크립트 생성
create_run_scripts() {
    echo -e "\n${BLUE}실행 스크립트 생성 중...${NC}"
    
    # start.sh (Linux/Mac)
    cat > start.sh << 'EOF'
#!/bin/bash
echo "🔮 블루윙즈 서버 시작 중..."

# 백엔드 시작
cd backend
source venv/bin/activate
python app.py &
BACKEND_PID=$!
cd ..

# 프론트엔드 시작
cd frontend
npm run dev &
FRONTEND_PID=$!
cd ..

echo ""
echo "✅ 서버가 시작되었습니다!"
echo "   프론트엔드: http://localhost:5173"
echo "   백엔드 API: http://localhost:5000"
echo ""
echo "종료하려면 Ctrl+C를 누르세요."

# 종료 처리
trap "kill $BACKEND_PID $FRONTEND_PID 2>/dev/null" EXIT
wait
EOF
    chmod +x start.sh
    
    # start.bat (Windows)
    cat > start.bat << 'EOF'
@echo off
echo 🔮 블루윙즈 서버 시작 중...

start "Backend" cmd /c "cd backend && venv\Scripts\activate && python app.py"
start "Frontend" cmd /c "cd frontend && npm run dev"

echo.
echo ✅ 서버가 시작되었습니다!
echo    프론트엔드: http://localhost:5173
echo    백엔드 API: http://localhost:5000
echo.
pause
EOF
    
    echo -e "${GREEN}✓ 실행 스크립트 생성 완료${NC}"
}

# 메인 실행
main() {
    detect_os
    check_python
    check_node
    setup_backend
    setup_frontend
    init_database
    create_run_scripts
    
    echo -e "\n${GREEN}"
    echo "╔══════════════════════════════════════════════════════════╗"
    echo "║                                                          ║"
    echo "║        ✅ 설치가 완료되었습니다!                         ║"
    echo "║                                                          ║"
    echo "╚══════════════════════════════════════════════════════════╝"
    echo -e "${NC}"
    
    echo -e "${CYAN}실행 방법:${NC}"
    if [[ "$OS" == "windows" ]]; then
        echo "  start.bat 를 더블클릭하거나 터미널에서 실행하세요."
    else
        echo "  ./start.sh"
    fi
    
    echo -e "\n${YELLOW}⚠ 중요:${NC}"
    echo "  1. backend/.env 파일에서 OPENAI_API_KEY를 설정하세요."
    echo "  2. API 키 없이도 목업 데이터로 테스트 가능합니다."
    
    echo -e "\n${PURPLE}접속 주소:${NC}"
    echo "  프론트엔드: http://localhost:5173"
    echo "  백엔드 API: http://localhost:5000"
    echo ""
}

main
