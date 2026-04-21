// TEMPLATE — Zod schemas + TS types.
// TODO: replace <Domain>.

import { z } from 'zod';

// ─── Request schemas ─────────────────────────────────────

export const create<Domain>Schema = z.object({
  name: z.string().min(1, 'Wajib diisi').max(500),
  description: z.string().optional(),
  status: z.enum(['draft', 'published', 'archived']).default('draft'),
});
export type Create<Domain>Request = z.infer<typeof create<Domain>Schema>;

export const update<Domain>Schema = create<Domain>Schema.partial();
export type Update<Domain>Request = z.infer<typeof update<Domain>Schema>;

// ─── Response types (match backend DTOs) ─────────────────

export interface <Domain>Response {
  id: string;
  code: string;
  name: string;
  description?: string;
  status: 'draft' | 'published' | 'archived';
  createdAt: string;
  updatedAt: string;
}

// ─── List params ─────────────────────────────────────────

export interface <Domain>ListRequest {
  page?: number;
  limit?: number;
  search?: string;
  status?: <Domain>Response['status'];
  sort?: string;
  order?: 'asc' | 'desc';
}

// ─── RHF form usage example ──────────────────────────────
//
// const form = useForm<Create<Domain>Request>({
//   resolver: zodResolver(create<Domain>Schema),
//   defaultValues: { name: '', status: 'draft' },
// });
