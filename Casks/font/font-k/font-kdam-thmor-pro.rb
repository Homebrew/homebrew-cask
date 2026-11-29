cask "font-kdam-thmor-pro" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/kdamthmorpro/KdamThmorPro-Regular.ttf"
  name "Kdam Thmor Pro"
  desc "Sans serif typeface for Khmer and Latin"
  homepage "https://fonts.google.com/specimen/Kdam+Thmor+Pro"

  font "KdamThmorPro-Regular.ttf"

  zap :not_required
end
