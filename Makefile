LATEXMK = latexmk
TARGET = main.tex

.PHONY: all clean watch

all:
	$(LATEXMK) $(TARGET)

watch:
	$(LATEXMK) -pvc $(TARGET)

clean:
	$(LATEXMK) -C $(TARGET)
