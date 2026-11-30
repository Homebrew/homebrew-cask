cask "font-noto-sans-nabataean" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansnabataean/NotoSansNabataean-Regular.ttf"
  name "Noto Sans Nabataean"
  desc "Sans serif typeface for Nabataean"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Nabataean"

  font "NotoSansNabataean-Regular.ttf"

  zap :not_required
end
