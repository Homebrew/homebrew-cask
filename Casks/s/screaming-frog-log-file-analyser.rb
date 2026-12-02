cask "screaming-frog-log-file-analyser" do
  arch arm: "aarch64", intel: "x86_64"

  version "7.3"
  sha256 arm:   "6efcb829c6168957d626bfd94666a30407669f7036b8e321d369de2cbeb86349",
         intel: "dd9fa85e6c34c818149fa95880c120eae60e61bf6e21aa7d16c389fdf8f8d030"

  url "https://download.screamingfrog.co.uk/products/log-file-analyser/ScreamingFrogLogFileAnalyser-#{version}-#{arch}.dmg"
  name "Screaming Frog Log File Analyser"
  desc "SEO log audit tool"
  homepage "https://www.screamingfrog.co.uk/log-file-analyser/"

  # The homepage links to the latest dmg files but Cloudflare protections
  # prevent us from fetching it, so it must be checked manually.
  livecheck do
    skip "Cannot be fetched due to Cloudflare protections"
  end

  depends_on :macos

  app "Screaming Frog Log File Analyser.app"

  uninstall quit: "uk.co.screamingfrog.logfileanalyser"

  zap trash: [
    "~/.ScreamingFrogLogfileAnalyser",
    "~/Library/Application Support/uk.co.screamingfrog.ui.b",
  ]
end
