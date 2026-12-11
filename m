Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796973395;
	b=ey+oChIUpEg6FHHCoQtIk9byDWUKR7B6OhO2hN4alhur7EIN8fZMcBBz0rEMeA9sNtEV
	 uHmynCXWkgBGL68rwqbrR2PX8zBj3G2Zvu74/sUcsb4OcemEg6zPyKG8WeTosqkbFcLC9
	 w+3DBqZ2kt47Cjk0d1STgTQAehcgeY/Q4pBBY23WO46uNCcOu+LUS+GCs6eWIEinvBg8P
	 dkVVaSboo9Y777eQnIVqqIlAQepvd00Yf6BtdgqwBoPHOcbPv1WO3k6zkB25c/f36Mecf
	 12yLhcCqttMLnX+vZfXG+61HGNmkPUj/S+TVp0s+BBQXztNMcUSUpLcvxQJjrxJqoew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=N6AUvIrs8G95FGxoleDFIxRwVG/xmZ/wUu+jzwQoZHU=;
	b=S+FHi5OiAOp0jP/e2TE9FAgeduILGZl3OxDsPpY+XMMJY2YuCAoyV08SV79DEhzgU5g6
	 4RWNe5EZaxyXXVCp1NQPj27qQx8J8E/ewU4njcvBrG56WQWR7XwHVXtWFtXlJefgHXQHq
	 IqAHyT1LLx+FsZEEOPT4lBbJgfSl5B/8Nk4fcso6gwgCkUHIrlO7K7QauVYjYiurLk4YH
	 5V/dPtQyWRBdjseCuxD9FhK4ZXEyntOn1I4WZ8yAril9zapdPg2Rd/bDCW6vBb0lhTPTw
	 7/j9xrCxJ6ksQ3LkWH0aQaLyNruGjBATdX79/vZU8LGPeQsNyXBj8u9w/qdMHEzXW6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FsSz4o+3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B43606A33C
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 07:16:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08B43606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FsSz4o+3
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4ea3c5afaso4199687b3.1
        for <linux-gpio@vger.kernel.org>; Thu, 10 Dec 2026 23:16:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796973394; cv=none;
        d=google.com; s=arc-20260327;
        b=gQ3H8c/yxtOyetArgsc9aDzUZfNKfB87k22oNCbPBEGPPKAfFYqB66THWyYnQNXiBd
         liK2ZDi2vkOw3Vmgpie7kqeZDhcNUUymcIFw7DT+5MBuc9DR/bGBeGb2AawGkNGpwtBN
         iLpFsumwIAQTNnYkQ2XfbW5VmDIpA089Bag2JLL4rwtL5V33z5QrlEFqUkwoEImzixEF
         zaHoGg2zBwn16SojZE+Vc21VezlIxU1sdJQ/qK1WtP9utQzWlh40JGHz9Q3Qubzzge7K
         iwChwP6kY9DPWlV57i8gztWEK6wjnxiAWHsx4pRs9dnG+uRLNFGprH09KAGff015/rPt
         cPxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=N6AUvIrs8G95FGxoleDFIxRwVG/xmZ/wUu+jzwQoZHU=;
        fh=BI1rk/yzILcU/4MirKqXeTphQ0DDMLHFTo4J9+uyxqY=;
        b=sDvLPY2hFs7KgHyNcOM1Fpv0d5W/HUuNdbAhXl3AaFg1WuuyHGbl1LvL2M6nsYMlLU
         W5y9vxzuWAyYRxW4Dd+DIxfj6gQRA7+J/1EQDMRvI5q3tnLQjAFYxRz5gfg3OV+iCNBL
         71B2owYd3ehtVp+HkWNa/wUjYH/6TaHGtjNxSu+IgpoKJjvOl5bHNGhBCvf/Yr0TLp3Z
         G+aZgAucf0M5Dx0Am+b7wgxCv1QAOJlflUFCd2x04tZlPb/HiU0Dv4+mjg617losVGRe
         qPuCQpB1T2nHIBTw9D4L5bGhTSYfPdSb9eOSpkIlWYWU348v61a2cOu0zEWjR4cGw+CG
         Mvxw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796973394; x=1797578194; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N6AUvIrs8G95FGxoleDFIxRwVG/xmZ/wUu+jzwQoZHU=;
        b=FsSz4o+3NtFndy6VOQYmL0hsbgt4tfIkxeW1eYOlcEKD2R6UpA6fC1ubE03HuDdt/a
         s0hndra7q9IVV9z4G6mMv/sz2qJ8S1Ygtb7EtXwTDqUH01Tm1GiPSpbPY59MMd/e5hTF
         uF2gjM1mthba0KoLHZtgA5p4mf8UlBgQitLUUOi2iuem0BKT2SX400ry5lIv0CTBgBgA
         0+lxV9Pk2GBok2lOHaWfAZyVJknC2N7zsw/43NKmbRZGHpvsKUrwCEccToY5+NAfnmI+
         u5lOrrwt22uqe+7InOKecV9JCkxQNeGRf0WVbG2OtPMI2ebtKT2Vn1Uk4XDhHZweG/qY
         HOJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973394; x=1797578194;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=N6AUvIrs8G95FGxoleDFIxRwVG/xmZ/wUu+jzwQoZHU=;
        b=VTKnExT6vua/2zUcDKyoniVQRTe7FGtfn2B6iehHw7FD/5xbnieh31cDPx6U37b+z8
         71o9F1lq0xckVNa3SaLQTgc8KWMvatct+7/4kpZAWNjIi6HRZF/7svjYLB5ZPe7mgjYP
         9e/IaEdy1iLHQ4+p7jCseme4De58T8GTpU2J5k1xCHQBB/mvRAuSKYVGlktwTjYmXjAS
         mURWHwcujM1djjFsbePq7FqjTNtvxHITzpIZBVNhBnl7WyRNEqlRP4vS1a+AWeI18Hst
         vGZCk8IVHtJV69pdI67Sxh61Vm6W/+VUeIzCXqRz1/N25nRW3KQwozNFIhRTusyEGWeh
         Y7/w==
X-Forwarded-Encrypted: i=1; AL+hErGaMKGbdxGJw0JhANcAB2Yx/i2ZLbk7klhkuIJtaifqtgxNQk+HnEwTb2UXAjmLOYVXvUffO8C3NDSo@vger.kernel.org
X-Gm-Message-State: APuU4Z8TxeRtwGrUMUtnGTrPCI60lJANRKS382/x6XTUZ0OLtClEPxZ7
	bzT4iomtaseNaLYnBTV2SGTNWgpNlGiKHEkbJbR4Ru9DvZOMnkDzDcyicXK9w4vNeMkzNpYBRW9
	hGlingAjWk2BbPx4OFQhS/NqDOmBpSLY=
X-Gm-Gg: AZFdTZfoauiNmasmgBup5N9aWuQNba7PfT4rV1H+GBkDPKSyb/2SEl48SQ6r9NtwJOq
	ANo3AC2jbf0qASKrOg7fHyNBpdLhkdmUf2nbZyCj5jyJ9RGVugh/3EAJOkOilU2a3llpBuUeqZP
	tYyO7eY1WeIYRnqUehlDAunDyP35tMZCJhxh8K/EEx8f5jERf53sdOU6SZldT4Cz1TDVpjPhWXT
	c0N75sOo8hnEv6/CqZy1nlLjkuyWBDBZgPFjbGdRCSDwgGw24yD/47ZQ5ErPIVvT+k7keterESf
	xUSvk4DLSOqXxXQgUUaA8/bIpD3gXOrjb0T3wFWz2RWMmgYBA+274gTsXsROtIXlsnJYf6stH4P
	Vvm/8ncnUrCTsklk66xgsdqsMlRdn8kiviOMivQ==
X-Received: by 2002:a05:690c:c50e:b0:8b3:5fe3:90a5 with SMTP id
 00721157ae682-8b75eb6aaafmr8324657b3.101.1796973393864; Thu, 10 Dec 2026
 23:16:33 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Timur Mirzoev <timurholcim@gmail.com>
Date: Fri, 11 Dec 2026 11:16:23 +0400
X-Gm-Features: Aa3M54ozuqc47LKnidFYBAUAkMnijphhzbN8T7HIhHPmBQGKUv5ScgX1gd9H0Ng
Message-ID: <CANRTNrMwu27kejOB=G3XoTKHuD5wbwvjymyEmThWB_zFkBH6Sg@mail.gmail.com>
Subject: pinctrl: intel: IRQ storm / soft lockup at boot: intel_gpio_irq()
 runs before the GPIO irq domain exists
To: mika.westerberg@linux.intel.com, andy@kernel.org
Cc: linusw@kernel.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

I am seeing an intermittent boot hang on a Meteor Lake-H laptop. The
kernel log, saved to efi-pstore
after softlockup_panic, points to a window in intel_gpio_probe() where
the parent GPIO interrupt is
already requested but the gpiochip (and its irq domain) is not registered yet.

Hardware : ASUS Vivobook Pro 15 N6506MJ (Core Ultra 7 155H, Meteor
Lake-H), BIOS N6506MJ.313 (latest)
GPIO     : INTC1083:00 (pinctrl_meteorlake, loaded as a module),
parent IRQ 14 (IO-APIC, fasteoi)
Kernel   : hangs captured on 7.3.8-1-cachyos (CachyOS build). The
NULL-domain window is confirmed on an
           untainted Arch kernel 7.3.7-arch1-1 (taint 0); see below. I
have not reproduced the full
           hang on the Arch kernel, only the window.
Frequency: about 3 of 4 warm reboots after a period of heavy dGPU use
hang; cold boots almost never.
           Warm reboots without prior load: 0 of 3 hung, although the
NULL-domain dispatch window is present
           there too (see below). My guess is that a hot machine means
more EC/ACPI activity (thermal,
           fan, AML) in the first seconds of boot. The probe then
waits longer before it reaches init_hw,
           so the storm is not quenched in time. This is only an
observation, not verified.

What happens (from two captured hangs, identical numbers in both):
- CPU 12, which serves IRQ 14, ends up at 100% hardirq time;
- IRQ 14 (INTC1083) fires about 220,000 times in 38 s; normally it
fires about 25 times per whole boot;
- the kernel reports "irq 130: nobody cared" and disables IRQ 130. Its
only handler is nvme_irq
  (IRQ 130 is an NVMe MSI-X queue vector), but it is reached *through*
intel_gpio_irq ->
  generic_handle_domain_irq -> handle_edge_irq;
- the soft lockup watchdog then panics. pinctrl_meteorlake is still
shown as "(+)" (loading)
  in the module list at the time of the panic.

GPIO hwirq 130 on this machine is the I2C-HID touchpad interrupt (ACPI
\_SB.PC00.I2C1.TPD0,
ASUP1A04, GpioInt Level ActiveLow, ExclusiveAndWake, pad GPP_E_2). The
same kprobe on
generic_handle_domain_irq confirms that, in normal boots, touchpad
interrupts arrive as hwirq=130.

My reading of drivers/pinctrl/intel/pinctrl-intel.c (current master):

  intel_gpio_probe():
      ret = devm_request_irq(pctrl->dev, irq, intel_gpio_irq,
                             IRQF_SHARED | IRQF_NO_THREAD,
dev_name(pctrl->dev), pctrl);
      ...
      girq->init_hw = intel_gpio_irq_init_hw;      /* masks GPI_IE,
clears GPI_IS */
      ret = devm_gpiochip_add_data(pctrl->dev, &pctrl->chip, pctrl);

  intel_gpio_irq():
      pending = readl(is) & readl(ie);
      for_each_set_bit(...)
          generic_handle_domain_irq(gc->irq.domain, padgrp->gpio_base
+ gpp_offset);

If firmware leaves a pad with GPI_IE set and GPI_IS pending, which
looks plausible after a warm reboot
because the touchpad keeps its level interrupt asserted, then IRQ 14
can fire between devm_request_irq()
and init_hw. In that window gc->irq.domain is still NULL. As far as I
understand,
irq_resolve_mapping(NULL, hwirq) falls back to irq_default_domain,
which on x86 is x86_vector_domain,
where hwirq == virq. So hwirq 130 is dispatched to virq 130, which is
the NVMe queue. nvme_irq returns
IRQ_NONE, the GPIO pad is never acked or masked, and intel_gpio_irq()
keeps returning IRQ_HANDLED
because pending != 0. The parent IRQ therefore re-triggers forever.

Normally init_hw would mask everything a moment later. In both hangs,
however, the task interrupted on
CPU 12 was in the middle of AML execution: _PRT evaluation from
thunderbolt nhi_pci_probe in one case,
acpi_tad_probe -> _GRT/_GWS evaluation in the other. My guess, which I
have not verified, is that the
probe thread then blocks on ACPI (acpi_gpiochip_add / opregion _REG)
before reaching init_hw, so the
storm never stops.

Direct evidence of the window (normal, non-hanging warm reboot,
pinctrl_meteorlake loaded from the
initramfs, kprobe "p:gpioirq generic_handle_domain_irq
domain=$arg1:x64 hwirq=$arg2:u32" plus a
kretprobe on intel_gpio_irq):

  [ 0.552037] systemd-modules-load: Inserted module 'pinctrl_meteorlake'
  <idle>-0 [008] d.h1. 0.579315: gpioirq: domain=0x0 hwirq=130
  <idle>-0 [008] d.h1. 0.579555: gpioret: ret=1      (intel_gpio_irq
returned IRQ_HANDLED)
  ... 19 such NULL-domain dispatches of hwirq 130 between 0.579 s and
0.585 s, then they stop
  (presumably init_hw masked the pad); the first dispatch with a real
domain is at 2.394 s.

Same on the untainted Arch kernel 7.3.7-arch1-1 (warm reboot,
pinctrl_meteorlake inserted at 0.514 s):

  <idle>-0 [008] d.h1. 0.534822: gpioirq:
(generic_handle_domain_irq+0x4/0x60) domain=0x0 hwirq=130
  <idle>-0 [008] d.h1. 0.535063: gpioret:
(__handle_irq_event_percpu+0x69/0x210 <- intel_gpio_irq) ret=1
  ... 19 NULL-domain dispatches of hwirq 130 between 0.535 s and 0.541
s, all returning IRQ_HANDLED;
  first dispatch with a real domain: 2.323568
domain=0xffff8c47c1816000 hwirq=130.
  /proc/interrupts on that kernel: "130: ... PCI-MSIX-0000:02:00.0
5-edge nvme0q5".

So on a warm reboot the touchpad pad is enabled and pending when IRQ
14 is requested, and
intel_gpio_irq() does call generic_handle_domain_irq() with a NULL
domain. Usually init_hw follows
within a few ms; in the hanging boots it apparently never does.

Possible fixes, if my reading is right:
 - mask and clear all GPI_IE/GPI_IS (intel_gpio_irq_init()) *before*
devm_request_irq() in
   intel_gpio_probe(); and/or
 - in intel_gpio_irq(), do not call generic_handle_domain_irq() while
the irq domain is not set up
   (e.g. check gc->irq.initialized / domain), and mask such pads instead.

Workaround that I am testing: put pinctrl_meteorlake into the
initramfs so it probes before most
ACPI-heavy drivers.

Excerpt of the efi-pstore log (round 3; round 5 is identical except
that the victim task was in acpi_tad_probe):

[   16.785832] irq 130: nobody cared (try booting with the "irqpoll" option)
[   16.785949] CPU: 12 UID: 0 PID: 555 Comm: (udev-worker) Tainted: G
         OE       7.3.8-1-cachyos #1 PREEMPT(full)
1e53464e08d533f31dde1a65e3b000586946104a
[   16.785954] Tainted: [O]=OOT_MODULE, [E]=UNSIGNED_MODULE
[   16.785954] Hardware name: ASUSTeK COMPUTER INC. ASUS Vivobook Pro
15 N6506MJ_Q533MJ/N6506MJ, BIOS N6506MJ.313 10/13/2025
[   16.785956] Call Trace:
[   16.785958]  <IRQ>
[   16.785960]  dump_stack_lvl+0x61/0x80
[   16.785965]  __report_bad_irq+0x3d/0xd0
[   16.785969]  note_interrupt.cold+0x86/0xd2
[   16.785972]  handle_edge_irq+0x10c/0x1f0
[   16.785975]  generic_handle_domain_irq+0x3c/0x60
[   16.785979]  intel_gpio_irq+0x15d/0x1a0
[   16.785982]  handle_irq_event+0x5f/0x110
[   16.785985]  handle_fasteoi_irq+0xaf/0x1b0
[   16.785988]  __common_interrupt+0x42/0x60
[   16.785991]  common_interrupt+0x8d/0xa0
[   16.785995]  asm_common_interrupt+0x26/0x40
[   16.786011]  sysvec_apic_timer_interrupt+0x74/0x80
[   16.786014]  </IRQ>
[   16.786014]  <TASK>
[   16.786015]  asm_sysvec_apic_timer_interrupt+0x1a/0x20
[   16.786025]  acpi_ds_exec_end_op+0x6e9/0x770
[   16.786028]  acpi_ps_parse_loop+0x563/0x9a0
[   16.786031]  acpi_ps_parse_aml+0x168/0x5a0
[   16.786033]  acpi_ps_execute_method+0x1db/0x310
[   16.786036]  acpi_ns_evaluate+0x3aa/0x510
[   16.786039]  acpi_ut_evaluate_object+0x80/0x270
[   16.786043]  acpi_rs_get_prt_method_data+0x5f/0xd0
[   16.786045]  acpi_get_irq_routing_table+0x6f/0xc0
[   16.786048]  acpi_pci_irq_find_prt_entry+0x8a/0x420
[   16.786056]  acpi_pci_irq_lookup+0x39/0x2c0
[   16.786058]  acpi_pci_irq_enable+0x9e/0x2e0
[   16.786063]  do_pci_enable_device+0xa7/0x170
[   16.786067]  pci_enable_device_flags+0x185/0x1c0
[   16.786069]  pcim_enable_device+0x41/0x80
[   16.786071]  nhi_pci_probe+0x78/0x1f0 [thunderbolt]
[   16.786129]  pci_device_probe+0x228/0x340
[   16.786134]  really_probe+0x1bc/0x510
[   16.786138]  __driver_probe_device+0x92/0x140
[   16.786140]  driver_probe_device+0x1e/0x110
[   16.786141]  __driver_attach+0xae/0x230
[   16.786144]  bus_for_each_dev+0x117/0x160
[   16.786147]  bus_add_driver+0x16a/0x2c0
[   16.786150]  driver_register+0x69/0x110
[   16.786152]  init_module+0x2f/0xff0 [thunderbolt]
[   16.786196]  do_one_initcall+0x12e/0x330
[   16.786230]  do_init_module+0x62/0x340
[   16.786232]  load_module+0x2f4d/0x30b0
[   16.786237]  __se_sys_finit_module+0x273/0x3e0
[   16.786240]  do_syscall_64+0x93/0x390
[   16.786251]  entry_SYSCALL_64_after_hwframe+0x76/0x7e
[   16.786270]  </TASK>
 ...
 watchdog: BUG: soft lockup - CPU#12 stuck for 38s! [(udev-worker):555]
 CPU#12 Utilization every 4000ms during lockup:
  #1:   2% system,  0% softirq, 100% hardirq,  0% idle   (same for #2..#5)
 CPU#12 Detect HardIRQ Time exceeds 50%. Most frequent HardIRQs:
  #1: 219181     irq#14
  #2: 46316     irq#130
 Kernel panic - not syncing: softlockup: hung tasks

I can test patches, and I can boot with extra tracing: a kprobe on
generic_handle_domain_irq that logs
domain and hwirq already runs in my diagnostic boot entry.

Thanks.
