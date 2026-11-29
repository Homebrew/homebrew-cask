cask "font-stack-sans-notch" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/stacksansnotch/StackSansNotch%5Bwght%5D.ttf"
  name "Stack Sans Notch"
  desc "Grotesque sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Stack+Sans+Notch"

  font "StackSansNotch[wght].ttf"

  zap :not_required
end
