Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984058;
	b=IaodN4AksKiG19WQ2X7NKkuax9PGCrnw1OAYpkmw2CcG++lBAonBXGLAFtchUEmGPG4P
	 mMEL7MDMiW+NJl8P8aozTJ9nouAC5EipwdDHPD/vvNEYSQJLxzDT7NOZ+sCTP7BMyx/Am
	 NhYB8ZgaQyRLCroX60XHcI1GQoeVNVpEbg18EWISDlzvZ4b604QlYzpLjwFU6U6RS8CtS
	 6O7uD4hYlsPtubohhGIpYGrzzbiI7AWjEzfENONSF6/oi5jhijV3kdTXm/WG9fIHlWcBl
	 z9AmbhviANZLXgRzt5jHbzDmAQ/9W8ikkKHyK5RqCOjbb9Rm22hHEES5efrJftBv1Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984058;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PwpTCDdAxJudHocFdhwCLI7yux2DwoTmuGYGN5ppWK4=;
	b=gSfeEg9YcPBog9UmUiLN6RZ930nRpxdY/hTdUD5+ddxCIcR9ywp14BkmGN6TcwmPvI0a
	 B5TcI0Us1UBuzpLwWHkOiIAARhZmPN3tVIeLm+0H7N3wly4oV/6pXJI1nRfEirsR1rf2d
	 lNKoex+A6WgAydySUIZCNB5KiDdaTuj1XzcgMDMc/7L1BBJLqK+MLErSn/wSxWaKDcMI+
	 II/E6Lc5E7aoDq0CoHsmhRiU34UTJd1Cm/p+NSDoF6XE7lKbdDK4IvGIrF6mpbXUX4Itv
	 oh7bnPIg8cxPmCzsOEK2iR5HTU4IVeiVN6ssTDRF6kKkfN/hacg+6KnPvVDb0NKxKrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=itJNDKBq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gn9zeDDL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62734606A31D
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 10:14:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62734606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=itJNDKBq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gn9zeDDL
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p5dd1483843
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 10:14:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PwpTCDdAxJudHocFdhwCLI7yux2DwoTmuGYGN5ppWK4=; b=itJNDKBq202q0R06
	cqF8WlMbCT6wpoWaC6xnaRLIMJABXeDOim9dhtZL4+EBpKPSJ0OLKHTxiBU+krGz
	XnPpmbCk0x7gbgsSdf0PBlsUs9EsHUjc3KmDn+zM/egRW5n/+QI9x7xYyuhM3HGT
	/xJX74JQQZ07i3zDbobKP63SCD7lmSQp5B9jYH1Ijy4zndkgGXnKS1ZKAzaxbdca
	uNTYOn/8nCFiG7jCZ9aIiPwJDWaWCaWQx1HOH3aPvnhMJZl8RTuC6hOuAfTfImJ1
	Win1puo60tJTr2vcaRWSCg+snf6Uw9M0tXK9zUMl227c71lYdsB12fbAEVwNp6nS
	snqcZw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukgtmk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 10:14:17 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55e8d663d7aso27632361cf.0
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 02:14:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796984057; x=1797588857; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PwpTCDdAxJudHocFdhwCLI7yux2DwoTmuGYGN5ppWK4=;
        b=gn9zeDDL2hZ/3C3fQxNPcU75+tNETP8oM1CEP9hT8BCeB6oTNgFdKM4zQLrLDu6IH1
         yTOX37MbpvZfo217O9XAyg3Avs5qvyFGUVfim6kSZY4xhOCkddfCuHjYRwIR/u12eIum
         EzJl29mA4X+a9bNfkVdt5ih06q/hHqJEHUPTQSOibHZHdWCMge7IcLxdTyr5y05hKCuO
         26/VPJS2smrOfY3mCMGz/snfvr3+arjN2Ql5a/i48ZK1VPC6GDVffA37KBI9X+rcsygM
         yzXW4m5MQ7zglD8Ftb33uwq5QpjY9zMXsA+UOEeMmo5jnBD4IBacle3CuWOc2BXfRiVH
         wfTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796984057; x=1797588857;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PwpTCDdAxJudHocFdhwCLI7yux2DwoTmuGYGN5ppWK4=;
        b=Y9LHSWUIOXxhsAZYPKf23JWAW8n79I0LlQseifrz4Av/lwGKX7X9rxp4XDcVPmG3v6
         /lbaQazrnZ4lNKoyzGrgh3oTb3OoLe3LnaCCnkoHcORBCjqoYUVeDWTX53yWybPa+6Ad
         C/VVKiPEwWB5W63U1TuncgEVk9gqC262S0ty9m3yK5TPKbXgMribTT5TcaoaJe6tA+LA
         IMqtvb4a7Vs+1CAqmB2BTZvNQrZtrDwiON+KL6jGcZDBtLtt0eTmcBuFTSDAIwfltADr
         Y+LVKuXPEbE0RVkqs01toxCvdgr9lq50sRMm6x8WM8OokNPgsOMBEYWS2MAJt43xzjKv
         VWCQ==
X-Gm-Message-State: APuU4Z/B/jMn7YsimYB8r4b9IHxEmAcv5Bjosikz2ggWExW7MgxUxHJK
	HulG2BrV/n7UhCEeEut41ZvlbCHv1WDGJHCepCdyfJjuk4Wb64ZbgzHuJ09jEW0EmhyUXZ5R8Ae
	k3dj/bMxVramL/HKDTi1BqZ1fUgmNopFKtpJdi7dMPCbR22P12I5rF9HjGsbhp8Mt
X-Gm-Gg: AZFdTZdXkY1BwmcMFb+9VdlcnStjGZYPuGh9+GPJTMzlyUZlqwFdALzckBJ/Cd3T1al
	QfVplr6+MMnVGDft+BzMoKHbwNVxz6Mk8fuik7NfrRWWNMGq2fYPxeMJ46Ze7TVTQeLZGRiVft7
	1086ClAn8inR6osWDlko+s2ZI+ndpVqMRXr4XfeBpHriV1D9767gVz/b5DnKiYe6SEXeE+Ty4Xk
	fZXl+LzrTj2jMGVLF9mSu6b1dFMnHb90ceFGwLeHhFJ4Gv15U37w+PQHjOeDJwMvuF4NsLdFaYa
	PV26/39qFzkASF8YW4dUMuWMVaZ2mrOuK/8iQIDL5QZNjKiQXAWD7lzb1R7ItL8WjunEIXBJq6X
	WyQ1mfSeM1XWmJVbXAV+ntp1G+iJcD9gUTK/K6piyz1K0yfneXYNuIacnb9rU5YCDpw7+yqLIm1
	yajoOrRUtSq8yK50tXlHp5sAYZVHTItksQmZjdhqIzbZ7BtOaq18pn8NOjBQFckGwqZd6NT4FPI
	w==
X-Received: by 2002:ac8:5f83:0:b0:536:6586:4f93 with SMTP id d75a77b69052e-55e990c8691mr39764021cf.42.1796984056853;
        Fri, 11 Dec 2026 02:14:16 -0800 (PST)
X-Received: by 2002:ac8:5f83:0:b0:536:6586:4f93 with SMTP id d75a77b69052e-55e990c8691mr39763581cf.42.1796984056195;
        Fri, 11 Dec 2026 02:14:16 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27bc1a66sm30881625e9.1.2026.12.11.02.14.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:14:15 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:14:10 +0100
Subject: [PATCH v2 2/2] Revert "gpiolib: remove redundant callback check"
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
Message-Id: <20261211-gpio-get-dir-no-warn-v2-2-6da3cbf3896f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1419;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=kOMbdiwUtbmyWtR8sNTXNKJcZAVk0EZXdC1UrSPTXjI=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrG8zz+wXO0DDLr2p4NEErfIFosHy1O6/oUbXdM
 Czf0RrAYSaJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxvM8wAKCRAFnS7L/zaE
 w7ETD/9+cZiih7MY4d0bNtzW8aOPyQOXxRmk+RjksTSSgMp3G9yVS6J5oKSTIW/KT47u4jKZGro
 sHBbIGVEkYqBdXJvp//Ta/UFoYPcrTwd+XeP4DiW10sWUmrUplhNnZb5dOUkoxEehHi3NHy7HsL
 /z43IbpN1i7XkWuH25C/Ph90ZkuGOHdbfGJm8QfaFrUNDl5kSi9ca9HL9T5JMw2nmTwWAi3slLM
 DyGwu1ZSZ1dP5zx6AbaOtdpUByzJX2ovOO/2wB1csjADTy4+awDawB9p/fmdBgsOGVGnSJW7hDq
 CR+y71dj1eU6I6ZidrJAe7LXUfrIP8l6wM9GXBDss0STfNmElVy22FP5zFTBe6ORScRRDP2C8yX
 gyIpXjYsuIf4E9JyVvRjwemjzp+gr9H5AjivMCYHLKG0l4Zh0x8w0fiy0pePgGnmcUrzsSSWBl3
 CzGPu2GGCyQDw/HBkx57XImWS9XaptAR9riqQV5xqMNgQDIdpbQnUclQeV3cLLr2Vlu7oXC4Vlr
 HthVlGzUdybrX1qKcqiYdbUCEz5/E973EuU5Yqsx/LqvbMLdfLkpjppPfpPBfXrmHYBqj/5r45k
 RxKrN2NVTV5meuROkgA8Fhwn3+RMCtxXR3OV/i3O2LfjO3ti30r7yM5c72N7NQudVTCVUIal1U0
 KR68zlOzfQIBBDg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: D2kYMVisN8dh4VezPU1IaNd-DIJS8UV-
X-Proofpoint-ORIG-GUID: D2kYMVisN8dh4VezPU1IaNd-DIJS8UV-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MCBTYWx0ZWRfX1Pt9zkRos/wA
 rjPetOZeF/29JQfbj1NElUlyJ9Sqwfs38sY202WBrHLUu6ss47ehKmAo61+ulmhkMhR+D5NmiDS
 8RCFKpRuFaHR+5X/q40cbBke3gqN+TuqUvE56SSq48IsRn7s9pbH6Cc0EmzvndphbjuChqYaFAt
 oKgQmYJRO9eAXGlSg4sWvlkNXGyfAh47KQ5DeyGfuoYjDIU9C5o3I/e0ZNrtKPvdWkl3jlZM2lx
 nhitk1wdbUig2MT56FBlfIjPx+lu1E/lBLtGa41a/XzU2wDak8VywManrsopqLXZWixgH5qjYBn
 9DZ1lx+koraoOvsLNL6fI9pSwcbmMNeWJHrWnkaCI4DJV9v4lorC4f79n0eySMLUhEloUj0wzBI
 FgTTQh1S9sgMou5ssSjBTjurqG1MiY2+fAkMWSRsVPFkKvvsLlmtlpbHo0zUcQFTm1AzZv4t48P
 0OvICH57lzcXC2x5A0g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MCBTYWx0ZWRfX07A1TBEoWKEN
 ogycZhMojM2fofZguMXBci180VnMvJDxvsE8BcAGo+dDW8nFBQ5FjuYVrFRUhS6DRbV1NDC1kci
 Xz7gSKkrVVYrrLE0WF3ueRIt8WNkcTs=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1bccf9 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=JlS5jYRV6AchapvMYk8A:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110040

This reverts commit 471e998c0e31206ff0eac7202b2659698cf9b46e.

It's become apparent that we cannot reliably provide the
.get_direction() callback for all GPIO providers and external users of
gpiod_get_direction() trigger kernel splats due to the WARN_ON() in
gpiochip_get_directon().

Restore the non-warning check in gpiod_get_direction(). Return -EOPNOTSUPP
instead of the -ENOTSUPP used before, as the latter is a kernel-internal
error code and can reach user-space via gpio-virtuser or gpio-shared-proxy.

Cc: stable@vger.kernel.org
Fixes: 471e998c0e31 ("gpiolib: remove redundant callback check")
Reported-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
Closes: https://lore.kernel.org/all/20261205165253.4264-1-25031212351@stu.xidian.edu.cn/
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/gpio/gpiolib.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index e0262281116a881b21613014b334727915321514..2d64bda6748b549cd230cf57b10b92a29d09295d 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -487,6 +487,9 @@ int gpiod_get_direction(struct gpio_desc *desc)
 	    test_bit(GPIOD_FLAG_IS_OUT, &flags))
 		return 0;
 
+	if (!guard.gc->get_direction)
+		return -EOPNOTSUPP;
+
 	ret = gpiochip_get_direction(guard.gc, offset);
 	if (ret < 0)
 		return ret;

-- 
2.47.3

