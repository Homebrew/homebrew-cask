cask "font-cherry-cream-soda" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/apache/cherrycreamsoda/CherryCreamSoda-Regular.ttf"
  name "Cherry Cream Soda"
  desc "Display typeface by Font Diner"
  homepage "https://fonts.google.com/specimen/Cherry+Cream+Soda"

  font "CherryCreamSoda-Regular.ttf"

  zap :not_required
end
