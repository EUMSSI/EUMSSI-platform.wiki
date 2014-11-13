for f in Components Installation API
do
  pandoc -f markdown_github -o $f.tex $f.md
done
