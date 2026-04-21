// TEMPLATE — component.tsx (shadcn-style, CVA-based)
// TODO: replace <Name>, variant props.

import * as React from 'react';
import { cva, type VariantProps } from 'class-variance-authority';
import { cn } from '@/core/utils/cn';

const <name>Variants = cva(
  'inline-flex items-center justify-center rounded-md font-medium transition-colors focus-visible:outline-none focus-visible:ring-2 focus-visible:ring-ring',
  {
    variants: {
      variant: {
        default: 'bg-primary text-primary-foreground hover:bg-primary/90',
        outline: 'border border-input bg-background hover:bg-accent hover:text-accent-foreground',
      },
      size: {
        default: 'h-10 px-4 py-2 text-sm',
        sm: 'h-9 px-3 text-sm',
        lg: 'h-11 px-6 text-base',
      },
    },
    defaultVariants: { variant: 'default', size: 'default' },
  }
);

export interface <Name>Props
  extends React.HTMLAttributes<HTMLDivElement>,
    VariantProps<typeof <name>Variants> {
  // TODO: domain props
}

export const <Name> = React.forwardRef<HTMLDivElement, <Name>Props>(
  ({ className, variant, size, ...props }, ref) => (
    <div ref={ref} className={cn(<name>Variants({ variant, size }), className)} {...props} />
  )
);
<Name>.displayName = '<Name>';
