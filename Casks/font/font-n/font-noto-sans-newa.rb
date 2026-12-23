cask "font-noto-sans-newa" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansnewa/NotoSansNewa-Regular.ttf"
  name "Noto Sans Newa"
  desc "Sans serif typeface for Newa"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Newa"

  font "NotoSansNewa-Regular.ttf"

  zap :not_required
end
