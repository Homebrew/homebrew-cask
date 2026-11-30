cask "font-alumni-sans-inline-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/alumnisansinlineone"
  name "Alumni Sans Inline One"
  desc "Heavy display sans serif with a fine line inside each stroke"
  homepage "https://fonts.google.com/specimen/Alumni+Sans+Inline+One"

  font "AlumniSansInlineOne-Italic.ttf"
  font "AlumniSansInlineOne-Regular.ttf"

  zap :not_required
end
