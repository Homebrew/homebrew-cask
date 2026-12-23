cask "dotnet-reactor" do
  arch arm: "arm64", intel: "x64"
  os macos: "macos", linux: "linux"

  version "7.7.5.0"
  sha256 arm:          "66085c14deb542ae61ad3acd0fbb17b63ce1c93d42e9aed5f56d605013661cba",
         intel:        "fb69f3ff8a27ed287c257eae5f0be920049b6e7a85811071e376fbe7770c2487",
         x86_64_linux: "87d63dda9b0b8ddde56fe74fed0d0059cf2c800bc96d95dbdcef4d94cb5b5f39"

  on_macos do
    disable! date: "2026-11-16", because: :fails_gatekeeper_check

    binary "dotNET_Reactor"
    binary "dotNET_Reactor.Console"

    zap trash: [
      "~/Library/Application Support/Eziriz/.NET Reactor",
      "~/Library/Preferences/dotNET_Reactor.plist",
    ]
  end
  on_linux do
    depends_on arch: :intel

    binary "dotNET_Reactor"

    zap :not_required
  end

  url "https://cdn-downloads.eziriz.com/dotnet_reactor_#{version.dots_to_underscores}_#{os}-#{arch}.zip"
  name ".NET Reactor"
  desc ".NET code protection and obfuscation tool"
  homepage "https://www.eziriz.com/dotnet_reactor.htm"

  livecheck do
    url "https://www.eziriz.com/reactor_download.htm"
    regex(/href=.*?dotnet[._-]reactor[._-]v?(\d+(?:[._]\d+)+)[._-]#{os}[._-]#{arch}\.zip/i)
    strategy :page_match do |page, regex|
      page.scan(regex).map { |match| match[0].tr("_", ".") }
    end
  end
end
