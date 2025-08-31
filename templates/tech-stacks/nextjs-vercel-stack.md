# Tech Stack: Next.js Full-Stack Application

## Core Technology Stack

### Framework & Runtime
- **Framework**: Next.js 14+ (App Router)
- **Runtime**: Node.js 20 LTS
- **Language**: TypeScript 5.3+
- **Package Manager**: pnpm (preferred) or npm

### Frontend Technologies
- **React**: 18.2+ with Server Components
- **Styling**: Tailwind CSS 3.4+
- **UI Components**: shadcn/ui (Radix UI based)
- **State Management**: Zustand or React Context
- **Forms**: React Hook Form + Zod validation
- **Animations**: Framer Motion

### Backend (Next.js API Routes)
- **API Routes**: App Router route handlers
- **Middleware**: Next.js middleware
- **Server Actions**: For form submissions
- **Data Fetching**: Server Components + fetch
- **Caching**: Next.js built-in caching
- **Rate Limiting**: Custom middleware

### Database & Data Layer
- **Primary DB**: Convex.dev
  - Real-time subscriptions
  - ACID transactions
  - TypeScript-first schema
  - Automatic migrations
  - Built-in file storage
  - Scheduled functions
- **ORM/Query**: Convex client SDK
- **Caching**: Convex built-in reactive caching

### Authentication & User Management
- **Provider**: Clerk
  - User authentication
  - User profiles
  - Organizations/Teams
  - Subscription management
  - Billing integration
  - Webhooks for sync
- **Session Management**: Clerk + Next.js middleware
- **Permissions**: Clerk roles and permissions
- **SSO**: Available through Clerk

### AI Integration (Anthropic Exclusive)
- **Claude API**: Via Anthropic SDK
- **Implementation**: 
  - API routes for Claude calls
  - Streaming responses
  - Token management
  - Rate limiting
  - Error handling
- **Use Cases**:
  - Content generation
  - Code assistance
  - Data analysis
  - Chat interfaces
- **No other LLM providers**

### Deployment & Infrastructure
- **Hosting**: Vercel
  - Edge Functions
  - Edge Config
  - Analytics
  - Speed Insights
  - Preview deployments
  - Environment variables
- **CDN**: Vercel Edge Network
- **Domains**: Vercel Domains
- **Monitoring**: Vercel Analytics + Speed Insights

### External Services (Limited)
- **Email**: Resend (for transactional emails)
- **File Storage**: Convex built-in or Vercel Blob
- **Google APIs** (when needed):
  - Maps API
  - Calendar API
  - Drive API
  - OAuth (if required)
- **Payment**: Stripe via Clerk

### Development Tools
- **Linting**: ESLint with Next.js config
- **Formatting**: Prettier
- **Git Hooks**: Husky + lint-staged
- **Testing**: 
  - Vitest for unit tests
  - Playwright for E2E
  - React Testing Library
- **Type Checking**: TypeScript strict mode

## Project Structure

```
project-root/
├── app/
│   ├── (auth)/
│   │   ├── sign-in/
│   │   └── sign-up/
│   ├── (dashboard)/
│   │   ├── layout.tsx
│   │   └── page.tsx
│   ├── api/
│   │   ├── anthropic/
│   │   └── webhooks/
│   ├── layout.tsx
│   └── page.tsx
├── components/
│   ├── ui/           # shadcn/ui components
│   ├── forms/
│   └── layouts/
├── convex/
│   ├── schema.ts
│   ├── functions/
│   └── queries/
├── lib/
│   ├── anthropic.ts
│   ├── clerk.ts
│   └── utils.ts
├── hooks/
│   ├── use-convex-query.ts
│   └── use-user.ts
├── public/
├── styles/
│   └── globals.css
└── types/
    └── index.ts
```

## Environment Variables

```env
# Deployment
NEXT_PUBLIC_APP_URL=
NEXT_PUBLIC_CONVEX_URL=

# Clerk Auth
NEXT_PUBLIC_CLERK_PUBLISHABLE_KEY=
CLERK_SECRET_KEY=
NEXT_PUBLIC_CLERK_SIGN_IN_URL=/sign-in
NEXT_PUBLIC_CLERK_SIGN_UP_URL=/sign-up

# Convex Database
CONVEX_DEPLOYMENT=
CONVEX_DEPLOY_KEY=

# Anthropic AI
ANTHROPIC_API_KEY=

# Optional: Google APIs
GOOGLE_MAPS_API_KEY=
GOOGLE_CLIENT_ID=
GOOGLE_CLIENT_SECRET=

# Email (Resend)
RESEND_API_KEY=
```

## Development Guidelines

### Best Practices
- Use Server Components by default
- Client Components only when needed (interactivity)
- Implement proper loading and error states
- Use TypeScript strict mode
- Follow Next.js App Router conventions
- Implement proper SEO with metadata
- Use Server Actions for mutations
- Cache aggressively with revalidation

### Performance Optimization
- Image optimization with next/image
- Font optimization with next/font
- Dynamic imports for code splitting
- Prefetching critical routes
- Streaming SSR where appropriate
- Static generation when possible
- ISR for semi-static content

### Security Considerations
- Environment variables for secrets
- CORS configuration
- Rate limiting on API routes
- Input validation with Zod
- SQL injection prevention (handled by Convex)
- XSS protection (React default)
- CSRF protection (Clerk handles)
- Content Security Policy headers

### Type Safety
- End-to-end type safety with TypeScript
- Convex schema for database types
- Zod for runtime validation
- Type-safe API routes
- Strict TypeScript configuration

### Real-time Features
- Convex subscriptions for live updates
- Optimistic updates for better UX
- WebSocket connections managed by Convex
- Real-time collaboration features
- Live notifications

## Deployment Workflow

### Development
```bash
# Install dependencies
pnpm install

# Run Convex dev server
pnpm convex dev

# Run Next.js dev server
pnpm dev
```

### Production
```bash
# Deploy Convex functions
pnpm convex deploy

# Deploy to Vercel
vercel --prod
```

### CI/CD Pipeline
- GitHub Actions for testing
- Vercel preview deployments on PR
- Automatic production deploy on main
- Environment variable management in Vercel
- Database migrations handled by Convex

## API Design Patterns

### RESTful Endpoints
```typescript
// app/api/[resource]/route.ts
GET     /api/users       # List
GET     /api/users/[id]  # Get one
POST    /api/users       # Create
PATCH   /api/users/[id]  # Update
DELETE  /api/users/[id]  # Delete
```

### Server Actions
```typescript
// app/actions/user.ts
'use server'
export async function createUser(data: FormData) {}
export async function updateUser(id: string, data: FormData) {}
```

### Convex Functions
```typescript
// convex/users.ts
export const get = query({...})
export const create = mutation({...})
export const update = mutation({...})
```

## External API Policy
- **Anthropic Claude API**: Exclusive LLM provider
- **Google APIs**: Secondary choice for specific features
- **No other LLM services**: OpenAI, Cohere, etc. not allowed
- **Minimal third-party APIs**: Justify each addition
- **Prefer native solutions**: Use platform features first

## Documentation Standards
- README.md with setup instructions
- API documentation with examples
- Component documentation with Storybook (optional)
- Environment variable documentation
- Deployment guide
- Contributing guidelines

## Notes
- Full-stack solution with Next.js handling both frontend and backend
- Convex provides real-time, reactive database
- Clerk handles all auth and user management complexity
- Minimal external dependencies for stability
- Anthropic API as sole AI provider
- Google APIs only when native solution unavailable