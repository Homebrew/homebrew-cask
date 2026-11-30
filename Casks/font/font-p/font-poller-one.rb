cask "font-poller-one" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/pollerone/PollerOne.ttf"
  name "Poller One"
  desc "Humanist sans serif display typeface by Yvonne Schüttler"
  homepage "https://fonts.google.com/specimen/Poller+One"

  font "PollerOne.ttf"

  zap :not_required
end
