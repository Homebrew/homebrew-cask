cask "font-alumni-sans-collegiate-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/alumnisanscollegiateone"
  name "Alumni Sans Collegiate One"
  desc "Sans serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Alumni+Sans+Collegiate+One"

  font "AlumniSansCollegiateOne-Italic.ttf"
  font "AlumniSansCollegiateOne-Regular.ttf"

  zap :not_required
end
