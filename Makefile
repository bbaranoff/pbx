# pbx - nothing to build; make check: the templates are there
.PHONY: check
check:
	@for f in pjsip extensions rtp modules manager-osmo dongle bluetooth-chan-mobile; do \
	  [ -s configs/$$f.conf ] || { echo "configs/$$f.conf manquant ou vide"; exit 1; }; done
	@echo "pbx : 7 gabarits"
