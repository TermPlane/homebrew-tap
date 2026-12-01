# Generated from term-cli's release by scripts/channels.py; a release
# replaces it whole, so an edit here does not last.
class TermCli < Formula
  desc "Term's terminal client, from a local tty to a machine through the relay"
  homepage "https://github.com/TermPlane/homebrew-tap"
  version "0.44.0"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.44.0/term-0.44.0-darwin-aarch64.tar.gz"
    sha256 "1050382d5264b9a1bd5e26c209b1cc21e26d279a38ed503995a4f7318483eb58"
  elsif OS.mac?
    url "https://pkg.termplane.com/archives/term-cli/0.44.0/term-0.44.0-darwin-x86_64.tar.gz"
    sha256 "0ec5db98d16427b9c173135a6636616504a2405f3aeba2b378bed2c13f9f8c42"
  elsif Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.44.0/term-0.44.0-linux-aarch64.tar.gz"
    sha256 "0603c1c3a0eace8ff2c98e7829d7e39febba32a1c51b246ad3b301bd6168119d"
  else
    url "https://pkg.termplane.com/archives/term-cli/0.44.0/term-0.44.0-linux-x86_64.tar.gz"
    sha256 "7f6ea7f74e90f79c889ae05dfdfd4d96b84a510f828b39f3ea569fbd6a03723e"
  end

  def install
    bin.install "term"
    doc.install "THIRD_PARTY_LICENSES.html", "RUST_STANDARD_LIBRARY_LICENSES.html", "LICENSE_MANIFEST.json"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term --version")
  end
end
