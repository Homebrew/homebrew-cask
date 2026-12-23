cask "font-pushster" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/pushster/Pushster-Regular.ttf"
  name "Pushster"
  desc "Brush script typeface with connected lowercase letters"
  homepage "https://fonts.google.com/specimen/Lobster"

  font "Pushster-Regular.ttf"

  zap :not_required
end
