Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811867;
	b=KB0YzTGMA3XEmsfoPVTuo3ZcGw+spxQpLa/GTJebHnRRULRP7ls99bd2+AXC5GuOVHTb
	 t09ygR1ezaA8i3Yll1MixLTpzSU5Yd+AYmTYdz+FZil6HZxBKsdmRuxxgASt9g4mtF2ms
	 jbMu4RG/qfvEqmwbYg9PjGdeLNV9dj41OJopu7bU/DX6sOjZZ8jLMF+enwUULt+7hnJ01
	 7OXgoWVhggqZhrwlFRTki1kJEBtS++5Z/Suqr4Ae96oFiue/zYHISv6KgwXUXTGKxOmn8
	 j1SUNjcxxcSyPH0r2bFBVWuxffK3Y9A025bZqCUZRe07OrrqcPc1EHT85EXkyPz4jyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=6WwSWICk0NhysDMhOMUaTsw3ndnX/z5GgV+UDzclT+M=;
	b=KOHMa38TXp3W1ncKXRmb6e3JQr+b6O+gczgyldrFRQm28w5G9VPbuL6QcIbcxOl/F6i8
	 TbXNEFN7mj+nRQi6DtbqHHCU04K70Zxig7XXU9qdRnwXoTwoS+X/XsZRH5FJe+lsLjtlu
	 yqpxlgJaDbGrHZB8IMUO0skFoDQiYHuWKPoqCcXSvkNnaLGojETgfqtv6VdRd6TZTuagQ
	 er60khEjnIMLTxdb3ppzqoGSZqM9EM4CswIcWLtlcwvXJjLRFxw1SYcjpCTbhGXquJBxp
	 yRWXOgm0tirN+ibKZv/Wqly92FPne1AnczMg9F+w7ux1VFKWXspLMKLLpXcNEpvjpNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nj0Tiew2;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B10C6606A6A8
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 10:24:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B10C6606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nj0Tiew2
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso827179f8f.0
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 02:24:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796811865; x=1797416665; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6WwSWICk0NhysDMhOMUaTsw3ndnX/z5GgV+UDzclT+M=;
        b=nj0Tiew2FpTHwOEBfcbCFaxuQiSFToOLBHSBcrHMBiH8AyHFX6lDk6UILUCJ6uWQ3V
         pEiTqeX6r1CgpcGxWKq6MQtcYBZ4nPNHdhfyP+yM3kb1TMCxUqE2ZB33BIQP63JCJJaE
         fdjIj8sT6wF4ubjSsuVnt9RlzpN6Sbk/QUWRSKEB3HKho2h3Hp5ECvg/hQfSkrio+GtF
         AvRN/I5wB6lqQMu62LJq2SFeGaZh5M/eMmy3QzrzTEiKLmm8J2pAnnsXnPHOWIQy6Ilf
         W1pZZsr9FHkRAI1ONvRxbTOE4POH7a+igbICXU7mAD9y2fIY3OLHKpGosngC1ylbA/2i
         Fy6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811865; x=1797416665;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6WwSWICk0NhysDMhOMUaTsw3ndnX/z5GgV+UDzclT+M=;
        b=nU9pRdWqnW9UPc9aZo2wIDHFJFiwQ+H/A+4jH83kzs68hGUYA/++Bv9qBrwt6zpAtz
         h1h6kTF5kCzWb8xsVQm3z18Rlz4I6Kh9mn8isJZm8iabNvr0aTz3Xz0tXWYJp2paWCIx
         mtczgohznk7nw/CDLM3TJ02JF4mBJR78p8Ys/90uHEWdeZfKkAXKeRooe/MsE8/jh5l5
         mWqdOqqmtHg17YVEWQ8zuBXrnvQ+72KRHNJSAmTsXPCtSzzdxlRC0aIrcVWBeimvB+U2
         x0ec7UEaX0wvY053HH3+GskkFeu4xr4HuPxhMdK3EylW3UjZc7fwof594+S6nXCRKzkj
         9aUQ==
X-Forwarded-Encrypted: i=1; AL+hErE+v0WZjgDo4ZagL+gbHbmt8eJDmk+dmfDT4gDmCu+J/PtyISHrcyd8ftBdG+pbOczLNIw0EUheD7q+@vger.kernel.org
X-Gm-Message-State: AB4q+uESYeMWAq9xXHhmMhytZeD1DgkuCvWICbabXXlMPgCdSw91hPlS
	1OTThAmW5ozXyzOV5go1i2uuFF9BfqJjdGM/65B2LzEFD3C08gsU3by6
X-Gm-Gg: AZFdTZceVmwEmfjugNXBs/Ca1sBvSeCjXfRKmMp0pnsJe0j+pWmONyAgKjbzI4Wv2iV
	jJ41aVWOkb6ShepavKVcvpan+viUYT5w2/cxSoyetC1zoOuJgp67jd9t8N8juo7+v54B8lyipri
	YB0rvvzE5DFSA4kGZ4SsF144eFBiYBOWsnyuAfuhGyursxflVqOshjSCs9YLV9Ihk85cAs9R4wa
	9qs9iJH2EWjKk65FRpGZhvnue/gtvoE7Go6ieLajvTeoHQRNV1lGg/n908+pEXL21VtKlCffaSj
	N4KLTaXY/bQUE/YX04x/LBsxtYSnF4KEzAKof8NcyH8TdomGPEn/vQElkT7JbGmOHvdCImJ4SfF
	vC0aY2MMTaiFjG0Zn94/RBZCn+4XGVFWSlGx90fL37BA40bv/phAjxuXdzC+IiGpPQXSq8SKNvx
	9FEuN2pL9Aty7Z5xXPxGkUxuHhiPjVZqvRGkYNMPGLm9WfQ16Tu4z0mbRq1TxNqJYmCFx3IlzdZ
	p8Y4j/+JbgyGH2b+ePsRLPwPo3yMFOgpFaYNiFJbjPzQNRviv5CPTyTM29iT0KrB5D/xoCUPSz6
	OnVJADBZaibZVRMVxlD3NxwgG0TwmaRh1kljV48lokoHTmd3FRS2MKh61EjcSLSQL+Vz8jdtN2Y
	7fVoMI7+ie0toi07qCnHM07niO1LiOw==
X-Received: by 2002:adf:ed4a:0:b0:48c:67d6:a87a with SMTP id ffacd0b85a97d-4e04940bc45mr3559407f8f.32.1796811864978;
        Wed, 09 Dec 2026 02:24:24 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298adfc2sm5275704f8f.48.2026.12.09.02.24.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:24:24 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Date: Wed, 09 Dec 2026 11:24:18 +0100
Subject: [PATCH v4 3/8] of: property: fw_devlink: Report unsupported
 supplier linking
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
Message-Id: <20261209-fw-devlink-nexus-ready-v4-3-f3b591e01f1e@toradex.com>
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
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
X-Mailer: b4 0.16.0

From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

OF supplier linking is deliberately disabled on OLPC and Intel CE4100
systems. The add_links operation currently returns zero on these systems,
so callers cannot distinguish unsupported linking from success.

Return -EOPNOTSUPP when supplier linking is unsupported. This allows OF
unit tests to skip link assertions on these systems without exposing the
private platform-support predicate.

The driver core ignores the add_links return value and marks the fwnode
as processed regardless, so its link creation and retry behavior remain
unchanged.

Reviewed-by: Herve Codina <herve.codina@bootlin.com>
Reviewed-by: Saravana Kannan <saravanak@kernel.org>
Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
 drivers/of/property.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/of/property.c b/drivers/of/property.c
index 3237361704d6..34609b8339a4 100644
--- a/drivers/of/property.c
+++ b/drivers/of/property.c
@@ -1714,7 +1714,7 @@ static int of_fwnode_add_links(struct fwnode_handle *fwnode)
 	struct device_node *con_np = to_of_node(fwnode);
 
 	if (!of_is_fwnode_add_links_supported())
-		return 0;
+		return -EOPNOTSUPP;
 
 	if (!con_np)
 		return -EINVAL;

-- 
2.43.0

