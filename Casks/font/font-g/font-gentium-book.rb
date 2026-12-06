cask "font-gentium-book" do
  version "7.000"
  sha256 "fa4e35bcea62dd68befabf4bb7c2765aacd2691f51ec8ae008f5f913ef49f419"

  url "https://github.com/silnrsi/font-gentium/releases/download/v#{version}/GentiumBook-#{version}.zip"
  name "Gentium Book"
  desc "Heavier cut of the Gentium serif family for book text"
  homepage "https://software.sil.org/gentium/"

  font "GentiumBook-#{version}/GentiumBook-Bold.ttf"
  font "GentiumBook-#{version}/GentiumBook-BoldItalic.ttf"
  font "GentiumBook-#{version}/GentiumBook-Italic.ttf"
  font "GentiumBook-#{version}/GentiumBook-Medium.ttf"
  font "GentiumBook-#{version}/GentiumBook-MediumItalic.ttf"
  font "GentiumBook-#{version}/GentiumBook-Regular.ttf"
  font "GentiumBook-#{version}/GentiumBook-SemiBold.ttf"
  font "GentiumBook-#{version}/GentiumBook-SemiBoldItalic.ttf"

  zap :not_required
end
