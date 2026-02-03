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
