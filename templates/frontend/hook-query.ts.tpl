// TEMPLATE — React Query read hook.
// TODO: replace <Domain>, <domain>.

import { useQuery } from '@tanstack/react-query';
import { <domain>Service } from '@/core/services/<domain>-service';
import type { <Domain>Response, <Domain>ListRequest } from '@/core/types/<domain>';

export const <domain>QueryKeys = {
  all: () => ['<domain>'] as const,
  list: (params?: <Domain>ListRequest) => ['<domain>', 'list', params] as const,
  detail: (id: string) => ['<domain>', 'detail', id] as const,
};

export function useAdmin<Domain>s(params?: <Domain>ListRequest) {
  return useQuery({
    queryKey: <domain>QueryKeys.list(params),
    queryFn: () => <domain>Service.adminList(params),
    staleTime: 60_000,
  });
}

export function use<Domain>Detail(id: string, enabled = true) {
  return useQuery({
    queryKey: <domain>QueryKeys.detail(id),
    queryFn: () => <domain>Service.adminGetById(id),
    enabled: enabled && Boolean(id),
    staleTime: 60_000,
  });
}
