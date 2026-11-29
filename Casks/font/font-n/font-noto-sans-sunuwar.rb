cask "font-noto-sans-sunuwar" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanssunuwar/NotoSansSunuwar-Regular.ttf"
  name "Noto Sans Sunuwar"
  desc "Sans serif typeface for Sunuwar"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Sunuwar"

  font "NotoSansSunuwar-Regular.ttf"

  zap :not_required
end
