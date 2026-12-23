cask "quarto" do
  arch arm: "arm64", intel: "amd64"
  os macos: "macos", linux: "linux-#{arch}"
  url_end = on_system_conditional macos: "pkg", linux: "tar.gz"

  version "1.11.10"
  sha256 arm:          "08cd08d86961d0d3af0adfa673b54924f1be9fa90d7ee2a0dbbaebe2b3857569",
         intel:        "08cd08d86961d0d3af0adfa673b54924f1be9fa90d7ee2a0dbbaebe2b3857569",
         arm64_linux:  "aec481379d209d2f26278caabebf099cd5d54ee571fe49038fe5481a79b94e45",
         x86_64_linux: "23e95cb200c729f2b3b73269da21cc6e01e8c267c072bb5a19c1977b87bf591c"

  on_macos do
    depends_on macos: :monterey

    pkg "quarto-#{version}-macos.pkg"

    uninstall pkgutil: "org.rstudio.quarto"

    zap trash: [
      "~/Library/Application Support/quarto",
      "~/Library/Application Support/quarto-writer",
      "~/Library/Caches/quarto",
    ]
  end
  on_linux do
    binary "quarto-#{version}/bin/quarto"

    zap trash: [
      "~/.cache/quarto",
      "~/.local/share/quarto",
    ]
  end

  url "https://github.com/quarto-dev/quarto-cli/releases/download/v#{version}/quarto-#{version}-#{os}.#{url_end}"
  name "quarto"
  desc "Scientific and technical publishing system built on Pandoc"
  homepage "https://www.quarto.org/"

  livecheck do
    url :url
    strategy :github_latest
  end
end
