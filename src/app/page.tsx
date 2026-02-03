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
