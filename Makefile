## This is biography
## a public repo for some reason

current: target
-include target.mk
Ignore = target.mk

vim_session:
	bash -ic "vmt"

-include makestuff/perl.def

######################################################################

Sources += $(tsv_pgr_files)

## Try out the pgr/tsv paradigm!

## ccvpubs.pgr.addhead
## ccvpubs.TSV: ccvpubs.pgr.addhead
## ccvpubs.tsv.update

######################################################################

### Makestuff

Sources += Makefile

Ignore += makestuff
msrepo = https://github.com/dushoff

## ln -s ../makestuff . ## Do this first if you want a linked makestuff
Makefile: makestuff/00.stamp
makestuff/%.stamp: | makestuff
	- $(RM) makestuff/*.stamp
	cd makestuff && $(MAKE) pull
	touch $@
makestuff:
	git clone --depth 1 $(msrepo)/makestuff

-include makestuff/os.mk

-include makestuff/pgr.mk

-include makestuff/git.mk
-include makestuff/visual.mk
