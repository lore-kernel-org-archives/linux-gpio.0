Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126756;
	b=OzFoQtGVwTxXc4GGVLVc0fnzso0eypbUuNJe4ZcOEJBOJz3tC/WErtg61osJ38bcvrRs
	 hwX1EbOBcjVzQeHkG+kap8TAMab278EF3TqEEUe17Y511XjFXMRO5XUDmyuBU+Y3JJzvM
	 m8aoo5IHpHuK365I70rNOtV3mNd1yKeia5Vei6Pa98RNiQYfUr8JL+XHb6B9rhVMaHJHR
	 BFy7RuV4DfWrrBr1QpMi0anOv4lHFVG8eZc/gzzYTSLACWshBHdlCgQAaBea4GaML1l9D
	 NseyBwxvZtdLgsUY0dvE1mBNw3Lt4KLx76rEvnO6SDNnXe4G003NfersEuDRmpAQBdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126756;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lX1IduYIDNXehF/VGRXXUa0dYRQeg7B14oEmzSF+Opg=;
	b=13JLJwwgIO5xuOrXSY2qV8wyywLFmsQn3aH+BzApy/5l2l0v+QtvOJzg2X5f6OfeDKjT
	 RBrgsjk2z+Ag7TDjpNOVd0EDWmZH2XEMJ2je3gZa9C1Xb6oxokQiyGSKlRW7LvSFmhrOB
	 rSOo3tL22Tz/HtIaG8t6kdc2edoh11PDFQziNVlVQaJX+In/fMejjlpvWN2ii76wkM2FI
	 HRnSw+2cAIXTWl/jhIYIGGnz3u9Rd8IFl67VZkxHK6zr/FHzxZ5GFLwg0yzEqB3GCmB05
	 R3JWXn9I36ECsNYvvc2uspkdCpG+Wv5a0/K4R+ONs3cGJMZcrKy17iLCjTcttEzZKPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WYyTmmUT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P9ATjK0c;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88277606A33A
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 01:52:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88277606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WYyTmmUT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P9ATjK0c
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCKYZjs1124192
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 01:52:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lX1IduYIDNXehF/VGRXXUa0dYRQeg7B14oEmzSF+Opg=; b=WYyTmmUTNO44umLf
	kb8PyhYXq8nx2odaR6ICjDiXLORdChZwTpBGvHAeP4p6P0UHk28opYEhBSrWzSMV
	9FTmclYbqajuCXrzaZfIgeGAn3xGOOGlrW8dtdwkSNYs5bSbEKaP4LpV3hE+W+wf
	CfZQ6WhYj9d+hhmur+iEX+JbSEv5n6HjgmQ6BuxJWLJNMlAxCMnQT2JSHHzt392H
	DYqMJqZC0nxzLwM2JetBfHX5cKSAlIlQNrapBvt1kHH2Fu4RjtJHygTh5U88EpWq
	RavgA4SeWmIozpaSJE16Z1Yj528HT2VX/tRHgi+0ghtIlFKsf9JvWihlokgWRyIz
	czYMjA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfh9ux9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Sun, 13 Dec 2026 01:52:34 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55c950b47ffso37032061cf.2
        for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 17:52:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797126754; x=1797731554; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lX1IduYIDNXehF/VGRXXUa0dYRQeg7B14oEmzSF+Opg=;
        b=P9ATjK0cdyixAw6c4Fxu/bzoYzVGgAmDGVjs6p0YkYJI/a1MEnYKqyd35fgfiiQUMI
         DIAz860ClYVEjLCNnCywnp0YVPN4YY0hV7h8BoHSblMPYCD/6GdFOLy77ooYRsJ2jXaz
         iGrhlsqr4JTipQH7F8kwKjWLbyQ3yQJzJsE8exwBj+1OVu31cwwTRGSSUEzP26Fi4GpJ
         BquhgnF/CUhD0BS9Me8vBjjbddyUu/eTNgLB3AP46cZePRc8ocUx2g5C5b70SLrea1tt
         faxj7kIy4wDAAvfm8Y2Qrd9WAVt3k0E0zIMRohNDx2u5wv4s4gF4Bi39wiEZzKdYBiJs
         35MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126754; x=1797731554;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lX1IduYIDNXehF/VGRXXUa0dYRQeg7B14oEmzSF+Opg=;
        b=hlQ3RDhPywSqUneNNP5PKOWUt6/3Hs26bcXPDqYAp+d4EdZLX5jd3Sw4UwK1AQMoNV
         dnQdPVNBPjystaK5keZWDnuDvGhWfkZbNa9jKLBWInuB2qJRXx7JSsZBd24CSoUcKi1g
         2RVfyxfZQKeZXygW4WqHHQZIYcvYAPllW7diP0S4O/xZ0yZeKwjL+ltPewchnFvNo645
         0M8h/wLGiz1xe80eJi1Vh/3h8SimQ1KrIYbV/OXxJGBL9+tFs32uUsCw+6FXS2VWCivD
         vvV6RYCLBZrqNgHLAKpaKus2gm8mcZBPARe3gyKR3DcawBiXL1EAL7wgg6CwBUJRvd0B
         ZvPw==
X-Forwarded-Encrypted: i=1; AL+hErHAcZP75dMQ5Ht6sV4jZXn5gPG4od+aETmC/PNOaY6wr2ceRkMnEVSCkPXATJdx7HfVLSBsEORmyW+u@vger.kernel.org
X-Gm-Message-State: APuU4Z9TgVbo3rKq+qfSfLot6bWVBHaJutS//LRHR8iP2K/B5rbDiBSg
	t96hefvUkIsQshnlOKN2ieAqSZDU0EfFuETlELmHsnbPX4SF/vAepFeLyr6sW7kfcyeWOSPt+hM
	P7hPBelKtSalP+XdyhWpGjTo8LzTze3mEBGKF53n06EHCtu/CWbmcO1ECj5Pj2O8L
X-Gm-Gg: AZFdTZev37mnJQSzEtXyvUV74R6DN6fgc4InEiQd//ewZNcdKNnMzpmHeT+P880Ao6F
	xRfA6yJQ+/mXeOx/jMyv0Nm58fZ0szfRCUP2vB4MqE3W2dCJa4jgIiowBEagz+3+sPJsDiHP8x8
	pgc35XWEM1qDaO5LSZwTY9UVlxueafqF5CUoYSLRLw9TUsH6Mta8125YNVGI3nPhRu3JAKK5E/e
	j7gA/sZVPQnnyWBNw5P/GB1rySvU7zz6ffBYz8jrKe+MwaUCmPb64l9LG8WmQlEhPzl2qxuWHya
	X8bWrnM/MMxwt2Asi1iOqaP5iGo+bP7wFIu2YDj9nKtbW/aSv3IAs6r2ARmMloFDzUmwe4V876l
	AbUcK7Ba8ClKyqovZOSErlr9+/jpjO/yx7KxuX/YIryd+cvLweFLtsGqIQoUYXjq6Op/hhwC8DU
	Jh8pK1RD7ngemWap5mEoRAI4zOFO1WkS0Qjeetb2V1/IxeuHAaRIVAkxU/EQsy6A==
X-Received: by 2002:a05:622a:e155:20b0:535:70b4:3f83 with SMTP id d75a77b69052e-55ea9e1a39fmr34057321cf.73.1797126753856;
        Sat, 12 Dec 2026 17:52:33 -0800 (PST)
X-Received: by 2002:a05:622a:e155:20b0:535:70b4:3f83 with SMTP id d75a77b69052e-55ea9e1a39fmr34057201cf.73.1797126753438;
        Sat, 12 Dec 2026 17:52:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afd0e58sm400085e87.51.2026.12.12.17.52.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:52:31 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 03:51:38 +0200
Subject: [PATCH 2/2] pinctrl: qcom: Warn if requesting an IRQ remuxes the
 pin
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
Message-Id: <20261213-rb2-bt-fix-v1-2-2921cff85262@oss.qualcomm.com>
References: <20261213-rb2-bt-fix-v1-0-2921cff85262@oss.qualcomm.com>
In-Reply-To: <20261213-rb2-bt-fix-v1-0-2921cff85262@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2166;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=jImz7f4DxAYvCuH8RhVdk7S24swTIBF6FbQhyNM1OFw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrHfpWBdCnsfE7S7lzTS9Og+KWEwvQUAcip+O4y
 C/krugxiy2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCax36VgAKCRCLPIo+Aiko
 1YzYB/9rDbcjCGZfdVt6FqlMMnQn+0gVhQrVprOFasOoGyFekjDkGl1gxbkV1dWEnFVRxiq7Ms6
 U1EK1iQeImuxxOiShzqrIdIHdmWUKvnlTmNcoBxPtvRVLzZ9z6Qa4KTPTy9gcGhWuy9LiG0G4NE
 5dsHXdxCtqJisp8MhqsdSiGybGKImIqQN+Ez1k85BVZKj3CVEpmK+oWbLzCWXNhByVAyKRt9A6d
 zVZQGdr2gdzBw+yNxEote2javch2LMbUg4ENN2G2H8H3dz9n4moULsnDvZd6kAavONYwdVP4O2z
 EIjsJyLqlXDiM4DD5lghE0iv5c9MFmQpAlRt3uXk+VWJgkp9
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX1jHSgzP9Q18D
 vbvymQP80UtEp2Nvaifzcam3hXLGX5Hw6rKH5F68fYf92dnJEiIQCHU1ZmVBORCkwOu1Pmowm3G
 SUasfcTk35+zum4O30/vWVYq2Y82/07I10JPCXmzbQpgK1Y5k1yG5nOn046cYFGHwg93gQvc9Gs
 yCta0AtHst/g5SjaiFUoijWSLN+j5P/sGgVmOHimvquDY0Ulj/RWYa5t/1/yx7tjUxw6Aopswby
 BJONqu2zbKQHO3+7mx0CboCqjmXOOU68Riv+eiKPlrv8cvJVP5o069zxZ+Xo41AZUEkDajf1igj
 HjO66eIxs6K77+weT45UU1ba5DXzqo4TkdKAeaO9LD9sOpPl+4azQXIJb6prLAmIqQMVwbU+5uu
 0jy8kOrG+u4VYEbJJB+c3lvyff9RSvRBmsL6ijoPghqoprDLqWngaYWqL0ko7uQTOB8FE7H10yi
 SkN6QT2I7ML0rCK+aNQ==
X-Proofpoint-GUID: nh-TE8pzXOuzdbLS5RdhjnZdK6gRKpFd
X-Proofpoint-ORIG-GUID: nh-TE8pzXOuzdbLS5RdhjnZdK6gRKpFd
X-Authority-Analysis: v=2.4 cv=M6nYuCws c=1 sm=1 tr=0 ts=6b1dfa62 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=pQDFJbUlvU5G4JvW8dAA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX+oveSAXKCUbV
 AQWFLys0LpSjQ9hgjadP+ASTQm8OC0zd3vy52IUAceDr3V3Ot++p/FzlGMfgeNmcfwoxfuhhy+h
 tTMf23EdLBx0JN0pkTIso+Ajl3xIz4w=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130007

Requesting a GPIO IRQ muxes the pin to GPIO, even if pinctrl has assigned
it to another function. The pinctrl core isn't aware of that, so the owner
of the pin silently loses it and can't get it back by selecting the same
state again. This broke Bluetooth on the Qualcomm RB2 platform twice, as
the wakeup IRQ was stealing the UART RX pin.

Warn if this happens, so that the remaining users get fixed. Once that is
done, such requests can be rejected.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/pinctrl-msm.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/pinctrl/qcom/pinctrl-msm.c b/drivers/pinctrl/qcom/pinctrl-msm.c
index 7230780ee8d2..1cae855b8525 100644
--- a/drivers/pinctrl/qcom/pinctrl-msm.c
+++ b/drivers/pinctrl/qcom/pinctrl-msm.c
@@ -21,6 +21,7 @@
 #include <linux/spinlock.h>
 #include <linux/string_choices.h>
 
+#include <linux/pinctrl/consumer.h>
 #include <linux/pinctrl/machine.h>
 #include <linux/pinctrl/pinconf-generic.h>
 #include <linux/pinctrl/pinconf.h>
@@ -1230,6 +1231,21 @@ static int msm_gpio_irq_set_wake(struct irq_data *d, unsigned int on)
 	return irq_set_irq_wake(pctrl->irq, on);
 }
 
+static bool msm_gpio_irq_steals_pin(struct msm_pinctrl *pctrl, unsigned int offset)
+{
+	const struct msm_pingroup *g = &pctrl->soc->groups[offset];
+	u32 mask;
+
+	if (!g->nfuncs)
+		return false;
+
+	mask = GENMASK(g->mux_bit + order_base_2(g->nfuncs) - 1, g->mux_bit);
+	if ((msm_readl_ctl(pctrl, g) & mask) >> g->mux_bit == pctrl->soc->gpio_func)
+		return false;
+
+	return !pinctrl_gpio_can_use_line(&pctrl->chip, offset);
+}
+
 static int msm_gpio_irq_reqres(struct irq_data *d)
 {
 	struct gpio_chip *gc = irq_data_get_irq_chip_data(d);
@@ -1241,6 +1257,9 @@ static int msm_gpio_irq_reqres(struct irq_data *d)
 	if (!try_module_get(gc->owner))
 		return -ENODEV;
 
+	if (msm_gpio_irq_steals_pin(pctrl, d->hwirq))
+		dev_WARN(pctrl->dev, "IRQ request remuxes gpio%lu to GPIO\n", d->hwirq);
+
 	ret = msm_pinmux_request_gpio(pctrl->pctrl, NULL, d->hwirq);
 	if (ret)
 		goto out;

-- 
2.47.3

