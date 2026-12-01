cask "omnimem" do
  version "7.1.8"
  sha256 "8fde8b9355f6a5095b871df255e7db15a1623608298c8a49946edf4e2e9831e9"

  url "https://github.com/richarvey/OmniMem/releases/download/v#{version}/OmniMem-#{version}-arm64.dmg",
      verified: "github.com/richarvey/OmniMem/"
  name "OmniMem"
  desc "Self-hosted semantic memory for AI agents, served over MCP"
  homepage "https://omnimem.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "OmniMem.app"
  binary "#{appdir}/OmniMem.app/Contents/MacOS/omnimem"

  uninstall quit: "com.squarecows.OmniMem"

  caveats <<~EOS
    OmniMem lives in the menu bar. Your memories are kept in
      ~/Library/Application Support/com.squarecows.OmniMem
    and uninstalling the cask leaves them there.
  EOS
end
