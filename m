Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271933;
	b=d6KqvTOa5u6yn8eRkG+BtwLH2B5ykUMz0ud5Lc6uBOrRfbB1RKqy53k30w9fN2EFbfxG
	 3RRbc9g/GfpqJfa0C5aosHmYtY4NktGAnQzYPnbctKJShPdCcqmG24URf2GO/puO8mGf2
	 p+FzYeZoEbgiLJYdBWAIlBsbPtiYJrkZyCycu1+n2zXGt9VFMhyJigT5jdZZPir5QuxDD
	 fK/ve0cGn9vRyk4F0Oe198IVQbLiJzpVdtrgaWSJQ9+reOsBYHDdhNacJIenoUT25gYlu
	 X/7ZSbOAxCE696pzozxjJCjJrP/TkeXykDve7rOM7ByNS0AdyEe0mOvCGuLneOtbcAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271933;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=1P7aaYrR6PfPOyQOAu4WgDuBDsx5D0aQqZRKQ7OzZnI=;
	b=PEOdM0H5XxyUwbfwWusnQU3B+5tShaYBPiQGYtt9Ko96p0pR5cWinmQRuyo+P1OgW0Jq
	 A7pB4Kf/m7aFZX3n9JQZCA8+hneSq7IkULsK0b/qycW6OTWXLgYSaet/mxYppL5fw8Qyp
	 EbcXDwsnGeZKYuosXiSHL7H8vuQAfbyl8ompYmCSs7R05HstzKoEOZTMCBBhIoKRFVZ1X
	 mXNn8ndp3iiqxXTkAULwQSfRfhKdpg33e38Vn61YRiSzltzhCQlCfmy3CGlTeNPiqhgbr
	 8ErOT0HTuD/3PRP5wJNcji8P+g/T68E1oB5YSXwxdLnaBVJHBHu036W663iBqR6w1NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jwEgoDSB;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CF13606A31D
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 18:12:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CF13606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jwEgoDSB
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-4cc89e86e9eso5831066b6e.3
        for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 10:12:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797271931; x=1797876731; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1P7aaYrR6PfPOyQOAu4WgDuBDsx5D0aQqZRKQ7OzZnI=;
        b=jwEgoDSBTaeZNXIAsvnqe/sEPtQ1HIq6qwtJyXAc92OIvPh6xDp+WzY0sT18A7mrX0
         EnG9qNk038adh1xMdPAjarpO+xWJZZ0bLU/fc0Ms+wQd+8F/GHOjDdrGqhF/MEUqnD8C
         f7c+iLCIFmySTU8Yc79J3kEFMNGmvfhblqFdh4gaCIKhnc6wm9NcYHYlqhARNzkYxzP2
         urYMg3XxHE7CwbPyHb18KEaOMqNhJRo/DsjikZx5+rmjkFtiLq0tFkr/06OqWSLXsVDl
         tF3wGA6nAMxYWVg9xl/tb+lp5bYpccM5B8icEu/XPzs9KraaHw49dJ0+MqKjt5SZWwsC
         g60w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797271931; x=1797876731;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1P7aaYrR6PfPOyQOAu4WgDuBDsx5D0aQqZRKQ7OzZnI=;
        b=O4B5m7D80P36zyPkdjl06uBldIgqfh61ktGksmce37o5nzGePSHWonF0caMWGZHcdh
         AdIo23pCbFB71kwjCkMaHeKzOPtB7OIJf9PCx+Iq2ZHZOOlO7WXHW7U/0+zFXoCok0b3
         1SwnmxPpodaPfz0LcsPLjbWzgktZ8k5HYf3BCz8jksP21CbYsX3xUcWOXxjS9whciSSi
         yCLrmCBcCiM+9Tn/yR9ItO2aXUiPwZjnUH23MbPVuG4Q3JrPbloRpr2q33Rxokc/Cqmv
         d3tPTjk0wxnCMzzIOdwcTrHsQYmXiziPZymQRQzSpRFko8VoGCrmwACuO8N2B/Qo9+Ym
         0qLQ==
X-Forwarded-Encrypted: i=1; AL+hErFoewAcWzRcoemGdHH7Gw8zRWXpiNUwtTHV2uoVprExkUsxe/vm89kvfDtcWAqhdio6ky/j7Ge/JwjU@vger.kernel.org
X-Gm-Message-State: APuU4Z8FGPfmEHhqi/4nvrFqbQfmTJw6ZAM4wU1ae2+W91HUZxqsIwW1
	sKmLXknQeSsblmZTR2KdC22l6sjpnhOVUR2m6t7kx3AT11BRG9ESkr0AFdVH8Lzks15XDJ1mju2
	BPpA1sxHuig==
X-Received: from oijn3.prod.google.com ([2002:a05:6808:a03:b0:56e:1052:7268])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6809:2747:10b0:580:3907:6d20
 with SMTP id 5614622812f47-580390794efmr239431b6e.65.1797271930575; Mon, 14
 Dec 2026 10:12:10 -0800 (PST)
Date: Mon, 14 Dec 2026 10:12:01 -0800
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214181201.524090-1-irogers@google.com>
Subject: [PATCH] pinctrl: mlxbf3: Return pin number from static pin table in mlxbf3_get_group_pins()
From: Ian Rogers <irogers@google.com>
To: Linus Walleij <linusw@kernel.org>
Cc: Asmaa Mnebhi <asmaa@nvidia.com>, llvm@lists.linux.dev, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

mlxbf3_get_group_pins() assigns `*pins = &selector;`, returning the
address of the pass-by-value parameter `selector` on the stack. Once
mlxbf3_get_group_pins() returns, pinctrl core callers (such as
pinctrl_get_group_pins(), pinmux_enable_setting(),
pinmux_disable_setting(), and debugfs) dereference a dangling stack
pointer.

Point `*pins` to `&mlxbf3_pins[selector].number` in the static
`mlxbf3_pins[]` table instead, which has static storage duration and
matches the `0..MLXBF3_MAX_GPIO_PINS - 1` group selectors reported by
mlxbf3_get_groups_count().

Fixes: d11f932808dc ("pinctrl: mlxbf3: Add pinctrl driver support")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Rogers <irogers@google.com>
---
Found by GCC 15.2 (-Wdangling-pointer=2) and Clang
(-Wlifetime-safety-dangling) on an x86_64 allyesconfig build; Gemini
helped audit the warning and draft the patch.

Reproduced in QEMU (x86_64) on an unmodified kernel with an ACPI SSDT
declaring MLNXBF34:00: before the patch, reading
/sys/kernel/debug/pinctrl/MLNXBF34:00-pinctrl-mlxbf3/pingroups read a
clobbered stack value as the pin number (1730178665), triggered
WARN_ON(!pname) in pinctrl_groups_show() (drivers/pinctrl/core.c:1843),
and failed with -EINVAL; after the patch, all 56 pin groups dump cleanly
with zero warnings (also verified under KASAN via a temporary KUnit test).

 drivers/pinctrl/pinctrl-mlxbf3.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pinctrl/pinctrl-mlxbf3.c b/drivers/pinctrl/pinctrl-mlxbf3.c
index a58827488664..f112645049c4 100644
--- a/drivers/pinctrl/pinctrl-mlxbf3.c
+++ b/drivers/pinctrl/pinctrl-mlxbf3.c
@@ -138,7 +138,7 @@ static int mlxbf3_get_group_pins(struct pinctrl_dev *pctldev,
 				 unsigned int *num_pins)
 {
 	/* return the dummy group for a single pin */
-	*pins = &selector;
+	*pins = &mlxbf3_pins[selector].number;
 	*num_pins = 1;
 
 	return 0;
-- 
2.56.1.987.g2ec0ab4260-goog

