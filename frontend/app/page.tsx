import { getSystemHealth } from "@/features/system/api/health";
import { SystemStatus } from "@/features/system/components/SystemStatus";

export default async function Home() {
  const health = await getSystemHealth();

  return (
    <main>
      <div className="shell">
        <SystemStatus health={health} />
      </div>
    </main>
  );
}
