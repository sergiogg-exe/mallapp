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
