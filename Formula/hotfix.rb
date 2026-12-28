class Hotfix < Formula
  desc "Terminal coding agent, Neo V7 full-screen TUI, and Rich REPL"
  homepage "https://hotfixcoder.com"
  url "https://files.pythonhosted.org/packages/47/8f/7c8986af89f035123a72274df8a2cb5347d7f508afae71c9c65edef88849/hotfix_coder-0.18.2.tar.gz"
  sha256 "c78acd0e8e9a4b5fa7118e7741b1d1f33676c60af22904e6b0d6922acfd899b8"
  license "MIT"

  depends_on "python@3.12"
  depends_on "uv"

  def install
    python = Formula["python@3.12"].opt_bin/"python3.12"
    ENV["UV_TOOL_DIR"] = libexec.to_s
    ENV["UV_TOOL_BIN_DIR"] = bin.to_s
    ENV["UV_PYTHON_INSTALL_DIR"] = (libexec/"python").to_s
    system "uv", "tool", "install", "--python", python, buildpath
  end

  test do
    assert_match "0.18.2", shell_output("#{bin}/hotfix --version")
  end
end
