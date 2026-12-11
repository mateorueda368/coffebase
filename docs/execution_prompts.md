# Plan de Ejecución por Fases: FincaTrack Café

## Protocolo Estricto de Avance
- Ejecuta UNA sola fase por interacción.
- Al finalizar cada fase, ejecuta `npm run build` y verifica que no existan errores de TypeScript o ESLint.
- Entrega un **Checklist de Verificación** al usuario y DETENTE. No avances a la siguiente fase hasta recibir confirmación explícita del usuario.

---

### FASE 1: Cimientos, Base de Datos y Autenticación
**Copia y pega este prompt para iniciar el proyecto:**

> "Lee `CLAUDE.md` y todos los archivos en `/docs/`. Vamos a ejecutar únicamente la **FASE 1: Cimientos, Base de Datos y Autenticación**.
> 
> Tus tareas exactas son:
> 1. Inicializar el proyecto con Next.js (App Router), TypeScript estricto, Tailwind CSS y Shadcn/UI. Instalar las dependencias base (`zod`, `lucide-react`, `date-fns`, `@supabase/supabase-js`, `@supabase/ssr`).
> 2. Crear el archivo de migración SQL completo (`supabase/migrations/001_initial_schema.sql`) integrando `/docs/02_DATABASE_SCHEMA.sql` más la actualización de ingreso directo de pergamino de `/docs/05_COFFEE_PRICE_AND_STOCK_LOGIC.md` y una vista SQL `v_current_warehouse_stock` que calcule el stock neto en tiempo real.
> 3. Configurar el cliente de Supabase (Server y Client) y crear la pantalla de Login (`/login`) limpia y protegida mediante Middleware para que solo el Administrador autenticado pueda acceder al sistema.
> 4. Crear el Layout principal responsivo (menú lateral en escritorio y barra inferior en móvil) con la navegación vacía hacia las 5 secciones definidas en `/docs/04_UI_UX_FLOWS.md`.
> 
> **Criterio de cierre Fase 1:** Ejecuta `npm run build`, verifica que el login y la protección de rutas funcionen, y muéstrame las instrucciones para aplicar el SQL en Supabase. DETENTE aquí y espera mi aprobación."

---

### FASE 2: Dashboard Principal y Motor de Precio del Café
**Copia y pega este prompt cuando la Fase 1 esté aprobada y probada:**

> "La Fase 1 está aprobada. Ahora ejecuta únicamente la **FASE 2: Dashboard Principal y Motor de Precio del Café** siguiendo `/docs/01_PRODUCT_REQUIREMENTS.md`, `/docs/04_UI_UX_FLOWS.md` y `/docs/05_COFFEE_PRICE_AND_STOCK_LOGIC.md`.
> 
> Tus tareas exactas son:
> 1. Implementar `src/lib/coffee-price.ts` con la lógica de valorización (`Carga 125 kg -> Kilo`) y el servicio de sincronización en cascada (`/api/coffee-price/sync`) con fallback seguro al último precio en base de datos.
> 2. Crear la Server Action para actualización manual rápida ('Override') del precio de la carga de café desde el Dashboard.
> 3. Construir el Dashboard Principal (`/`) con las 4 tarjetas KPI en tiempo real:
>    - Precio Interno del Café (Carga y Kilo) + botón de edición rápida.
>    - Café Cereza Recolectado Hoy (kg).
>    - Stock Actual en Bodega (kg pergamino seco).
>    - Valorización Total de Bodega (`Kilos * Precio/kg` en COP).
> 4. Implementar el selector de filtro temporal (`Semana`, `Quincena`, `Mes`) usando zona horaria `America/Bogota` con un gráfico de barras comparativo (Kilos recolectados vs. Gastos de recolecta) usando Recharts.
> 
> **Criterio de cierre Fase 2:** Verifica que al cambiar manualmente el precio del café se recalcule instantáneamente el valor de la bodega, ejecuta `npm run build` sin errores y DETENTE esperando mi aprobación."

---

### FASE 3: Operación Diaria (Recolectores, Pesaje, Despulpado 5:1) y Bodega
**Copia y pega este prompt cuando la Fase 2 esté aprobada y probada:**

> "La Fase 2 está aprobada. Ahora ejecuta únicamente la **FASE 3: Operación Diaria y Bodega en Tiempo Real** siguiendo `/docs/01_PRODUCT_REQUIREMENTS.md` y `/docs/05_COFFEE_PRICE_AND_STOCK_LOGIC.md`.
> 
> Tus tareas exactas son:
> 1. **Módulo Recolectores (`/recolectores`):** Crear CRUD completo (Crear, Editar, Activar/Desactivar) con validaciones Zod.
> 2. **Módulo Operación Día (`/operacion`):**
>    - *Pestaña Recolección:* Formulario rápido para registrar pesajes (Fecha, Recolector, Kilos cereza, Tarifa por kg), cálculo automático del costo de mano de obra y listado de pesajes del día con opción de editar/eliminar mientras no estén despulpados.
>    - *Pestaña Despulpado (Conversión 5:1):* Agrupar los kilos cereza pendientes, calcular automáticamente el 20% (`kilos * 0.20`), permitir ajustar el peso real final de pergamino seco y al confirmar, sumar automáticamente ese kilaje a bodega (`BATCH_PRODUCTION`).
> 3. **Módulo Bodega (`/bodega`):**
>    - Botón y modal para **Ingreso Directo de Pergamino Seco** (`DIRECT_PARCHMENT_ENTRY`) para sumar kilos ya secos directamente al stock.
>    - Botón y modal para **Registrar Venta / Salida** (`SALE`) que descuente kilos del stock, valide que no se venda más de lo que hay en bodega y registre el ingreso real en dinero.
>    - Tabla Kardex con historial completo de entradas (`+`) y salidas (`-`) filtrable por Semana, Quincena y Mes.
> 
> **Criterio de cierre Fase 3:** Prueba el flujo completo (pesar -> despulpar -> sumar a bodega, ingreso directo a bodega y venta descontando stock), ejecuta `npm run build` y DETENTE esperando mi aprobación."

---

### FASE 4: Cierres Financieros (Mensual / Anual), Historial y PWA Producción
**Copia y pega este prompt cuando la Fase 3 esté aprobada y probada:**

> "La Fase 3 está aprobada. Ahora ejecuta la **FASE 4: Cierres Financieros, Historial y Preparación para Producción**.
> 
> Tus tareas exactas son:
> 1. **Módulo Cierres e Historial (`/cierres`):**
>    - *Cierre Mensual:* Consolidar automáticamente del mes seleccionado: total kg cereza, total kg pergamino producidos, total kg vendidos, ingresos por ventas, gastos totales de recolección y campo opcional para otros gastos operativos. Permitir guardar observaciones del mes y bloquear el cierre.
>    - *Cierre Anual e Historial:* Vista consolidada por año con comparativa histórica y campo de observaciones anuales persistentes.
> 2. **Configuración PWA (Progressive Web App):** Configurar `manifest.json`, iconos y caché básico para que la aplicación se pueda instalar como app nativa en el celular/tablet del administrador en la finca.
> 3. **Auditoría Final de Producción:** Revisar todas las consultas a Supabase, políticas RLS (Row Level Security), manejo de errores en formularios, formatos de moneda COP y zonas horarias `America/Bogota`.
> 
> **Criterio de cierre Fase 4:** Ejecuta `npm run build`, entrega el checklist final de variables de entorno (`.env.local`) y pasos de despliegue en Vercel. Proyecto listo para producción."