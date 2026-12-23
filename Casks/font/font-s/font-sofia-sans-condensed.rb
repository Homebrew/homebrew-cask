cask "font-sofia-sans-condensed" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/sofiasanscondensed"
  name "Sofia Sans Condensed"
  desc "Condensed neo-grotesque sans serif typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Sofia+Sans+Condensed"

  font "SofiaSansCondensed-Italic[wght].ttf"
  font "SofiaSansCondensed[wght].ttf"

  zap :not_required
end
