cask "font-code2002" do
  version :latest
  sha256 :no_check

  url "https://www.code2001.com/CODE2002.ZIP"
  name "Code2002"
  desc "Unicode font covering characters in the Supplementary Multilingual Plane"
  homepage "https://code2001.com/Code2002_page.htm"

  font "CODE2002.TTF"

  zap :not_required
end
