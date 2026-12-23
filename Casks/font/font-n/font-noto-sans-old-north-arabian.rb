cask "font-noto-sans-old-north-arabian" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosansoldnortharabian/NotoSansOldNorthArabian-Regular.ttf"
  name "Noto Sans Old North Arabian"
  desc "Sans serif typeface for Old North Arabian"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Old+North+Arabian"

  font "NotoSansOldNorthArabian-Regular.ttf"

  zap :not_required
end
