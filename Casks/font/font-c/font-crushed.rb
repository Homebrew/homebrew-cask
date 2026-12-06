cask "font-crushed" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/apache/crushed/Crushed-Regular.ttf"
  name "Crushed"
  desc "Display typeface by Astigmatic"
  homepage "https://fonts.google.com/specimen/Crushed"

  font "Crushed-Regular.ttf"

  zap :not_required
end
