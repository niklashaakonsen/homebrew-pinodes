cask "pinodes" do
  version "0.2.0"
  sha256 "d520e97568e4044ae3c1ec54ce0e3e6c2f569b03b7d7885539ae8b12ebb20b78"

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
