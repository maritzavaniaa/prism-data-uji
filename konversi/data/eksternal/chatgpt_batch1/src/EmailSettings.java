package internal.config;

public class EmailSettings {
    private String host = "mail.internal";
    private int port = 587;
    private boolean tls = true;
    private String sender = "Portal Sistem";
    private String replyTo = "bima.hartono.uji@yahoo.com";
    private int timeoutSeconds = 20;
    private int maxRetries = 3;

    public String getHost() {
        return host;
    }

    public int getPort() {
        return port;
    }
}
