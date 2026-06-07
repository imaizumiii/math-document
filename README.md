# math-document

高校生向けの数学の配布プリントを LaTeX で作るための雛形です。
論文や長いノートではなく、授業で単体配布できる A4 プリントを想定しています。

## 構成

```text
.
├── main.tex              # 文書の入口
├── latexmkrc             # latexmk のビルド設定
├── Makefile              # よく使うビルドコマンド
├── handouts/             # 配布プリント本体
├── style/                # 見た目、部品、自作コマンド
└── figures/              # 図版ファイル
```

## ビルド

LuaLaTeX と latexmk が使える環境で、次を実行します。

```sh
make
```

生成物を削除する場合:

```sh
make clean
```

## 書き方

- プリント本体は `handouts/` 以下に作り、`main.tex` から `\input{...}` します。
- まずは `handouts/sample.tex` をコピーして、タイトルと内容を書き換えます。
- `pointbox`、`examplebox`、`exercisebox`、`notebox` を使うと、配布プリントらしい区切りになります。
- よく使う数学記号や空欄用コマンドは `style/commands/` に追加します。
- 図は `figures/` に置き、本文から `\includegraphics` で参照します。

## 自作コマンドを増やす

「メソッド」のように使いたい TeX コマンドは、用途ごとに `style/commands/` へ置きます。

```text
style/
├── preamble.tex          # パッケージ読み込み
├── fonts.tex             # フォント設定
├── layout.tex            # 余白、段落、箇条書き
├── theme.tex             # 色
├── components.tex        # pointbox など大きめの部品
├── macros.tex            # 自作コマンドの入口
└── commands/
    ├── math.tex          # 数学記号、演算子
    └── worksheet.tex     # 空欄、解答欄など
```

追加の目安:

- 短い記号や便利コマンドは `style/commands/*.tex` に追加します。
- 見た目つきの大きな部品は `style/components.tex` に追加します。
- 色だけ変えるなら `style/theme.tex` に追加します。
- 余白や行間を変えるなら `style/layout.tex` に追加します。

新しい分類を作る場合は、たとえば `style/commands/graph.tex` を作ってから `style/macros.tex` に次を追加します。

```tex
\input{style/commands/graph}
```

## よく使う部品

```tex
\begin{pointbox}{今日のゴール}
\begin{itemize}
  \item 二次関数のグラフの形を説明できる。
\end{itemize}
\end{pointbox}

\begin{examplebox}[一緒に解く]
例題の本文を書く。
\answerspace[2]
\end{examplebox}

\begin{exercisebox}[自分で解く]
練習問題の本文を書く。
\answerspace[3]
\end{exercisebox}

\blankarea{2cm}

\begin{rightwritespace}{0.35\linewidth}{4cm}
左側には文章や数式を普通に書けます。
\[
  y = ax + b
\]
右側には図やメモを書き込む余白ができます。
\end{rightwritespace}
```
