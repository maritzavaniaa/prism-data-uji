struct ServiceConfig {
    let name: String
    let environment: String
    let contact: String
    let enabled: Bool
    let retries: Int
}

let config = ServiceConfig(
    name: "report-service",
    environment: "staging",
    contact: "0812 555 8426",
    enabled: true,
    retries: 3
)

print(config.name)
