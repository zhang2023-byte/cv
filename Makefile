XELATEX := xelatex
FLAGS   := -interaction=nonstopmode -halt-on-error

TARGETS := cv_zh.pdf cv_en.pdf

.PHONY: all zh en clean distclean site

all: $(TARGETS)

zh: cv_zh.pdf

en: cv_en.pdf

cv_zh.pdf: cv_zh.tex cvstyle.sty
	$(XELATEX) $(FLAGS) cv_zh.tex

cv_en.pdf: cv_en.tex cvstyle.sty
	$(XELATEX) $(FLAGS) cv_en.tex

site: $(TARGETS)
	mkdir -p dist
	cp -f site/index.html dist/index.html
	cp -f cv_zh.pdf dist/cv_zh.pdf
	cp -f cv_en.pdf dist/cv_en.pdf
	cp -f cv_zh.pdf dist/Jian_Zhang_CV_ZH.pdf
	cp -f cv_en.pdf dist/Jian_Zhang_CV_EN.pdf

clean:
	rm -f *.aux *.log *.out *.toc *.synctex.gz *.fls *.fdb_latexmk *.xdv

distclean: clean
	rm -f $(TARGETS)
	rm -rf dist
