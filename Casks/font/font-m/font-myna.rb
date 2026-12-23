cask "font-myna" do
  version "1.0.0"
  sha256 "0f09d4353fcb45a5a29c28005f7c1334587da23005c056d611a8b1014d890530"

  url "https://github.com/sayyadirfanali/Myna/releases/download/v#{version}/Myna.otf"
  name "Myna"
  desc "Monospaced programming face for code that uses mathematical symbols"
  homepage "https://github.com/sayyadirfanali/Myna/"

  font "Myna.otf"

  zap :not_required
end
