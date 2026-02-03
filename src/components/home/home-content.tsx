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
