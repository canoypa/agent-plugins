# GitHub Copilot（VS Code、GitHub.com、Copilot CLI）

Copilot での指示ファイルの置き場所や読み込まれ方を確かめるときに読む。Copilot はモデルを提供していないので、書き方は、使っているモデルの提供元のファイルを読む。

## 公式のページ

ここにないページは、ページ一覧から探す。

- ページ一覧
  - VS Code: https://code.visualstudio.com/llms.txt
  - GitHub Docs（Copilot）: https://docs.github.com/llms.txt
- どこに置くと、いつ何が読まれるか
  - 全体像: https://code.visualstudio.com/docs/agent-customization/overview
  - instructions（VS Code。優先順位もある）: https://code.visualstudio.com/docs/agent-customization/custom-instructions
  - skills（VS Code）: https://code.visualstudio.com/docs/agent-customization/agent-skills
  - custom agents（VS Code）: https://code.visualstudio.com/docs/agent-customization/custom-agents
  - hooks（VS Code）: https://code.visualstudio.com/docs/agent-customization/hooks
  - plugins（VS Code）: https://code.visualstudio.com/docs/agent-customization/agent-plugins
  - 種類 × 画面の対応表: https://docs.github.com/en/copilot/reference/custom-instructions-support
  - 機能 × IDE の対応表: https://docs.github.com/en/copilot/reference/customization-cheat-sheet
  - Copilot CLI の instructions: https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/add-custom-instructions
  - Copilot CLI の plugins: https://docs.github.com/en/copilot/reference/copilot-cli-reference/cli-plugin-reference
- 複数の指示がどう組み合わさるか
  - GitHub.com の優先順位: https://docs.github.com/en/copilot/concepts/prompting/response-customization
- 症状から原因を探す、読み込まれた指示を確かめる
  - 送られたプロンプトとログ（VS Code）: https://code.visualstudio.com/docs/agents/agent-troubleshooting/chat-debug-view
  - トラブルシューティング（VS Code）: https://code.visualstudio.com/docs/agents/agent-troubleshooting/troubleshooting

## 公式のページから読み取ったこと

ページは更新されるので、根拠にするときは、括弧のページを開いて今の記述で確かめる。

- 多くの画面とクライアントは、当てはまる指示ファイルを、優先順位を決めずに合わせて渡す。優先のされ方は、クライアントと機能によって違う。（GitHub.com の優先順位）
