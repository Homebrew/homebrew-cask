cask "font-explora" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/explora/Explora-Regular.ttf"
  name "Explora"
  desc "Fine-stroked calligraphic typeface with swashes and Cherokee characters"
  homepage "https://fonts.google.com/specimen/Explora"

  font "Explora-Regular.ttf"

  zap :not_required
end
