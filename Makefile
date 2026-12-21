NAME = acpufreq
SYSV_LOC = /etc/init.d
SYSD_LOC = /etc/systemd/system
RAW_SYSV = acpufreq.is
INIT_LSB = acpufreq.init

SYSV_SCRIPT = $(RAW_SYSV)

PREFIX = /usr/local
MANPREFIX = $(PREFIX)/share/man
EGPREFIX = $(PREFIX)/share/doc/afreq
BIN_LOC = $(PREFIX)/bin
SBIN_LOC = $(PREFIX)/sbin
MAN_LOC = $(MANPREFIX)/man1
EXAMP_LOC = $(EGPREFIX)

include version.mk config.mk

all: afreq sysvserv sysdserv

afreq: manpage
	sed "s|@VERSION@|$(VERSION)|" afreq.sh > afreq
	chmod 755 afreq

manpage:
	sed "s|@VERSION|$(VERSION)|;s|@EXAMP_LOC|$(EXAMP_LOC)|" afreq.1.in > afreq.1

sysvserv:
	sed "s|acpufreq|$(NAME)|; s|placeholder|$(PREFIX)|" $(SYSV_SCRIPT) > $(NAME)

sysdserv:
	sed "s|acpufreq|$(NAME)|; s|placeholder|$(PREFIX)|" acpufreq.sysd > $(NAME).service

install: afreq
	mkdir -p $(DESTDIR)$(SBIN_LOC)
	cp afreq $(DESTDIR)$(SBIN_LOC)/afreq
	chmod 755 $(DESTDIR)$(SBIN_LOC)/afreq
	echo afreq installed in $(DESTDIR)$(SBIN_LOC)
	mkdir -p $(DESTDIR)$(MAN_LOC)
	cp -f afreq.1   $(DESTDIR)$(MAN_LOC)/afreq.1
	mkdir -p $(DESTDIR)$(EXAMP_LOC)
	cp -f afreqconfig $(DESTDIR)$(EXAMP_LOC)/afreqconfig
	cp -f examples/wireless-power-management.sh $(DESTDIR)$(EXAMP_LOC)/wireless-power-management.sh
	cp -f examples/wireless-power-management-ac.sh $(DESTDIR)$(EXAMP_LOC)/wireless-power-management-ac.sh
	cp -f examples/wireless-power-management-bat.sh $(DESTDIR)$(EXAMP_LOC)/wireless-power-management-bat.sh
	chmod 755 $(DESTDIR)$(EXAMP_LOC)/wireless-power-management.sh
	chmod 755 $(DESTDIR)$(EXAMP_LOC)/wireless-power-management-ac.sh
	chmod 755 $(DESTDIR)$(EXAMP_LOC)/wireless-power-management-bat.sh
	mkdir -p $(DESTDIR)$(BIN_LOC)
	cp perfmod.sh $(DESTDIR)$(BIN_LOC)/perfmod
	chmod 755 $(DESTDIR)$(BIN_LOC)/perfmod
	echo perfmod installed in $(DESTDIR)$(BIN_LOC)

install-on_ac_power:
	mkdir -p $(DESTDIR)$(BIN_LOC)
	cp on_ac_power $(DESTDIR)$(BIN_LOC)/on_ac_power
	chmod 755 $(DESTDIR)$(BIN_LOC)/on_ac_power
	echo on_ac_power installed in $(DESTDIR)$(BIN_LOC)

install-sysv: sysvserv
	mkdir -p $(DESTDIR)$(SYSV_LOC)
	cp $(NAME) $(DESTDIR)$(SYSV_LOC)/
	chmod 755 $(DESTDIR)$(SYSV_LOC)/$(NAME)
	echo sysvinit service: $(NAME) installed in $(DESTDIR)$(SYSV_LOC)

install-sysd: sysdserv
	mkdir -p $(DESTDIR)$(SYSD_LOC)
	cp $(NAME).service $(DESTDIR)$(SYSD_LOC)/
	echo systemd unit $(NAME).service installed in $(DESTDIR)$(SYSD_LOC)

install-all: install install-sysv install-sysd

uninstall:
	rm $(DESTDIR)$(SBIN_LOC)/afreq
	rm $(DESTDIR)$(MAN_LOC)/afreq.1
	rm -f $(DESTDIR)$(EXAMP_LOC)/afreqconfig
	rm -rf $(DESTDIR)$(EXAMP_LOC)
	echo afreq uninstalled from $(DESTDIR)$(SBIN_LOC)
	rm $(DESTDIR)$(BIN_LOC)/perfmod
	echo perfmod uninstalled from $(DESTDIR)$(BIN_LOC)
	rm -v $(DESTDIR)$(SYSV_LOC)/$(NAME)
	echo $(NAME) uninstalled from $(DESTDIR)$(SYSV_LOC)
	rm -v $(DESTDIR)$(SYSD_LOC)/$(NAME).service
	echo $(NAME).service uninstalled from $(DESTDIR)$(SYSD_LOC)

uninstall-on_ac_power:
	rm $(DESTDIR)$(BIN_LOC)/on_ac_power
	echo on_ac_power uninstalled from $(DESTDIR)$(BIN_LOC)

clean:
	rm -f $(NAME) $(NAME).service afreq afreq.1


.PHONY: install uninstall clean all
