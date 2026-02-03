#!/bin/bash

# ==============================================
# MallApp - Script de configuración del proyecto
# ==============================================
# Este script crea toda la estructura del proyecto
# Ejecutar con: bash setup-mallapp.sh
# ==============================================

set -e

echo "🚀 Creando proyecto MallApp..."

# Crear directorio raíz
mkdir -p mallapp
cd mallapp

# ============================================
# Crear estructura de directorios
# ============================================
echo "📁 Creando estructura de directorios..."

mkdir -p public
mkdir -p src/app
mkdir -p src/components/home
mkdir -p src/components/ui
mkdir -p src/lib/supabase

# ============================================
# Archivos de configuración raíz
# ============================================
echo "📄 Creando archivos de configuración..."

# package.json
cat > package.json << 'EOF'
{
  "name": "mallapp",
  "version": "0.1.0",
  "private": true,
  "scripts": {
    "dev": "next dev",
    "build": "next build",
    "start": "next start",
    "lint": "eslint"
  },
  "dependencies": {
    "@supabase/supabase-js": "^2.94.0",
    "class-variance-authority": "^0.7.1",
    "clsx": "^2.1.1",
    "lucide-react": "^0.563.0",
    "next": "16.1.6",
    "radix-ui": "^1.4.3",
    "react": "19.2.3",
    "react-dom": "19.2.3",
    "tailwind-merge": "^3.4.0"
  },
  "devDependencies": {
    "@tailwindcss/postcss": "^4",
    "@types/node": "^20",
    "@types/react": "^19",
    "@types/react-dom": "^19",
    "eslint": "^9",
    "eslint-config-next": "16.1.6",
    "tailwindcss": "^4",
    "tw-animate-css": "^1.4.0",
    "typescript": "^5"
  }
}
EOF

# tsconfig.json
cat > tsconfig.json << 'EOF'
{
  "compilerOptions": {
    "target": "ES2017",
    "lib": ["dom", "dom.iterable", "esnext"],
    "allowJs": true,
    "skipLibCheck": true,
    "strict": true,
    "noEmit": true,
    "esModuleInterop": true,
    "module": "esnext",
    "moduleResolution": "bundler",
    "resolveJsonModule": true,
    "isolatedModules": true,
    "jsx": "react-jsx",
    "incremental": true,
    "plugins": [
      {
        "name": "next"
      }
    ],
    "paths": {
      "@/*": ["./src/*"]
    }
  },
  "include": [
    "next-env.d.ts",
    "**/*.ts",
    "**/*.tsx",
    ".next/types/**/*.ts",
    ".next/dev/types/**/*.ts",
    "**/*.mts"
  ],
  "exclude": ["node_modules"]
}
EOF

# next.config.ts
cat > next.config.ts << 'EOF'
import type { NextConfig } from "next";

const nextConfig: NextConfig = {
  /* config options here */
};

export default nextConfig;
EOF

# eslint.config.mjs
cat > eslint.config.mjs << 'EOF'
import { defineConfig, globalIgnores } from "eslint/config";
import nextVitals from "eslint-config-next/core-web-vitals";
import nextTs from "eslint-config-next/typescript";

const eslintConfig = defineConfig([
  ...nextVitals,
  ...nextTs,
  // Override default ignores of eslint-config-next.
  globalIgnores([
    // Default ignores of eslint-config-next:
    ".next/**",
    "out/**",
    "build/**",
    "next-env.d.ts",
  ]),
]);

export default eslintConfig;
EOF

# postcss.config.mjs
cat > postcss.config.mjs << 'EOF'
const config = {
  plugins: {
    "@tailwindcss/postcss": {},
  },
};

export default config;
EOF

# components.json
cat > components.json << 'EOF'
{
  "$schema": "https://ui.shadcn.com/schema.json",
  "style": "new-york",
  "rsc": true,
  "tsx": true,
  "tailwind": {
    "config": "",
    "css": "src/app/globals.css",
    "baseColor": "neutral",
    "cssVariables": true,
    "prefix": ""
  },
  "iconLibrary": "lucide",
  "rtl": false,
  "aliases": {
    "components": "@/components",
    "utils": "@/lib/utils",
    "ui": "@/components/ui",
    "lib": "@/lib",
    "hooks": "@/hooks"
  },
  "registries": {}
}
EOF

# .env.local.example
cat > .env.local.example << 'EOF'
NEXT_PUBLIC_SUPABASE_URL=your_supabase_project_url
NEXT_PUBLIC_SUPABASE_ANON_KEY=your_supabase_anon_key
EOF

# .gitignore
cat > .gitignore << 'EOF'
# See https://help.github.com/articles/ignoring-files/ for more about ignoring files.

# dependencies
/node_modules
/.pnp
.pnp.*
.yarn/*
!.yarn/patches
!.yarn/plugins
!.yarn/releases
!.yarn/versions

# testing
/coverage

# next.js
/.next/
/out/

# production
/build

# misc
.DS_Store
*.pem

# debug
npm-debug.log*
yarn-debug.log*
yarn-error.log*
.pnpm-debug.log*

# env files (can opt-in for committing if needed)
.env*
!.env.local.example

# vercel
.vercel

# typescript
*.tsbuildinfo
next-env.d.ts
EOF

# README.md
cat > README.md << 'EOF'
# mallapp
Web app para administración de cartas y menús de malls de comidas.
EOF

# ============================================
# Archivos de src/app
# ============================================
echo "📄 Creando archivos de src/app..."

# src/app/layout.tsx
cat > src/app/layout.tsx << 'EOF'
import type { Metadata, Viewport } from "next";
import "./globals.css";

export const metadata: Metadata = {
  title: "Food Mall - Menú Digital",
  description: "Explora todos los restaurantes del mall desde tu mesa",
  manifest: "/manifest.json",
  appleWebApp: {
    capable: true,
    statusBarStyle: "default",
    title: "Food Mall",
  },
};

export const viewport: Viewport = {
  width: "device-width",
  initialScale: 1,
  maximumScale: 1,
  userScalable: false,
  viewportFit: "cover",
  themeColor: "#f97316",
};

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <html lang="es">
      <body className="font-sans antialiased min-h-screen bg-background">
        <div className="mx-auto max-w-lg min-h-screen flex flex-col">
          {children}
        </div>
      </body>
    </html>
  );
}
EOF

# src/app/page.tsx
cat > src/app/page.tsx << 'EOF'
import { HomeContent } from "@/components/home";
import type { Categoria } from "@/lib/supabase/types";

// Demo categories - will be replaced with Supabase data
const demoCategorias: Categoria[] = [
  { id: "1", nombre: "Hamburguesas" },
  { id: "2", nombre: "Pizza" },
  { id: "3", nombre: "Sushi" },
  { id: "4", nombre: "Ensaladas" },
  { id: "5", nombre: "Bebidas" },
  { id: "6", nombre: "Postres" },
];

// TODO: Fetch from Supabase when connected
// async function getCategorias(): Promise<Categoria[]> {
//   const { data, error } = await supabase
//     .from("categorias")
//     .select("*")
//     .order("nombre");
//   if (error) throw error;
//   return data;
// }

interface PageProps {
  searchParams: Promise<{ mesa_id?: string }>;
}

export default async function HomePage({ searchParams }: PageProps) {
  const params = await searchParams;
  const mesaNumero = params.mesa_id;

  // TODO: Replace with actual Supabase fetch
  const categorias = demoCategorias;

  return <HomeContent categorias={categorias} mesaNumero={mesaNumero} />;
}
EOF

# src/app/globals.css
cat > src/app/globals.css << 'EOF'
@import "tailwindcss";
@import "tw-animate-css";

@custom-variant dark (&:is(.dark *));

@theme inline {
  --color-background: var(--background);
  --color-foreground: var(--foreground);
  --font-sans: var(--font-geist-sans);
  --font-mono: var(--font-geist-mono);
  --color-sidebar-ring: var(--sidebar-ring);
  --color-sidebar-border: var(--sidebar-border);
  --color-sidebar-accent-foreground: var(--sidebar-accent-foreground);
  --color-sidebar-accent: var(--sidebar-accent);
  --color-sidebar-primary-foreground: var(--sidebar-primary-foreground);
  --color-sidebar-primary: var(--sidebar-primary);
  --color-sidebar-foreground: var(--sidebar-foreground);
  --color-sidebar: var(--sidebar);
  --color-chart-5: var(--chart-5);
  --color-chart-4: var(--chart-4);
  --color-chart-3: var(--chart-3);
  --color-chart-2: var(--chart-2);
  --color-chart-1: var(--chart-1);
  --color-ring: var(--ring);
  --color-input: var(--input);
  --color-border: var(--border);
  --color-destructive: var(--destructive);
  --color-accent-foreground: var(--accent-foreground);
  --color-accent: var(--accent);
  --color-muted-foreground: var(--muted-foreground);
  --color-muted: var(--muted);
  --color-secondary-foreground: var(--secondary-foreground);
  --color-secondary: var(--secondary);
  --color-primary-foreground: var(--primary-foreground);
  --color-primary: var(--primary);
  --color-popover-foreground: var(--popover-foreground);
  --color-popover: var(--popover);
  --color-card-foreground: var(--card-foreground);
  --color-card: var(--card);
  --radius-sm: calc(var(--radius) - 4px);
  --radius-md: calc(var(--radius) - 2px);
  --radius-lg: var(--radius);
  --radius-xl: calc(var(--radius) + 4px);
  --radius-2xl: calc(var(--radius) + 8px);
  --radius-3xl: calc(var(--radius) + 12px);
  --radius-4xl: calc(var(--radius) + 16px);
}

:root {
  --radius: 0.75rem;
  --background: oklch(0.98 0.005 80);
  --foreground: oklch(0.2 0.02 260);
  --card: oklch(1 0 0);
  --card-foreground: oklch(0.2 0.02 260);
  --popover: oklch(1 0 0);
  --popover-foreground: oklch(0.2 0.02 260);
  --primary: oklch(0.65 0.2 25);
  --primary-foreground: oklch(1 0 0);
  --secondary: oklch(0.95 0.02 80);
  --secondary-foreground: oklch(0.3 0.02 260);
  --muted: oklch(0.95 0.01 80);
  --muted-foreground: oklch(0.5 0.02 260);
  --accent: oklch(0.75 0.15 145);
  --accent-foreground: oklch(1 0 0);
  --destructive: oklch(0.577 0.245 27.325);
  --border: oklch(0.9 0.01 80);
  --input: oklch(0.95 0.01 80);
  --ring: oklch(0.65 0.2 25);
  --chart-1: oklch(0.646 0.222 41.116);
  --chart-2: oklch(0.6 0.118 184.704);
  --chart-3: oklch(0.398 0.07 227.392);
  --chart-4: oklch(0.828 0.189 84.429);
  --chart-5: oklch(0.769 0.188 70.08);
  --sidebar: oklch(0.985 0 0);
  --sidebar-foreground: oklch(0.145 0 0);
  --sidebar-primary: oklch(0.205 0 0);
  --sidebar-primary-foreground: oklch(0.985 0 0);
  --sidebar-accent: oklch(0.97 0 0);
  --sidebar-accent-foreground: oklch(0.205 0 0);
  --sidebar-border: oklch(0.922 0 0);
  --sidebar-ring: oklch(0.708 0 0);
}

.dark {
  --background: oklch(0.145 0 0);
  --foreground: oklch(0.985 0 0);
  --card: oklch(0.205 0 0);
  --card-foreground: oklch(0.985 0 0);
  --popover: oklch(0.205 0 0);
  --popover-foreground: oklch(0.985 0 0);
  --primary: oklch(0.922 0 0);
  --primary-foreground: oklch(0.205 0 0);
  --secondary: oklch(0.269 0 0);
  --secondary-foreground: oklch(0.985 0 0);
  --muted: oklch(0.269 0 0);
  --muted-foreground: oklch(0.708 0 0);
  --accent: oklch(0.269 0 0);
  --accent-foreground: oklch(0.985 0 0);
  --destructive: oklch(0.704 0.191 22.216);
  --border: oklch(1 0 0 / 10%);
  --input: oklch(1 0 0 / 15%);
  --ring: oklch(0.556 0 0);
  --chart-1: oklch(0.488 0.243 264.376);
  --chart-2: oklch(0.696 0.17 162.48);
  --chart-3: oklch(0.769 0.188 70.08);
  --chart-4: oklch(0.627 0.265 303.9);
  --chart-5: oklch(0.645 0.246 16.439);
  --sidebar: oklch(0.205 0 0);
  --sidebar-foreground: oklch(0.985 0 0);
  --sidebar-primary: oklch(0.488 0.243 264.376);
  --sidebar-primary-foreground: oklch(0.985 0 0);
  --sidebar-accent: oklch(0.269 0 0);
  --sidebar-accent-foreground: oklch(0.985 0 0);
  --sidebar-border: oklch(1 0 0 / 10%);
  --sidebar-ring: oklch(0.556 0 0);
}

@layer base {
  * {
    @apply border-border outline-ring/50;
  }
  body {
    @apply bg-background text-foreground;
  }
}

/* Mobile app-like styles */
html {
  scroll-behavior: smooth;
  -webkit-tap-highlight-color: transparent;
}

body {
  overscroll-behavior-y: contain;
  -webkit-font-smoothing: antialiased;
  -moz-osx-font-smoothing: grayscale;
}

/* Safe area for notched devices */
@supports (padding-top: env(safe-area-inset-top)) {
  .safe-top {
    padding-top: env(safe-area-inset-top);
  }
  .safe-bottom {
    padding-bottom: env(safe-area-inset-bottom);
  }
}

/* Hide scrollbar but allow scrolling */
.no-scrollbar {
  -ms-overflow-style: none;
  scrollbar-width: none;
}
.no-scrollbar::-webkit-scrollbar {
  display: none;
}

/* Category filter animations */
.category-pill {
  transition: all 0.2s ease-in-out;
}
.category-pill:active {
  transform: scale(0.95);
}
EOF

# ============================================
# Archivos de src/lib
# ============================================
echo "📄 Creando archivos de src/lib..."

# src/lib/utils.ts
cat > src/lib/utils.ts << 'EOF'
import { clsx, type ClassValue } from "clsx"
import { twMerge } from "tailwind-merge"

export function cn(...inputs: ClassValue[]) {
  return twMerge(clsx(inputs))
}
EOF

# src/lib/supabase/client.ts
cat > src/lib/supabase/client.ts << 'EOF'
import { createClient } from '@supabase/supabase-js'
import type { Database } from './types'

const supabaseUrl = process.env.NEXT_PUBLIC_SUPABASE_URL!
const supabaseAnonKey = process.env.NEXT_PUBLIC_SUPABASE_ANON_KEY!

export const supabase = createClient<Database>(supabaseUrl, supabaseAnonKey)
EOF

# src/lib/supabase/types.ts
cat > src/lib/supabase/types.ts << 'EOF'
export interface Database {
  public: {
    Tables: {
      restaurantes: {
        Row: {
          id: string
          nombre: string
          logo_url: string | null
          whatsapp_contacto: string | null
          created_at: string
        }
        Insert: {
          id?: string
          nombre: string
          logo_url?: string | null
          whatsapp_contacto?: string | null
          created_at?: string
        }
        Update: {
          id?: string
          nombre?: string
          logo_url?: string | null
          whatsapp_contacto?: string | null
          created_at?: string
        }
      }
      categorias: {
        Row: {
          id: string
          nombre: string
        }
        Insert: {
          id?: string
          nombre: string
        }
        Update: {
          id?: string
          nombre?: string
        }
      }
      productos: {
        Row: {
          id: string
          restaurante_id: string
          categoria_id: string | null
          nombre: string
          descripcion: string | null
          precio: number
          imagen_url: string | null
          disponible: boolean
        }
        Insert: {
          id?: string
          restaurante_id: string
          categoria_id?: string | null
          nombre: string
          descripcion?: string | null
          precio: number
          imagen_url?: string | null
          disponible?: boolean
        }
        Update: {
          id?: string
          restaurante_id?: string
          categoria_id?: string | null
          nombre?: string
          descripcion?: string | null
          precio?: number
          imagen_url?: string | null
          disponible?: boolean
        }
      }
      alertas_camarero: {
        Row: {
          id: string
          restaurante_id: string | null
          mesa_numero: string
          detalles_pedido: Record<string, unknown> | null
          estado: string
          created_at: string
        }
        Insert: {
          id?: string
          restaurante_id?: string | null
          mesa_numero: string
          detalles_pedido?: Record<string, unknown> | null
          estado?: string
          created_at?: string
        }
        Update: {
          id?: string
          restaurante_id?: string | null
          mesa_numero?: string
          detalles_pedido?: Record<string, unknown> | null
          estado?: string
          created_at?: string
        }
      }
    }
  }
}

// Helper types for easier usage
export type Restaurante = Database['public']['Tables']['restaurantes']['Row']
export type Categoria = Database['public']['Tables']['categorias']['Row']
export type Producto = Database['public']['Tables']['productos']['Row']
export type AlertaCamarero = Database['public']['Tables']['alertas_camarero']['Row']

// Extended types for joins
export type ProductoConRestaurante = Producto & {
  restaurantes: Pick<Restaurante, 'id' | 'nombre' | 'logo_url'>
}
EOF

# ============================================
# Archivos de src/components/home
# ============================================
echo "📄 Creando componentes home..."

# src/components/home/index.ts
cat > src/components/home/index.ts << 'EOF'
export { Greeting } from "./greeting";
export { SearchBar } from "./search-bar";
export { CategoryFilters } from "./category-filters";
export { HomeContent } from "./home-content";
EOF

# src/components/home/greeting.tsx
cat > src/components/home/greeting.tsx << 'EOF'
"use client";

import { MapPin } from "lucide-react";

function getGreeting(): string {
  const hour = new Date().getHours();
  if (hour >= 5 && hour < 12) return "Buenos días";
  if (hour >= 12 && hour < 19) return "Buenas tardes";
  return "Buenas noches";
}

interface GreetingProps {
  mesaNumero?: string;
}

export function Greeting({ mesaNumero }: GreetingProps) {
  const greeting = getGreeting();

  return (
    <div className="space-y-1">
      <p className="text-muted-foreground text-sm font-medium">
        {greeting}
      </p>
      <h1 className="text-2xl font-bold text-foreground">
        ¿Qué vas a comer hoy?
      </h1>
      {mesaNumero && (
        <div className="flex items-center gap-1.5 text-sm text-muted-foreground mt-2">
          <MapPin className="h-4 w-4 text-primary" />
          <span>Mesa {mesaNumero}</span>
        </div>
      )}
    </div>
  );
}
EOF

# src/components/home/search-bar.tsx
cat > src/components/home/search-bar.tsx << 'EOF'
"use client";

import { Search, X } from "lucide-react";
import { Input } from "@/components/ui/input";
import { Button } from "@/components/ui/button";

interface SearchBarProps {
  value: string;
  onChange: (value: string) => void;
  placeholder?: string;
}

export function SearchBar({
  value,
  onChange,
  placeholder = "Buscar platos, restaurantes..."
}: SearchBarProps) {
  return (
    <div className="relative">
      <Search className="absolute left-3 top-1/2 -translate-y-1/2 h-5 w-5 text-muted-foreground" />
      <Input
        type="text"
        placeholder={placeholder}
        value={value}
        onChange={(e) => onChange(e.target.value)}
        className="pl-10 pr-10 h-12 rounded-xl bg-card border-0 shadow-sm text-base placeholder:text-muted-foreground/70 focus-visible:ring-2 focus-visible:ring-primary/20"
      />
      {value && (
        <Button
          variant="ghost"
          size="sm"
          className="absolute right-1 top-1/2 -translate-y-1/2 h-8 w-8 p-0 hover:bg-muted rounded-lg"
          onClick={() => onChange("")}
        >
          <X className="h-4 w-4 text-muted-foreground" />
          <span className="sr-only">Limpiar búsqueda</span>
        </Button>
      )}
    </div>
  );
}
EOF

# src/components/home/category-filters.tsx
cat > src/components/home/category-filters.tsx << 'EOF'
"use client";

import { cn } from "@/lib/utils";
import { ScrollArea, ScrollBar } from "@/components/ui/scroll-area";
import {
  UtensilsCrossed,
  Pizza,
  Coffee,
  IceCream,
  Salad,
  Sandwich,
  Wine,
  Soup,
  Beef,
  Fish,
} from "lucide-react";
import type { Categoria } from "@/lib/supabase/types";

// Map category names to icons
const categoryIcons: Record<string, React.ElementType> = {
  hamburguesas: Sandwich,
  pizza: Pizza,
  sushi: Fish,
  bebidas: Coffee,
  postres: IceCream,
  ensaladas: Salad,
  vinos: Wine,
  sopas: Soup,
  carnes: Beef,
  default: UtensilsCrossed,
};

function getCategoryIcon(nombre: string): React.ElementType {
  const key = nombre.toLowerCase().normalize("NFD").replace(/[\u0300-\u036f]/g, "");
  return categoryIcons[key] || categoryIcons.default;
}

interface CategoryFiltersProps {
  categorias: Categoria[];
  selectedId: string | null;
  onSelect: (id: string | null) => void;
}

export function CategoryFilters({
  categorias,
  selectedId,
  onSelect,
}: CategoryFiltersProps) {
  return (
    <div className="space-y-3">
      <h2 className="text-sm font-semibold text-foreground px-1">
        Categorías
      </h2>
      <ScrollArea className="w-full whitespace-nowrap">
        <div className="flex gap-3 pb-2">
          {/* All categories button */}
          <button
            onClick={() => onSelect(null)}
            className={cn(
              "category-pill flex flex-col items-center gap-2 p-3 rounded-2xl min-w-[72px] border-2",
              selectedId === null
                ? "bg-primary border-primary text-primary-foreground shadow-lg shadow-primary/25"
                : "bg-card border-transparent text-foreground hover:border-primary/20"
            )}
          >
            <div
              className={cn(
                "flex items-center justify-center w-10 h-10 rounded-xl",
                selectedId === null
                  ? "bg-primary-foreground/20"
                  : "bg-muted"
              )}
            >
              <UtensilsCrossed className="h-5 w-5" />
            </div>
            <span className="text-xs font-medium">Todo</span>
          </button>

          {/* Category buttons */}
          {categorias.map((categoria) => {
            const Icon = getCategoryIcon(categoria.nombre);
            const isSelected = selectedId === categoria.id;

            return (
              <button
                key={categoria.id}
                onClick={() => onSelect(isSelected ? null : categoria.id)}
                className={cn(
                  "category-pill flex flex-col items-center gap-2 p-3 rounded-2xl min-w-[72px] border-2",
                  isSelected
                    ? "bg-primary border-primary text-primary-foreground shadow-lg shadow-primary/25"
                    : "bg-card border-transparent text-foreground hover:border-primary/20"
                )}
              >
                <div
                  className={cn(
                    "flex items-center justify-center w-10 h-10 rounded-xl",
                    isSelected
                      ? "bg-primary-foreground/20"
                      : "bg-muted"
                  )}
                >
                  <Icon className="h-5 w-5" />
                </div>
                <span className="text-xs font-medium truncate max-w-[60px]">
                  {categoria.nombre}
                </span>
              </button>
            );
          })}
        </div>
        <ScrollBar orientation="horizontal" className="invisible" />
      </ScrollArea>
    </div>
  );
}
EOF

# src/components/home/home-content.tsx
cat > src/components/home/home-content.tsx << 'EOF'
"use client";

import { useState } from "react";
import { Greeting } from "./greeting";
import { SearchBar } from "./search-bar";
import { CategoryFilters } from "./category-filters";
import { ShoppingCart } from "lucide-react";
import { Button } from "@/components/ui/button";
import { Badge } from "@/components/ui/badge";
import type { Categoria } from "@/lib/supabase/types";

interface HomeContentProps {
  categorias: Categoria[];
  mesaNumero?: string;
}

export function HomeContent({ categorias, mesaNumero }: HomeContentProps) {
  const [searchQuery, setSearchQuery] = useState("");
  const [selectedCategory, setSelectedCategory] = useState<string | null>(null);

  // TODO: Replace with actual cart count from state/context
  const cartItemCount = 0;

  return (
    <>
      {/* Header */}
      <header className="sticky top-0 z-50 bg-background/80 backdrop-blur-lg safe-top">
        <div className="flex items-center justify-between px-4 py-3">
          <div className="flex items-center gap-2">
            <div className="w-10 h-10 rounded-xl bg-primary flex items-center justify-center">
              <span className="text-xl">🍽️</span>
            </div>
            <span className="font-bold text-lg text-foreground">FoodMall</span>
          </div>
          <Button
            variant="outline"
            size="icon"
            className="relative h-10 w-10 rounded-xl border-0 bg-card shadow-sm"
          >
            <ShoppingCart className="h-5 w-5" />
            {cartItemCount > 0 && (
              <Badge
                className="absolute -top-1 -right-1 h-5 w-5 p-0 flex items-center justify-center text-xs"
                variant="default"
              >
                {cartItemCount}
              </Badge>
            )}
            <span className="sr-only">Ver carrito</span>
          </Button>
        </div>
      </header>

      {/* Main Content */}
      <main className="flex-1 px-4 py-4 space-y-6">
        {/* Greeting */}
        <Greeting mesaNumero={mesaNumero} />

        {/* Search Bar */}
        <SearchBar
          value={searchQuery}
          onChange={setSearchQuery}
        />

        {/* Category Filters */}
        <CategoryFilters
          categorias={categorias}
          selectedId={selectedCategory}
          onSelect={setSelectedCategory}
        />

        {/* Products Section - Placeholder */}
        <section className="space-y-4">
          <div className="flex items-center justify-between">
            <h2 className="text-lg font-semibold text-foreground">
              {selectedCategory
                ? categorias.find((c) => c.id === selectedCategory)?.nombre
                : "Todos los platos"}
            </h2>
            <span className="text-sm text-muted-foreground">
              {/* TODO: Show count */}
            </span>
          </div>

          {/* Placeholder for products grid */}
          <div className="grid grid-cols-2 gap-3">
            {[1, 2, 3, 4].map((i) => (
              <div
                key={i}
                className="bg-card rounded-2xl p-3 shadow-sm border border-border/50"
              >
                <div className="aspect-square bg-muted rounded-xl mb-3 animate-pulse" />
                <div className="space-y-2">
                  <div className="h-4 bg-muted rounded animate-pulse w-3/4" />
                  <div className="h-3 bg-muted rounded animate-pulse w-1/2" />
                  <div className="h-5 bg-muted rounded animate-pulse w-1/3" />
                </div>
              </div>
            ))}
          </div>

          <p className="text-center text-muted-foreground text-sm py-8">
            Los productos aparecerán aquí cuando se conecte la base de datos.
          </p>
        </section>
      </main>

      {/* Bottom Navigation Placeholder */}
      <nav className="sticky bottom-0 bg-card/80 backdrop-blur-lg border-t border-border/50 safe-bottom">
        <div className="flex items-center justify-around py-2">
          <Button variant="ghost" className="flex flex-col items-center gap-1 h-auto py-2">
            <div className="w-6 h-6 rounded-lg bg-primary/10 flex items-center justify-center">
              <span className="text-sm">🏠</span>
            </div>
            <span className="text-xs text-primary font-medium">Inicio</span>
          </Button>
          <Button variant="ghost" className="flex flex-col items-center gap-1 h-auto py-2">
            <div className="w-6 h-6 rounded-lg flex items-center justify-center">
              <span className="text-sm">🔍</span>
            </div>
            <span className="text-xs text-muted-foreground">Buscar</span>
          </Button>
          <Button variant="ghost" className="flex flex-col items-center gap-1 h-auto py-2">
            <div className="w-6 h-6 rounded-lg flex items-center justify-center">
              <span className="text-sm">❤️</span>
            </div>
            <span className="text-xs text-muted-foreground">Favoritos</span>
          </Button>
          <Button variant="ghost" className="flex flex-col items-center gap-1 h-auto py-2">
            <div className="w-6 h-6 rounded-lg flex items-center justify-center">
              <span className="text-sm">🛒</span>
            </div>
            <span className="text-xs text-muted-foreground">Carrito</span>
          </Button>
        </div>
      </nav>
    </>
  );
}
EOF

# ============================================
# Archivos de src/components/ui
# ============================================
echo "📄 Creando componentes UI..."

# src/components/ui/button.tsx
cat > src/components/ui/button.tsx << 'EOF'
import * as React from "react"
import { cva, type VariantProps } from "class-variance-authority"
import { Slot } from "radix-ui"

import { cn } from "@/lib/utils"

const buttonVariants = cva(
  "inline-flex items-center justify-center gap-2 whitespace-nowrap rounded-md text-sm font-medium transition-all disabled:pointer-events-none disabled:opacity-50 [&_svg]:pointer-events-none [&_svg:not([class*='size-'])]:size-4 shrink-0 [&_svg]:shrink-0 outline-none focus-visible:border-ring focus-visible:ring-ring/50 focus-visible:ring-[3px] aria-invalid:ring-destructive/20 dark:aria-invalid:ring-destructive/40 aria-invalid:border-destructive",
  {
    variants: {
      variant: {
        default: "bg-primary text-primary-foreground hover:bg-primary/90",
        destructive:
          "bg-destructive text-white hover:bg-destructive/90 focus-visible:ring-destructive/20 dark:focus-visible:ring-destructive/40 dark:bg-destructive/60",
        outline:
          "border bg-background shadow-xs hover:bg-accent hover:text-accent-foreground dark:bg-input/30 dark:border-input dark:hover:bg-input/50",
        secondary:
          "bg-secondary text-secondary-foreground hover:bg-secondary/80",
        ghost:
          "hover:bg-accent hover:text-accent-foreground dark:hover:bg-accent/50",
        link: "text-primary underline-offset-4 hover:underline",
      },
      size: {
        default: "h-9 px-4 py-2 has-[>svg]:px-3",
        xs: "h-6 gap-1 rounded-md px-2 text-xs has-[>svg]:px-1.5 [&_svg:not([class*='size-'])]:size-3",
        sm: "h-8 rounded-md gap-1.5 px-3 has-[>svg]:px-2.5",
        lg: "h-10 rounded-md px-6 has-[>svg]:px-4",
        icon: "size-9",
        "icon-xs": "size-6 rounded-md [&_svg:not([class*='size-'])]:size-3",
        "icon-sm": "size-8",
        "icon-lg": "size-10",
      },
    },
    defaultVariants: {
      variant: "default",
      size: "default",
    },
  }
)

function Button({
  className,
  variant = "default",
  size = "default",
  asChild = false,
  ...props
}: React.ComponentProps<"button"> &
  VariantProps<typeof buttonVariants> & {
    asChild?: boolean
  }) {
  const Comp = asChild ? Slot.Root : "button"

  return (
    <Comp
      data-slot="button"
      data-variant={variant}
      data-size={size}
      className={cn(buttonVariants({ variant, size, className }))}
      {...props}
    />
  )
}

export { Button, buttonVariants }
EOF

# src/components/ui/badge.tsx
cat > src/components/ui/badge.tsx << 'EOF'
import * as React from "react"
import { cva, type VariantProps } from "class-variance-authority"
import { Slot } from "radix-ui"

import { cn } from "@/lib/utils"

const badgeVariants = cva(
  "inline-flex items-center justify-center rounded-full border border-transparent px-2 py-0.5 text-xs font-medium w-fit whitespace-nowrap shrink-0 [&>svg]:size-3 gap-1 [&>svg]:pointer-events-none focus-visible:border-ring focus-visible:ring-ring/50 focus-visible:ring-[3px] aria-invalid:ring-destructive/20 dark:aria-invalid:ring-destructive/40 aria-invalid:border-destructive transition-[color,box-shadow] overflow-hidden",
  {
    variants: {
      variant: {
        default: "bg-primary text-primary-foreground [a&]:hover:bg-primary/90",
        secondary:
          "bg-secondary text-secondary-foreground [a&]:hover:bg-secondary/90",
        destructive:
          "bg-destructive text-white [a&]:hover:bg-destructive/90 focus-visible:ring-destructive/20 dark:focus-visible:ring-destructive/40 dark:bg-destructive/60",
        outline:
          "border-border text-foreground [a&]:hover:bg-accent [a&]:hover:text-accent-foreground",
        ghost: "[a&]:hover:bg-accent [a&]:hover:text-accent-foreground",
        link: "text-primary underline-offset-4 [a&]:hover:underline",
      },
    },
    defaultVariants: {
      variant: "default",
    },
  }
)

function Badge({
  className,
  variant = "default",
  asChild = false,
  ...props
}: React.ComponentProps<"span"> &
  VariantProps<typeof badgeVariants> & { asChild?: boolean }) {
  const Comp = asChild ? Slot.Root : "span"

  return (
    <Comp
      data-slot="badge"
      data-variant={variant}
      className={cn(badgeVariants({ variant }), className)}
      {...props}
    />
  )
}

export { Badge, badgeVariants }
EOF

# src/components/ui/input.tsx
cat > src/components/ui/input.tsx << 'EOF'
import * as React from "react"

import { cn } from "@/lib/utils"

function Input({ className, type, ...props }: React.ComponentProps<"input">) {
  return (
    <input
      type={type}
      data-slot="input"
      className={cn(
        "file:text-foreground placeholder:text-muted-foreground selection:bg-primary selection:text-primary-foreground dark:bg-input/30 border-input h-9 w-full min-w-0 rounded-md border bg-transparent px-3 py-1 text-base shadow-xs transition-[color,box-shadow] outline-none file:inline-flex file:h-7 file:border-0 file:bg-transparent file:text-sm file:font-medium disabled:pointer-events-none disabled:cursor-not-allowed disabled:opacity-50 md:text-sm",
        "focus-visible:border-ring focus-visible:ring-ring/50 focus-visible:ring-[3px]",
        "aria-invalid:ring-destructive/20 dark:aria-invalid:ring-destructive/40 aria-invalid:border-destructive",
        className
      )}
      {...props}
    />
  )
}

export { Input }
EOF

# src/components/ui/card.tsx
cat > src/components/ui/card.tsx << 'EOF'
import * as React from "react"

import { cn } from "@/lib/utils"

function Card({ className, ...props }: React.ComponentProps<"div">) {
  return (
    <div
      data-slot="card"
      className={cn(
        "bg-card text-card-foreground flex flex-col gap-6 rounded-xl border py-6 shadow-sm",
        className
      )}
      {...props}
    />
  )
}

function CardHeader({ className, ...props }: React.ComponentProps<"div">) {
  return (
    <div
      data-slot="card-header"
      className={cn(
        "@container/card-header grid auto-rows-min grid-rows-[auto_auto] items-start gap-2 px-6 has-data-[slot=card-action]:grid-cols-[1fr_auto] [.border-b]:pb-6",
        className
      )}
      {...props}
    />
  )
}

function CardTitle({ className, ...props }: React.ComponentProps<"div">) {
  return (
    <div
      data-slot="card-title"
      className={cn("leading-none font-semibold", className)}
      {...props}
    />
  )
}

function CardDescription({ className, ...props }: React.ComponentProps<"div">) {
  return (
    <div
      data-slot="card-description"
      className={cn("text-muted-foreground text-sm", className)}
      {...props}
    />
  )
}

function CardAction({ className, ...props }: React.ComponentProps<"div">) {
  return (
    <div
      data-slot="card-action"
      className={cn(
        "col-start-2 row-span-2 row-start-1 self-start justify-self-end",
        className
      )}
      {...props}
    />
  )
}

function CardContent({ className, ...props }: React.ComponentProps<"div">) {
  return (
    <div
      data-slot="card-content"
      className={cn("px-6", className)}
      {...props}
    />
  )
}

function CardFooter({ className, ...props }: React.ComponentProps<"div">) {
  return (
    <div
      data-slot="card-footer"
      className={cn("flex items-center px-6 [.border-t]:pt-6", className)}
      {...props}
    />
  )
}

export {
  Card,
  CardHeader,
  CardFooter,
  CardTitle,
  CardAction,
  CardDescription,
  CardContent,
}
EOF

# src/components/ui/scroll-area.tsx
cat > src/components/ui/scroll-area.tsx << 'EOF'
"use client"

import * as React from "react"
import { ScrollArea as ScrollAreaPrimitive } from "radix-ui"

import { cn } from "@/lib/utils"

function ScrollArea({
  className,
  children,
  ...props
}: React.ComponentProps<typeof ScrollAreaPrimitive.Root>) {
  return (
    <ScrollAreaPrimitive.Root
      data-slot="scroll-area"
      className={cn("relative", className)}
      {...props}
    >
      <ScrollAreaPrimitive.Viewport
        data-slot="scroll-area-viewport"
        className="focus-visible:ring-ring/50 size-full rounded-[inherit] transition-[color,box-shadow] outline-none focus-visible:ring-[3px] focus-visible:outline-1"
      >
        {children}
      </ScrollAreaPrimitive.Viewport>
      <ScrollBar />
      <ScrollAreaPrimitive.Corner />
    </ScrollAreaPrimitive.Root>
  )
}

function ScrollBar({
  className,
  orientation = "vertical",
  ...props
}: React.ComponentProps<typeof ScrollAreaPrimitive.ScrollAreaScrollbar>) {
  return (
    <ScrollAreaPrimitive.ScrollAreaScrollbar
      data-slot="scroll-area-scrollbar"
      orientation={orientation}
      className={cn(
        "flex touch-none p-px transition-colors select-none",
        orientation === "vertical" &&
          "h-full w-2.5 border-l border-l-transparent",
        orientation === "horizontal" &&
          "h-2.5 flex-col border-t border-t-transparent",
        className
      )}
      {...props}
    >
      <ScrollAreaPrimitive.ScrollAreaThumb
        data-slot="scroll-area-thumb"
        className="bg-border relative flex-1 rounded-full"
      />
    </ScrollAreaPrimitive.ScrollAreaScrollbar>
  )
}

export { ScrollArea, ScrollBar }
EOF

# ============================================
# Archivos SVG en public/
# ============================================
echo "📄 Creando archivos SVG..."

# public/file.svg
cat > public/file.svg << 'EOF'
<svg fill="none" viewBox="0 0 16 16" xmlns="http://www.w3.org/2000/svg">
  <path d="M14.5 13.5V5.41a1 1 0 0 0-.3-.7L9.8.29A1 1 0 0 0 9.08 0H1.5v13.5A2.5 2.5 0 0 0 4 16h8a2.5 2.5 0 0 0 2.5-2.5m-1.5 0v-7H8v-5H3v12a1 1 0 0 0 1 1h8a1 1 0 0 0 1-1M9.5 5V2.12L12.38 5zM5.13 5h-.62v1.25h2.12V5zm-.62 3h7.12v1.25H4.5zm.62 3h-.62v1.25h7.12V11z" clip-rule="evenodd" fill="#666" fill-rule="evenodd"/>
</svg>
EOF

# public/globe.svg
cat > public/globe.svg << 'EOF'
<svg fill="none" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 16 16">
  <g clip-path="url(#a)">
    <path fill-rule="evenodd" clip-rule="evenodd" d="M10.27 14.1a6.5 6.5 0 0 0 3.67-3.45q-1.24.21-2.7.34-.31 1.83-.97 3.1M8 16A8 8 0 1 0 8 0a8 8 0 0 0 0 16m.48-1.52a7 7 0 0 1-.96 0H7.5a4 4 0 0 1-.84-1.32q-.38-.89-.63-2.08a40 40 0 0 0 3.92 0q-.25 1.2-.63 2.08a4 4 0 0 1-.84 1.31zm2.94-4.76q1.66-.15 2.95-.43a7 7 0 0 0 0-2.58q-1.3-.27-2.95-.43a18 18 0 0 1 0 3.44m-1.27-3.54a17 17 0 0 1 0 3.64 39 39 0 0 1-4.3 0 17 17 0 0 1 0-3.64 39 39 0 0 1 4.3 0m1.1-1.17q1.45.13 2.69.34a6.5 6.5 0 0 0-3.67-3.44q.66 1.26.97 3.1zm-2.68-3a4 4 0 0 1 .84 1.32q.38.89.63 2.08a40 40 0 0 0-3.92 0q.25-1.2.63-2.08a4 4 0 0 1 .84-1.31 7 7 0 0 1 .98 0zm-3.7 3a18 18 0 0 0-.97-3.1 6.5 6.5 0 0 0-3.67 3.44q1.24-.2 2.7-.34m-2.86.87a7 7 0 0 0 0 2.58q1.3.27 2.95.43a18 18 0 0 1 0-3.44q-1.66.15-2.95.43m.87 6.16a6.5 6.5 0 0 1-3.67-3.44q1.24.2 2.7.34.31 1.83.97 3.1" fill="#666"/>
  </g>
  <defs>
    <clipPath id="a">
      <path fill="#fff" d="M0 0h16v16H0z"/>
    </clipPath>
  </defs>
</svg>
EOF

# public/next.svg
cat > public/next.svg << 'EOF'
<svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 394 80">
  <path fill="#000" d="M262 0h68.5v12.7h-27.2v66.6h-13.6V12.7H262V0ZM149 0v12.7H94v20.4h44.3v12.6H94v21h55v12.6H googl80.5V0h68.7zm34.3 0h-17.8l63.8 79.4h17.9l-32-39.7 32-39.6h-17.9l-23 28.6-23-28.6zm18.3 56.7-9-11-27.1 33.7h17.8l18.3-22.7z"/>
  <path fill="#000" d="M81 79.3 17 0H0v79.3h13.6V17l50.2 62.3H81Zm252.6-.4c-1 0-1.8-.4-2.5-1s-1.1-1.6-1.1-2.6.3-1.8 1-2.5 1.6-1 2.6-1 1.8.3 2.5 1a3.4 3.4 0 0 1 .6 4.3 3.7 3.7 0 0 1-3 1.8zm23.2-33.5h6v23.3c0 2.1-.4 4-1.3 5.5a9.1 9.1 0 0 1-3.8 3.5c-1.6.8-3.5 1.3-5.7 1.3-2 0-3.7-.4-5.3-1s-2.8-1.8-3.7-3.2c-.9-1.3-1.4-3-1.4-5h6c.1.8.3 1.6.7 2.2s1 1.2 1.6 1.5c.7.4 1.5.5 2.4.5 1 0 1.8-.2 2.4-.6a4 4 0 0 0 1.6-1.8c.3-.8.5-1.8.5-3V45.5zm30.9 9.1a4.4 4.4 0 0 0-2-3.3 7.5 7.5 0 0 0-4.3-1.1c-1.3 0-2.4.2-3.3.5-.9.4-1.6 1-2 1.6a3.5 3.5 0 0 0-.3 4c.3.5.7.9 1.3 1.2l1.8 1 2 .5 3.2.8c1.3.3 2.5.7 3.7 1.2a13 13 0 0 1 3.2 1.8 8.1 8.1 0 0 1 3 6.5c0 2-.5 3.7-1.5 5.1a10 10 0 0 1-4.4 3.5c-1.8.8-4.1 1.2-6.8 1.2-2.6 0-4.9-.4-6.8-1.2-2-.8-3.4-2-4.5-3.5a10 10 0 0 1-1.7-5.6h6a5 5 0 0 0 3.5 4.6c1 .4 2.2.6 3.4.6 1.3 0 2.5-.2 3.5-.6 1-.4 1.8-1 2.4-1.7a4 4 0 0 0 .8-2.4c0-.9-.2-1.6-.7-2.2a11 11 0 0 0-2.1-1.4l-3.2-1-3.8-1c-2.8-.7-5-1.7-6.6-3.2a7.2 7.2 0 0 1-2.4-5.7 8 8 0 0 1 1.7-5 10 10 0 0 1 4.3-3.5c2-.8 4-1.2 6.4-1.2 2.3 0 4.4.4 6.2 1.2 1.8.8 3.2 2 4.3 3.4 1 1.4 1.5 3 1.5 5h-5.8z"/>
</svg>
EOF

# public/vercel.svg
cat > public/vercel.svg << 'EOF'
<svg fill="none" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1155 1000">
  <path d="m577.3 0 577.4 1000H0z" fill="#000"/>
</svg>
EOF

# public/window.svg
cat > public/window.svg << 'EOF'
<svg fill="none" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 16 16">
  <path fill-rule="evenodd" clip-rule="evenodd" d="M1.5 2.5h13v10a1 1 0 0 1-1 1h-11a1 1 0 0 1-1-1zM0 1h16v11.5a2.5 2.5 0 0 1-2.5 2.5h-11A2.5 2.5 0 0 1 0 12.5zm3.75 4.5a1.25 1.25 0 1 0 0-2.5 1.25 1.25 0 0 0 0 2.5M7.5 4.25a1.25 1.25 0 1 1-2.5 0 1.25 1.25 0 0 1 2.5 0M9.75 5.5a1.25 1.25 0 1 0 0-2.5 1.25 1.25 0 0 0 0 2.5" fill="#666"/>
</svg>
EOF

# ============================================
# Mensaje final
# ============================================
echo ""
echo "============================================"
echo "✅ Proyecto MallApp creado exitosamente!"
echo "============================================"
echo ""
echo "Pasos siguientes:"
echo ""
echo "1. Entra al directorio del proyecto:"
echo "   cd mallapp"
echo ""
echo "2. Instala las dependencias:"
echo "   npm install"
echo ""
echo "3. Configura las variables de entorno:"
echo "   cp .env.local.example .env.local"
echo "   # Edita .env.local con tus credenciales de Supabase"
echo ""
echo "4. Inicia el servidor de desarrollo:"
echo "   npm run dev"
echo ""
echo "5. Abre http://localhost:3000 en tu navegador"
echo ""
echo "============================================"
