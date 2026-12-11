# Lógica de Negocio: Precio del Café en Colombia e Ingreso Directo a Bodega

## 1. Actualización al Esquema de Base de Datos (Ingreso Directo)
Para soportar el ingreso directo de café pergamino seco sin pasar por recolección previa, la tabla `warehouse_movements` acepta la razón `'DIRECT_PARCHMENT_ENTRY'`.

```sql
-- Actualización de restricción en warehouse_movements
ALTER TABLE warehouse_movements 
DROP CONSTRAINT IF EXISTS warehouse_movements_reason_check;

ALTER TABLE warehouse_movements 
ADD CONSTRAINT warehouse_movements_reason_check 
CHECK (reason IN ('BATCH_PRODUCTION', 'DIRECT_PARCHMENT_ENTRY', 'SALE', 'ADJUSTMENT'));