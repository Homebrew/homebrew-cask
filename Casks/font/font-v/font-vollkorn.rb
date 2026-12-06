cask "font-vollkorn" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/vollkorn"
  name "Vollkorn"
  desc "Transitional serif typeface for Latin, Greek and Cyrillic"
  homepage "https://fonts.google.com/specimen/Vollkorn"

  font "Vollkorn-Italic[wght].ttf"
  font "Vollkorn[wght].ttf"

  zap :not_required
end
