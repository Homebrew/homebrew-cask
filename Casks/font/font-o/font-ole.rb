cask "font-ole" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/ole/Ole-Regular.ttf"
  name "Ole"
  desc "Handwritten typeface by Robert Leuschke"
  homepage "https://fonts.google.com/specimen/Ole"

  font "Ole-Regular.ttf"

  zap :not_required
end
