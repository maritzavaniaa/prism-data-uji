data class NotificationConfig(
    val senderName: String,
    val senderEmail: String,
    val enabled: Boolean,
    val retryLimit: Int
)

fun main() {
    val config = NotificationConfig(
        senderName = "Vina",
        senderEmail = "vina.ardiani.uji@outlook.com",
        enabled = true,
        retryLimit = 3
    )
    println(config.enabled)
}
