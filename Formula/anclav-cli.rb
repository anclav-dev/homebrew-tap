class Anclav < Formula
  desc "Isolated local Linux workstations with per-profile network exits (CLI + VMM)"
  homepage "https://github.com/anclav-dev/anclav"
  version "0.1.4"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/anclav-dev/anclav/releases/download/v#{version}/anclav-cli-#{version}-macos-arm64.tar.gz"
      sha256 "326790f0df28a26f26d3a5029209f67f0b518813761c707b57fcd120c4f6ddfd"
    end
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  def install
    libexec.install "bin", "Frameworks"
    bin.install_symlink libexec/"bin/anclav"
  end

  def caveats
    <<~EOS
      anclav CLI binaries are currently distributed without an Apple Developer ID signature.
      Verify SHA-256 checksums against SHA256SUMS.txt on the GitHub Release page before use.

      For the full desktop app (including integrated terminal, file explorer, and isolated browser):
        brew install --cask anclav-dev/tap/anclav
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/anclav --version")
  end
end
