cask "font-sofia-sans-extra-condensed" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/sofiasansextracondensed"
  name "Sofia Sans Extra Condensed"
  desc "Extra-condensed neo-grotesque sans serif typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Sofia+Sans+Extra+Condensed"

  font "SofiaSansExtraCondensed-Italic[wght].ttf"
  font "SofiaSansExtraCondensed[wght].ttf"

  zap :not_required
end
