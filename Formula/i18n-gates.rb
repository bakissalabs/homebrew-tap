# Written by the release workflow of https://github.com/bakissalabs/i18n-gates: do not edit.
class I18nGates < Formula
  include Language::Python::Virtualenv

  desc "Catch broken translations before your users do"
  homepage "https://github.com/bakissalabs/i18n-gates"
  url "https://files.pythonhosted.org/packages/3a/44/b8e8918f1ce1310b481d6c980c4e0a4587aee9ead95827dc18df6a56ef66/i18n_gates-1.1.0.tar.gz"
  sha256 "185ecbe569a3d02ad52299c24688a48ab7c1a77cc91fa1239e366e55cf5eb15a"
  license "MIT"

  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/i18n-gates --version")
    assert_match "few", shell_output("#{bin}/i18n-gates plurals pl")
  end
end
