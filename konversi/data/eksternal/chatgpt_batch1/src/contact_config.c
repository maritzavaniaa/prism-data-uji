#include <stdio.h>

struct ContactConfig {
    char *name;
    char *email;
    int retries;
};

int main(void) {
    struct ContactConfig config = {
        "Rafi",
        "rafi.pratama.uji@gmail.com",
        3
    };

    printf("%s\n", config.name);
    return 0;
}
