cask "font-belleza" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/belleza/Belleza-Regular.ttf"
  name "Belleza"
  desc "Humanist sans serif typeface by Eduardo Tunni"
  homepage "https://fonts.google.com/specimen/Belleza"

  font "Belleza-Regular.ttf"

  zap :not_required
end
