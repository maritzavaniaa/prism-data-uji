namespace Internal.Configuration
{
    public class ContactConfig
    {
        public string Name { get; set; } = "Nanda";
        public string Email { get; set; } = "nanda.putri.uji@icloud.com";
        public string Phone { get; set; } = "0812 555 6701";
        public bool Enabled { get; set; } = true;
        public int RetryLimit { get; set; } = 3;
        public int TimeoutSeconds { get; set; } = 30;
    }
}
