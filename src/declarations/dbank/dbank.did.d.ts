import type { Principal } from '@dfinity/principal';
export interface _SERVICE {
  'CheckBalance' : () => Promise<number>,
  'Compound' : () => Promise<undefined>,
  'CutDown' : (arg_0: number) => Promise<undefined>,
  'topUp' : (arg_0: number) => Promise<undefined>,
}
