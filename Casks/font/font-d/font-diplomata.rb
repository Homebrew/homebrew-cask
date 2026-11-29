cask "font-diplomata" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/diplomata/Diplomata-Regular.ttf"
  name "Diplomata"
  desc "Inline display typeface by Eduardo Tunni"
  homepage "https://fonts.google.com/specimen/Diplomata"

  font "Diplomata-Regular.ttf"

  zap :not_required
end
