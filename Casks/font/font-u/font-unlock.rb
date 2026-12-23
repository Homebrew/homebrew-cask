cask "font-unlock" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/unlock/Unlock-Regular.ttf"
  name "Unlock"
  desc "Display typeface by Eduardo Tunni"
  homepage "https://fonts.google.com/specimen/Unlock"

  font "Unlock-Regular.ttf"

  zap :not_required
end
