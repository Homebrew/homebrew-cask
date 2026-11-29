cask "font-coming-soon" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/apache/comingsoon/ComingSoon-Regular.ttf"
  name "Coming Soon"
  desc "Script font"
  homepage "https://fonts.google.com/specimen/Coming+Soon"

  font "ComingSoon-Regular.ttf"

  zap :not_required
end
