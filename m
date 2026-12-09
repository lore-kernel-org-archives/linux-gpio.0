Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811864;
	b=Le60YqSIum4MMwHgsf/GZbNlLlNK0EJeAtoSneGnpacDBaUYfGdfDSNlXLzoNQ3wbOu+
	 3dfHy1urC7gQa6nrrRS/nm72YYN6D57VHtycA4BYfMd+ky4BuIAAanUMOUn80GiruJAOV
	 2akXDq2XI5TQLgMH36ISLvM1sMOJyRUiaSJYRvsDrurtvkAlXS4P1tM7gK8YVT7qaoDfO
	 lW7QLaxVpZtURwGAcavqEAuwJnYxw+TQW5mmCRQaA/xpZiS0IL66IVDgQvBu6D3ah67Op
	 GLvxPZp7OXg60EExIYndyhAvp6/Ynz6NesqKWFz7w5g265p4+tBAiFBLK4RSoYL1Uxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=QiO8RqQlOd9K9Akx7XXZkCZXF1oApIrzj1Q2wwamzPo=;
	b=k315Z/AcI+hfo/49NO6E8MBes93FIfqsR40bvbZV5FxGTMp7p26pWlTa7DgBnYJaljTf
	 X37Qd5CjjuCIKcRsgNnYrlQC9nZ7L0z/bviXX1PUT/+WMIwMKWHuf6wZnzhCMtpI/yAIJ
	 hqC6AORRPG9PyF342H/USbCiivfrUHV9xLb1s3b/N0wSoh9fxTvnrN5J0oQ1AvcQIoQ/G
	 kGoYRK8XoOt6NmrCoVDw8bfSDQSItfJuzFVTcA8yQH01Bdt26X/1BwQqYDNqS+HIQASbh
	 Dk8nACjwWpfTt4YBqXYjhHwNyFGsN92bf65hMOI+LRqAvM5M2H9G8RfAQ6/v2tWFfZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AGUST1Vm;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B90A606A681
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 10:24:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B90A606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AGUST1Vm
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so1088701f8f.0
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 02:24:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796811863; x=1797416663; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QiO8RqQlOd9K9Akx7XXZkCZXF1oApIrzj1Q2wwamzPo=;
        b=AGUST1VmICU9cO9dq5DtD53p16Rw8WsRSA2zC7/roRdXkZEe1yF7j1pQnXLW1pgWwz
         xzA5ir/M9ZZGvOIH/nZmqnwT+JosogptBHxJcuD2m0Xp24XjFaeWI9TFduGM3Gsw3BBx
         hocoEO87sx/rXnJ3kIqbMyh3zfIFCmko8AR72tl7TsydDlX67IJSZoUZMTDT3HRaz4EX
         S8Yh8GsdKxkgpDnyVj91c0PNcxi/l7yhWk7lRKNNJAuuMMqiU1nA2B54NmCTGBpGlSbX
         a9k/Kt0z/puN06Uy3V8CwHvGF6VkbMjWAP06RhDaq5V2GK93nbnEBaBZ0rfhqHkwjHHr
         SYbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811863; x=1797416663;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QiO8RqQlOd9K9Akx7XXZkCZXF1oApIrzj1Q2wwamzPo=;
        b=t5QU+IugraaDS0dKTyw0GoEVE2YWJXBMNWYrkC5nddhWuSDdBsh1G4dw5WZ9k8f9El
         j9Wck/AWNkGfT5iBZV+kSHZXacAUOwcDFuA+Klc7F6COdu9qg+MiqNa9GAsd4c6gz9tR
         K96IEhqHyPgICxxvnnH/yxBxsTrq6VskcOI1bfZbRK0vW059NVmarE74I7iMYNgKca1G
         omjJkhLwMFDRGbn4JQ3XUe6u8Hr7elgx5dURHwycA/VkCzP6VBLCFO8jGrrSpUsPMJMJ
         18b5WmRboGPX8FNMXUzVKW7atkgtavgW64X5shs5MW/Wxz6MvfzW1VFLrY/f54eY0bF1
         sYJQ==
X-Forwarded-Encrypted: i=1; AL+hErG4chWBacv7zKeR2Lne/66pAdGWRCA+h9zUzBkGcSHztAKdfTBDnBRPgo2lVRrX3AuDHGt4CuTKcQ2S@vger.kernel.org
X-Gm-Message-State: AB4q+uGi4HldS3OoGFmZ4V8XvSQk53r4TXDtYECCselt/83CqF8DNBrx
	UeVy01yEhDspHLQEZuY0bZ6GWxnCC6dK17IDu7BPG7tlr9SLtdaHqjh6
X-Gm-Gg: AZFdTZcutHvsSRdpBgmEwe/cZWqjP1D7zResDViAQqnCGxiYrUckU1KwfF7Yosv2g+u
	TwsD3h4xgfj+SZdh0Vz4j3kCG2b8HogphXDkKIAfX0j0BhPmuWcuqBVXXK4U3SlpH7VMBeMlgFD
	vub4p0Mjr9/oDPELWtD4q3gOjEYF82oi3PjszCwzf9WjLUAEx16sZH8oYZXEhNXqSTdPHOsyj6j
	uZfD9yui8tmVNt8EOn5dakRKYkMtfSasmG8lDSFo68zVA37vIvxWV8LpgnWcCtkMUDBhcU+k9N8
	XYt3523Pg16jRHnTJIBuM/2vono0LruJ2w63nZaAJj7sP2IJpVf397ot3Hewrrd85QzxVveh2Ne
	CiTQfrz8N+s3eTn8QxDH8Jp4zLl7cBLoV+XJd0tLttaJmmhydmhcZ9egGNq5UeP3RcFRqRnbgbc
	QbnCYZLlNiJ5792rkppj7tN8ADdjhmu58bdLVZ2LnR9W3LhUoDwT9IK1kLf5UBPERDj5qHwS3Zm
	I7AP/w/Nhpxni85U6uI77nE76F8N8KqIVDdZJgbRs7wZl9S8bPo+WgFqqC1v4wcNMJtmjeJFTAd
	dKb2rKE2y9L23XC5ljIvPLBRMxklhk79s0MVdxtiug34tm6TgGbptMVdTHFUtnhVVhUcbSiIa6Q
	XZPVUjS8pHRAcs5oTGk//Dvm2yIkq
X-Received: by 2002:a05:6000:420d:b0:4af:e519:cce5 with SMTP id ffacd0b85a97d-4dd7a539dfbmr11647729f8f.3.1796811862785;
        Wed, 09 Dec 2026 02:24:22 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298adfc2sm5275704f8f.48.2026.12.09.02.24.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:24:22 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Date: Wed, 09 Dec 2026 11:24:16 +0100
Subject: [PATCH v4 1/8] of: base: Fix stack overflow in
 of_parse_phandle_with_args_map()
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261209-fw-devlink-nexus-ready-v4-1-f3b591e01f1e@toradex.com>
References: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
In-Reply-To: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
To: Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>
Cc: "Miquel Raynal (Schneider Electric)" <miquel.raynal@bootlin.com>, 
 Frank Li <Frank.li@oss.nxp.com>, 
 Kieran Bingham <kieran.bingham@ideasonboard.com>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney@redhat.com>, 
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Herve Codina <herve.codina@bootlin.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Geert Uytterhoeven <geert@linux-m68k.org>, 
 Leonardo Costa <leonardo.costa@toradex.com>, 
 Frieder Schrempf <frieder.schrempf@kontron.de>, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, 
 linux-pwm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0

From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

of_parse_phandle_with_args_map() reads the #<stem>-cells property of the
provider referenced by the consumer into list_size. It then copies that
many cells of the consumer's specifier from out_args->args[] into the
on-stack initial_match_array[]. Both arrays hold MAX_PHANDLE_ARGS cells,
but list_size is never checked against that limit. A malformed
Devicetree with a larger cell count therefore makes the copy read past
out_args->args[] and write past initial_match_array[].

Reject a cell count larger than initial_match_array[], as is already
done for each provider selected by a <stem>-map entry.

A plain reference to such a provider, without a map, now also fails.
Previously it succeeded with the specifier truncated to MAX_PHANDLE_ARGS
cells by __of_parse_phandle_with_args().

Fixes: bd6f2fd5a1d5 ("of: Support parsing phandle argument lists through a nexus node")
Suggested-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
Link: https://lore.kernel.org/all/aq1CSswlo57jZpMH@monoceros/
Cc: stable@vger.kernel.org
Reviewed-by: Saravana Kannan <saravanak@kernel.org>
Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
v4: Check against ARRAY_SIZE() and add a BUILD_BUG_ON() (Herve)
v3: New patch (Uwe)
---
 drivers/of/base.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/of/base.c b/drivers/of/base.c
index f63a9486b130..b7c2a5440269 100644
--- a/drivers/of/base.c
+++ b/drivers/of/base.c
@@ -1587,6 +1587,12 @@ int of_parse_phandle_with_args_map(const struct device_node *np,
 	if (ret < 0)
 		goto put;
 
+	BUILD_BUG_ON(ARRAY_SIZE(initial_match_array) != ARRAY_SIZE(out_args->args));
+	if (list_size > ARRAY_SIZE(initial_match_array)) {
+		ret = -EINVAL;
+		goto put;
+	}
+
 	/* Precalculate the match array - this simplifies match loop */
 	for (i = 0; i < list_size; i++)
 		initial_match_array[i] = cpu_to_be32(out_args->args[i]);

-- 
2.43.0

