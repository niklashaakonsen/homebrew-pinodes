cask "pinodes" do
  version "0.1.0"
  sha256 "b60ecf2d13b5a2e18a5cfb6836a7939b48e6fe97525bd8c19e86b37f22373d4f"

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
