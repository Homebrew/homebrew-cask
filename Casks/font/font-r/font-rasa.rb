cask "font-rasa" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/rasa"
  name "Rasa"
  desc "Serif typeface for Gujarati and Latin"
  homepage "https://fonts.google.com/specimen/Rasa"

  font "Rasa-Italic[wght].ttf"
  font "Rasa[wght].ttf"

  zap :not_required
end
