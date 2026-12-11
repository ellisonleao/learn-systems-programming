use std::env;
use std::fs;

fn count_words(text: &str) -> usize {
    text.split_whitespace().count()
}

fn main() -> std::io::Result<()> {
    let args: Vec<String> = env::args().collect();
    let text = fs::read_to_string(&args[1])?;

    println!("total words = {}", count_words(&text));
    Ok(())
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_count_words_should_send_right_value() {
        assert_eq!(count_words("test words"), 2)
    }

    #[test]
    fn test_count_words_empty_value() {
        assert_eq!(count_words(""), 0)
    }

    #[test]
    fn test_count_words_spaces_do_not_count_as_words() {
        assert_eq!(count_words("  zig   rust  "), 2);
    }
}
