# Flujos de Interfaz (UI/UX)

## Principios de Diseño
- **Cero fricción:** Máximo 2 clics para registrar un pesaje de recolección.
- **Formato de Moneda y Peso:** Siempre formatear dinero en pesos colombianos (`$ 2.450.000 COP`) y pesos con dos decimales (`125,50 kg`).
- **Paleta de Colores:** Tonos tierra/café oscuros para navegación, verde esmeralda para entradas/ganancias, terracota/rojo suave para salidas/gastos, fondo claro (`#F8FAFC`) para fácil lectura bajo luz solar.

## Estructura de Navegación (Menú Lateral / Barra Inferior en Móvil)
1. **Inicio (Dashboard)**
2. **Operación Día (Recolecta y Despulpado)**
3. **Bodega (Stock y Ventas)**
4. **Recolectores (Personal)**
5. **Cierres e Historial (Mes / Año)**

## Detalle de Pantallas

### 1. Dashboard
- **Fila 1 (4 Tarjetas KPI):**
  - *Precio Café Hoy:* `$ 2.450.000 / carga` (`$ 19.600 / kg`) + ícono de lápiz para editar rápido.
  - *Recolectado Hoy:* `480,00 kg` (Cereza).
  - *En Bodega:* `1.240,00 kg` (Pergamino Seco).
  - *Valor en Bodega:* `$ 24.304.000 COP` (Resaltado como métrica principal).
- **Fila 2:** Selector rápido de filtro (`Semana` | `Quincena` | `Mes`) que actualiza un gráfico de barras (Kilos recolectados vs. Gastos de recolecta) y una tabla resumen del periodo.

### 2. Operación Día
- **Pestaña A: Registrar Recolección:**
  - Selector de Recolector (con buscador rápido).
  - Input numérico grande: `Kilos recolectados (Cereza)`.
  - Input numérico prellenado con la última tarifa usada: `Pago por Kilo ($ COP)`.
  - Botón grande: `Guardar Pesaje`.
  - Lista inferior con los pesajes registrados hoy (con opción de editar/eliminar si hubo error de digitación antes del despulpado).
- **Pestaña B: Despulpado / Conversión a Pergamino:**
  - Muestra el total de kilos cereza pendientes por despulpar (ej. `500 kg`).
  - Muestra el cálculo automático 5:1 (`500 kg * 0.20 = 100 kg pergamino`).
  - Permite ajustar los kilos reales obtenidos si hubo variación.
  - Botón: `Enviar a Bodega (+100 kg)`.

### 3. Bodega
- Muestra saldo actual en kilos y su valor en pesos.
- Botón primario: `Registrar Salida / Venta de Café` (Abre modal: Kilos vendidos, Precio venta por kg/carga, Comprador/Cooperativa, Notas).
- Tabla de Kardex filtrable por Semana, Quincena o Mes mostrando cada entrada (`+`) y salida (`-`).

### 4. Cierres e Historial
- **Vista Mensual:** Selector de Mes/Año. Muestra resumen automático de kilos, ingresos, gastos de recolecta y utilidad. Incluye caja de texto para `Observaciones del mes` y botón `Cerrar Mes`.
- **Vista Anual:** Tabla histórica con todos los años cerrados, totales consolidados y sus respectivas observaciones anuales para consulta histórica de la finca.