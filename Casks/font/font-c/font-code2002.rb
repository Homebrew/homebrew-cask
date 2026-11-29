cask "font-code2002" do
  version :latest
  sha256 :no_check

  url "https://www.ffonts.net/Code2002.font.zip"
  name "Code2002"
  desc "Unicode font covering characters in the Supplementary Multilingual Plane"
  homepage "https://www.ffonts.net/Code2002.font.download"

  font "CODE2002.TTF"

  zap :not_required
end
