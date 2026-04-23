/// Mirror of the slug rule used in the original Ionic app
/// (`nickname.toLowerCase().replace(" ", "-")`).
String slugify(String input) => input.trim().toLowerCase().replaceAll(' ', '-');
