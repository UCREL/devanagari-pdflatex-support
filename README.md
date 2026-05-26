# Devanagari support within pdflatex

This is to be used with the [devanagari LaTeX package](https://ctan.org/pkg/devanagari?lang=en) when you have to compile the LaTeX using *pdflatex*, otherwise if you can use *LuaLaTex* or *XeLaTeX* then it is recommend to use [babel](https://www.overleaf.com/learn/latex/Multilingual_typesetting_on_Overleaf_using_babel_and_fontspec) or [polyglossia](https://www.overleaf.com/learn/latex/Multilingual_typesetting_on_Overleaf_using_polyglossia_and_fontspec) as it does not require this pre-processing step as it natively supports unicode/utf-8, whereby the package requires the text to be written in [Velthuis transliteration](https://en.wikipedia.org/wiki/Velthuis) more specifically it is a two step process that requires going from Velthuis -> intermediate state (we call **vn**) -> Devanagari (we call **dn** for short). The intermediate state (**vn**) is what the *.tex* file requires after the `\dn` command, for example the **vn** for `कैंसर` is `k\4{\qva}sr` therefore to write this in the *.tex* file:

``` latex
\usepackage{devanagari}

\begin{document}

{\dn k\4{\qva}sr}

\end{document}
```

To get the **vn** is the main point of this codebase.
1. Build the docker image:
``` bash
docker build -t dn-to-vs:0.0.1 .
```
2. Run it like so:

``` bash
echo "कैंसर" | docker run --rm -i dn-to-vs:0.0.1
```

3. Run it with a file of devanagari texts:

``` bash
cat devanagari.txt | docker run --rm -i dn-to-vs:0.0.1
```

All of the **vn** text will be output to **stdout**.



## Development

It is highly recommended to use a Dev Container:

### Dev Container

A [dev container](https://containers.dev/) uses a docker container to create the required development environment, the Dockerfile we use for this dev container can be found at [./.devcontainer/Dockerfile](./.devcontainer/Dockerfile). To run it locally it requires docker to be installed, you can also run it in a cloud based code editor, for a list of supported editors/cloud editors see [the following webpage.](https://containers.dev/supporting)

To run for the first time on a local VSCode editor (a slightly more detailed and better guide on the [VSCode website](https://code.visualstudio.com/docs/devcontainers/tutorial)):
1. Ensure docker is running.
2. Ensure the VSCode [Dev Containers](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers) extension is installed in your VSCode editor.
3. Open the command pallete `CMD + SHIFT + P` and then select `Dev Containers: Rebuild and Reopen in Container`

To use **python** `uv run python`

If you have any trouble see the [VSCode website.](https://code.visualstudio.com/docs/devcontainers/tutorial).

## Acknowledgment

The codebase is a combination of other people's work (I have own wrapped it around a convenient docker image):
* Python code [./dn_to_vs.py](./dn_to_vs.py) that converts from Devanagari into Velthuis and then calls `devnag` to output the **vn** required text. This was taken from [https://gist.github.com/ritwikmishra/9f8d6de45aff8fbe959d4260269d9eeb](https://gist.github.com/ritwikmishra/9f8d6de45aff8fbe959d4260269d9eeb) which is a fork of [https://gist.github.com/shreevatsa/4d476ac26a367fa68984d8c06867d7dd](https://gist.github.com/shreevatsa/4d476ac26a367fa68984d8c06867d7dd) that was founded via this useful thread on [Tex stack exchange](https://tex.stackexchange.com/questions/408326/using-devanagri-package-in-latex)
* The [./devnag.c](./devnag.c) converts the Velthuis into **vn** which was taken from the original [devanagari LaTeX package](https://ctan.org/pkg/devanagari?lang=en)

**Note** the [./dn_to_vs.py](./dn_to_vs.py) has been modified within this codebase, the only modifications that have been done is in how the script handles input arguments (it now expects input from `stdin` only).
