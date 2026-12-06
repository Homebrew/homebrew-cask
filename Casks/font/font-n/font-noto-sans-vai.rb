cask "font-noto-sans-vai" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansvai/NotoSansVai-Regular.ttf"
  name "Noto Sans Vai"
  desc "Sans serif typeface for Vai"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Vai"

  font "NotoSansVai-Regular.ttf"

  zap :not_required
end
