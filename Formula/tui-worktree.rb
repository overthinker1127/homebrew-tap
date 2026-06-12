class TuiWorktree < Formula
  desc "Terminal UI for reviewing and managing Git worktrees"
  homepage "https://github.com/overthinker1127/tui-worktree"
  url "https://github.com/overthinker1127/tui-worktree/archive/refs/tags/v0.0.9.tar.gz"
  sha256 "21f6501d92f911b806c67869d21927ef1c6787b52a65299a1d17df3f5a8da40c"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w"), "./cmd/tui-worktree"
  end

  test do
    system "#{bin}/tui-worktree", "--help"
  end
end
