FROM node:24

RUN corepack enable pnpm && corepack prepare pnpm@latest --activate