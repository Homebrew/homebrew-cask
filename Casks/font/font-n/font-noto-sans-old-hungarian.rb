cask "font-noto-sans-old-hungarian" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansoldhungarian/NotoSansOldHungarian-Regular.ttf"
  name "Noto Sans Old Hungarian"
  desc "Sans serif typeface for Old Hungarian"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Old+Hungarian"

  font "NotoSansOldHungarian-Regular.ttf"

  zap :not_required
end
