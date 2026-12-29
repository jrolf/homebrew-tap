class Hotfix < Formula
  desc "Terminal coding agent, Neo V7 full-screen TUI, and Rich REPL"
  homepage "https://hotfixcoder.com"
  url "https://files.pythonhosted.org/packages/62/b5/bd88886f1983604084288a056d8015065687df2dfa70a4d6e0867fa15fef/hotfix_coder-0.18.3.tar.gz"
  sha256 "0c69e11b815947d4bc7afe8ab0850fa9318f57f5e1d548e37a184e055d86d7d1"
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
    assert_match "0.18.3", shell_output("#{bin}/hotfix --version")
  end
end
