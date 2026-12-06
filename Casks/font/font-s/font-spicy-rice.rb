cask "font-spicy-rice" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/spicyrice/SpicyRice-Regular.ttf"
  name "Spicy Rice"
  desc "Display typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/Spicy+Rice"

  font "SpicyRice-Regular.ttf"

  zap :not_required
end
