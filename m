Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893162;
	b=MXLYTQAj9aNZTnsu+mkBdHd7hqBrFkg/ce3bpy+QDwVG0mwY//VDUr+mOKHhag7kDBwA
	 IlzBAd/lxvnBQq351iYxPS1oy66h3a47rJ4bjdpVN9SilNyO5nDZdp5Rfpl3SFI02KlAp
	 kCmLIrQyOFeFWk86j3FvPV9Cemv117SfCBQjIVusbHzWXrfnUoD9iDTSqquyjtXoZYZek
	 8iEtPF13r2g7ak2qey9hrj6CA56EGkl5kdd69uZBDCzoXD1Wl2Vr+XeH91I66bxyxoZxB
	 vyKgedQCAkpZxYdhJOXjUTizoDIRJvx4U3Lhh7B07m8ka56uGFhAdvZCBfLuTyIG/FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893162;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=RzxSsDFl3mofVlBFIanmSzS3Ufd8XL1yHTZEHbpzgC8=;
	b=pApATj7dVlbxWEnDAg21SKhFaabhRpXsug1oMwemFGDTAyNXlWdHHhPDMycLJ9rNpQ1K
	 rQ/FtiRmxgv12IsohkrRoBn3qwjnlQTUyROWvQEmdr1mm3f6bsYM3gZe4PNzix0fRS8/9
	 re5uidcv2QsPcajlZsPXZ0nRYzzdbD8RqaPR9wFjyubqTs/RtVJ1qWEnbS3hZuAyOAgHF
	 nc7YaZbNPZu2BIxpKnXX3hKRz2fAU5/piST2/gO8+BT47W7q+wRueEKpAECbkWth23rsW
	 I3ZOqBlQAeoXYBHPm9IJ+YKo5pVTsatMLDHwnJoyHJDKKZGKyfaFfN6tIzsPn7GPaXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kaihong.com;
	spf=pass smtp.mailfrom=kaihong.com;
	arc=none smtp.remote-ip=115.124.28.3
Received: from out28-3.mail.aliyun.com (out28-3.mail.aliyun.com [115.124.28.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45F67606A32D;
	Thu, 10 Dec 2026 08:59:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45F67606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kaihong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaihong.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1003112|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00266183-0.000115375-0.997223;FP=16680086441905057505|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034184;MF=wangxiaolei01@kaihong.com;NM=1;PH=DS;RN=12;RT=12;SR=0;TI=SMTPD_---.kKe1T7f_1796893150;
Received: from nj-vm-261.pxvirt.local(mailfrom:wangxiaolei01@kaihong.com fp:SMTPD_---.kKe1T7f_1796893150 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 16:59:11 +0800
From: Xiaolei Wang <wangxiaolei01@kaihong.com>
To: linusw@kernel.org,
	florian.fainelli@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	daniel@dragonzap.com,
	wangxiaolei01@kaihong.com,
	andrea.porta@suse.com,
	iivanov@suse.de,
	phil@raspberrypi.com
Cc: linux-gpio@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/2] pinctrl: rp1: fix RT sleep and clean up map freeing
Date: Thu, 10 Dec 2026 08:59:03 +0000
Message-Id: <20261210085905.3478639-1-wangxiaolei01@kaihong.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series contains two independent changes to the RP1 pinctrl driver:
a fix for a real PREEMPT_RT bug, and a cleanup that removes duplicated
code and a small leak.  They do not depend on each other.

Patch 1 makes the gpio and rio regmaps use raw spinlocks.  The gpio
irq_chip callbacks run in atomic context -- irq_set_type() is called with
the irq descriptor's raw spinlock held, and the driver itself disables
preemption and interrupts while touching the registers.  On PREEMPT_RT
the gpio regmap uses the default spinlock_t, which becomes a sleepable
rt_spin_lock, so writing a register field from that context sleeps and
triggers "sleeping function called from invalid context".

The rio regmap needs the same treatment.  The gpio chip is declared
.can_sleep = false, so ->get, ->set and ->get_direction may be called from
atomic context, and none of those paths touch the gpio regmap at all:
they go through rp1_get_value(), rp1_set_value(), rp1_get_dir() and
rp1_set_dir(), which reach the rio registers via regmap_field_read() /
regmap_field_write(), so the same sleepable rt_spin_lock applies.

Patch 2 replaces the open-coded dt_free_map callback with the core
pinctrl_utils_free_map() helper.  The local copy only frees config
arrays of CONFIGS_PIN maps, but the driver may also produce CONFIGS_GROUP
maps through the generic pinconf DT parser; their config arrays would be
leaked.  The core helper handles both types and removes the duplicate
code.

The RT bug was reproduced on a Raspberry Pi 5 with a PREEMPT_RT kernel
by requesting an edge-triggered GPIO line from userspace.  A full read
of the pinctrl debugfs "pins" file (all 54 pins) produces no warnings.

This patch was initially drafted with AI assistance and has been
reviewed and modified by me.

Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>
---
Changes in v3:
- Patch 1: also switch the rio regmap to a raw spinlock, as Andrea della
  Porta pointed out: the non-sleeping gpio callbacks read and write the
  rio registers, not the gpio ones.  The subject and the commit message
  were updated accordingly, and the commit message now states explicitly
  why the pads regmap is left unchanged.
- Patch 2: unchanged since v2.

Changes in v2:
- Patch 1: unchanged since v1.
- Patch 2: add the missing Fixes tag, which the automated Sashiko
  review flagged as a low severity issue:
  https://sashiko.dev/#/patchset/20261126035420.1836760-1-wangxiaolei01@kaihong.com?part=2
  The CONFIGS_GROUP config arrays are allocated by the generic pinconf
  DT parser, so the leak dates back to the commit that introduced this
  driver's open-coded dt_free_map callback.  No other change.

Link to v1: https://lore.kernel.org/all/20261126035420.1836760-1-wangxiaolei01@kaihong.com/


Xiaolei Wang (2):
  pinctrl: rp1: use raw spinlocks for the GPIO and RIO regmaps
  pinctrl: rp1: use pinctrl_utils_free_map() for map cleanup

 drivers/pinctrl/pinctrl-rp1.c | 18 ++++--------------
 1 file changed, 4 insertions(+), 14 deletions(-)

-- 
2.34.1

