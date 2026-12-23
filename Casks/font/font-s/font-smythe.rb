cask "font-smythe" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/smythe/Smythe-Regular.ttf"
  name "Smythe"
  desc "Art Deco display typeface by Vernon Adams"
  homepage "https://fonts.google.com/specimen/Smythe"

  font "Smythe-Regular.ttf"

  zap :not_required
end
