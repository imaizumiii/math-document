# commands

TeX で使う自作コマンドを、用途ごとに分けて置く場所です。

## 追加の流れ

1. 既存の分類に合うなら、そのファイルに追記します。
   - 数学記号や演算子: `math.tex`
   - 空欄、解答欄、プリント補助: `worksheet.tex`
2. 新しい分類が必要なら、同じフォルダに `graph.tex` のようなファイルを作ります。
3. 作ったファイルを `../macros.tex` から `\input{style/commands/graph}` のように読み込みます。

## 書き方の例

```tex
\newcommand{\dsp}{\displaystyle}
\DeclareMathOperator{\lcm}{lcm}
\newcommand{\twoblanks}{\blank[5em]\quad\blank[5em]}
```

## 配布プリント用スペース

縦方向だけ空けたい場合:

```tex
\blankarea{2cm}
```

右側に図やメモを書き込むスペースを作り、左側に文章を書く場合:

```tex
\begin{rightwritespace}{0.35\linewidth}{4cm}
左側には文章や数式を普通に書けます。
\[
  y = ax + b
\]
\end{rightwritespace}
```
