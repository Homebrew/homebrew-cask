cask "font-noto-sans-elymaic" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanselymaic/NotoSansElymaic-Regular.ttf"
  name "Noto Sans Elymaic"
  desc "Sans serif typeface for Elymaic"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Elymaic"

  font "NotoSansElymaic-Regular.ttf"

  zap :not_required
end
