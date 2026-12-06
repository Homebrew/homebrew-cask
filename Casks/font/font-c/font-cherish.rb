cask "font-cherish" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/cherish/Cherish-Regular.ttf"
  name "Cherish"
  desc "Dry-brush script for captions and display lettering"
  homepage "https://fonts.google.com/specimen/Cherish"

  font "Cherish-Regular.ttf"

  zap :not_required
end
