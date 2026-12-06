cask "font-courier-prime-code" do
  version :latest
  sha256 :no_check

  url "https://quoteunquoteapps.com/courierprime/downloads/courier-prime-code.zip"
  name "Courier Prime Code"
  desc "Monospaced Courier variant for source code"
  homepage "https://quoteunquoteapps.com/courierprime/#code-sans"

  font "ttf/Courier Prime Code Italic.ttf"
  font "ttf/Courier Prime Code.ttf"

  zap :not_required
end
