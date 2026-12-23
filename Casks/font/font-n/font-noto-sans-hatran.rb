cask "font-noto-sans-hatran" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanshatran/NotoSansHatran-Regular.ttf"
  name "Noto Sans Hatran"
  desc "Sans serif typeface for Hatran"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Hatran"

  font "NotoSansHatran-Regular.ttf"

  zap :not_required
end
