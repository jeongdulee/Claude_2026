#!/bin/bash
set -e

# ============================================
# Claude Code Web Environment Setup Script
# ============================================

# 로컬 환경에서는 실행하지 않음
if [ "$CLAUDE_CODE_REMOTE" != "true" ]; then
  echo "[setup-env] 로컬 환경 - 설정 건너뜀"
  exit 0
fi

echo "=== Claude Code 원격 환경 설정 시작 ==="

# --------------------------------------------
# 1. Node.js 버전 설정
# --------------------------------------------
if [ -f ".nvmrc" ]; then
  echo "[setup-env] Node.js 버전 설정 중..."
  if command -v nvm &> /dev/null; then
    nvm install
    nvm use
  fi
fi

# --------------------------------------------
# 2. 패키지 의존성 설치
# --------------------------------------------
echo "[setup-env] 의존성 설치 중..."

# Node.js (npm/yarn/pnpm)
if [ -f "package-lock.json" ]; then
  npm ci --prefer-offline
elif [ -f "yarn.lock" ]; then
  yarn install --frozen-lockfile
elif [ -f "pnpm-lock.yaml" ]; then
  pnpm install --frozen-lockfile
elif [ -f "package.json" ]; then
  npm install
fi

# Python
if [ -f "requirements.txt" ]; then
  pip install -r requirements.txt
elif [ -f "pyproject.toml" ]; then
  pip install -e .
fi

# Ruby
if [ -f "Gemfile.lock" ]; then
  bundle install
fi

# Go
if [ -f "go.mod" ]; then
  go mod download
fi

# Rust
if [ -f "Cargo.toml" ]; then
  cargo fetch
fi

# --------------------------------------------
# 3. 환경 변수 설정
# --------------------------------------------
if [ -n "$CLAUDE_ENV_FILE" ]; then
  echo "[setup-env] 환경 변수 설정 중..."

  # 기본 환경 변수
  echo "NODE_ENV=development" >> "$CLAUDE_ENV_FILE"

  # .env.shared 파일이 있으면 로드
  if [ -f ".env.shared" ]; then
    cat .env.shared >> "$CLAUDE_ENV_FILE"
  fi
fi

# --------------------------------------------
# 4. 데이터베이스 설정 (선택적)
# --------------------------------------------
# Prisma
if [ -f "prisma/schema.prisma" ]; then
  echo "[setup-env] Prisma 클라이언트 생성 중..."
  npx prisma generate
fi

# Drizzle
if [ -f "drizzle.config.ts" ] || [ -f "drizzle.config.js" ]; then
  echo "[setup-env] Drizzle 설정 감지됨"
fi

# --------------------------------------------
# 5. 빌드 (필요시)
# --------------------------------------------
if [ -f "package.json" ]; then
  # build 스크립트가 있는지 확인
  if grep -q '"build"' package.json; then
    echo "[setup-env] 프로젝트 빌드 중..."
    npm run build 2>/dev/null || true
  fi
fi

echo "=== 환경 설정 완료 ==="
exit 0
