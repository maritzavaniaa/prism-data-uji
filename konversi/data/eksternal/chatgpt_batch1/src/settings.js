const config = {
  app: "helpdesk",
  environment: "test",
  port: 8081,
  contact: {
    name: "Reno Mahesa",
    email: "reno.mahesa.uji@gmail.com",
    phone: "0813-555-2468"
  },
  logging: {
    level: "info",
    json: true
  },
  limits: {
    retries: 4,
    pageSize: 25
  },
  flags: {
    notifications: true,
    export: false
  }
};

module.exports = config;
