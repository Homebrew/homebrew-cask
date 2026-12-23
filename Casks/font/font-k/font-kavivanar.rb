cask "font-kavivanar" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/kavivanar/Kavivanar-Regular.ttf"
  name "Kavivanar"
  desc "Brush script typeface for Tamil and Latin"
  homepage "https://fonts.google.com/specimen/Kavivanar"

  font "Kavivanar-Regular.ttf"

  zap :not_required
end
