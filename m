Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798304339;
	b=mmnCfo6EyGM3ve5uukYQKE+twNjjStzyggcd5t/xuFX0KMiuKldn9wbHn4Lx+RxZipI7
	 5xPpql3MPrpUgC1QFYQ/cgx3Vi0sBjbo8lW0xZg+N5Tr7xrdG32uigLKSSX4eYdHn/d1k
	 SDES40yuXNiqytOdKxG4OaQZ9CNVhaKULSfH50jKZamjUaUnqQWflyZhpGTNVsgrFvuSr
	 VFgirOPn2etntYVwA2DSaNzqpOUF/7iFt+678EKTwQxxt++p1IKkCYqkn9skaQme0W6fR
	 PI9jFihP2sH9/soDfuKz9WeY/o+d5ir8JVTCKm7T4h9ONd0v2uOexsWa/8pUGEJJOxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798304339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T6K0o9/uzVUHrIH1jeHUHMbcRSlk1O8ONohF3nH1Vj0=;
	b=WUEo5W3OP2+7IqboUXwO9Fxt9fH76i09WNL0SEzdahHV1lz/M45eBqshNvpQovppqQQW
	 WiCCOonLz4n+8cixDAFwetmqJdCR89z5Ia5pfeZ9Kq+GUm1idmoe4qr1YtLw75r5tS3xK
	 0TX64h9IKIfOxww1i08p4W//jgqWGtIiQsW2Ik7n+UkR4XWFZfno1VfwJR7cFP9iuJtrZ
	 IZyRDwT+EraDOGHE1u1r5ND3miKcLglfUQ51joFvUh551djyxpV7DOW8S8zlwYa+7ZB46
	 P0BZuT70U7N/Kd7a16XFr3go4V1r1e7TV6NPVVmr/GVc31wPYxy74xTsJRZUtVsDx+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DXoLeNgV;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C0F8606A333
	for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 16:58:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C0F8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DXoLeNgV
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-9266a65edb5so10413146d6.2
        for <linux-gpio@vger.kernel.org>; Sat, 26 Dec 2026 08:58:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798304338; x=1798909138; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T6K0o9/uzVUHrIH1jeHUHMbcRSlk1O8ONohF3nH1Vj0=;
        b=DXoLeNgVhE4zrMdWzlr5DERvhIjpNgfXbDW5G3AHm5Vas8ZAwczMBbcK+xw5slCS+n
         ckeyfOLwb4VcIqIqigVrOvbLOnfRHjGCYIuZMbb+WI+aV9111kddZMJts4sAFPLpIUEj
         S/ONYf2+oTUc45TKfk9+U/OjKLkiN62c3EXrCkXWfzOrv0VJNcvSR6L3gWvcxHamkTt2
         6HRaCjeKKwZB3Eypqnhlieji7KS2GDKffRgmZa4UpJrEZ7ZMcUUdfN4HdQGCYo897qpA
         oL2iiQRj+z/CYPjvNWPYQsiJ21AFHxchQF/s28zajNavKMlF7j0IPUqilKmOq6YaJz+3
         yJRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798304338; x=1798909138;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T6K0o9/uzVUHrIH1jeHUHMbcRSlk1O8ONohF3nH1Vj0=;
        b=fnHvh5ulinGXh6YVohSQio8YnhstZ0TecMUxOmE30/ux8u1HEqKXPJ83iIrfuyrTH/
         /LI+TePZfJe02c1cwDqvYnqpKSTAp6I/RWrawzNpzTpTCFTpj5FNhE2XuVi7BRbsQE6R
         RKk4g9U6HH/FuY0YR8d7S4j63rUzK/pEVh8tAET0/P8/4hIp8F4oYyPIL38HMtjUatV2
         vCvT9m1L9e6fglhp0/9yQr+WIAJ2WWBajYwAHGnoLu2mbQRf+DeB83q85wpqXuY/6nGg
         KraS01xE+Wa3KauNFp+W/wiQYhDhpBLEMsAAeVAQRM6ORkQV4U+cPld3egs/3SlsSFDr
         H0rg==
X-Forwarded-Encrypted: i=1; AL+hErHKUxy5Hoh9JUnM4IXVHGM9Zfj4lb+PhH6GfvwCGu0P/EdrIXWcE21rYskCwKm9XbaE7+L7/Lqs/ClG@vger.kernel.org
X-Gm-Message-State: AB4q+uHOZJzaSf7iemf1RGTINQ1aXb3W7D6wRSdscxZb5B5OHD48hTsK
	JP4bn4W47TVGTMygNDcpk2flZRcjcJAYH/0JwTX48+sXoWjO+lveiqyS
X-Gm-Gg: AZFdTZewh1sp6ISbXnaH3BXeHvurHOAgucApku6DknY+x5kU9SxmZY+0TyqoFEW9jR4
	AKc+oVOs3W3jq2VQd+IitNNkah6cUG8BC6JxqgyWU/8XTJo/sgpO1N0095NI17Cj6mTz3ZCt+51
	LM+v+c06JBQfappJxyibsrXVhCOKlpdt28ZlVDRq2hftEC4rpFSD9vBibgJg0o1UhNFeGv/W1xS
	2PSdYaxTC9dOBd/osOjAw2KTYiCXDzEkjli2epiBBP6BPMZhAJJU+Kl8PJBAUtKMVxkjGGkne8F
	p7Bepx5vESJyiOpEyv5QfDUb9POzLQ0EEx2cAQZ/Y1yns17olirqJUZGTIbmiQxokreJpH1+mau
	wRpJBkZ5p52dtOAJ6Ua5+K2+UnSHNHcWq0ZXNrDt88qAzk/1atJSfxB+78X5MLoTGpLz6PjhDLj
	p8vLGDzE2m64PzZZW82Yd6IlWEHwoe2OyjPwbi/Rs2583+P+/RYEsdAFiZ5xR84p+663MguxTlG
	Ctc9MLQG0ocdPQ1WQrKK/8hOG1C34f7zdV9QfzZu35iJq/V5KVUU5WRYmLoUIJb5ZLzPledd447
	sUUCtaVlCMh2NYi9Ewf3Ck4LdmfGX+RQClJ2Uwp7T+PRsUnb4z7sl0OlGOzGoqRG0+B6tot+8jL
	wTk8e4qVZLXpYprUB/DhHgHG0tSqSD3Wp/wN461C9bKNRnnqsxiYtffMHEjyCh7F5cZRmslxw5G
	UFNIZWBinvLFUO+TrOeJ+yLdJPC8U1SA/chuJtvZhExoFVGAGjgmfh+A==
X-Received: by 2002:a05:6214:29c6:b0:926:4dda:417e with SMTP id 6a1803df08f44-9264dda5030mr238211286d6.30.1798304337695;
        Sat, 26 Dec 2026 08:58:57 -0800 (PST)
Received: from cachyos-mpg-x870e.home (bras-base-toroon0418w-grc-06-70-50-140-205.dsl.bell.ca. [70.50.140.205])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264c9049a1sm113383736d6.31.2026.12.26.08.58.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:58:57 -0800 (PST)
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
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Steffen Deusch <steffen@deusch.me>,
	Arjun Talekar <arjun22talekar@gmail.com>
Subject: [PATCH 4/5] pinctrl: samsung: Bound the gs101 wakeup mask index
Date: Sat, 26 Dec 2026 11:58:40 -0500
Message-ID: <20261226165841.95848-5-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226165841.95848-1-trijalsaha2012@gmail.com>
References: <20261226165841.95848-1-trijalsaha2012@gmail.com>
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
gpn banks of zumapro are numbered from EINT 192, so enable_irq_wake() on
one of them would read and write past the end of the array. No driver does
this today.

Check the index before using it. Return success for an EINT without a mask
bit, because the missing bit does not stop it from waking the system.

Tested-by: Steffen Deusch <steffen@deusch.me>
Tested-by: Arjun Talekar <arjun22talekar@gmail.com> # Google Pixel 8, Tensor G3 (zuma)
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 drivers/pinctrl/samsung/pinctrl-exynos.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/pinctrl/samsung/pinctrl-exynos.c b/drivers/pinctrl/samsung/pinctrl-exynos.c
index 5e75564861f4..b403b5b598a3 100644
--- a/drivers/pinctrl/samsung/pinctrl-exynos.c
+++ b/drivers/pinctrl/samsung/pinctrl-exynos.c
@@ -423,6 +423,14 @@ static int gs101_wkup_irq_set_wake(struct irq_data *irqd, unsigned int on)
 	wakeup_reg = bit / BITS_PER_U32;
 	shift = bit - (wakeup_reg * BITS_PER_U32);
 
+	/* EINTs past the mask registers cannot be gated, but still wake */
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

