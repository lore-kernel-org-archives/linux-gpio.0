Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984058;
	b=250T6qZCmzDm+0BWplOc1lH+w6y5tQ0NUOE3BoDyL7nfYFbUufvYS0EUzK0kHNu2Si/9
	 fKgrproeLaY0aiIWqPScrNi3U682KelykIzdTs6m4Ra/w+h/fWA+H+d8NdPhKBRirU2m4
	 uvhUj/2OR/JvbMjwXLlQPCOXvSb/AqpuyZWiDz8be0Bafgk1k55Fp7LqUYMfYdqmlujdB
	 6n1w1sBrarVyx5DMY4JD11q0kboKrZLrp4yEZKGnmrNixsWxljGCQpaPzcqjGdAGgxkjn
	 en6cBmv4iwlpEuhxO7Q9RimQmP/km2ZowxRakc58fbMiqHDi4LkzzahNK6cL6lS07WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984058;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=eyaqkWI+2usFIgLpzYy+lwVb9u85zBh7QEbcrMmnAyw=;
	b=BSrmrimI6hbItGWLgoxQ63MUbKICIls6vNhJ8LxCKRk5oqr4Qp2HctuMdJQJVYmrcnnp
	 xh+3zea7bmW7PHKypOMdsx2mfLzBpYF/B32tmMP2wCwtfNtzchodWF/rI1Ue7/5N53HSo
	 kAN0w+/K+WQszOS8rLhMYDwo9eJxGDFqlbgszLeFZGK3JtcdVipm47YHCKlkLXA+yNe63
	 +BaM0daWHD8G1zeYb8xYpFM2ljn7V6JZJsFAETmiqwV0/3r8IvSnp54j8B7Z08C1OgdHF
	 ifmLs+ezmZ0GOdPkGlGsdI6sGwJ1YnG4QZfIEvHN410jeJgTWu24PiAlMkS9wGNei2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mPEXuN4y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MEcD1Fde;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A10606A325
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 10:14:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9A10606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mPEXuN4y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MEcD1Fde
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pUZX3513016
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 10:14:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eyaqkWI+2usFIgLpzYy+lwVb9u85zBh7QEbcrMmnAyw=; b=mPEXuN4ysV2CVMjO
	3x4A5JKQ5idTT9Pni3ziMJBCnnRvqbpFe83ymvrkJBbhMT9FOvsTV1Mgv4oeU5UV
	qak9E1TLI2aYRdR7Iz+NNr8cGc50Ix4+aZEhCHDV+md64VPS/NhsGMoY+FPqzN6k
	cCoFI7GdLCF36KCGGYXIIlZJ4m9UikAjTHRMiycCwh/4c4uuCqm8oapahzmuhuoO
	mpvZ4NJPDCN8YMu/tZhtRHPB6Ltymb4X6HNg00LOoGjTnLSqgWwzDDZXKG5Y+a7U
	HLH6JBSFJk/5N6YneqUt0V/E1k/8qcM1Ao1GgfueNELdC4e7nAAXEHVG9HhMVySP
	Num2WQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdatr5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 10:14:15 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-536720195ebso9503171cf.1
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 02:14:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796984055; x=1797588855; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eyaqkWI+2usFIgLpzYy+lwVb9u85zBh7QEbcrMmnAyw=;
        b=MEcD1Fde+aiAPLcS6pp46INmuzXyRpyiLUVkV6njpf1DkMJ87aZG7Pq2KXeBLsUYdw
         Tui/Akla5uSOwTEI96VRFk3ay5ycipZy+ZOLRg5Oon0fYxKw8DmgC5Pgr7DGqyzn09Sj
         dBO9UfcbndSHDOMGxHk5HdZ3kbaWLWCVRRN9e8EyOoX9o71kiJm4s68voBuqdYJTzULd
         Xwrgo0qAfJwHTGbTGciQoOeDjw8/jFptR6Rg943yGu7EH4QEdM5pyNBKdXnOHISeM8/U
         Hgkb2YirjLd1NktUXoNMV4bdwI+efKUwDvNzUa2lmhfTXKOSI17F+rYYOaKH5PeSkHdR
         3vVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984055; x=1797588855;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eyaqkWI+2usFIgLpzYy+lwVb9u85zBh7QEbcrMmnAyw=;
        b=UKx/iMX6f6xZhPBl9NkqlBeHIMTT7zqumuQ3WpaynuIpyM8KdQ75dOkxg5w2waUNXz
         l5yOQ+lxQYUMZAg2lw6NFtgN9p/+WSBGNzyWu7p+GZfVD436voodfSnEBcTtI35go28T
         D91FNjnj41JtxX70K9H+s70OVgg6dtyVqbfu2TSdRT5ZMT22USySXDQSXKcmr33iA+Cd
         y0HSnG2KuwXd2TavAokFS9DWZWb115P7/Q8B931CprF6AhQV4yHHNjBLjF6axmw+dxtz
         huS8c1QAR0tzVd5VfQlZpRL5BAUofHAZQGDXR2p51ylgm8WWRZlbma08o24tfmFl0Uul
         Ujxg==
X-Gm-Message-State: APuU4Z8dQpX9L5UVtz/7z1b7qmIfD4xC3FviwzUgTRFAGoNySTvyQHad
	8k6lf35O0HmLwgASVFrd8yGozhHzF/hWMN2qG1/Dbaku34HGOFT5ypZiFwhdv3Ii+IvsPONyHW6
	sST2bFuJXH9L1YVvUKFSKseNCfFTAueJc+UrDJo4eHvfd4Gp2r6+mz9F/UQI7y3pp
X-Gm-Gg: AZFdTZdm+WQtQnGzUgdlCyWaKAvIipb2s5KO4sx487izd8OsHWU7endO6rWzZSzx/HF
	GcGoRCxuKtBdPHwur4z7NGISdWhI2+2cLvxHRHGSDdhe8+OmvW/Pu96g9iu55O6w1IGBzSrBF1q
	onn+zqoAz7kQykUtfbefFXwC8YDgSBXENrksHcES5vcEz3qlqfzouq7ozQ4zgEwCzH+rzdJbjOg
	BzwDq+9K8VdE79oF/YtIPxXlweGrZRxCCImh+R0mn77p4J8korN7T87E5CHc7kTobRfUlAzFOZp
	fQdje+xErI9J4yZ5LFKRAlUBt4fSG4Pq8uI85tuMiWM2Nu051H7b8/0KGr37EcSELzHXfJaumOr
	wB3h3dfL6E++5UYfdNQ6iaa3g37Lo3YjpUz32egVYu9U+wfLGKxPZ0o/wTr7CMv5OxMdKEfRDaw
	Qmr+v1WSxqfseXrJwUbk4X1ipZDRRJg9qbpd1NOu1tc8/Qa6AyXWctm/IGEbo/paosrEzyFc0a+
	A==
X-Received: by 2002:ac8:59ca:0:b0:55d:3743:c793 with SMTP id d75a77b69052e-55e992170d7mr35311461cf.76.1796984055083;
        Fri, 11 Dec 2026 02:14:15 -0800 (PST)
X-Received: by 2002:ac8:59ca:0:b0:55d:3743:c793 with SMTP id d75a77b69052e-55e992170d7mr35311101cf.76.1796984054459;
        Fri, 11 Dec 2026 02:14:14 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27bc1a66sm30881625e9.1.2026.12.11.02.14.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:14:13 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:14:09 +0100
Subject: [PATCH v2 1/2] gpiolib: don't let -ENOTSUPP from GPIO drivers leak
 to user-space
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
Message-Id: <20261211-gpio-get-dir-no-warn-v2-1-6da3cbf3896f@oss.qualcomm.com>
References: <20261211-gpio-get-dir-no-warn-v2-0-6da3cbf3896f@oss.qualcomm.com>
In-Reply-To: <20261211-gpio-get-dir-no-warn-v2-0-6da3cbf3896f@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        YuanZhe Liu <25031212351@stu.xidian.edu.cn>,
        Kent Gibson <warthog618@gmail.com>,
        Alexander Shiyan <shc_work@mail.ru>,
        Alexandre Courbot <acourbot@nvidia.com>,
        Andrew Jeffery <andrew@aj.id.au>,
        Russell King <rmk+kernel@armlinux.org.uk>,
        =?utf-8?q?Marek_Beh=C3=BAn?= <kabel@kernel.org>,
        Arnd Bergmann <arnd@arndb.de>,
        Jonathan Cormier <jcormier@criticallink.com>,
        Andy Shevchenko <andy.shevchenko@gmail.com>,
        Jerome Neanne <jneanne@baylibre.com>,
        William Breathitt Gray <wbg@kernel.org>,
        Michael Walle <mwalle@kernel.org>
Cc: linux-gpio@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3712;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=OAIUZzadqEOTKk3xzE9jABGGkD41DbHXePYd1rtOmK4=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrG8zyjIN/FIuNOOV5OOH0OIUHpz/5+5zYD0Zru
 QgCE+gckLmJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxvM8gAKCRAFnS7L/zaE
 w6JID/9PK1EOxWSqXWAotxE/fErqtPIUrs8p88k8T4tukBYVgR64QzyFIWGhRT0koM9yI+HE0lE
 X8MNpCz8iiBrFaqwVA9aIN4KXCxU8e/vTIQttqssGhSs+9+tcBBzRyU/kZLmmPY87p/BbIVHRxY
 Z5suJiRK3SAdf01iS8FhvXFbJUy1+3MSqmUZ0IO3TBhpB7ITaHP13ax4YH9duFoSNNwEwNWacN5
 ssWUZIobIJKLDT98YvcPqEzHPrZdQ5oaEsivgfpTwwlUsCilrTTzNMp/IuR6bCMLQP0rRucTM5w
 I/9AGVQQz8lEqhRv4Sk/MfZkIrACBKvAY9fY6UuASpYWQ6dqSV7BZAZhs3hcFrzyCYtXsaKTNZw
 xGGsMgzd+5nEMz0VSFRf9F7aBGKQ+LEHxT2c+yZ1kGXGh4eC16fB6pL6vaEYiShT4OgZ2VnDJqq
 TXqF9oHfitNv4vk1uTM+Z0lQJVG3wDc9ugXD+ffxradiEdXzJpFGJtTQBFirfwLAUhOdhn2MuGT
 2NhS4OCCV9LnyariReEdTTzrl/yZpTZG/iiEsMpbnjBuCGuSYb7KtzIF2cmzoZdEDtCOIQsmG3s
 WXvety+IOTJgSviv+MdPC7rN89jMyuuS4grlmrPNh770RnjCOvTBNVhSlyxjSOpF0vAVKc73eMX
 LzM458x2ElWkI4g==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: WqzZfmNTmUgA13gGLyOP14Rv0a6X6_Ev
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1bccf7 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=PamJBMBCNLtxmjAbr9cA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: WqzZfmNTmUgA13gGLyOP14Rv0a6X6_Ev
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MCBTYWx0ZWRfXwB6rd2/OXrUx
 br6Tjh3DDxWB0ev9gLCOmQNoViVAQJzO71UoYyIHZrhL/aO/Ci0za0xrP+SE8r3A0zzg90YN10w
 G4w8eic6R4yZoEclEaq1El1PoX5SpKXWf3GZxoSA3GDPzz7t7d1Ny+SzyPFHvQjfrdjWk1m3XNL
 +43KBTtxwipX/I3DPWTxPL7gialmhJvcA8ml6XIBOxm0eElc7QgrQVKu7xoGMYwl3N+fGFiDRir
 CXW9Jm7bFQVMhYbspnNy8/EUeXx2UknEiRlIy53cEH/FBmdZ+bOGiQqmOHdp8XkPvwmZ/j3B0rR
 Tzln+WiQya0YmYLivqy2UMODuFSWWU9ST+PsPHR0TUm/qWCzpb9LhmOEjtYYgol8d3aifTll9PB
 ZbujajSBz5sI0CVJhuOpQeZFMTObM+wudIjHH5/Zha/+s3WrRZvJja9K93grvv8H/1j38O11x+k
 LkwCfoeZlxyfGa5Gu9w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MCBTYWx0ZWRfX9NJzP+aK5WhG
 /T1x/5eq8pRmMNYF64up3mbvToSwHRAfiPGG0VQgqyyTsyFe98nHh0W4YkNgEuM1C0el0yQhiF5
 n9apFJi03YkwwFxNyF7RUhO9v1UGZNk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110040

Several GPIO drivers return the kernel-internal -ENOTSUPP from their
direction and value callbacks. GPIO core passes it through unchanged and
it ends up being returned to user-space via the character device or
sysfs.

Convert -ENOTSUPP to -EOPNOTSUPP in the gpiochip_*() callback wrappers.

Cc: stable@vger.kernel.org
Fixes: af0a33e26c1f ("GPIO: Add driver for 74xx-ICs with MMIO access")
Fixes: 1736f75d35e4 ("gpio: aspeed: Add banks Y, Z, AA, AB and AC")
Fixes: 380639c7cc78 ("gpio: add generic single-register fixed-direction GPIO driver")
Fixes: 856ed97af5cf ("drivers: gpio: Add support for GPIOs over Moxtet bus")
Fixes: 57e30e00bd5b ("gpio: tps65219: add GPIO support for TPS65219 PMIC")
Fixes: 6219132cad6c ("gpio: pcie-idio-24: Use -ENOTSUPP consistently")
Fixes: 8d1e84ab0176 ("gpio: regmap: Use -ENOTSUPP consistently")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/gpio/gpiolib.c | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index fe2d67c5f8a47e8fa2c4fc4e7cb5e548480852c8..e0262281116a881b21613014b334727915321514 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -425,6 +425,15 @@ bool gpiod_is_equal(const struct gpio_desc *desc, const struct gpio_desc *other)
 }
 EXPORT_SYMBOL_GPL(gpiod_is_equal);
 
+/*
+ * -ENOTSUPP is a kernel-internal error code that must not reach user-space.
+ * Some drivers return it from their callbacks so convert it to -EOPNOTSUPP.
+ */
+static int gpiochip_sanitize_errno(int ret)
+{
+	return ret == -ENOTSUPP ? -EOPNOTSUPP : ret;
+}
+
 static int gpiochip_get_direction(struct gpio_chip *gc, unsigned int offset)
 {
 	int ret;
@@ -436,7 +445,7 @@ static int gpiochip_get_direction(struct gpio_chip *gc, unsigned int offset)
 
 	ret = gc->get_direction(gc, offset);
 	if (ret < 0)
-		return ret;
+		return gpiochip_sanitize_errno(ret);
 
 	if (ret != GPIO_LINE_DIRECTION_OUT && ret != GPIO_LINE_DIRECTION_IN)
 		ret = -EBADE;
@@ -3019,7 +3028,7 @@ static int gpiochip_direction_input(struct gpio_chip *gc, unsigned int offset)
 	if (ret > 0)
 		ret = -EBADE;
 
-	return ret;
+	return gpiochip_sanitize_errno(ret);
 }
 
 static int gpiochip_direction_output(struct gpio_chip *gc, unsigned int offset,
@@ -3036,7 +3045,7 @@ static int gpiochip_direction_output(struct gpio_chip *gc, unsigned int offset,
 	if (ret > 0)
 		ret = -EBADE;
 
-	return ret;
+	return gpiochip_sanitize_errno(ret);
 }
 
 /**
@@ -3127,7 +3136,7 @@ static int gpiochip_set(struct gpio_chip *gc, unsigned int offset, int value)
 	if (ret > 0)
 		ret = -EBADE;
 
-	return ret;
+	return gpiochip_sanitize_errno(ret);
 }
 
 static int gpiod_direction_output_raw_commit(struct gpio_desc *desc, int value)
@@ -3478,6 +3487,9 @@ static int gpiochip_get(struct gpio_chip *gc, unsigned int offset)
 
 	/* Make sure this is called after checking for gc->get(). */
 	ret = gc->get(gc, offset);
+	if (ret < 0)
+		return gpiochip_sanitize_errno(ret);
+
 	if (ret > 1) {
 		gpiochip_warn(gc,
 			"invalid return value from gc->get(): %d, consider fixing the driver\n",
@@ -3540,7 +3552,7 @@ static int gpio_chip_get_multiple(struct gpio_chip *gc,
 		ret = gc->get_multiple(gc, mask, bits);
 		if (ret > 0)
 			return -EBADE;
-		return ret;
+		return gpiochip_sanitize_errno(ret);
 	}
 
 	if (gc->get) {
@@ -3892,7 +3904,7 @@ static int gpiochip_set_multiple(struct gpio_chip *gc,
 		if (ret > 0)
 			ret = -EBADE;
 
-		return ret;
+		return gpiochip_sanitize_errno(ret);
 	}
 
 	/* set outputs if the corresponding mask bit is set */

-- 
2.47.3

