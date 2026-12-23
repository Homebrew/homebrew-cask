cask "font-lora" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts.git",
      branch:    "main",
      only_path: "ofl/lora"
  name "Lora"
  desc "Transitional serif typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Lora"

  font "Lora-Italic[wght].ttf"
  font "Lora[wght].ttf"

  zap :not_required
end
