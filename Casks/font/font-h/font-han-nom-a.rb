cask "font-han-nom-a" do
  version "2005"
  sha256 :no_check

  url "https://downloads.sourceforge.net/vietunicode/hannomH.zip"
  name "HAN NOM A"
  desc "Typeface for Vietnamese Hán and Nôm characters"
  homepage "https://sourceforge.net/projects/vietunicode/files/hannom/hannom%20v2005/"

  livecheck do
    url "https://sourceforge.net/projects/vietunicode/rss?path=/hannom"
    regex(%r{url=.*?/hannom(?:\s|%20)*v?(\d+(?:\.\d+)*)/}i)
  end

  font "HAN NOM A.ttf"
  font "HAN NOM B.ttf"

  zap :not_required
end
