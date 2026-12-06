export type ViewName = 'home' | 'shop' | 'orders' | 'inventory';
export interface Product { id: string; sku: string; name: string; priceCents: number; active: boolean; brand: string; styleCode: string; colorway: string; description: string; imageUrl: string; }
export interface ProductPresentation { accent: string; index: string; edition: string; kicker: string; heroLeft: string; heroRight: string; eyebrow: string; }
export interface InventoryItem { sku: string; availableQuantity: number; reservedQuantity: number; }
export interface Order { id: string; customerEmail: string; status: string; totalCents: number; createdAt: string; updatedAt: string; items: {sku: string; quantity: number; unitPriceCents: number}[]; }
export interface TimelineEvent { at: string; name: string; detail: string; service: string; }
