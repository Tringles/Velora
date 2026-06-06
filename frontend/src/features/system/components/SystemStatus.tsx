import type { HealthResponse } from "../types/health";

type SystemStatusProps = {
  health: HealthResponse;
};

export function SystemStatus({ health }: SystemStatusProps) {
  return (
    <section className="status-panel" aria-label="System status">
      <p className="status-label">Velora workspace</p>
      <h1 className="status-title">System status</h1>
      <div className="status-grid">
        <div className="status-item">
          <span>Status</span>
          <strong>{health.status}</strong>
        </div>
        <div className="status-item">
          <span>Service</span>
          <strong>{health.service}</strong>
        </div>
        <div className="status-item">
          <span>Version</span>
          <strong>{health.version}</strong>
        </div>
      </div>
    </section>
  );
}
