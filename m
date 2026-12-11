Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796995045;
	b=z9wC8CYWhOZx/pDESURvd9eACKDveR659+v1EeC1eBS18WOgjijiT13WgU1V85dLfl2t
	 EMkNMV/cBP3qpjWoRV9HUnPViGsd0VKv89ST8FgWhIl+BesZSPQrIVQ1kf0KUvfknPqix
	 29v0LJqCoD7M0pmxI0Fpl4RIA/6FFEL6ZQidwJCQGojA3lPq/mufm3HGUb+d/rMxE7g+z
	 sWX+mimyG+GcyqUUH/1bsBazqHTRZHBO9HZdxw8ViJsCtlhg8UNzRCkEJORSDIjK/fzNq
	 kjBNHPy+13FXRpfP+4+7Hq7RWYXH1jchG0PRpdUsik5I9folZyae19fklJeTR1iRtKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796995045;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k5DYAN3t293ngJWbt1IpXSdu1YQ/3FCaWMVTscDCzLY=;
	b=QqTP2yLBP7RDF8yFFWcXjGVx7m3ZHW2hmSjRrm9w304jFH2Ho/e5gHb1JjlcVKF7owsV
	 5ly4fDPvkLUQ5EtAQgaDp8LOYmjJSEWE4/MckCERL0Awa0Tw5qAXUm93VptWiXsIaaWnX
	 u+dZyM0DzzAJB5eDRBiqkEKGSADYg/jpPD1rCNRdoYS7vPisDCSD+0y3chD3Z0N77Vcxj
	 PVJkHcuFrs4STNLyW4NFOIm4HeOxo4qLphSVCMmaa9PwcGtmzVFDLxR+gKPjNnrcWGf8b
	 cYNe9FA51976BBEI05zP2G7XNsL4j0SB5t4qnSuRaKzkxBvtH0TPrQdrvd9nJEuR3Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CMmCNuDu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dz5xDPyv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB204606A68C
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 13:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB204606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CMmCNuDu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dz5xDPyv
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pHYx130987
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 13:17:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=k5DYAN3t293ngJWbt1IpXS
	du1YQ/3FCaWMVTscDCzLY=; b=CMmCNuDub9AqSomW4i5EduXCSG7EUij9ETkr8I
	uMrINtT9KMiIno7o4mdciacYpRDIRgYyYKVhGFwslK+WbnKu5ZGGbxctmAoJuX5D
	XWkDZRCbjAbNoujKSP7rd0+kQodatE5/KPnm0R6RmwXJLhOCFjUcrqny+RKpB8c/
	ZKCW5T4M724p+XBhFdu3M1hJr0/5BUJS6jNKHPs6m1YRw0swL+D2brxrYkdm7O7u
	n1wZaY7gqH4OOSuSAy8JOhbg/7v3ON04H8fVRV+OGrWHlRhj2AN3/zTIq7V52mLA
	X/4coM1NwKv84MwFippQPxFA9N1weAw2a+z9S4LCHCIVRW+Q==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8hcy7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 13:17:19 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7db0d4cd685so844465137.0
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 05:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796995038; x=1797599838; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=k5DYAN3t293ngJWbt1IpXSdu1YQ/3FCaWMVTscDCzLY=;
        b=dz5xDPyvsZHP0f50n8gsXRZGg6FSP3h4PuTh6/T/lhqN6Fx7Z1IunL7gYF3QCOt/Nh
         mnQYjG/Vd/cfKHrefRxGeMcra23+9kN6WHIjWhY0PItA2WhCBli2ThZGU/F8uliXGIzE
         WyYP5GA0HhmAgWbIhS9ccRMpnY2N4L3933Hl6EIZ3e7t3Rad1r1kR1Nj2ocTeTp2dZZj
         Giwn01jOxSM/J7JqGUqJUmwajf/PeTZGCE8XwHcphPXrCFjmjarPds46os1DipBbjA+y
         6Ys2fKOP6QnWnhyysExBcGkdInNonibr85aGbc1zRGtgmsdQ6GdiH3lW2XO1TK7i3ahI
         zwZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796995038; x=1797599838;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=k5DYAN3t293ngJWbt1IpXSdu1YQ/3FCaWMVTscDCzLY=;
        b=sv3fZA5diCQGjh1+DtbU2BAgwKRZuWm56nO4TNjli8qUhCggurCsT4WfEohqaHlYLj
         KopnRbCHbP5IA2WGKmyFj0wT1jRlZguUW2KDUOTPF0otpaAdekIu/mt93RnmTIskaH6Y
         piT+f5PA2yg5nmfUjLOUlrl16e6wPIGCh3x4vI8bs8nJC+wai1+IymTcEC/Yt+3dpgGG
         n1ysdHb73oPVF8I6p3MT3zCHzbdIXfxuuCqdHUVJ1PpjsrX/BJnkW5c03xJtlKPbBngN
         51y6LpFEQG7cMs7+6jJmkMHdOJwkhcAB6yszSq7H64xKkGle/pNQXdyfk2vNMb4zjE4D
         ZDkw==
X-Forwarded-Encrypted: i=1; AL+hErGm6AjqXwEMwasGEBSLzE6EFXdfqXXCh+RfaOOvwVzCPw5/xRsCxNAX0TYqN2RVdIb4QhfLTFA7JsBB@vger.kernel.org
X-Gm-Message-State: AB4q+uFoev7q/x0raRtktZp0ZjjW2S9srr5yKosIe6NqXh/wPtJbR0Ye
	kZVeAJAKxeslsPY0i2HZI2/lg6ClTrhKNiUz8db0+kYfxsVwL0a/GQHmX6cVaaV72B2PEsToYCU
	C87ErS+HZFeMkDYY5ko4u0Vjn0fr87p5eXXQ2wKJ/FxnhGzEabMEfIjMcUDIEv++6
X-Gm-Gg: AZFdTZdCGyFz2FM4W7zwaQ0kSTtEO0/VexLO1Y978eThPXGolwUv/R5w7JqHpREP9De
	ijyLjOVm7lR3K9CV4F/M77P91hj41gxf8PA03BCMs3GplEShcTkrrqlOjlKznuIQ67KWQ7aa4gs
	YU8F4EKw1/KUOfm9UANdexCnsjDQlDn5V1OQjScY7PCoqkmA28yf+XxHHRhiR0wgWXuWfnD1SIK
	pbGGcw3wFJAHoKSXSll2jUEwmDI65pofSLAQnaehxt8vVfLCerv8PCQYULIVsJoutY2s5Gl1PtO
	IKPXY2zvisU1WDaWJvBRL6LLzk4beF/4pYNtOvoW0WO4fr5ky4ylogGrJ9a+ylrYU2ItBB042Fs
	5mtR6PXpbbxHNv/AIzlbxTTfG7jS6bKuba7cui7xxLAybd42Pses1kEDUgk72AH+yb13rZ1etDX
	1UHJbmKPPZhdGN
X-Received: by 2002:a05:6102:6a85:b0:7c3:a1c6:7a13 with SMTP id ada2fe7eead31-7db731c229amr2135192137.16.1796995037990;
        Fri, 11 Dec 2026 05:17:17 -0800 (PST)
X-Received: by 2002:a05:6102:6a85:b0:7c3:a1c6:7a13 with SMTP id ada2fe7eead31-7db731c229amr2135163137.16.1796995037546;
        Fri, 11 Dec 2026 05:17:17 -0800 (PST)
Received: from brgl-qcom.local ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c504a14987sm524992e87.13.2026.12.11.05.17.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:17:16 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:17:13 +0100
Subject: [PATCH] gpio: shared-proxy: make the module built-in if building
 the onboard USB hub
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
Message-Id: <20261211-gpio-shared-proxy-kconfig-usb-onboard-v1-1-32a31f744ddf@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIANj3G2sC/x3NwQqDMAyA4VeRnBew1W2yVxk7VJvWMGhKwoZDf
 HfLjt/l/3cwUiaDR7eD0peNpTS4SwfLGkom5NgMvvc3553DXFnQ1qAUsapsP3wvUhJn/NiMUmY
 JGrEfhqubkp/uY4TWqkqJt//n+TqOE3lrTx53AAAA
X-Change-ID: 20261211-gpio-shared-proxy-kconfig-usb-onboard-033518f2874d
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Chen-Yu Tsai <wenst@chromium.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, James Clark <jjc@jclark.com>,
        Arnd Bergmann <arnd@arndb.de>, Will Deacon <will@kernel.org>,
        Thorsten Leemhuis <regressions@leemhuis.info>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, stable@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1578;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=3nxlWCxLooUTmKwl27xsDnzatdOztsWrhQNrjKbT/fU=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrG/fbfh3OZoSMHIK2XP2XxWgg5MqanN53Vk66T
 wZIWdDGNL+JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxv32wAKCRAFnS7L/zaE
 wzhcD/0ZfQeIwj9rle1adqI6T/+lUc0gn/aZPMNsa7y9+h/cNDrEveDVBQSxMoDhi8o1e7EcTvC
 pOq3OmVwJTMVyBH3wJikq7H3JYEYxGpOxg71yjeypybf2C4B2pGM+phuuu5PUjujzJb4J4JgBLg
 LpMm/MQ/Swk/Zmbz1RXcmYf9+LABADglS8NHXc7nz4I1+WSCz1DQdGgu0R3u8fPa6W3SP2ma3fB
 npA6KOHXynpXWDPMgFZEkEkMgtChj9A5kPL1qG6Y6QCL658VRVPw/RiLirAZkGjzCGZB1ZrsjVF
 iLUQ9sHbjXOYd2zjN2x0rlEjBlhCKvKmjvE4fmqpNUHLIOsuW8nC6hEKAQSD7GWfaQXyYNG6V57
 MzR2VDo2YqsQFXJK+I//RXbUYR0D7y+TRJp8DgJUpaFsmNaVhFULDWMH29veveiGXzOFxHFbAAt
 ozs/6VsczdDi03r8xSV+yHeFuT4pUePk61jH9uItdtdAoni6QuozStCdfgpuhB//c+pOETPo9Pj
 tqn1rtUd9a1RTygZOUFs3BS3fq2S4+ehjSPfiG0o+cvkg5PNNEju/ITtdqYkNFZYY+Z0EoIedha
 iqf0rFT+UtodrSWey2zomglv8ldeGMOdo94srQYjbH2l8j8AavCU4GvuHjB8dgEikBUPJ4tGc2f
 HqBIKW1N+C0omLQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfXwUtLUiW0vODc
 /bop4UEM4lSXkcwKj6EEwHZ32rdeLuur2WeFLsHAxvMTp0/LLUZWHvqDkpHofMtwSPnv9gwcTOA
 3hDChCSbtvAcayymdbIoag/IJSbeM0GL+4Iy/f3mPgojyksPUTEJJLGlrmKazwovy4sgJ8v/QgQ
 2y0ZHYJEmulvyxhQWkh+Utfcsg1v+FzYJ287emsw59Myf2azYm94cqyDwX0b2Evxu6MrgX7Gfjz
 l2DICg4owGmmVEO9WCu/YVPJNmO5tzVaxyjVrVjTpqD84jmY2z7OQYyeFYsO7Qd9E6lTy3jJD0b
 nqJDsmOqVYSUJMvm4Wj6j64sZshOYTL067QrHqY/GswSgQ4ZzYbZGaTcu7BGFkI3skjAe7AQrVC
 2Loe6fuybrueGeuvs/g8YnimfFLjnDNqNpy3UDQK0cESporSxBywUavcj/GFZ+D4h7gEdV4HL4k
 MnUyt4lECP4bqcArcDQ==
X-Proofpoint-ORIG-GUID: s6gEG2Czrc2XVr_y63V_Z95x4HCH_vSa
X-Proofpoint-GUID: s6gEG2Czrc2XVr_y63V_Z95x4HCH_vSa
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1bf7df cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=cm27Pg_UAAAA:8 a=EUspDBNiAAAA:8 a=bSWYRtQkPsN6Q-GNILYA:9
 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MiBTYWx0ZWRfX0DRshghzs+dA
 R7wMUrkjB2rm6h2lFItZ9KLH7/92yMSORrxSmWzKQncCduD9pMuvwdeXzXmd1HIvzmiHNVsKq3j
 8FGKRZ5t0h7RxNsssB/93MZEtCFkBy4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110052

If the onboard hub platform device driver needs to request a shared GPIO
manaded by gpio-shared-proxy as its reset pin and the shared-proxy
driver is a loadable module, the hub driver will enter an endless
deferred probe loop.

Configure gpio-shared-proxy built-in if the onboard USB hub is enabled.

Cc: stable@vger.kernel.org
Fixes: e992d54c6f97 ("gpio: shared-proxy: implement the shared GPIO proxy driver")
Reported-by: Chen-Yu Tsai <wenst@chromium.org>
Closes: https://lore.kernel.org/all/CAGXv+5GFRCvWf7ahXyGcQHhth2yyOfGuknV1MM5-L2HjEQ4-Ew@mail.gmail.com/
Tested-by: Chen-Yu Tsai <wenst@chromium.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
FWIW this could work as the alternative to reverting "arm64: enable
HAVE_SHARED_GPIOS for all ARM64 platforms" but that ship seems to have
sailed...
---
 drivers/gpio/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpio/Kconfig b/drivers/gpio/Kconfig
index 221f48e6c27681e7c750fd8dd60f0b72240feac1..b9fc4c1891268c2704159da30cbe27ca268b7260 100644
--- a/drivers/gpio/Kconfig
+++ b/drivers/gpio/Kconfig
@@ -2224,6 +2224,7 @@ config GPIO_SIM
 
 config GPIO_SHARED_PROXY
 	tristate "Proxy driver for non-exclusive GPIOs"
+	default y if USB_ONBOARD_DEV
 	default m
 	depends on GPIO_SHARED || COMPILE_TEST
 	select AUXILIARY_BUS

---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261211-gpio-shared-proxy-kconfig-usb-onboard-033518f2874d

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

