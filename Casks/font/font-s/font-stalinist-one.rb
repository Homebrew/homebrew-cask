cask "font-stalinist-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/stalinistone/StalinistOne-Regular.ttf"
  name "Stalinist One"
  desc "Display typeface for Latin and Cyrillic"
  homepage "https://fonts.google.com/specimen/Stalinist+One"

  font "StalinistOne-Regular.ttf"

  zap :not_required
end
