cask "font-times-new-roman" do
  version :latest
  sha256 :no_check

  url "https://downloads.sourceforge.net/corefonts/times32.exe"
  name "Times New Roman"
  desc "Serif text typeface originally designed for The Times"
  homepage "https://sourceforge.net/projects/corefonts/files/the%20fonts/final/"

  font "Times.TTF"
  font "Timesbd.TTF"
  font "Timesbi.TTF"
  font "Timesi.TTF"

  zap :not_required
end
