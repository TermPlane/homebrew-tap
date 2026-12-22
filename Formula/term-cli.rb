# Generated from term-cli's release by scripts/channels.py; a release
# replaces it whole, so an edit here does not last.
class TermCli < Formula
  desc "Term's terminal client, from a local tty to a machine through the relay"
  homepage "https://github.com/TermPlane/homebrew-tap"
  version "0.60.0"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.60.0/term-0.60.0-darwin-aarch64.tar.gz"
    sha256 "e14c748c4f0ad90fdc782c79e694999bfa5156e62549957076dec8f81d2c92a9"
  elsif OS.mac?
    url "https://pkg.termplane.com/archives/term-cli/0.60.0/term-0.60.0-darwin-x86_64.tar.gz"
    sha256 "61a90adb9829267a6f1e63ba102e847dcf9088c8b23acf986bd7a4278da2341a"
  elsif Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.60.0/term-0.60.0-linux-aarch64.tar.gz"
    sha256 "33d9c5369988af6bd56c7648409b88afd22f96d2ad23538f0727f4a31413c1a1"
  else
    url "https://pkg.termplane.com/archives/term-cli/0.60.0/term-0.60.0-linux-x86_64.tar.gz"
    sha256 "8c162a83b69a6554c75d0496ef303690d748ae7c7bce97338863345acb7e73c0"
  end

  def install
    bin.install "term"
    doc.install "THIRD_PARTY_LICENSES.html", "RUST_STANDARD_LIBRARY_LICENSES.html", "LICENSE_MANIFEST.json"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term --version")
  end
end
