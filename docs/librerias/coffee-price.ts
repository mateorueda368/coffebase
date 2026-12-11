// lib/coffee-price.ts
import { z } from 'zod';

const PriceSchema = z.number().min(1000000).max(8000000);

export function calculateWarehouseValuation(stockKg: number, pricePerCargaCop: number) {
    const pricePerKg = pricePerCargaCop / 125;
    const totalValueCop = stockKg * pricePerKg;

    return {
        pricePerCargaCop: Math.round(pricePerCargaCop),
        pricePerKgCop: Math.round(pricePerKg * 100) / 100,
        totalValueCop: Math.round(totalValueCop),
    };
}

export async function fetchColombiaCoffeePrice(): Promise<{ price: number; source: 'AUTO_FNC' } | null> {
    try {
        // El agente implementará aquí el fetch al portal oficial de la FNC o fuente configurada
        // con timeout de 5000ms para no bloquear la UI.
        const controller = new AbortController();
        const timeoutId = setTimeout(() => controller.abort(), 5000);

        // Ejemplo de estructura de extracción segura:
        // const response = await fetch(process.env.FNC_PRICE_URL!, { signal: controller.signal });
        // ... lógica de parsing del valor de la carga ...
        clearTimeout(timeoutId);

        const extractedPrice = 0; // Reemplazar con valor parseado
        const validPrice = PriceSchema.parse(extractedPrice);

        return { price: validPrice, source: 'AUTO_FNC' };
    } catch (error) {
        console.error('[CoffeePriceSync] Fallo obtención automática, usando último precio en BD:', error);
        return null;
    }
}