# Generated from term-cli's release by scripts/channels.py; a release
# replaces it whole, so an edit here does not last.
class TermCli < Formula
  desc "Term's terminal client, from a local tty to a machine through the relay"
  homepage "https://github.com/TermPlane/homebrew-tap"
  version "0.67.0"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.67.0/term-0.67.0-darwin-aarch64.tar.gz"
    sha256 "72fb0fc61f81f1ed036daf945e1b4949a26492b87196099f7b90293c4bf55e2e"
  elsif OS.mac?
    url "https://pkg.termplane.com/archives/term-cli/0.67.0/term-0.67.0-darwin-x86_64.tar.gz"
    sha256 "7c3c62a3a85639d52af3c24504f72035f0cd04deb35e8524e55b6c34efcf9dbb"
  elsif Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.67.0/term-0.67.0-linux-aarch64.tar.gz"
    sha256 "e4cda4477eee2c1c9832b4b6afca821d176a6a67e4e40646e9326439709a2093"
  else
    url "https://pkg.termplane.com/archives/term-cli/0.67.0/term-0.67.0-linux-x86_64.tar.gz"
    sha256 "080ec303a05bf38e58a4d80adcee69a4d7f16424c26a904d3d686d4579dca8c6"
  end

  def install
    bin.install "term"
    doc.install "THIRD_PARTY_LICENSES.html", "RUST_STANDARD_LIBRARY_LICENSES.html", "LICENSE_MANIFEST.json"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term --version")
  end
end
