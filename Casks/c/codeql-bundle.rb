cask "codeql-bundle" do
  arch arm: on_system_conditional(macos: "64", linux: "-arm64"), intel: "64"
  os macos: "osx", linux: "linux"

  version "2.27.7"
  sha256 arm:          "677e4202b73c68033e41a082757ece04de17be016910847b2e36a34725ab53b8",
         intel:        "677e4202b73c68033e41a082757ece04de17be016910847b2e36a34725ab53b8",
         arm64_linux:  "ddcd762cd3ca62255e8ebfe5e24e085e002c390642ea435df9e8d0bc9734e037",
         x86_64_linux: "929faa2683c903257ba137f4433611ba7780993fa323286173211949cf6cf29e"

  url "https://github.com/github/codeql-action/releases/download/codeql-bundle-v#{version}/codeql-bundle-#{os}#{arch}.tar.zst"
  name "CodeQL Bundle"
  desc "Semantic code analysis engine with precompiled standard query packs"
  homepage "https://codeql.github.com/"

  livecheck do
    url :url
    regex(/^codeql-bundle[._-]v?(\d+(?:\.\d+)+)$/i)
  end

  conflicts_with cask: "codeql"

  binary "#{staged_path}/codeql/codeql"

  zap trash: "~/.codeql"
end
