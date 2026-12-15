# Generated from term-cli's release by scripts/channels.py; a release
# replaces it whole, so an edit here does not last.
class TermCli < Formula
  desc "Term's terminal client, from a local tty to a machine through the relay"
  homepage "https://github.com/TermPlane/homebrew-tap"
  version "0.56.0"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.56.0/term-0.56.0-darwin-aarch64.tar.gz"
    sha256 "2f3c4f41f853b022921b9f6e5c9586ef31fdb536489ea1c32083d04745e31c07"
  elsif OS.mac?
    url "https://pkg.termplane.com/archives/term-cli/0.56.0/term-0.56.0-darwin-x86_64.tar.gz"
    sha256 "2ba536d89664e309131bccd4c95a9485b56cd37d9643615d532ffe4de97d572e"
  elsif Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.56.0/term-0.56.0-linux-aarch64.tar.gz"
    sha256 "475e612c8216ddb3738d980ee2cece6d5f53cb4625ebe84877ff4e4af8413f47"
  else
    url "https://pkg.termplane.com/archives/term-cli/0.56.0/term-0.56.0-linux-x86_64.tar.gz"
    sha256 "25625de20f1355aebc831612ecfbc000ea5809c4a89b6836ad14fa90919ef5cf"
  end

  def install
    bin.install "term"
    doc.install "THIRD_PARTY_LICENSES.html", "RUST_STANDARD_LIBRARY_LICENSES.html", "LICENSE_MANIFEST.json"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term --version")
  end
end
