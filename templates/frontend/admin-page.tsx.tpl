// TEMPLATE — admin-page.tsx
// TODO: replace <Domain>, <domain>. Admin pages stay English.

'use client';

import { useState } from 'react';
import { Button, DataTable, Input, ConfirmDialog } from '@/shared/components/ui';
import { useDebounce } from '@/core/hooks/use-debounce';
import {
  useAdmin<Domain>s,
  useDelete<Domain>,
} from '@/core/hooks/use-<domain>';
import { toast } from 'sonner';
import type { ColumnDef } from '@/shared/components/ui';
import type { <Domain>Response } from '@/core/types/<domain>';

export default function Admin<Domain>Page() {
  const [search, setSearch] = useState('');
  const debouncedSearch = useDebounce(search, 500);
  const [page, setPage] = useState(1);

  const { data, isLoading } = useAdmin<Domain>s({
    page,
    limit: 10,
    search: debouncedSearch,
  });

  const del = useDelete<Domain>();

  const columns: ColumnDef<<Domain>Response>[] = [
    { accessorKey: 'code', header: 'Code' },
    { accessorKey: 'name', header: 'Name' },
    { accessorKey: 'status', header: 'Status' },
    {
      id: 'actions',
      header: 'Actions',
      cell: ({ row }) => (
        <ConfirmDialog
          title="Delete?"
          description="This cannot be undone."
          variant="destructive"
          onConfirm={async () => {
            try {
              await del.mutateAsync(row.original.id);
              toast.success('Deleted');
            } catch (err: any) {
              toast.error(err?.response?.data?.message ?? 'Failed');
            }
          }}
        >
          <Button variant="destructive" size="sm">Delete</Button>
        </ConfirmDialog>
      ),
    },
  ];

  return (
    <div className="space-y-4">
      <div className="flex items-center justify-between">
        <h1 className="text-2xl font-semibold"><Domain>s</h1>
        <Input placeholder="Search..." value={search} onChange={e => setSearch(e.target.value)} className="max-w-sm" />
      </div>

      <DataTable
        columns={columns}
        data={data?.data ?? []}
        isLoading={isLoading}
        pagination={{
          page,
          totalPages: data?.meta?.totalPages ?? 1,
          onPageChange: setPage,
        }}
      />
    </div>
  );
}
