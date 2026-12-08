Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720337;
	b=Wzauoq2aF4jrBoDOfpVfMAd2KorIXry5CfRRKNFUC0Mh8BOrCmBqGrZI2B2k0PtS5TOP
	 THTHUFvViOa14JdVg5fDUYfAudR+Y4FxKeypflvUiP/6v1wMVsreXvsJw6reSfzi0/tfJ
	 V0fxDx9vIxorxKZ68prxyJ47B8Vz3fYH7dNs7zXzuQmQOGI8VZBQj4jv11BgnL+Nfokf2
	 z80O8NTKB+o5WVTZ2wdxPPmGR6Vx8i7wOawXTDRG5HJQdYuUyCqaKn+NXhlYrtRKNJXZB
	 ythfIraE0Pj5xg4X7E1TrxPdbDLhM2lAu6DMMu/V53hfP1r1LCUGH6vkMIKtze2h0cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720337;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=33eDz+Pglfg5yHGxUcZWY0hNM208R3Kh8wkOGpTCB9w=;
	b=CHexdQII6VsxgKs0m4OQQjAZezL0SPr40/yC9en8nGHMLS0oHyauXRpgxkcLFZRoiHTK
	 F3+od426hctAbp7Orl06v2GDt+1Oi5uhF+ldcskjrybOpZKcXD7kVBcvk0hoegcGtb8CK
	 nBB4lT/8E8NTOaX/g3sLusTnmq5mSAZV8Az2SEBDrPZYvhMAVKDUMRselse9Oi3Z3Cu7y
	 QYNK3oVfFg5mJ7LByegvSTgsE3zGRK6XhiZpB1Qd29ZonWOPihZb8uki93JfSaWLGeYZ4
	 /OvD3fxclXtXpqt6uoggcphPr6kraDP4OaosBTB3YPAlk3jUQX4nh3qJYLEmxpHf3dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DOZx5d3s;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FFTSVnVA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD573606A32D
	for <linux-gpio@vger.kernel.org>; Tue,  8 Dec 2026 08:58:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD573606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DOZx5d3s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FFTSVnVA
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B87oqsD2448567
	for <linux-gpio@vger.kernel.org>; Tue, 8 Dec 2026 08:58:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=33eDz+Pglfg5yHGxUcZWY0
	hNM208R3Kh8wkOGpTCB9w=; b=DOZx5d3svJVjq52LPvLojE2hXAipeMR6YJx0ZD
	uQOcZ7Ae2b5hLqGsu0YcgiajjfOCbikPnhsUv2qYT4JCkxYbPOARBWUTNkkN1kcq
	BBkeVz2ety5flkq1F2Oapbtrl0YMU2yO547KD2aeMQq5sCVBPxNwtJYI+g8ixcsP
	9IvVUDdAV1WWc2OxR3i929/bI30QKf0cSqv4CP9BuhzMXGgKNisA1yrZmt3V96dA
	+DyQun2lFgZY5FQiD7Uih0Fcc58jK4OSPzr9HaBcCkc4LKw0eA7Oj2zxekhF7Swh
	MZljjLXgvPld094k0iNrF0yuBYx/1NXWzNsdxHuJpxdHnPaw==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedv688sm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 08 Dec 2026 08:58:55 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99e0e6de971so904303241.3
        for <linux-gpio@vger.kernel.org>; Tue, 08 Dec 2026 00:58:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796720335; x=1797325135; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=33eDz+Pglfg5yHGxUcZWY0hNM208R3Kh8wkOGpTCB9w=;
        b=FFTSVnVAWaIcYdRnMdSzf0VZDVOeMpOEqQfwSB2weC7tw9RLApbFpT5t51pR1JOFGu
         7AbRzU4oACTKUGBpxtP5VCxRgnjEjZ05Vv/aAK/TCiKPEu6PR7t1tQVjEMk7IdWVmR/p
         Lt9l4GH0zjZFmHaGCvDfJIxMYGb5jszBs6Ve+RZfCWlyRtqtLRXUGlpeLVrDC9V6Czwu
         phPhs2qsDAdS3KTt6VrJ9slCs7Qzs+81kFIMNfq9pef2MMlqV1HuamR3p2nRu0n7uaqm
         jE21hED42LyJWvGHhsZP9ls8Awh8doQBLjl0I6lzn9tXtmAqaIDmx28sFl6GoIzdoPlY
         POxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720335; x=1797325135;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=33eDz+Pglfg5yHGxUcZWY0hNM208R3Kh8wkOGpTCB9w=;
        b=XK/YwSiKM+WR2usDNNMED8NFGyI0V1he6HBSeFCGmuG2oK9Z4D9Ll81IbRNaF/Ju8d
         JPFnpWx/3vZH4ur0MbQL0WmRxoFfrDzIp6YiracDrZaFGMJC5/tPvQpeU8ARhFyqvoIi
         3Wa5tWid4zox0xHKkvUfGiY5zx3ZZ5n5gHXZ7jF4B/FjrtV7UiHqnjm0L6qvaigxlvfR
         mw0nziZjWBE1WJgLl2MLGxsyTbyAlLQ2EKsIMtbmZ/WVEIu0hLVgqVMTEjguuOD/jsDe
         ceKKkU5In4Q5NWABaUhyx/P/LCsIWBoOo9Q4dVWixGDrq6YKWUREfQQzvf+ScAN/3wO6
         mk4g==
X-Forwarded-Encrypted: i=1; AL+hErGLPg68A+1zMiTccBYCK6cIVhKR+L5jh8+lp04qdL51mHeZebnfp7ThQ4KSNVoHNgfqUP7031bxAA4E@vger.kernel.org
X-Gm-Message-State: AB4q+uGYiRw858RYpf+fSv1P6NpwfXYDcdQsgBmZRXOywWV1gPny3Ca1
	uiqRXAYK74R1YG8ey6UdZg/qaSztFqzP1ajOaG5MkUhlxSm35r5fIwUOBqiP+tU6yH0FPpi3/vs
	CyeVt6/Lul28K/N562yZzYYqIgcrG0+GBEqj3n1AVGi27QdXhhuOonSDS9rHnzF4B
X-Gm-Gg: AZFdTZeDk3QETtqm+T4zv6pUzkitEwQgM1iJt6uadjDTsPdfzGmZ4aMy0JYGO7lXczn
	i6y+SXlpqZxa2S387OP9unQGRwz/pG73AU+gUFMEssRS6mX4iSV6Fo8neBJNzg2OQ0wKbg1X6Yu
	ScWvXEZlwmv0f+0bjAWlDAbQoVlj3JdvOrrJYaQ6Tfp4ETq3CF2Qz6Dbuja28GfhU3g5JjBtwzB
	39jdqP59T0e0R7tqKwg43X/eYY7Ok3qzdEnVXfId+K3sJ4dXz+9IzFro6JFmjrJPvw8G47GyJ+m
	V6obUYPJNMUXHTFiTaeCUOeor8gEIp/s27sMA8VHRq2hDS5+kgrbM7+/Ve9bT+5xVFGwq4B3VOj
	MK7/BEMoYb0ccAKQLMBdKUcejRQ19E6AMSysOHvHS7Yq+3d1VLOU1Rmsk
X-Received: by 2002:a05:6102:26d1:b0:7d2:cddd:935a with SMTP id ada2fe7eead31-7daec8043aemr10642432137.16.1796720334600;
        Tue, 08 Dec 2026 00:58:54 -0800 (PST)
X-Received: by 2002:a05:6102:26d1:b0:7d2:cddd:935a with SMTP id ada2fe7eead31-7daec8043aemr10642418137.16.1796720333886;
        Tue, 08 Dec 2026 00:58:53 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0f6sm24845932f8f.31.2026.12.08.00.58.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:58:53 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 10:58:50 +0200
Subject: [PATCH v2] reset: gpio: Parent the reset-gpio device to the GPIO
 controller's parent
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
Message-Id: <20261208-b4-reset-gpio-parent-to-gpio-controller-v2-1-01946141c189@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OQQqDMBBFryJZN5LENGhXvUdxEeNUU2zGJlFax
 Ls3Kt2XgQ8PPv/NQgJ4C4FcsoV4mG2w6BKIU0ZMr10H1LaJiWBCcSYK2kjqIUCk3WiRjtqDizT
 igQZd9DgM4KmSjMuybEumW5LWRg93+95Nt/rgMDUPMHGb3xq9DRH9Z39l5lvvZ1V/W2dO0/Gzr
 ECBrgp2xRDy16QHg89nnoLU67p+AQvz0tz3AAAA
X-Change-ID: 20261023-b4-reset-gpio-parent-to-gpio-controller-6401488d80ad
To: Bartosz Golaszewski <brgl@kernel.org>, Linus Walleij <linusw@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Philipp Zabel <p.zabel@pengutronix.de>,
        Tyler Baker <tyler.baker@oss.qualcomm.com>, linux-gpio@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4501;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=dy1ZkQPSeHl6TlODo9IQTlgkAxEdhzBz1KercUNfuZM=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrF8bLNworxiGgBxojWaAAsMUnHX5IEvdM9NaFJ
 Mlm1JiCwtiJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxfGywAKCRAbX0TJAJUV
 VozJD/9TvJwEbi2PmEtltQD2UgvD9MMlsMA0ZapLObpU0apSmR7br/n2exqD0uMSldKNiEWMawq
 OUVZE2IOfxFD/Vn93FW49fOWbPa7fz0eFxg7reR91mvc1diMW/+QcBYwxyaMElpEeKjNucwhFae
 OszbhjmjWYbe7cz3lOHQRxJN3fiRqzXt3WzNNWcfI6yf4/286wnHwzqtufcLvTqVUQhXPj/j48M
 mwJLSDyaCluHmMiYeWcci5VUzCy3BVX34mRmWpeC7hoTwhokb2TQRUBTDGkzSySUwlQDzz5sfRk
 zjq5HwfQ1NeTnbRa9EebdUjB45eqj2p9cbS9Ggq7fEqM9SJ+ziQi99GLOJSHSBciMbQIin5CGze
 iIygOBGypj1bDzq3N/mfOf+b3BrKnjC71/MlVMWbpA4xXHciwOPPl76PNxHLoHQLSl93Ff0ht1P
 6blaHJbtLyOHOwHL45u4ypDDP8gHt8szfw5x0/9v0l8M2X5ME4lEbhJPoXwEgXieecfzBUXqATn
 2kLBHeNeySGvMMu5k9EpuAPeyXBquz5ZN701bwan9n66egadrk1DqJy5QCqkUfeU+mQ9KgDebaN
 S3Irpraj+vFOH6FeevqeIDrl2q94cRxzJmnwNZqaq8TmEV6aFAkbRvt63nTX/nAmrzq9VIuqS0q
 9AP7XUROf5EwrMw==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-ORIG-GUID: pukEp4xYfoi7T7X2cFhY6dm9B-Dmq3TV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX9SazSJV81RoA
 pi9A/O6K62tdF0RjecTegKl6OiVILv9kyQfJiRrHfP63HNxPW0J/5B2t48rfnyY3WmEsD3F+MJ1
 vWjhfAOQPQTRZhOzJQreOqyODDZikl0=
X-Authority-Analysis: v=2.4 cv=afP0Dhot c=1 sm=1 tr=0 ts=6b17c6d0 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=LH0YZMinPs_rlUJ4-6oA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfXyOSkziNdME+/
 dKJN6h1NGxNNl7QsgwcOu1pOLL29RsQzKvG2fy1uhtJy+ytVTh+96jramPrkRon4LhCuhv6LnJu
 IuyG0m9O57OhL3xx6VbLyjcwmSq6mvWszQoE6aewdRyQ8/g8W/e8tVch/zdz/gYvr7PfXxn39Mq
 N/054lyltC+fNfsuMNk83Orv/MOFSIXlro2JO/xFtjxEuXevGKYh1HgW22yI6uDJayUr1oZA9Tp
 TQ7rCsoQ9HFf3js6E20aor9Wtcc/6v+VPu9PwqM5rNzEopjvUFQkmB94FtfNmIRYAZFtTTBvXFW
 QD7Xqprngxp6uDUCokHm97dvBfMYPrP7rz+KuUAqGJVSiE4reHh2VrZ5lIVGzmixvUDRnu/aUjC
 CnBc/10gsTCHB/1INHEfCOUljNXiwvheW1/MDhSRrc+WBHLeqHni4Cil1+TK1OrVSPYvWo3utzx
 zmMqhOM2SebpJQiiqoA==
X-Proofpoint-GUID: pukEp4xYfoi7T7X2cFhY6dm9B-Dmq3TV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 suspectscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 clxscore=1015 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080030

The reset-gpio auxiliary device is a child of the GPIO controller device
providing the reset line. That device is unregistered when its parent is
unbound, which removes the sysfs directory of the reset-gpio device with
it, while the reset-gpio device itself stays registered. When the parent
is bound again, probing the reset-gpio device fails:

  reset_gpio reset.gpio.0: really_probe: driver_sysfs_add failed

and so do the consumers of its reset line. This happens for example with
the LPASS LPI pin controller, which goes away together with the ADSP.

Make the parent of the GPIO controller the parent of the reset-gpio
auxiliary device too, as it stays registered while unbound and gets a
new GPIO controller device when it is bound again. Keep using the GPIO
controller device if it has no parent.

gpio_shared_dev_is_reset_gpio() requires the reset-gpio device's parent
to carry the GPIO controller's fwnode, which no longer holds on
controllers with a gpio_chip and a separate fwnode per bank. The check
is redundant: only devices compatible with "reset-gpio" get there, and
their reset-gpios reference must already name the controller's fwnode.
Drop it.

Fixes: 46dae84a90f9 ("reset: make the provider of reset-gpios the parent of the reset device")
Acked-by: Philipp Zabel <p.zabel@pengutronix.de>
Co-developed-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
Prepared with help from an LLM-based assistant.
---
Changes in v2:
- Squash Tyler's fix dropping the parent check in
  gpio_shared_dev_is_reset_gpio(), which this patch would otherwise
  break on controllers with a fwnode per bank (Bartosz).
- Reword commit message and comment to use the GPIO controller / parent
  naming consistently (Bartosz).
- Add Fixes tag (Tyler).
- Pick up Philipp's Ack for merging via the GPIO tree, Cc linux-gpio.
- Rebase on next-20261207.
- Link to v1: https://patch.msgid.link/20261026-b4-reset-gpio-parent-to-gpio-controller-v1-1-11549e6ea930@oss.qualcomm.com
---
 drivers/gpio/gpiolib-shared.c | 11 +----------
 drivers/reset/core.c          | 12 ++++++++++--
 2 files changed, 11 insertions(+), 12 deletions(-)

diff --git a/drivers/gpio/gpiolib-shared.c b/drivers/gpio/gpiolib-shared.c
index 7f8b31ce4b9e..0f37342b9605 100644
--- a/drivers/gpio/gpiolib-shared.c
+++ b/drivers/gpio/gpiolib-shared.c
@@ -393,22 +393,13 @@ static bool gpio_shared_dev_is_reset_gpio(struct device *consumer,
 {
 	struct fwnode_handle *reset_fwnode = dev_fwnode(consumer);
 	struct fwnode_reference_args ref_args, aux_args;
-	struct device *parent = consumer->parent;
 	struct gpio_shared_ref *real_ref;
 	bool match;
 	int ret;
 
 	lockdep_assert_held(&ref->lock);
 
-	/* The reset-gpio device must have a parent AND a firmware node. */
-	if (!parent || !reset_fwnode)
-		return false;
-
-	/*
-	 * Parent of the reset-gpio auxiliary device is the GPIO chip whose
-	 * fwnode we stored in the entry structure.
-	 */
-	if (!device_match_fwnode(parent, entry->fwnode))
+	if (!reset_fwnode)
 		return false;
 
 	/*
diff --git a/drivers/reset/core.c b/drivers/reset/core.c
index 0bff49d9b558..7a16baed87a0 100644
--- a/drivers/reset/core.c
+++ b/drivers/reset/core.c
@@ -1107,7 +1107,7 @@ static int __reset_add_reset_gpio_device(struct fwnode_handle *fwnode,
 	struct property_entry properties[3] = { };
 	unsigned int offset, flags, lflags;
 	struct reset_gpio_lookup *rgpio_dev;
-	struct device *parent;
+	struct device *parent, *aux_parent;
 	int ret, prop = 0;
 
 	/*
@@ -1185,7 +1185,15 @@ static int __reset_add_reset_gpio_device(struct fwnode_handle *fwnode,
 		goto err_put_fwnode;
 	}
 
-	ret = reset_create_gpio_aux_device(rgpio_dev, parent);
+	/*
+	 * The GPIO controller device goes away when its parent is unbound,
+	 * which would leave the reset-gpio device without a place in sysfs.
+	 * Hang it off the parent instead, which stays registered and gets a
+	 * new GPIO controller device when it is bound again. Fall back to the
+	 * GPIO controller device if it has no parent.
+	 */
+	aux_parent = parent->parent ?: parent;
+	ret = reset_create_gpio_aux_device(rgpio_dev, aux_parent);
 	if (ret)
 		goto err_del_swnode;
 

---
base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
change-id: 20261023-b4-reset-gpio-parent-to-gpio-controller-6401488d80ad

Best regards,
-- 

Abel

