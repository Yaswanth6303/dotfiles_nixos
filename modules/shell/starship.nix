# Starship prompt, from config/starship/starship.toml.
{...}: {
  # Prompt config lives in the repo so pure flake evaluation can read it.
  programs.starship = {
    enable = true;
    settings = builtins.fromTOML (builtins.readFile ../../config/starship/starship.toml);
  };
}
