let main = () with io => (
    println!("Welcome to the Guessing Number Game :-)");
    let picked :: Int32 = std.random.gen_range(.min = 1, .max = 10);
    println!("The number has been picked!");
    let mut first = true;
    loop (
        let prompt = if first then "Guess: " else "Guess again: ";
        first = false;
        let guess = &input(prompt)
            |> as_str
            |> String.parse;
        if picked < guess then (
            println!("Guessed number is LESS than \(guess)")
        ) else if picked > guess then (
            println!("Guessed number is GREATER than \(guess)")
        ) else (
            println!("You guessed! Picked number was \(picked)!");
            break;
        );
    );
);
main();
