cask "pinodes" do
  version "0.3.1"
  sha256 "f148ff6251333ce091dfc98c18f53254c22924d64d58c64730eca434d3e089dd"

  url "https://github.com/niklashaakonsen/homebrew-pinodes/releases/download/v#{version}/pinodes-#{version}-macos.zip"
  name "pinodes"
  desc "Live canvas of coding-agent sessions and their subagents"
  homepage "https://github.com/niklashaakonsen/homebrew-pinodes"

  depends_on macos: ">= :monterey"

  app "pinodes.app"
  binary "#{appdir}/pinodes.app/Contents/MacOS/pinodes"

  caveats <<~EOS
    This build of pinodes is not notarized, so macOS blocks its first launch.
    Open System Settings → Privacy & Security and choose "Open Anyway".
  EOS
end
