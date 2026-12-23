cask "font-noto-sans-syloti-nagri" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanssylotinagri/NotoSansSylotiNagri-Regular.ttf"
  name "Noto Sans Syloti Nagri"
  desc "Sans serif typeface for Syloti Nagri"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Syloti+Nagri"

  font "NotoSansSylotiNagri-Regular.ttf"

  zap :not_required
end
