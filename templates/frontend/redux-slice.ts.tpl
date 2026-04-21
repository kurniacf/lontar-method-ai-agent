// TEMPLATE — Redux Toolkit slice (ONLY for global client state; use TanStack for server data).
// TODO: replace <Name>.

import { createSlice, PayloadAction, createAsyncThunk } from '@reduxjs/toolkit';
import type { RootState } from '@/store';

interface <Name>State {
  value: string;
  isLoading: boolean;
  error: string | null;
}

const initialState: <Name>State = {
  value: '',
  isLoading: false,
  error: null,
};

// Example async thunk
export const fetch<Name>Thunk = createAsyncThunk<
  string,             // returned payload
  void,               // arg
  { rejectValue: string }
>('<name>/fetch', async (_, { rejectWithValue }) => {
  try {
    // const res = await service.fetch();
    // return res.data.value;
    return '';
  } catch (err: any) {
    return rejectWithValue(err?.message ?? 'Failed');
  }
});

const <name>Slice = createSlice({
  name: '<name>',
  initialState,
  reducers: {
    set<Name>Value(state, action: PayloadAction<string>) {
      state.value = action.payload;
    },
    reset<Name>(state) {
      state.value = '';
      state.error = null;
    },
  },
  extraReducers: (builder) => {
    builder
      .addCase(fetch<Name>Thunk.pending, (state) => {
        state.isLoading = true;
        state.error = null;
      })
      .addCase(fetch<Name>Thunk.fulfilled, (state, action) => {
        state.isLoading = false;
        state.value = action.payload;
      })
      .addCase(fetch<Name>Thunk.rejected, (state, action) => {
        state.isLoading = false;
        state.error = action.payload ?? 'Failed';
      });
  },
});

export const { set<Name>Value, reset<Name> } = <name>Slice.actions;
export default <name>Slice.reducer;

// Selectors
export const select<Name>Value = (state: RootState) => state.<name>.value;
export const select<Name>IsLoading = (state: RootState) => state.<name>.isLoading;
