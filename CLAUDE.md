# Project Configuration

## Environment Requirements

- Node.js 20.x (LTS)
- npm / yarn / pnpm
- PostgreSQL 16 (optional)
- Redis 7.0 (optional)

## Setup Commands

```bash
# Install dependencies
npm install

# Run development server
npm run dev

# Run tests
npm test
```

## Project Structure

```
.
├── .claude/
│   └── settings.json    # Claude Code hooks configuration
├── scripts/
│   └── setup-env.sh     # Remote environment setup script
├── src/                 # Source code
└── tests/               # Test files
```

## Coding Conventions

- Use TypeScript strict mode
- Follow ESLint + Prettier rules
- Maintain 80%+ test coverage
- Use immutable patterns (no mutations)

## Important Notes

- Run `npm test` before committing
- All environment variables should be in `.env.example`
- Database migrations in `prisma/` or `drizzle/`
