cask "font-noto-sans-tagalog" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/notosanstagalog/NotoSansTagalog-Regular.ttf"
  name "Noto Sans Tagalog"
  desc "Sans serif typeface for Tagalog"
  homepage "https://fonts.google.com/specimen/Noto+Sans+Tagalog"

  font "NotoSansTagalog-Regular.ttf"

  zap :not_required
end
