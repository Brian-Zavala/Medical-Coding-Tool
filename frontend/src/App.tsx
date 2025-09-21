import { Suspense } from 'react'
import { QueryClient, QueryClientProvider } from '@tanstack/react-query'

const queryClient = new QueryClient({
  defaultOptions: {
    queries: {
      staleTime: 5 * 60 * 1000,
      gcTime: 10 * 60 * 1000,
      retry: 1,
    },
  },
})

function LoadingSpinner() {
  return <div>Loading...</div>
}

function MedicalCodingDashboard() {
  return <div>Medical Coding Tool Dashboard</div>
}

export default function App() {
  return (
    <QueryClientProvider client={queryClient}>
      <Suspense fallback={<LoadingSpinner />}>
        <MedicalCodingDashboard />
      </Suspense>
    </QueryClientProvider>
  )
}