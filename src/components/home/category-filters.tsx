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
