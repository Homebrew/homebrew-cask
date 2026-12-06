cask "font-metamorphous" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/metamorphous/Metamorphous-Regular.ttf"
  name "Metamorphous"
  desc "Display typeface by James Grieshaber"
  homepage "https://fonts.google.com/specimen/Metamorphous"

  font "Metamorphous-Regular.ttf"

  zap :not_required
end
