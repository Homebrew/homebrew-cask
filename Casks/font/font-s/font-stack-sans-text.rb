cask "font-stack-sans-text" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/stacksanstext/StackSansText%5Bwght%5D.ttf"
  name "Stack Sans Text"
  desc "Grotesque sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Stack+Sans+Text"

  font "StackSansText[wght].ttf"

  zap :not_required
end
