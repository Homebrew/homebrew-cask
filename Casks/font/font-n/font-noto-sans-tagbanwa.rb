cask "font-noto-sans-tagbanwa" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanstagbanwa/NotoSansTagbanwa-Regular.ttf"
  name "Noto Sans Tagbanwa"
  desc "Sans serif typeface for Tagbanwa"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Tagbanwa"

  font "NotoSansTagbanwa-Regular.ttf"

  zap :not_required
end
