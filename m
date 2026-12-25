Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798239491;
	b=Hu9UuRqFF6on6iVMGKE9fi44qX3Pmk51j72ow7biJetsCaspKO1TZFliOeSXOwSQyuX1
	 PRlfGcYDE2DarRQEe/2gr5Ezg0O2N5OHKPd++0tYpvoyh4FODauylFijqc6xW50wCjw4D
	 csxhGdRZNlGBui8nnFjjTMMe5ogX1HJ8YkBwZrK0SaXW1/VrDFiYeyk0YQ5ZttorOtPC8
	 6vQoSSlBu4SXvbI19KgZOX8HwRe+JRwHWXj0hxJ+XG4O+Qot/+wZ85o1NNx1CwWFOr6Ld
	 SoAVysPdo0aQzAAM55CD3yMPmxWvbrzg1kpsMJ2qfRTPf53CGnxAjwPqIZDLhzZanJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798239491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=7R7Cu3rZiBN6dsz+r0BM9pkJ2k4PeYstcld64bLEDv8=;
	b=T+MejLbMXNfrS9q4ToLjR+jrvkpdicDDvOosgJKnK63QA4xv70Ilgayq77vZOnka5xWg
	 5knADMlJ/tWCQN+EXnZX4PpSA2fGxyLxorTHO3RU8B37zbU9UZcVnSGtBHpkxl3QQjYql
	 H81PeJz15ukT1HiTRuFziVf48Dc2id9aGoFS/XUXnTlc6RemIBdXOh44BWImMOVsrWFkY
	 ExIbGMWKoV829yFqCl4QiOfdVQxKMOyH2y3kXTOmF1JcU6Ok3IN0h5+qNnvFhk5/ABOsq
	 c51quw5PY1bKVFe7/dXCGm/Ypmk163yXor5s45/zelIJi3UmSF+mRGVNzZtdLEGlzEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cykian.net;
	spf=pass smtp.mailfrom=cykian.net;
	dkim=pass header.d=cykian.net header.i=@cykian.net header.a=rsa-sha256 header.s=google header.b=L24bPHiu;
	arc=none smtp.remote-ip=209.85.221.181
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com [209.85.221.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6613A606A320
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 22:58:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6613A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cykian.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cykian.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cykian.net header.i=@cykian.net header.a=rsa-sha256 header.s=google header.b=L24bPHiu
Received: by mail-vk1-f181.google.com with SMTP id 71dfb90a1353d-5f1d78726f5so2415062e0c.3
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 14:58:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cykian.net; s=google; t=1798239490; x=1798844290; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7R7Cu3rZiBN6dsz+r0BM9pkJ2k4PeYstcld64bLEDv8=;
        b=L24bPHiuW6lkj//AVXvk3xBvXpj1VpvVAoEmxkfnvay2Wue21rrP44TPZTI3vBKmto
         GUxmSMVKYG4JvW0/XGNTMZcD3dW7/m6Cm63nr1Y0hUXBfhqudTfm9iyiWTi6sMT5rrgK
         1ND/5yKjwqDTtD7+5XgQF/BYXy8YHx59Iz7lo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798239490; x=1798844290;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7R7Cu3rZiBN6dsz+r0BM9pkJ2k4PeYstcld64bLEDv8=;
        b=I24ArRRHQLvr6RGtiIue1oONdlxXP2hVMms5weQulH8i4NcM4vIxinYfRjRJ50rq53
         elLLG92MHDbp7JteqLM9CJ2f8GfpEPTFxgZOn5nhLLMEH5Kt5CvQ9eLrilK3JqbLgZ7o
         NMaXKH3ik8wIbvv4bhaohR1bERQ4UEvYsGFQB9ySBwFwRit4U9jf3ukKw90zQxr8SDhe
         VbSmYXU7OPVOA2QOHnXZ7UScC86xONrEgcG5sS9EEkXfoP7Q3vrZOtfa0xindS9tIXbo
         A4yXA7SPkFYh0D8TDL4RsVVWLOMndGJ94fU6XkhrLSgFc34IZBDndtHoSynPi+OcMJsI
         nVDw==
X-Forwarded-Encrypted: i=1; AL+hErE0amdPDf00GEzNXs7NdJzqZIkIIhx/9w+YdO8IhJ1FlZQhKaEJG116Ms1g5qSKJzVg5QynRg/8JUF6@vger.kernel.org
X-Gm-Message-State: AB4q+uH3K1Z0b6jvEfesDlNxVvJCzgjMmtUFCs1HRIx/eO7AEzWlO06R
	VLUsomOlXjhWOm5cN3nUYSBip5kMtoiogNfra0AvF8THvPEkRac38bU6uqOG6d3n0QX8AM2EXIh
	PpQ+Jiw==
X-Gm-Gg: AZFdTZcTYbZfVgsyMOF/IQjkwadY4lUz1LUTrR0u2Ud/wdNBsGxZzldOmFaL87WuIgL
	Ob/CeNAfzwWtFgnY46PJlOhLelpk+66UrNbQ4h4RG5Z98adYCpBX3xnzA3kiljmslXv4vRbUJv+
	9hSiBbqTrMZbo6InOahFR4X4pI0LOEWtrSu44ZVA/4uIlyWaihTc0QX1Ljq7yXITseZ6tLY5fvv
	mpuYUqiEF+j4ssHJ4vbR/e6SwzI3olkXd9DIPY7pnOhlVkx/mx/0PiW2R8QP0x4wKD0N4R72K7h
	7D1XBzbvPSm7pOVWUKi3rR9LeLsaYk9vVtb9LC3loNEtqH162JrCmoFyc3hPvl7SbPyCDuwxGT+
	LFSH5fXYeg3wSwj1cHw1pf5xiM/m8x+Vn2WIreFi1iY4xzu6CbnZ+tHE0M/enzMFtQ0rM1hx+wb
	5lQRT6iHPUZtbYK52mq0fzXhtR8kt370LzSfj+TBL/QuyqaX/QGKLQCOhVvad9ymhyLUnBKFxB/
	k5N6et16LS1XbvzgR5iNkF+i7E+SLh/sinX+9qXr834YrlXPWSAoyj2OMalW94Qwue9wKisoGcl
	Ek7spn8WrxUKDy7awVUF/iEvv7doWn0A5F752zuQPAhJDNIn+3B4rdpyyPHaIZ+avh0EpTlwNXs
	sKdXbwsA=
X-Received: by 2002:a05:6122:4b14:b0:5ea:e223:5437 with SMTP id 71dfb90a1353d-5f1f4bb5becmr4378496e0c.12.1798239490075;
        Fri, 25 Dec 2026 14:58:10 -0800 (PST)
Received: from mail-vk1-f176.google.com (mail-vk1-f176.google.com. [209.85.221.176])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d9012763sm5709916e0c.4.2026.12.25.14.58.08
        for <linux-gpio@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 14:58:09 -0800 (PST)
Received: by mail-vk1-f176.google.com with SMTP id 71dfb90a1353d-5f1c79c8644so2373182e0c.1
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 14:58:08 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFGeV+n0tBMm3aeKTi5+ozw9gRI+DnJ31303SCv9Mb0voPVtV/DgAw2GeD42Wvoj3bXhq0S4Rmx3NZ9@vger.kernel.org
X-Received: by 2002:a05:6122:4f94:b0:5f1:d47f:4d7 with SMTP id
 71dfb90a1353d-5f1f4bb31d4mr3983552e0c.10.1798239487632; Fri, 25 Dec 2026
 14:58:07 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAARcAci8kyjyvHybfYi+sMr91JqOCDkzpGPed1E=GB9ScyEc2Q@mail.gmail.com>
In-Reply-To: <CAARcAci8kyjyvHybfYi+sMr91JqOCDkzpGPed1E=GB9ScyEc2Q@mail.gmail.com>
From: Bertrand <ba@cykian.net>
Date: Fri, 25 Dec 2026 14:57:30 -0800
X-Gmail-Original-Message-ID: <CAARcAciDCkQs1xnzAomxO6D9RWxSyiWBrFnb=WWoNv9SF0oPgQ@mail.gmail.com>
X-Gm-Features: Aa3M54rsi5ijgcTY6X2ss_lnT_rSddL7Ml645QJ9-q75PwuXkkO4rcN9vaX-cuQ
Message-ID: <CAARcAciDCkQs1xnzAomxO6D9RWxSyiWBrFnb=WWoNv9SF0oPgQ@mail.gmail.com>
Subject: pinctrl: cherryview: INTMASK accesses fail under chv_lock, I2C-HID
 touchpad IRQ stays masked
To: Mika Westerberg <mika.westerberg@linux.intel.com>, Andy Shevchenko <andy@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org, 
	Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, linux-input@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

On a Braswell laptop the I2C-HID touchpad stops working regularly
until its driver is rebound. The cause is the touchpad's bit in the GPIO
controller's INTMASK register: it ends up cleared while the irq core
believes the IRQ is unmasked, so the asserted level interrupt never
fires again.

On mainline 7.4 with debug checks added to pinctrl-cherryview, I caught
INTMASK accesses failing four times while chv_lock was held: reads that
returned all ones, and writes that did not take effect, including one
lost unmask, which is exactly the freeze. These are the two symptoms of
erratum CHT34, although I cannot confirm it is that erratum. Either way,
the existing mitigation (chv_lock) does not prevent them, possibly
because firmware accesses the GPIO registers at the same time. A
proposed fix is at the end: keep a copy of INTMASK, use it instead of
reading the register, and verify every write. With it, both a lost mask
and a lost unmask were caught and repaired on the first rewrite.

Hardware
- ASUS E402SA, BIOS E402SA.301 (04/16/2019), Celeron N3160 (Braswell)
- Touchpad: ACPI FTE1000:00, HID 0B05:0101 (i2c_hid_acpi + hid-asus),
  on I2C controller 808622C1:03, alone on its bus
- Interrupt: GpioInt, level, active low; INT33FF:01 (north, uid 2),
  pin 21, interrupt line 2 (INTMASK bit 2)

Why a lost write matters here
i2c-hid requests the IRQ as threaded, IRQF_ONESHOT, level. So for every
input report the irq core masks the line (INTMASK c10f -> c10b) and,
after the thread has run, unmasks it again (c10b -> c10f): thousands of
INTMASK read-modify-writes a minute while the touchpad is in use. If one
unmask write is lost, the bit stays clear; the irq core thinks the line
is unmasked and never touches it again; the touchpad holds the line low
and waits forever.

1. The freeze (Ubuntu 7.0.14-based kernel, 2026-12-22)
A locally modified i2c-hid (debug only, tainted O) checked every 0.5 s
whether the line stayed low without an interrupt, and dumped the state:

  i2c_hid_acpi i2c-FTE1000:00: interrupt stalled: line low, masked=0
inprogress=0 disabled=0
  i2c_hid_acpi i2c-FTE1000:00: INT33FF:01 INTSTAT=00000000 INTMASK=0000c10b
  i2c_hid_acpi i2c-FTE1000:00: rewriting the interrupt mask
  i2c_hid_acpi i2c-FTE1000:00: interrupt working again after 1 tries

masked/inprogress/disabled are irqd_irq_masked(), irqd_irq_inprogress()
and irqd_irq_disabled(). INTMASK is exactly the "masked" value c10b. A
freeze the day before showed the same pin state (GPIORXSTATE 0, no
interrupts, device answering feature requests over I2C). Calling the
chip's irq_mask and irq_unmask fixed it at once.

2. Mainline 7.4, failed INTMASK accesses under chv_lock
To rule out the Ubuntu kernel and my i2c-hid change, I built mainline
7.4 (stock i2c-hid and hid-asus, kernel not tainted) with checks in
pinctrl-cherryview, all done with chv_lock held:
- after every INTMASK write, read it back; on a mismatch, log and write
  again (up to 5 times);
- keep the last value Linux wrote, and compare each read of INTMASK
  with it, before each mask/unmask and once a second;
- check the interrupt line read from PADCTRL0 against intr_lines[];
- log INTMASK writes made by AML through the address space handler.

2026-12-24 23:17:05, uptime 15 h (first version of the checks, which
only did the read-back):

  cherryview-pinctrl INT33FF:01: chv-debug: INTMASK write lost: wrote
ffffffff, read back fffffffb (line 2)

An unmask of line 2 that did not take effect. The values are also
wrong: INTMASK should be c10f. The read before the write must have
returned fffffffb or ffffffff, so an earlier read had probably returned
all ones and its value was written back.

2026-12-25 05:13:28, uptime 5 h 30 min (current version):

  cherryview-pinctrl INT33FF:01: chv-debug: INTMASK write lost: wrote
0000c10b, read back ffffffff (line 2)
  cherryview-pinctrl INT33FF:01: chv-debug: INTMASK write took after 1 rewrites

A mask of line 2. The read before it matched the kept value (c10f), so
the driver wrote the right value, but the read-back returned all ones.
After one rewrite the read-back was right.

2026-12-25 12:43:40, uptime 4 h, with the proposed fix below (plus the
same logging):

  cherryview-pinctrl INT33FF:01: chv-debug: INTMASK write lost: wrote
0000c10b, read back 0000c10f; fix rewriting
  cherryview-pinctrl INT33FF:01: chv-debug: INTMASK write took after 1
rewrites (fix worked)

A mask of line 2 whose write did not take effect: the read-back returned
the previous value, c10f, not all ones. The rewrite took. The same loss
on an unmask would have left the touchpad frozen.

18 minutes later, the same boot:

  cherryview-pinctrl INT33FF:01: chv-debug: INTMASK write lost: wrote
0000c10f, read back 0000c10b; fix rewriting
  cherryview-pinctrl INT33FF:01: chv-debug: INTMASK write took after 1
rewrites (fix worked)

That is the lost unmask: INTMASK still held the masked value c10b. With
the current driver this is exactly the frozen state of observation 1.
The rewrite took, and the touchpad kept working.

Over these boots (about 50000 and 226000 touchpad interrupts, each with
two INTMASK writes):
- INTMASK always matched the value Linux last wrote at the once-a-second
  check, so nothing else (firmware, SMM) changes it behind our back;
- no PADCTRL0 read returned a wrong interrupt line;
- no AML access to INTMASK.
Nothing else was in the kernel log within 8 s of any of the events.

Is this erratum CHT34?
The symptoms match exactly the erratum the chv_lock comment cites
(Intel Atom Z8000 Processor Series Specification Update, 332067-012,
July 2017):

  CHT34 Multiple Drivers That Access the GPIO Registers Concurrently May
  Result in Unpredictable System Behavior
  Problem: The PCU (Platform Control Unit) in SoC may not be able to
  process concurrent accesses to the GPIO registers. Due to this
  sighting, read instructions may return 0xFFFFFFFF and write
  instructions may be dropped.
  Workaround: It is possible for the driver to contain a workaround for
  this erratum.
  Status: No Fix

But I am not sure it is CHT34:
- The erratum is documented for the Atom Z8000 (Cherry Trail). I could
  not get the specification update for the N3000 series (Braswell), so I
  do not know whether it lists CHT34 or an equivalent, or other GPIO
  errata.
- The erratum is about concurrent accesses, and I cannot see any: every
  failure happened with chv_lock held, so no other Linux access to any
  of the four GPIO controllers was in progress.

Either way, the mitigation in place is not effective on this machine.
chv_lock only serializes the accesses Linux makes. If something outside
Linux also accesses the GPIO registers, for example firmware in SMM or
another agent in the SoC, the lock cannot prevent it; I have no way to
see such accesses from the OS. (They do not seem to change INTMASK: it
always held the value Linux last wrote at the once-a-second check.) Or
the failure can happen without concurrent accesses at all. The proposed
fix does not depend on which: it never trusts a read of INTMASK, and it
verifies each write, which covers both symptoms the erratum describes.

What I ruled out
- The DSDT and all 9 SSDTs do not access INTMASK. The only direct
  accesses to the north controller (base 0xFED88000) are offset 0x200 in
  _PTS-time code (no system sleep happened) and pad 0x4428 in _PS0/_PS3
  of a device whose _STA returns 0. No method uses the address space
  pinctrl-cherryview installs a handler for.
- The device did not reset itself before the freezes (I traced every
  input report).

Proposed fix
Keep the last value written to INTMASK in the community context, build
mask/unmask from it instead of reading the register, and read back after
each write, writing again on a mismatch. The kept value also serves the
suspend path. It is read from the hardware once at probe (two equal
reads), and AML writes through the address space handler update it.
This relies on nothing but Linux writing INTMASK, which the checks
above support. It does not cover the PADCTRL0 read in mask/unmask and
ack; no bad PADCTRL0 read was seen.

Caveat: *if* this is indeed CHT34 (unproven, it could be something else),
on some systems, firmware (SMM, for example) may write INTMASK
itself, for lines it uses or for the GPE-only lines. The current
read-modify-write keeps such changes; with this fix, the next mask or
unmask by Linux would overwrite them with the kept value. I saw no such
write here (INTMASK always matched the kept value at the once-a-second
check), but I cannot rule it out on other machines. This trades a
hypothetical problem for a very practical one: without the fix, the
touchpad randomly stops working until the driver is rebound, which makes
the laptop close to unusable for most users. So the balance seems to be
in favour of the fix. If someone has a better idea, please chime in...

The patch below is against v7.4 and builds without warnings. I have
tested it on this laptop (7.4 with this patch plus the logging shown in
the observations above), so far for about 7 hours of normal use over 4
boots, with about 450000 touchpad interrupts in the longest one. In that
time it caught and repaired two lost writes on the first rewrite, the
lost mask at 12:43:40 and the lost unmask at 13:01:38 shown above, and
the touchpad never froze. Without the patch, the second one would have
left the touchpad frozen. No write needed more than one rewrite. So it
seems to fix the problem.

Please consider applying this fix, or one along these lines. If you see
a better way to fix this, please help.

--- a/drivers/pinctrl/intel/pinctrl-cherryview.c
+++ b/drivers/pinctrl/intel/pinctrl-cherryview.c
@@ -82,10 +82,12 @@
  * struct intel_community_context - community context for Cherryview
  * @intr_lines: Mapping between 16 HW interrupt wires and GPIO offset
(in GPIO number space)
  * @saved_intmask: Interrupt mask saved for system sleep
+ * @intmask: Last value written to INTMASK
  */
 struct intel_community_context {
  unsigned int intr_lines[16];
  u32 saved_intmask;
+ u32 intmask;
 };

 #define PINMODE_INVERT_OE BIT(15)
@@ -580,6 +582,50 @@
  readl(reg);
 }

+/*
+ * On some machines (seen on Braswell), an access to INTMASK sometimes
+ * fails even with chv_lock held: a write does not take effect, or a read
+ * returns all ones. A lost unmask leaves a level interrupt masked for good.
+ * So keep the value we wrote, use it instead of reading the register
+ * back, and verify each write. Must be called with chv_lock held.
+ */
+#define CHV_INTMASK_RETRIES 5
+
+static void chv_write_intmask(struct intel_pinctrl *pctrl, u32 value)
+{
+ struct intel_community_context *cctx = &pctrl->context.communities[0];
+ const struct intel_community *community = &pctrl->communities[0];
+ void __iomem *reg = community->regs + CHV_INTMASK;
+ int i;
+
+ cctx->intmask = value;
+
+ for (i = 0; i <= CHV_INTMASK_RETRIES; i++) {
+ writel(value, reg);
+ if (readl(reg) == value)
+ return;
+ }
+
+ dev_warn_ratelimited(pctrl->dev, "INTMASK write of %08x failed\n", value);
+}
+
+static u32 chv_read_intmask_hw(struct intel_pinctrl *pctrl)
+{
+ u32 value, again;
+ int i;
+
+ /* Two equal reads in a row, see chv_write_intmask() */
+ value = chv_pctrl_readl(pctrl, CHV_INTMASK);
+ for (i = 0; i < CHV_INTMASK_RETRIES; i++) {
+ again = chv_pctrl_readl(pctrl, CHV_INTMASK);
+ if (again == value)
+ break;
+ value = again;
+ }
+
+ return value;
+}
+
 static void __iomem *chv_padreg(struct intel_pinctrl *pctrl, unsigned
int offset,
  unsigned int reg)
 {
@@ -1191,12 +1237,12 @@
  intr_line &= CHV_PADCTRL0_INTSEL_MASK;
  intr_line >>= CHV_PADCTRL0_INTSEL_SHIFT;

- value = chv_pctrl_readl(pctrl, CHV_INTMASK);
+ value = pctrl->context.communities[0].intmask;
  if (mask)
  value &= ~BIT(intr_line);
  else
  value |= BIT(intr_line);
- chv_pctrl_writel(pctrl, CHV_INTMASK, value);
+ chv_write_intmask(pctrl, value);
 }

 static void chv_gpio_irq_mask(struct irq_data *d)
@@ -1490,6 +1536,8 @@
  struct intel_pinctrl *pctrl = gpiochip_get_data(chip);
  const struct intel_community *community = &pctrl->communities[0];

+ guard(raw_spinlock_irqsave)(&chv_lock);
+
  /*
  * The same set of machines in chv_no_valid_mask[] have incorrectly
  * configured GPIOs that generate spurious interrupts so we use
@@ -1502,7 +1550,7 @@
  * Mask all interrupts the community is able to generate
  * but leave the ones that can only generate GPEs unmasked.
  */
- chv_pctrl_writel(pctrl, CHV_INTMASK, GENMASK(31, community->nirqs));
+ chv_write_intmask(pctrl, GENMASK(31, community->nirqs));
  }

  /* Clear all interrupts */
@@ -1570,7 +1618,9 @@

  guard(raw_spinlock_irqsave)(&chv_lock);

- if (function == ACPI_WRITE)
+ if (function == ACPI_WRITE && address == CHV_INTMASK)
+ chv_write_intmask(pctrl, *value);
+ else if (function == ACPI_WRITE)
  chv_pctrl_writel(pctrl, address, *value);
  else if (function == ACPI_READ)
  *value = chv_pctrl_readl(pctrl, address);
@@ -1632,6 +1682,10 @@
  for (i = 0; i < ARRAY_SIZE(cctx->intr_lines); i++)
  cctx->intr_lines[i] = CHV_INVALID_HWIRQ;

+ /* Keep the mask the BIOS set up, see chv_write_intmask() */
+ scoped_guard(raw_spinlock_irqsave, &chv_lock)
+ cctx->intmask = chv_read_intmask_hw(pctrl);
+
  irq = platform_get_irq(pdev, 0);
  if (irq < 0)
  return irq;
@@ -1679,7 +1733,7 @@

  guard(raw_spinlock_irqsave)(&chv_lock);

- cctx->saved_intmask = chv_pctrl_readl(pctrl, CHV_INTMASK);
+ cctx->saved_intmask = cctx->intmask;

  for (i = 0; i < pctrl->soc->npins; i++) {
  const struct pinctrl_pin_desc *desc;
@@ -1711,7 +1765,7 @@
  * registers because we don't know in which state BIOS left them
  * upon exiting suspend.
  */
- chv_pctrl_writel(pctrl, CHV_INTMASK, 0x0000);
+ chv_write_intmask(pctrl, 0x0000);

  for (i = 0; i < pctrl->soc->npins; i++) {
  const struct pinctrl_pin_desc *desc;
@@ -1744,7 +1798,7 @@
  * the interrupt mask register as well.
  */
  chv_pctrl_writel(pctrl, CHV_INTSTAT, 0xffff);
- chv_pctrl_writel(pctrl, CHV_INTMASK, cctx->saved_intmask);
+ chv_write_intmask(pctrl, cctx->saved_intmask);

  return 0;
 }

Thanks,
Bertrand Achard
