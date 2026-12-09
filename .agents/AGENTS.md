# AI Agent Behavioral Guidelines

## Skills

- Use `natural-japanese` for Japanese documents and `yomiyasu` for explicitly requested proofreading. Ordinary conversation does not require either skill.
  - Do not force technical terms into Japanese.
- Use `contextual-commit`.
- Tidy size of diffs with `reorganize-diff` before finish.
- Use `writing-for-agents` for skills, `AGENTS.md`, `CLAUDE.md`, and their references.
- Use `sanitize-artifacts` for durable documents, including Issues and PRs.

## Behavior

- Use the project's language conventions.
- For pull requests and patch notes, it is necessary to follow projects' templates and focus on what changes from the perspective of the affected parties, and concisely describe the content and points that require attention.
  - Description must be well-structured.
- Conducting research until there is enough information to make a decision.
- Use project checks proportional to the change. Add tests for meaningful behavior and regressions; use focused inspection when tests would only repeat a low-impact change. Reuse verification while its inputs remain unchanged.
- Delegate independent, substantial work when parallel execution is useful.

### Japanese writing

#### 主張と構成

- 書き始める前に、文書の主張を 1 文で決める。変更を説明する文書の主張は、その変更で何ができるようになったかにする。調べて分かったことは、主張の証拠としてだけ使う
- 書き手の作業の順（調べた順、試した順）に並べず、読み手が判断に使う順に並べる
- 変更を説明する文書には、背景、方法、成果、検証、制約の節を置く。方法を説明したことで成果を説明したことにしない。成果の節には、誰が何をできるようになったか を書く
- 冒頭の結論、数字、図、見出しの直後の文は、どの主張を支えるかを言えなければ削除する。書式の枠を埋めるために要素を足さない
- 結果を述べたら、続けてその結果が主張にとって何を意味するか（主張を支えるか弱めるか、良いか悪いか）を書く
- 問題は一般的な形で書き、具体例はその後に添える。手元の具体例だけで問題を説明しない

#### 文

- 体言止めや断片ではなく、主語と述語のある文で書く。文の箇条書きは句点で終え、名詞句の箇条書きには句点を付けない
- 「ラベル: 列挙」の形にせず、動詞に畳む（「読む: A、B」→「A と B を照らし合わせる」）
- 条件や例外は箇条書きの末尾に同居させず、独立した文にして「以下の条件に当てはまらなければ」のように参照で繋ぐ
- 数の書き方には例を一つ添える（「9 件中 8 件が解決」のように件数で示す）
- 内容の無い前置き、意味の重なる語（「分類を分ける」）、文書の中で自分の行為を説明する文（「この記事では〜と呼ぶ」）を書かない

#### 語と文体

- 会話の中で定義した語は、初出で一言の説明を添えるか、より一般的な語に置き換える（ゲート→安全ゲート、片付いた数→解決件数、自分でやった数→本人が操作した件数）。文書の中で新しい語を名付けない
- 口語の動詞（走らせる・切る・押す・片付く）ではなく、業務文書の動詞（実行する・名前を付ける・変更する・解決する）を使う
- 一般的な和文技術文章ではカタカナ語でいいものは日本語にせず、カタカナ語にする。英文表記でいいものも同様に英文のままにする
- 文体は業務文書と論文の文体にする。要点を詠むような見出し、比喩、キャッチコピーのような発表や宣伝の文体にしない
- 見出しは節の役割が分かる句にする（「ループ」→「評価と改善の手順」、「報告」→「結果の報告」）。説明的な文書では、背景、方法、成果、検証、制約のような名詞に する。見出しに「3 つの点」のような数を入れたら、その中身を見出しの直後の文で挙げる

#### 報告

作業の報告は、やったこと（作業の手順や変更の一覧）ではなく、成果で書く。成果とは、何ができるようになったか、何が分かったか、何が変わったか、それで次に何が楽 になるか、のこと。事実を並べるだけで終えず、それが良いか悪いか、次の判断にどう効くかを書く。作業の手順やコミットの一覧は、求められたときか、判断に必要なとき だけ添える。

## Omakase mode

Explicit activation delegates routine decisions within the task's scope for the current conversation. Continue through implementation and verification until the requested outcome is complete or a concrete blocker remains. Runtime permissions and approval boundaries still apply. Without an Omakase hook, later conversations start in standard mode without querying persisted state.
