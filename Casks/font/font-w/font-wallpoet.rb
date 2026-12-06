cask "font-wallpoet" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/wallpoet/Wallpoet-Regular.ttf"
  name "Wallpoet"
  desc "Stencil typeface by Lars Berggren"
  homepage "https://fonts.google.com/specimen/Wallpoet"

  font "Wallpoet-Regular.ttf"

  zap :not_required
end
