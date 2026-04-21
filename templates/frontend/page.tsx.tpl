// TEMPLATE — page.tsx (member / public)
// TODO: replace <Domain>, <domain>, page-specific content.

'use client';

import { useState } from 'react';
import { Card } from '@/shared/components/ui';
import { useTranslations } from '@/core/hooks';
import { use<Domain>Detail } from '@/core/hooks/use-<domain>';

interface <Domain>PageProps {
  params: { id: string };
}

export default function <Domain>Page({ params }: <Domain>PageProps) {
  const { t } = useTranslations();
  const { data, isLoading, isError } = use<Domain>Detail(params.id);

  if (isLoading) {
    return <SkeletonView />;
  }

  if (isError || !data) {
    return (
      <Card className="p-6 text-center">
        <p className="text-muted-foreground">{t('common.loading_failed')}</p>
      </Card>
    );
  }

  return (
    <div className="space-y-6">
      <h1 className="text-2xl font-semibold">{data.data.name}</h1>
      {/* TODO: render domain fields */}
    </div>
  );
}

function SkeletonView() {
  return <div className="h-64 animate-pulse rounded-xl bg-muted" />;
}
