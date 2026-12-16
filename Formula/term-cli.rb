# Generated from term-cli's release by scripts/channels.py; a release
# replaces it whole, so an edit here does not last.
class TermCli < Formula
  desc "Term's terminal client, from a local tty to a machine through the relay"
  homepage "https://github.com/TermPlane/homebrew-tap"
  version "0.57.0"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.57.0/term-0.57.0-darwin-aarch64.tar.gz"
    sha256 "0ce73f7b0941063c4de7837ebae4befe9ce27fef542aca72911a65942e8296d7"
  elsif OS.mac?
    url "https://pkg.termplane.com/archives/term-cli/0.57.0/term-0.57.0-darwin-x86_64.tar.gz"
    sha256 "91be5d17d19992e1dc9ad6abb7f061c95bfc3418e626e69c834bc596d41bc630"
  elsif Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.57.0/term-0.57.0-linux-aarch64.tar.gz"
    sha256 "65b9250ff45b11fbe4c4007d0a1572e6b7862ad64feb5d8c434a04af5cf24a17"
  else
    url "https://pkg.termplane.com/archives/term-cli/0.57.0/term-0.57.0-linux-x86_64.tar.gz"
    sha256 "261a6d292c2e499cd9406d3fd0414e69da5fa120c04a4c0b27c0a55665385ef8"
  end

  def install
    bin.install "term"
    doc.install "THIRD_PARTY_LICENSES.html", "RUST_STANDARD_LIBRARY_LICENSES.html", "LICENSE_MANIFEST.json"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term --version")
  end
end
