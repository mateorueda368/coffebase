# PRD: Sistema de Gestión Cafetera (FincaTrack Café)

## 1. Objetivo del Proyecto
Desarrollar una aplicación web progresiva (PWA), sencilla, rápida y lista para producción, diseñada para el administrador de una finca cafetera en Colombia. El sistema permite controlar la recolección diaria, la conversión a café pergamino seco, el inventario en bodega valorizado en tiempo real y los cierres financieros mensuales y anuales.

## 2. Perfil de Usuario
- **Administrador Único:** Operador en finca. Interfaz limpia, botones grandes, formularios rápidos pensados para uso en tablet, celular o computador portátil. Autenticación segura (Email/Password o PIN rápido).

## 3. Módulos y Reglas de Negocio

### A. Dashboard Principal (Tiempo Real)
Debe mostrar 4 indicadores principales (KPIs) en la parte superior:
1. **Precio Interno del Café (Colombia):** Valor por Carga (125 kg) y valor calculado por Kilogramo de Café Pergamino Seco (COP). Debe permitir actualización automática mediante fuente externa o edición manual rápida ("Override manual") en caso de pérdida de conexión.
2. **Recolección del Día:** Total de kilos de café cereza (en pulpa) recolectados en la fecha actual.
3. **Inventario Actual en Bodega:** Total de kilos de café pergamino seco disponibles actualmente en stock.
4. **Valorización de Bodega (Dinero en Stock):** Cálculo en tiempo real: `Kilos en Bodega * (Precio Carga FNC / 125)`.

### B. Operación Diaria (Recolección y Despulpado)
1. **Gestión de Recolectores:** CRUD simple (Nombre completo, Cédula/Apodo, Teléfono, Estado: Activo/Inactivo).
2. **Registro de Recolección (Pesaje):**
   - Seleccionar fecha (por defecto hoy), recolector, kilos recolectados (cereza) y tarifa pagada por kilo recolectado (COP).
   - **Cálculo Automático de Gasto:** `Kilos recolectados * Tarifa por kilo` se registra automáticamente como costo de mano de obra del día.
3. **Proceso de Beneficio / Despulpado (Conversión 5:1):**
   - Regla estándar: Por cada **100 kg de café cereza**, se proyectan **20 kg de café pergamino seco** (Factor `0.20`).
   - El administrador puede cerrar el lote del día confirmando el rendimiento teórico (`Kilos cereza * 0.20`) o ingresando el peso real final tras secado.
   - Al confirmar el lote, los kilos de pergamino seco se **suman** automáticamente al inventario de bodega.

### C. Bodega (Stock en Tiempo Real)
- Funciona como un Kardex (libro mayor de inventario).
- **Entradas (+):** Provenientes de los lotes de despulpado/secado cerrados.
- **Salidas (-):** Ventas de café a cooperativas/compradores, mermas o muestras. Al registrar una venta, se descuenta el stock, se registra el precio real de venta y se calcula el ingreso de dinero.
- **Filtros de Producción:** Visualización de producción y movimientos filtrables por: **Hoy, Semana, Quincena, Mes y Rango Personalizado**.

### D. Cierres Mensuales y Anuales (Contabilidad e Historial)
- **Cierre Mensual:** Consolida total de kilos cereza recolectados, total de kilos pergamino producidos, kilos vendidos, ingresos por ventas, gastos totales de recolección (pago a recolectores + otros gastos operativos opcionales) y utilidad neta del mes.
- **Cierre Anual e Historial:** Vista comparativa año a año con campo de **Observaciones** (ej. "Fenómeno del Niño afectó cosecha de mitaca", "Renovación de cafetales lote 2"). Una vez cerrado un mes/año, los datos quedan bloqueados como registro histórico inmutable (solo editable mediante nota de ajuste).