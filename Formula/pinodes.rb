class Pinodes < Formula
  desc "Live canvas of coding-agent sessions and their subagents"
  homepage "https://github.com/niklashaakonsen/homebrew-pinodes"
  version "0.3.1"

  depends_on :linux

  on_intel do
    url "https://github.com/niklashaakonsen/homebrew-pinodes/releases/download/v#{version}}/pinodes-#{version}-linux-amd64.tar.gz"
    sha256 "db964a0edf105e340445a9594bdb975a10ffd4d75d8bf70bbad36e8fb2ae0471"
  end
  on_arm do
    url "https://github.com/niklashaakonsen/homebrew-pinodes/releases/download/v#{version}}/pinodes-#{version}-linux-arm64.tar.gz"
    sha256 "191268a2f75cac0c3d5079ff99fc34c088be1331556894c0accd07f11fb91ed3"
  end

  def install
    bin.install "bin/pinodes"
    pkgshare.install "share/pinodes/pinodes-bridge"
  end

  def caveats
    <<~EOS
      pinodes draws with Vulkan in an X11 or Wayland session. It needs your
      system's Vulkan loader and driver (on Debian or Ubuntu: libvulkan1 and
      mesa-vulkan-drivers).

      Run `pinodes -live` to see your OpenCode and Pi sessions; plain
      `pinodes` shows the simulator.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pinodes version")
  end
end
