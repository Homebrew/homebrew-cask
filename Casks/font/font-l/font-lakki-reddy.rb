cask "font-lakki-reddy" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/lakkireddy/LakkiReddy-Regular.ttf"
  name "Lakki Reddy"
  desc "Handwritten typeface for Telugu and Latin"
  homepage "https://fonts.google.com/specimen/Lakki+Reddy"

  font "LakkiReddy-Regular.ttf"

  zap :not_required
end
