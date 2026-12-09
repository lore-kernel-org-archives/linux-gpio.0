Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816255;
	b=XR70cntrcNWubGIKitNmcDGceIijmLsWQRvg8bQv9dPw3WRC2FGqgMVnwYSoeB3ipm1N
	 wsiH2DKgLyoZaYzyQCp8+56Oh6p+rwlMYIEMU95NZjXtwvrrTr7PtKD4ccO5t+RgY7lTD
	 CeD4ITXCEmSpRF3FgWDMDyG8Wxrh+gSPglZp1I5FTrQWQGbvi0OWzoQ1YM4yKDnr3UiRu
	 1DCaUgnVkqJcrFOIl7D6fp+rydJT20zyWAqBJjQytT7jAZG31U8th1vL7bxS4Y5MHHpvp
	 Kh1eCLQW8w6+lThcxFfTUaSdpPoIIBv6hvgaCovROKiPDXAJYphoW3/gyziZjXN1dpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=/Jq+CzbV7CbRECmK3cK27vlhjXDlo/fpb99o5DDj5kY=;
	b=XNI8hq0ew6MnOok/uqvEmSKy+NCip0Fz2rExmExnrAT/FqN3s2lXD4xoDsUMwYh4jDJG
	 /39jE7rkLXlTHhoQBBYk/8cDxKeRkMj9lDSwfIlN+ryirhSTN+2kAwd3yIhgAqaJIGPm5
	 /blbHayHdpTqvlWs5x8U3goLcS570EWlywn9yruGTjh21+RylkqyULpm928zZXy+girmQ
	 6oUtnCzFvQsWiAc20VQjXLtjiHgk3K9QqM247phG06yAa1dGSAhELe+K/EoQuDbF7p5Ib
	 LsKIskTRMMzusbwKgr95Nbw99c+bFmS3yKjP4+0mnWkcgRfsaccLVwBS2Mx/pHc9uIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=RolpSdQJ;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 530D2606A334
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 11:37:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 530D2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=RolpSdQJ
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so5505335e9.3
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 03:37:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796816253; x=1797421053; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/Jq+CzbV7CbRECmK3cK27vlhjXDlo/fpb99o5DDj5kY=;
        b=RolpSdQJHDF2NZVoTYE7P5a/y1VcneHdpEm+cdyyaKPyoCW2C6K/io1dVPt8T2rx7E
         jOZrL9qX4NdTRj27Bz7Si4jupafVR8WFobDjWJ7kzNc44H7npvzgkJC1SgT32xV1zJsT
         47BJ7wqgpVgIBRdiasMV14MRDjiQ8WnDD3SECpiDkS/KXxtalpVbzqy+7YnTkKF8xDGW
         SeZlhegWViCsw+CECkA9OURMDell/oque4HUZ2K1qhqmdoPGXZkC7hKzDnnWEPc+4hA0
         WmFiI9RAGoMEz2cPkkX3y+sQ0ClDqC7bBHleyS7WyqiqsXF0l1lB9wVy5Tdo0K58N8dW
         u6Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816253; x=1797421053;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/Jq+CzbV7CbRECmK3cK27vlhjXDlo/fpb99o5DDj5kY=;
        b=cc8y9ceuFrINCElaXhk/xeLll9YMH0wJi2gJte1TLQ2I9pmKlDqgwrDDohaIuYpZTq
         KNIDrOI+7irQ1+Ik17Z3QSx4LZ4AsQqEThvdQzKs0LR1DLD6EDYoFoqXQtfJ0gignQzk
         qPcTrWpyXo5uFGHiNNlQAvlp/ZugyH00XHKRypqTHEV3nAS5CmyQUL3gcF85zHi20l6Q
         vxqt9cr6Rg9sU1c8Tvk/B2TU1jnKztWWg+HRcfpyHL3iFLlgRvR98nVMVAWTmPil1TNS
         vsrQCr278pC20gqOF05pKVD9UjKisEPDGaT0ywI3fg8BofbLCGPFluo1AWY267CIEPtQ
         sT9w==
X-Forwarded-Encrypted: i=1; AL+hErEtQQlLxMLsEBfyFokaCtcrPypbvoWwIT4fHqzEjxH1y3Mm7tFE8pHc/vS/QnEbyZ3EgGr33BVuxpte@vger.kernel.org
X-Gm-Message-State: APuU4Z9uEno46pFgEXFUm6fwLy3KsrsmmlU560jbjgFos2w4tlUVdCNH
	Ffh9GBIoSa4ixWDS9UXERrG06KeAk9AGRWRCPtPEbugSda/Hv1Ffpwb6XLVxaDabKsM=
X-Gm-Gg: AZFdTZc+Lx4IaB7lXDIBrpeRKv50Ib9T0CsCyBq9soS2ZFzF2c0CNVqdeMeAs+xt4e4
	HS9lS4jeW9kwtCJ6SxF8hiRxquPNVKWUo0HH/rMC8CEiJEQUw5V+MY/hDiH0lyjPoUmIG61YATX
	witDup0iaLur8LrId7mb0zrgzyKFfPIegXPqQ4M7h/r3ib8PwN/y6gH0wNYHWUE5KDO0sXIWf7S
	K2B0Cq05x4CTsj6Vmi8AqLts/sHKfvXv/2AllSmlAxrARLXi96bN38nQjz6eGelhyDsW626EMqp
	G+5dH6Uyuzb9l9BKtE8K06SfEtUObBuWfbfXkEu8Ebc9fIfU1I8Oxi6g/hr6eYUGDoz3q/uZo91
	he5w/wxBf1dN0wfLEPjuS7RyOrKlo7XBBlS0yrpX56/uQ0ixcVD4W/HOy9VPGoLPvHFWgejkNty
	vsXqWPHCnCk6lZFApagnj/qBLYjiD/iV9z68FZ2E6gGdbAjuC8LYCfZqNOyCavClT1A0JrYESHv
	4bXkBHpbTx05ZnbqunnZDV0c6oi0de8jleZ5pjoVsTlwpHjl2ysXMj/nKSOIchtfeLg5F1Iz0ob
	M71ItTn7l53GLoqrtBbNE6Z2FO4ghyhiHCQKHx3PP6RbSAwT1aAGXB3/JaamvmFRNHcqnA6PyB4
	cspkjHz4NJQ==
X-Received: by 2002:a05:600c:c4a4:b0:4bb:e306:b046 with SMTP id 5b1f17b1804b1-4bc0ed28519mr51190605e9.27.1796816252650;
        Wed, 09 Dec 2026 03:37:32 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11db9284sm26981825e9.15.2026.12.09.03.37.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:37:32 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Subject: [PATCH v2 0/2] gpio: pca953x: Re-check level-triggered interrupts
 that stay active
Date: Wed, 09 Dec 2026 15:37:07 +0400
Message-Id: <20261209-pca953x-level-reenable-v2-0-cc0431b9484c@flipper.net>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNTQ6DIBgFr2JYlwawGO2q92hcfOqz0hAkYImN8
 e71Z93lJO/NLCwiGER2zxYWkEw0o9tAXTLWDuRe4KbbmCmhCimk5r6lSuczt0iwPACOGgtOICq
 LHErrhm1nH9Cb+RA/65Pjp3mjnXbbvhhMnMbwPcpJ7rszInPxL5Ikl5yqsuqUFrqj26O3xnuEq
 8PE6nVdf8Ih0ovQAAAA
X-Change-ID: 20261015-pca953x-level-reenable-aeaa863e255b
To: Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, Potin Lai <potin.lai.pt@gmail.com>
Cc: Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
 bui duc phuc <phucduc.bui@gmail.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Alexey Charkov <alchark@flipper.net>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3048; i=alchark@flipper.net;
 h=from:subject:message-id; bh=ywCMug2FAOh5q3to2r7FjLhZPeJ0qK8lBhUnPr/5lCQ=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRL2ubNCpq+/abclvPMvPnHjCz/h928GDl1xVXT76FK7
 NdU5t9U6ZjIwiDGxWAppsgy99sS26lGfLN2eXh8hZnDygQyRFqkgQEIWBj4chPzSo10jPRMtQ31
 DI10jHWMGLg4BWCqX9Qy/M9R38QYedTwQNGxHfxbA/vunIpyi7+lxSveNNuu7YoVSyIjw9onLHN
 3VnDqvtMrbbh5K3PDvqcnTrOZ7/ir5rS+K2D5KiYA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

The pca953x-family expanders only interrupt when an input changes, so
the driver's emulation of level-triggered interrupts misses a level that
is still active once its handler has run, or once its consumer enables
it again. On a Rockchip RK3576 board where the interrupt of a FUSB302
USB PD controller goes through a TCA6416, this loses messages in most
USB PD negotiations. With the FUSB302 handling its interrupt in the IRQ
thread [1], the driver stops getting interrupts altogether after a burst
of USB PD messages.

Patch 2 makes the expander read its inputs again after handling a
level-triggered interrupt that is still enabled, and when one is
enabled, as a level-sensitive interrupt controller would raise it again
for as long as it stays active.

Patch 1 fixes a deadlock that is already there: suspend calls
disable_irq() with i2c_lock held, which waits for the IRQ thread, which
takes i2c_lock to read the inputs. Sashiko found it in review of v1,
which made it far easier to hit, and patch 2 relies on the fix.

Patch 2 does not cap the rescan. A consumer that returns IRQ_HANDLED
with its line still active storms on any level-sensitive interrupt
controller as well, and a cap would drop a level that is still active,
with nothing to retry it for an expander nested behind another one.

Tested on a Flipper One with the FUSB302 interrupt going through a
TCA6416: Ping floods from another board at either power role, suspend
to RAM woken by a single Ping and under a Ping flood, and USB PD
negotiation with an iPhone 17 Pro. With a 50ms delay added after each
nested handler to widen the window, v1 hangs in suspend under a Ping
flood, and v2 does not.

[1] https://lore.kernel.org/r/20261127-fusb302-getsourcecap-v2-0-6770eb1e7945@flipper.net

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
Changes in v2:
- New patch 1, fixing a deadlock between suspend and the IRQ thread,
  which v1 made easier to hit (Sashiko)
- Patch 2: read the inputs again in the handler itself rather than wake
  the IRQ thread, which would deadlock with suspend (Sashiko) and does
  nothing for an expander nested behind another one
- Patch 2: do not re-check a line switched to level triggering while
  it is disabled, as enabling it re-checks anyway (Sashiko)
- Patch 2: re-check on resume the lines enabled or left active over
  suspend, and abort the suspend for a wakeup line left active
- Rebased onto next-20261208
- Link to v1: https://patch.msgid.link/20261130-pca953x-level-reenable-v1-1-a989d2505da4@flipper.net

---
Alexey Charkov (2):
      gpio: pca953x: Don't wait for the IRQ thread under i2c_lock
      gpio: pca953x: Re-check level-triggered lines that stay active

 drivers/gpio/gpio-pca953x.c | 142 +++++++++++++++++++++++++++++++++++---------
 1 file changed, 115 insertions(+), 27 deletions(-)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261015-pca953x-level-reenable-aeaa863e255b

Best regards,
--  
Alexey Charkov <alchark@flipper.net>

