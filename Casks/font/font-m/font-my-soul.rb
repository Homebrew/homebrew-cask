cask "font-my-soul" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/mysoul/MySoul-Regular.ttf"
  name "My Soul"
  desc "Flat-pen calligraphy based on Pacific Northwest lettering of the 1980s"
  homepage "https://fonts.google.com/specimen/My+Soul"

  font "MySoul-Regular.ttf"

  zap :not_required
end
