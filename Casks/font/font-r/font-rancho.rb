cask "font-rancho" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/apache/rancho/Rancho-Regular.ttf"
  name "Rancho"
  desc "Script font"
  homepage "https://fonts.google.com/specimen/Rancho"

  font "Rancho-Regular.ttf"

  zap :not_required
end
