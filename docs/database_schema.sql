-- Esquema relacional diseñado para PostgreSQL (Supabase / Neon / Local)

-- 1. Configuración y Precio del Café
CREATE TABLE coffee_price_history (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    recorded_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    price_per_carga_cop DECIMAL(12, 2) NOT NULL, -- Ej: 2450000.00 (Carga 125kg)
    price_per_kg_cop DECIMAL(10, 2) GENERATED ALWAYS AS (price_per_carga_cop / 125.0) STORED,
    source VARCHAR(50) DEFAULT 'MANUAL' -- 'API_FNC' o 'MANUAL'
);

-- 2. Recolectores (Trabajadores)
CREATE TABLE harvesters (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    full_name VARCHAR(120) NOT NULL,
    document_id VARCHAR(30) UNIQUE,
    phone VARCHAR(20),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 3. Registro Diario de Recolección (Café Cereza / Pulpa)
CREATE TABLE daily_harvests (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    harvest_date DATE NOT NULL DEFAULT CURRENT_DATE,
    harvester_id UUID REFERENCES harvesters(id) ON DELETE RESTRICT,
    cherry_kg DECIMAL(10, 2) NOT NULL CHECK (cherry_kg > 0),
    rate_per_kg_cop DECIMAL(10, 2) NOT NULL, -- Pago al recolector por kg
    total_labor_cost_cop DECIMAL(12, 2) GENERATED ALWAYS AS (cherry_kg * rate_per_kg_cop) STORED,
    batch_id UUID NULL, -- Se vincula cuando se despulpa
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 4. Lotes de Despulpado / Beneficio (Conversión 5:1)
CREATE TABLE processing_batches (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    process_date DATE NOT NULL DEFAULT CURRENT_DATE,
    total_cherry_kg DECIMAL(10, 2) NOT NULL,
    conversion_factor DECIMAL(4, 3) DEFAULT 0.200, -- 20% por defecto (relación 5:1)
    parchment_kg DECIMAL(10, 2) NOT NULL, -- Café pergamino obtenido
    status VARCHAR(20) DEFAULT 'COMPLETED', -- 'IN_PROGRESS', 'COMPLETED'
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- 5. Movimientos de Bodega (Kardex en Tiempo Real)
CREATE TABLE warehouse_movements (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    movement_date TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    movement_type VARCHAR(10) NOT NULL CHECK (movement_type IN ('IN', 'OUT')),
    reason VARCHAR(50) NOT NULL, -- 'BATCH_PRODUCTION', 'SALE', 'ADJUSTMENT'
    quantity_kg DECIMAL(10, 2) NOT NULL CHECK (quantity_kg > 0),
    unit_price_cop DECIMAL(10, 2), -- Aplica especialmente en ventas ('OUT')
    total_value_cop DECIMAL(12, 2),
    reference_id UUID, -- ID del batch o de la venta
    notes TEXT
);

-- 6. Cierres Mensuales y Anuales
CREATE TABLE financial_closures (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    period_type VARCHAR(10) NOT NULL CHECK (period_type IN ('MONTHLY', 'ANNUAL')),
    year INT NOT NULL,
    month INT, -- NULL si es cierre ANNUAL
    total_cherry_kg DECIMAL(12, 2) NOT NULL,
    total_parchment_kg DECIMAL(12, 2) NOT NULL,
    total_sold_kg DECIMAL(12, 2) NOT NULL,
    total_revenue_cop DECIMAL(14, 2) NOT NULL, -- Ingresos por ventas
    total_harvest_expense_cop DECIMAL(14, 2) NOT NULL, -- Gastos de recolecta
    other_expenses_cop DECIMAL(14, 2) DEFAULT 0, -- Fertilizantes, insumos, etc.
    net_profit_cop DECIMAL(14, 2) GENERATED ALWAYS AS (total_revenue_cop - (total_harvest_expense_cop + other_expenses_cop)) STORED,
    observations TEXT,
    closed_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    UNIQUE(period_type, year, month)
);