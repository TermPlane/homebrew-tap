# Generated from term-cli's release by scripts/channels.py; a release
# replaces it whole, so an edit here does not last.
class TermCli < Formula
  desc "Term's terminal client, from a local tty to a machine through the relay"
  homepage "https://github.com/TermPlane/homebrew-tap"
  version "0.67.3"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.67.3/term-0.67.3-darwin-aarch64.tar.gz"
    sha256 "163509b06cf2e03992eccaf44988266d36d9f0fe9dd431a7175a59ee2702b449"
  elsif OS.mac?
    url "https://pkg.termplane.com/archives/term-cli/0.67.3/term-0.67.3-darwin-x86_64.tar.gz"
    sha256 "4ef681fa06e53cc82df84605324a91e56eda6d7c0b77b15942a2f237d102f6ac"
  elsif Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.67.3/term-0.67.3-linux-aarch64.tar.gz"
    sha256 "151953b6d43f5de2fad5f2c30853b6830694892082f5baccd0da039965595f67"
  else
    url "https://pkg.termplane.com/archives/term-cli/0.67.3/term-0.67.3-linux-x86_64.tar.gz"
    sha256 "5304f78d631ed9c41cb0ac8b3eb2b8106781f2cd6ff7ff30b32c7fdc03e0ff04"
  end

  def install
    bin.install "term"
    doc.install "THIRD_PARTY_LICENSES.html", "RUST_STANDARD_LIBRARY_LICENSES.html", "LICENSE_MANIFEST.json"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term --version")
  end
end
