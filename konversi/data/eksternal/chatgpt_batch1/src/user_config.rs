struct UserConfig {
    display_name: String,
    email: String,
    retries: u8,
}

impl UserConfig {
    fn is_valid(&self) -> bool {
        !self.display_name.is_empty()
            && self.retries > 0
    }
}

fn main() {
    let user = UserConfig {
        display_name: String::from("Dara"),
        email: String::from("dara.nirmala.uji@gmail.com"),
        retries: 3,
    };
    println!("{}", user.is_valid());
}
