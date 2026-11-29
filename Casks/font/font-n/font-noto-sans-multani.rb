cask "font-noto-sans-multani" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansmultani/NotoSansMultani-Regular.ttf"
  name "Noto Sans Multani"
  desc "Sans serif typeface for Multani"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Multani"

  font "NotoSansMultani-Regular.ttf"

  zap :not_required
end
