cask "font-bytesized" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/bytesized/Bytesized-Regular.ttf"
  name "Bytesized"
  desc "Sans serif typeface by Baltdev"
  homepage "https://fonts.google.com/specimen/Bytesized"

  font "Bytesized-Regular.ttf"

  zap :not_required
end
