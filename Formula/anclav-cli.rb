class Anclav < Formula
  desc "Isolated local Linux workstations with per-profile network exits (CLI + VMM)"
  homepage "https://github.com/anclav-dev/anclav"
  version "0.3.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/anclav-dev/anclav/releases/download/v#{version}/anclav-cli-#{version}-macos-arm64.tar.gz"
      sha256 "366eb39e433e83c76ac3ceb6dbec517e39dd5d159a33518a5388f3b2c3d48e8b"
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
