// TEMPLATE — React Query mutation hooks.
// TODO: replace <Domain>, <domain>.

import { useMutation, useQueryClient } from '@tanstack/react-query';
import { <domain>Service } from '@/core/services/<domain>-service';
import { <domain>QueryKeys } from './use-<domain>';
import type {
  Create<Domain>Request,
  Update<Domain>Request,
  <Domain>Response,
} from '@/core/types/<domain>';

export function useCreate<Domain>() {
  const qc = useQueryClient();
  return useMutation({
    mutationFn: (data: Create<Domain>Request) => <domain>Service.adminCreate(data),
    onSuccess: () => {
      qc.invalidateQueries({ queryKey: <domain>QueryKeys.all() });
    },
  });
}

export function useUpdate<Domain>() {
  const qc = useQueryClient();
  return useMutation({
    mutationFn: ({ id, data }: { id: string; data: Update<Domain>Request }) =>
      <domain>Service.adminUpdate(id, data),
    onSuccess: (_, { id }) => {
      qc.invalidateQueries({ queryKey: <domain>QueryKeys.all() });
      qc.invalidateQueries({ queryKey: <domain>QueryKeys.detail(id) });
    },
  });
}

export function useDelete<Domain>() {
  const qc = useQueryClient();
  return useMutation({
    mutationFn: (id: string) => <domain>Service.adminDelete(id),
    onSuccess: () => {
      qc.invalidateQueries({ queryKey: <domain>QueryKeys.all() });
    },
  });
}
