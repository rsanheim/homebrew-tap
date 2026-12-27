class GitAll < Formula
  desc "Parallel git operations across many repositories"
  homepage "https://github.com/rsanheim/git-all"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rsanheim/git-all/releases/download/v0.7.8/git-all-0.7.8-darwin-arm64.tar.gz"
      sha256 "dcfd8d8a56947df4ac3cab3799eb0452fd854116e0c6cc1e6cccdeaf04e13578"
    end
    on_intel do
      url "https://github.com/rsanheim/git-all/releases/download/v0.7.8/git-all-0.7.8-darwin-x86_64.tar.gz"
      sha256 "e525154ea83e9af886252fbd4fb4406338b0b800a53f83eb05c9fabb780daacc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rsanheim/git-all/releases/download/v0.7.8/git-all-0.7.8-linux-arm64.tar.gz"
      sha256 "5952f1e802314e94ea3a541ecc522bdd0d0254b0fb5f16a447732f0e0f7f6318"
    end
    on_intel do
      url "https://github.com/rsanheim/git-all/releases/download/v0.7.8/git-all-0.7.8-linux-x86_64.tar.gz"
      sha256 "0fec9949a5503ebf787c2f443c81deacd2e232f13a916550272689795b250036"
    end
  end

  def install
    bin.install "git-all"
    man1.install "git-all.1"
  end

  test do
    assert_match "git-all v#{version}", shell_output("#{bin}/git-all meta")
    assert_path_exists man1/"git-all.1"
  end
end
