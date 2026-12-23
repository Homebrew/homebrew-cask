cask "font-noto-sans-phagspa" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansphagspa/NotoSansPhagsPa-Regular.ttf"
  name "Noto Sans PhagsPa"
  desc "Sans serif typeface for Phags-pa"
  homepage "https://fonts.google.com/specimen/Noto+Sans+PhagsPa"

  font "NotoSansPhagsPa-Regular.ttf"

  zap :not_required
end
