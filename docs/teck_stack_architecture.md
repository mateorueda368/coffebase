# Arquitectura Técnica y Stack Recomendado

## 1. Stack Tecnológico (Sencillo, Rápido y Escalable)
- **Frontend:** Next.js (App Router) con TypeScript y Tailwind CSS.
- **Componentes UI:** Shadcn/UI + Lucide Icons (diseño limpio, alto contraste, ideal para lectura en exteriores/luz de día).
- **Backend & Base de Datos:** Supabase (PostgreSQL + Auth + API REST/Server Actions). Permite despliegue gratuito/económico, backups automáticos y seguridad RLS (Row Level Security).
- **Gráficos:** Recharts (ligero y responsivo para tendencias semanales/mensuales).
- **Despliegue:** Vercel (CI/CD automático desde GitHub).

## 2. Arquitectura de Estado y Lógica
- **Cálculo de Stock Actual:** Se obtiene mediante una vista SQL (`SELECT SUM(CASE WHEN movement_type = 'IN' THEN quantity_kg ELSE -quantity_kg END) AS current_stock_kg FROM warehouse_movements`) para evitar desincronización de saldos.
- **Servicio de Precio del Café:** 
  - Crear un Endpoint/Cron diario (`/api/coffee-price`) que intente obtener el precio interno de referencia en Colombia.
  - **Fallback Obligatorio:** Si el scraping o API externa falla, el sistema mantiene el último precio válido registrado y muestra un botón de edición rápida en el Dashboard para que el administrador digite el precio de la carga del día.
- **Filtros Temporales:** Implementar utilidades de fecha con `date-fns` configuradas en zona horaria `America/Bogota` para calcular exactamente:
  - Semana actual (Lunes a Domingo).
  - Quincena actual (Días 1-15 y 16-fin de mes).
  - Mes actual.

## 3. Seguridad
- Toda la aplicación está protegida detrás de un único rol de Administrador (`authenticated` user en Supabase).
- Las tablas de `financial_closures` una vez insertadas no permiten `DELETE`, garantizando la integridad del historial anual de la finca.