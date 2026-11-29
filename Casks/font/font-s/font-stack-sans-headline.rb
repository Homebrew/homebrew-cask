cask "font-stack-sans-headline" do
  version :latest
  sha256 :no_check

  url "https://github.com/google/fonts/raw/main/ofl/stacksansheadline/StackSansHeadline%5Bwght%5D.ttf"
  name "Stack Sans Headline"
  desc "Grotesque sans serif typeface with variable weight"
  homepage "https://fonts.google.com/specimen/Stack+Sans+Headline"

  font "StackSansHeadline[wght].ttf"

  zap :not_required
end
