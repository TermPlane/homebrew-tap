# Generated from term-cli's release by scripts/channels.py; a release
# replaces it whole, so an edit here does not last.
class TermCli < Formula
  desc "Term's terminal client, from a local tty to a machine through the relay"
  homepage "https://github.com/TermPlane/homebrew-tap"
  version "0.55.0"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.55.0/term-0.55.0-darwin-aarch64.tar.gz"
    sha256 "7171ad1871916faf14363110f9422c7093e903bcddae7dcc22740330089a8b57"
  elsif OS.mac?
    url "https://pkg.termplane.com/archives/term-cli/0.55.0/term-0.55.0-darwin-x86_64.tar.gz"
    sha256 "73a6a5d6946c5bdbf430828a72cac80a912673691fecd7915915563d6f9de56e"
  elsif Hardware::CPU.arm?
    url "https://pkg.termplane.com/archives/term-cli/0.55.0/term-0.55.0-linux-aarch64.tar.gz"
    sha256 "1e174f80d5d20145ce3a7ef7a002af3c56efd722433b61ec97c5ac9089e81dd4"
  else
    url "https://pkg.termplane.com/archives/term-cli/0.55.0/term-0.55.0-linux-x86_64.tar.gz"
    sha256 "25ca63b75c2e31670ca91fcbf85e523b5849509e13c3a214d832349c639668f4"
  end

  def install
    bin.install "term"
    doc.install "THIRD_PARTY_LICENSES.html", "RUST_STANDARD_LIBRARY_LICENSES.html", "LICENSE_MANIFEST.json"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term --version")
  end
end
