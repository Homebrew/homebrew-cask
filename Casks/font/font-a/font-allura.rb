cask "font-allura" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/allura/Allura-Regular.ttf"
  name "Allura"
  desc "Script typeface for display lettering and packaging"
  homepage "https://fonts.google.com/specimen/Allura"

  font "Allura-Regular.ttf"

  zap :not_required
end
