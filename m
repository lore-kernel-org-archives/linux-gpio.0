Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575998;
	b=rowrYgqk42vL1rMJDCsGMMtbdDn77axCoRANAACDvFcnj0rnws30NHkbYwTqcvwv7PYh
	 d65l/bN4qH8AnlryrETU9aMGisMHCK6L8l2VcPRjFTRISgVbJpMnyf4uEb6qWRgBqGndw
	 0OHOft/H66h+zOwfVXwmLXpFSGfDQfDgpHxUjrfIT2dju5/29nWJ0PORaS9WNxLBMYoaB
	 YWaqzV9yp68oWWNGO7y5iB0lBdALa+lH6iLxhnk0K/sV1adenwu25HLKBaUTAQL33lEIo
	 Y7xEh8R14OswCk2tPlNerx4SbT49fkVWDxGFLOU0/GR0w/hlQPYKxsUGuc9tzcxLvFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uij8G1X3ZZOEwPDHsW+0JuA9d7E03GZMUDoR2gCIhYc=;
	b=RqGSMIDpBlxLKsg1/W1T72vGZ2dJwOLbqvQiseDKHfBYVZZeNdq1UjePGuPZSp5d8S4D
	 RarG1/A0/v8pPNKhlb9xsD0V5G5XdQJSbU10YzgNmyLHOvdHC4QjR2RqN89ycSNpa1TLh
	 2AKjXorvMk3L+eAdGJKnyC41vB992bsWQrTFdCBlOhh288JSoB36xa0lR9PWfXtFQbHZe
	 +d9tybNSCc+td0TmM9amRiWMfe7UL4dZrMHxELa0qUAbtIaP+fWydDVDJcRawQ+DiIYR1
	 hC5iBSBsS30BMvI6jr2n0qx1VACzQvC5sAXeEkQGYXvl1pAgZJPjUE0Qj5AXBMhNJ/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P5YrLmj9;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 036B3606A695
	for <linux-gpio@vger.kernel.org>; Tue, 29 Dec 2026 20:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 036B3606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P5YrLmj9
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-5624ef6e300so5982781cf.0
        for <linux-gpio@vger.kernel.org>; Tue, 29 Dec 2026 12:26:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575997; x=1799180797; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uij8G1X3ZZOEwPDHsW+0JuA9d7E03GZMUDoR2gCIhYc=;
        b=P5YrLmj98U7ybp/Jq9cweoRbwPw6jD1AOKDlnQ6VmbYuhyjtsUhP+lW3bZtxcvLrAN
         Om4Vz7vWLtkn7iJSoSPHHNf6HegMf5LZic6aBg3ABICmBHOCmC4ApHiPqKvuCkM1zgz2
         TSDNwQVuutocpCX4rE68HrbGb7coJOnMr0+UKIvtlkb6Wg4iqf34Xv5rKDrL23rpkfb/
         YjIMh+4nR12zzqHhZUqwKjBZvaHXCVRofxe3tLXeYwwhhTs+6gGcmF0M8lNr5vvdjRus
         He3VTR6eSUoTVnAE4uSscMX28lRZpSsPDPapWPuxYCH6V7WjIVp3J58l88YNs3ffxJcU
         tc8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575997; x=1799180797;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uij8G1X3ZZOEwPDHsW+0JuA9d7E03GZMUDoR2gCIhYc=;
        b=e7yRmaRlIIDY9e60U1DAisR6VjWQkXZ/B2p0rabITGMue9Iila4jQnQ5IFFy3cDKUX
         UgfCROWbip9VNWJ9r0/ka9i27K8cX+CWG2SlyEqeMqCLTimxcpGhpw00khkW2s5tX7oD
         r4qesyPY80mqI/IFE0J0Ucif9R5wAO6yCgcBtequGRqgcmWUbB46KyNuqlvavPkInvF/
         Cg2uGPW19NCWFfpxKB3V0KuqkZCh/N7C8knQ60/vTvDTZlWkEHJErRTp0g1CtbvTIPze
         1547+HY4gRcrJdp24MieUklpfK9YbBr2aaDT2iFM/O23RO3lV5XQfzzxabOgwe17+ciQ
         93Eg==
X-Forwarded-Encrypted: i=1; AL+hErFXozC2SUXrxyhKjOlJ6JDn+PmQ92pLcnpjtFuMALxYomRn2iLG/1dhDbf+6Ap5BAAMKfdV8oWayuT+@vger.kernel.org
X-Gm-Message-State: AB4q+uEFYVI3vRG83kkN9UabEoyLN1dBMcGhCRbAQtwgI383GN+4WYak
	ZhdJ32Kn0mCc3/qOn0ElikUJ8P5eJJBpwSYFh2rcYew3j22GYYcXwc2H
X-Gm-Gg: AZFdTZd586vTuMNRYMK0tTNymXQqC7DF2o2GBPUDbVZOOYI1JkZIVyYjAltDS0NAX6u
	pa4MEoadDnYfxA2Hhzo/0zLjDVlZhzfOYEriH7zGvOt97UoYqUVecCLye1oBhFT8ZfgK2JZo773
	+bZpcQyN9ZymiU1vYYL9x8SKHOfYLbYDXib2OQrhSIe99JHBhIEgNMhDG+/ARmp/oKRKLgTe1dg
	HjdILfgN0Er4rDZH7aYC7XD9Y/scywYAfFdlj92LtEGEB3H3i8YzLzQc4HOmERmuPuxfciBaJ/M
	tmDzvGJvV50v1WhOme1FpWmBBAHgGwBgjiiGKESJpdjfH/oJ/xSnwZzaskEw7ZK+xFu0WDuBtCn
	erc/+cgh6joNU4lY0cygB5bWVDwFmi3kxFLiT8zc0t3gojyl8UB1i5fxsGyJjYgh5BaPGMxif6b
	Kxab4nLpU9JSlFfmIZ86Ol3SRqbaEV4jlyFDNth/fU0CQ7Smf1IU1CWfFfPLpDkMiUXKiEQ9b8C
	sX9pQksT5nRc+6CAiUa7ZtsdElUIFyhb+yrJ134/VCaGPtkjcVAf/B5fsv8iZTUMI+Hq6fw9vG1
	Sma9h3IaSZzo5CKoyXw0SSzmscgDLjj+eMhRNRWwQRcxrn/P+LRl4sGGkmNXjx446dcGfF1g6l1
	tGlxRLTO+xlpsb/zXm9vMsJhRWuyFJu8aVOYzev47Dx8as0j7y7HgNeL7k93G
X-Received: by 2002:a05:622a:4c9:b0:55d:25a1:72a9 with SMTP id d75a77b69052e-5608f46b2d3mr385996781cf.32.1798575997105;
        Tue, 29 Dec 2026 12:26:37 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f87sm268036966d6.8.2026.12.29.12.26.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:26:36 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Tomasz Figa <tomasz.figa@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Steffen Deusch <steffen@deusch.me>,
	Arjun Talekar <arjun22talekar@gmail.com>
Subject: [PATCH v2 4/6] pinctrl: samsung: Bound the gs101 wakeup mask index
Date: Tue, 29 Dec 2026 15:26:25 -0500
Message-ID: <20261229202627.735341-5-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229202627.735341-1-trijalsaha2012@gmail.com>
References: <20261229202627.735341-1-trijalsaha2012@gmail.com>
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

gs101_wkup_irq_set_wake() indexes eint_wake_mask_values[] with bit / 32,
but never checks the result against the three entries of the array. The
gpn banks of gs301 and gs401 are numbered from EINT 192, so
enable_irq_wake() on one of them would read and write past the end of the
array. No driver does this today.

Check the index before using it. Return success for an EINT without a mask
bit, as the vendor driver does, because there is nothing to program.

Tested-by: Steffen Deusch <steffen@deusch.me>
Tested-by: Arjun Talekar <arjun22talekar@gmail.com> # Google Pixel 8, Tensor G3 (gs301)
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 drivers/pinctrl/samsung/pinctrl-exynos.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/pinctrl/samsung/pinctrl-exynos.c b/drivers/pinctrl/samsung/pinctrl-exynos.c
index 03dbce29104f..61ecd2aac25a 100644
--- a/drivers/pinctrl/samsung/pinctrl-exynos.c
+++ b/drivers/pinctrl/samsung/pinctrl-exynos.c
@@ -422,6 +422,14 @@ static int gs101_wkup_irq_set_wake(struct irq_data *irqd, unsigned int on)
 	wakeup_reg = bit / BITS_PER_U32;
 	shift = bit - (wakeup_reg * BITS_PER_U32);
 
+	/* EINTs past the mask registers have no mask bit */
+	if (wakeup_reg >= ARRAY_SIZE(eint_wake_mask_values)) {
+		dev_warn_once(d->dev,
+			      "%s: EINT %u has no wakeup mask bit\n",
+			      bank->name, bit);
+		return 0;
+	}
+
 	if (!on)
 		eint_wake_mask_values[wakeup_reg] |= BIT_U32(shift);
 	else
-- 
2.98.0

