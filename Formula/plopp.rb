# The plopp CLI as a prebuilt universal binary (Apple silicon and Intel), signed with the Developer ID.
# scripts/release.sh in PloppHQ/cli writes this file with the release's url and sha256.
class Plopp < Formula
  desc "Make, check and test apps for Plopp, and add them to Plopp"
  homepage "https://plopp.app"
  url "https://github.com/PloppHQ/cli/releases/download/v0.9.0/plopp-0.9.0-macos-universal.tar.gz"
  sha256 "eb0aa4cd5dd8d2ccaf4bcc2c69fc963abce2ca7843c7d85423840d872ecb6545"
  license :cannot_represent

  depends_on :macos

  def install
    bin.install "plopp"
  end

  test do
    assert_equal "plopp #{version}", shell_output("#{bin}/plopp --version").strip
    system bin/"plopp", "new", "Todo", "--template", "todo"
    assert_match "\"ok\":true", shell_output("#{bin}/plopp validate Todo.plppx --json")
  end
end
