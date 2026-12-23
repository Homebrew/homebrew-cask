cask "eclipse-ide" do
  arch arm: "aarch64", intel: "x86_64"

  version "4.42,2026-12"
  sha256 arm:   "0b1d22be634606b57fa92841abff09ef5ad260b443d2664ba0ef6b6f55ff42f2",
         intel: "aab8a03878b3e40e2d51c4b1281224fb0843ab1adea7b2bfc7ef6a18d8e7c0f0"

  url "https://www.eclipse.org/downloads/download.php?file=/technology/epp/downloads/release/#{version.csv.second}/R/eclipse-committers-#{version.csv.second}-R-macosx-cocoa-#{arch}.dmg&r=1"
  name "Eclipse IDE for Eclipse Committers"
  desc "Eclipse integrated development environment"
  homepage "https://eclipse.org/"

  livecheck do
    url "https://download.eclipse.org/eclipse/downloads/data.json"
    regex(/href=.*?eclipse-committers-(\d+-\d+)-R-mac/i)
    strategy :json do |json, regex|
      versions = json["releases"]&.filter_map { |release| release["label"] }&.uniq
      version = versions.max_by { |v| Version.new(v) }
      next unless version

      download_page = Homebrew::Livecheck::Strategy.page_content(
        "https://www.eclipse.org/downloads/packages/",
      )[:content]
      next if download_page.blank?

      date = download_page[regex, 1]
      next unless date

      "#{version},#{date}"
    end
  end

  depends_on :macos

  app "Eclipse.app"

  zap trash: "~/Library/Preferences/epp.package.committers.plist"
end
