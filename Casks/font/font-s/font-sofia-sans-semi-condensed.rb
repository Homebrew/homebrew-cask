cask "font-sofia-sans-semi-condensed" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/sofiasanssemicondensed"
  name "Sofia Sans Semi Condensed"
  desc "Semi-condensed neo-grotesque sans serif typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Sofia+Sans+Semi+Condensed"

  font "SofiaSansSemiCondensed-Italic[wght].ttf"
  font "SofiaSansSemiCondensed[wght].ttf"

  zap :not_required
end
