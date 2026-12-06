cask "font-ballet" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/ballet/Ballet%5Bopsz%5D.ttf"
  name "Ballet"
  desc "Formal script typeface with variable optical size"
  homepage "https://fonts.google.com/specimen/Ballet"

  font "Ballet[opsz].ttf"

  zap :not_required
end
