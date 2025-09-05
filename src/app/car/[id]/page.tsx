import { sportsCarData } from '@/data/cars';
import CarPageClient from './CarPageClient';

interface CarPageProps {
  params: { id: string };
}

// Generate static params for all car IDs
export async function generateStaticParams() {
  return sportsCarData.map((car) => ({
    id: car.id,
  }));
}

export default function CarPage({ params }: CarPageProps) {
  return <CarPageClient params={params} />;
}