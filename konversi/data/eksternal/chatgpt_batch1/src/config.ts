export const settings = {
  appName: "portal-service",
  environment: "development",
  port: 3000,
  logLevel: "debug",
  locale: "id-ID",
  retryCount: 3,
  requestTimeout: 15000,
  cacheEnabled: true,
  contact: {
    name: "Tara Anindya",
    email: "tara.anindya.uji@hotmail.com"
  },
  flags: {
    audit: true,
    export: false
  },
  paths: {
    health: "/health",
    metrics: "/metrics"
  },
  buildNumber: 42
};
