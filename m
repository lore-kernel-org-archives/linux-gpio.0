Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431695;
	b=5FY/qayziXUlNR00uoYxzOg4F3hMK4U/U0ts23bDqI3YQhiXH1vr35LUy1oMSf5lle62
	 XOI3T3W82DRiIZlcyVOwu+A5gJurUVznT58xK/hfDi/scy48M7ScY19lTdjzuvcHzpHhe
	 kSGFt/DG8YwdyJTLieR3ODcg0aUrr1WiMFXKB4LQnES7uTQBqaF5Zf8QzdmDPrW1wMHEW
	 FDw7xxMdDxheB6FNQNRJOXpchGGqFcAX8kGoUbosDwdppZokirK883KPls8IZgmyh7CRX
	 8piJiZZTMy32uftEKrX4k/I9v+YLNYCpDTZLW/raKtpdQbRXNm77/c24icBlAnpE+wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431695;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6+h0Rceza4l4bYtJEn+sdV0sOpfWvvY8DGr8GGLCgcc=;
	b=pwSeizr2lCzpgqeyk8mlIU3oqSvkENmv2fMqG4fhuOO9tyD+LdE1GA1Cur5fGWSPcbdC
	 dg4p8cZMG+UUbugc1ORK1pSuemvmy/nmWayb/p/pr0/WiIzIQ6YD83x+m3QDHB9ZwTezk
	 zRE9REG+v5aPtmksPpGk2XsMQ05j3acWDlObUM5EMvd0CIpUBd60GDZTVxLZxHpVhv38F
	 4w3EGizcO8X3CqZmU7JlgrF8rTK8UvnvRTQSofAaTB+lVauVHGS/eE8GO90VaKdSfAFSi
	 Sqf4X9VjOSsFNFLOWj18yJkI/p3bpgaAgOJM8Kj75XNvmBPFMInxnYaqhDln14GjmSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eWC4bpr1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J3jYck4k;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D2A8606A31D
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 14:34:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D2A8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eWC4bpr1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J3jYck4k
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGEHgHe1761914
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 14:34:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6+h0Rceza4l4bYtJEn+sdV0sOpfWvvY8DGr8GGLCgcc=; b=eWC4bpr1e1OawvY+
	sjn66R8XoZEr4J++lf1mUvrE6rpCrjVCaQDU2WO44D92Q11l7YMuf+w3MBkWSNfh
	L+syY/KwRdmmLFQHeBKYJMsNAlEpSg6i0UuH5RIWQtoIU8zsdyBARhumnFXgQEOw
	Qq8Axpf7aivP6lcXNJOB/OfRJDC5hU5uoOWPGiuImuZ2Q7fqC5nHqfumZukVcvB9
	YHExFNgEuH+RJeOLTGeabNGEmANelv2E/hHm/Q7ZEhw71HelRUy+AF+zi9L7mBoU
	Y3QfmnB9T4poZPGwnQfzQZxt9Dhb84kWqmQfVlaOWiAtuNboK1bMp2umRcyHiBKJ
	uwoZwA==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h023t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 14:34:53 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2ec691518so62704137.0
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 06:34:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797431693; x=1798036493; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6+h0Rceza4l4bYtJEn+sdV0sOpfWvvY8DGr8GGLCgcc=;
        b=J3jYck4k1wIbJLNmHRiFVExmM/Mw/9kTKNQCJZ6a2FfpKWBtFOGaBwirJeK8/fux9l
         1vhNOvksBT+W5juBntdhV4rJWKBxAiY9PWEBlt9MGd2RwkLn4gwDD6z3d4Ov6kekJOG5
         mKYnHdY8FeZC4Keh+xO9EcDjacnBLlkue2q9zTNWMK7CNzFBcseD8QihOjf1w/FVzizm
         Co4VtuAUyE7/HuVzpTBcJf5p6uYV4NUB1nX2ZOcjHcbix6U65c0rGO4tcKfisBPHs7uE
         zSZqsG3mLm2/g/rqoGrZ11ZJs2duYcTvlW8sZYJlomvSKcjiHIT+6iwvoPNtWpWOcwKE
         49NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431693; x=1798036493;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6+h0Rceza4l4bYtJEn+sdV0sOpfWvvY8DGr8GGLCgcc=;
        b=MRZI9eCboj+FGzhSAhTEhV1nqVgapZsbSRj/xkvIjetZXOmh+4KjL5U/TtC4+i7KDE
         k7zuqP3k+ckpqqzGxBCs3lNWC3xrWBBLNYzo1NGDR3eS75Aej/i0gAVrNjQ4L4mfCT5r
         7eYWdnJ0RvS9dZSsWU8Hn0oUpB7JtVH9PT9HJEFfxxuPcHXbY72Po/ddWMk9XkcE/AD2
         LukRAdbXsg8+ljLp3uuM4ZI0kNzBcY4EAmUvei0APn90ra9SKblam5eCbkNgFmPRgwBP
         O3/3QamsWEr5/Yc35xPdAa6ZEOm7Ixlwarh7eGqQu+3rXS8Z3UgK2mHnicq324+jTjST
         36Yg==
X-Gm-Message-State: AB4q+uFVTsmo6EvAckOpTm/FhY16U9AboadoZaL55rfmA2Rz8AhB6bjL
	pEfLWYsN2b0woVg9u6nU2Y2hzgOhodoFArZHaoFkkxzPXYrX5VD68TvoYVRVGTd88ivs2M0Jnbh
	mZOk2ugW7fAA13mrWG7272qtwG5D6qyZdr+IPBIG18teFbXM9HZ+DcvnGgp8hQB65
X-Gm-Gg: AZFdTZeZ4Z8UAwaEgIG7Pkh1m0cFNUonK5h3MGUZmaplrdnrZ+jLhexEZwpm3hyuRgC
	kqwk2k1/3s1zb3AwbLNkKH+X27spAC49lKmkyjhPTiH9w7Z2FM0gF2lFFwW4b00rlPbE+uYtSUD
	/43zqdCPcGcdvCEFkS1aJkCALxQZt8qZtoG7TZn3EVIR5/DsvtxvI/0+qqXKxucidlKW8QJJEN7
	s1sPJPAFsIX2T9G8lRzYjl19DkAiaOZL/RNisA8SO09rtqkrCadQIjQ/Gx8/j3g5o4iFuGpT3C1
	hYoLBhxf234oe9rP8fW9s013jtlxC697v2hwrsHNG7MDzh3u5ArHP51I94R4CK9g8tJqt/YQk+h
	YegSoGcYEkTktRh8gp34W7JFljGDfDRGaZJw5K+1rgRY8co3Ag5R0ZyekPUZuswqIAm8umXO4FZ
	Vjg8POZjJtfO6DDgg6InnGaHePDLKREiovj2zuh6F5n2D+YiSIKLdy5lCuFKGLoppNY9UV/IQFN
	g==
X-Received: by 2002:a05:6102:32d2:b0:7db:2e75:9dae with SMTP id ada2fe7eead31-7dd5fd68a31mr86115137.45.1797431692510;
        Wed, 16 Dec 2026 06:34:52 -0800 (PST)
X-Received: by 2002:a05:6102:32d2:b0:7db:2e75:9dae with SMTP id ada2fe7eead31-7dd5fd68a31mr86103137.45.1797431692034;
        Wed, 16 Dec 2026 06:34:52 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f2722sm5794710f8f.50.2026.12.16.06.34.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:34:51 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:34:41 +0100
Subject: [PATCH libgpiod 01/10] build: don't silently override
 -Dbindings-glib=disabled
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
Message-Id: <20261216-build-opts-fixes-v1-1-855d88809c14@oss.qualcomm.com>
References: <20261216-build-opts-fixes-v1-0-855d88809c14@oss.qualcomm.com>
In-Reply-To: <20261216-build-opts-fixes-v1-0-855d88809c14@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Erik Wierich <erik@riscstar.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1694;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=r/jhZsifdTQT9C31XoFC3CT4VTjNvi/sBnP0WOyTUOE=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIqGGlpAP+fNFQRCf+Tz0Av1nqIFFI7XoNfXFu
 u/aiZBRXPWJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayKhhgAKCRAFnS7L/zaE
 w/01D/9W8lf3QxCfNZit/msuNUHgIaBRYXqbadCat9lvKUc7R6/dAv+Kcvvt+H5sgYFYmUg1bEl
 XMDuJX8/MnkzmmCBlxL5B7Q4pf+FUcFWR5elg3ETvXSYcw1Hq7CvzOSQTARmvzWslw227cVpcgs
 WuPgW0VN6LGuhcpvIzji4oTpVWX1YS2l90BLRLM1AholdpDS5iv4PMz5NTGtC3kFDNapOFzjybe
 h8fV7kn17CSkrQTzU/w70b27fri8pkqbVKtOpoJOm0b4rCfM5Nv3s+aTH+8oye4+IL/ESLxpPI6
 PaO0avXb+riQHCM8bntfKXHGGrG/N8s0VlxJwQf7tmgStAD+sqIfdfWL77ohOBTOuQC1NcI+oUL
 vn3FITuFVQwkh10iCtZ0hNq3UL5+4BkPGex205ci/LWmCuN/IWke7XohZzEsv3YQmd63cosQNLb
 WsYI98B0GXcTjIxTGxRA+Mh4v7nEeAmb8k5ozs2TphqHyldVStgkVwHG9fBMPXqiWEtI1gQJ8XG
 wRAmMsZ2qLPDYnu3lRIsb5yMjgOp7yTq5UKAigQD9BsQB/HkgnvGNQs7xuN5NoCrM8yRzrYGH3l
 uYDx3aAlTI7iz2N3a0Idg/f9BhsMd4mbvmXMkD3RAFjm4ey94U6CIFWudQjxFW6vmxut2ONUw1u
 hUCWVbNe687ZB7Q==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NiBTYWx0ZWRfX4kd9B+I+TSNT
 xrcYlhMOqLo2KcG7m1C2T9LTRY3UycjTiAQD0iGgIuOZfK95pozBk47FM+YC6D3ZovXM05UySOk
 sfZb+U15g26G1HGiKfIgpO9xUqGP8Or2D20pqlh4Zyeqb7UAj5IzhyOh7LkPLvzarUZ1OUW0QaI
 bz4quL9FW4R0Y773hxpgzLKXRkzrG3rvopDikKJJrDCGqjfWQkY8Fai6kAWHk4Bzm8LGqtk5hvv
 zAYlf2x8sVuCNPiqptKkRUogQkp1gppiftWMhgCZayl4BaRIjs7iuWRWExCtG0PZkWTtzJYX/wL
 HvGXTcCOTU7HkAcbu2bEDGJbnDjdH44/sxbWrw9uEHxZe989BpuCscXcp6hiKxfcK7/DU3ImI2P
 fTzVPvoE+PGC32tpNl0TPLXOuaVeZ8ruZiK/1FFjmua0WGdiiO7w0Ztj5h92CZ8CG3Exq71khx8
 WpaH5HNQfBmu+CNCJog==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NiBTYWx0ZWRfXxCnU8TjIVYS0
 CvFTD9/RuVRrNWZI4yvBMc4bPvmhTM9l2c7vqP2ntvqPfpFQ9q4WLE236Bej+icV/3NPpojvWZY
 FGA+ltblTLT1FjfuQmOkpAn1GM7avmQ=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b22a18d cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=bD_oo7rWdV0JJkuFPbcA:9 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-ORIG-GUID: 6JlzbrlM6bSZAxhzIWeeA2_yEvilaeci
X-Proofpoint-GUID: 6JlzbrlM6bSZAxhzIWeeA2_yEvilaeci
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160056

The D-Bus daemon and client are built on top of the GLib bindings but
meson.build only accounts for that when -Ddbus=enabled. In that case it
promotes the glib option to enabled even when the user explicitly
disabled it. If dbus is left at its default 'auto' value, nothing ties
the two together and disabling the GLib bindings breaks the configure
step as dbus/ still gets built and references undefined variables:

  $ meson setup build -Dbindings-glib=disabled
  dbus/lib/meson.build:21:17: ERROR: Unknown variable "glib_dep".

  $ meson setup build -Ddbus=enabled -Dbindings-glib=disabled
  ...
  GLib                 : YES

Make the dbus feature require the glib feature to be allowed: an 'auto'
dbus gets disabled together with the GLib bindings and an explicitly
enabled one now fails with a meaningful error message instead of
overriding the user's choice.

Fixes: 97bab4cc87dd ("build: replace autotools with meson & ninja")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 meson.build | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/meson.build b/meson.build
index 310d18ecdcf06a3976662f6d81f4d9f910a6b61a..29ccb785008f7794ebeae1f51a8a9fe62461bda4 100644
--- a/meson.build
+++ b/meson.build
@@ -69,7 +69,9 @@ else
   profiling_link_args = []
 endif
 
-# D-Bus implies glib bindings.
+# D-Bus requires glib bindings and implies them if enabled.
+opt_dbus = opt_dbus.require(opt_bindings_glib.allowed(),
+  error_message: 'D-Bus support requires -Dbindings-glib=enabled or auto')
 if opt_dbus.enabled() and not opt_bindings_glib.enabled()
   opt_bindings_glib = opt_dbus
 endif

-- 
2.47.3

