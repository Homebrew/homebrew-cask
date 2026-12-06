cask "font-megrim" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/megrim/Megrim.ttf"
  name "Megrim"
  desc "Display typeface by Daniel Johnson"
  homepage "https://fonts.google.com/specimen/Megrim"

  font "Megrim.ttf"

  zap :not_required
end
