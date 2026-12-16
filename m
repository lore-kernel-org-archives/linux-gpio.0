Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431703;
	b=QKBDeyhc3SPnk+EsyAMjW8B6SfiHgiKs07YI6ajSkMtW24rHHaT2Qwbz7PVJuGrRLH9P
	 ucjCvrEqC+DHY2N7dHjMmNLqaIGZ87VE+Pv/OznhOxHGqLaryLEVnPf+d6r/ghu+bSNXG
	 nKborcUYdlpxq2OBIirTo4dnz9BBbdP0FuQ/9pZZfE3Sb5F+d+SwGBS126TGFIETNoTVH
	 hlsKP0Z3qtzNPxO8HAeoFPJt/8PPWvHTWmWZVlxYc/0ow6mNyw1Ijdca6GJQRDcZZB/pG
	 s4WFKSqbEmUsQQBjgovhEVc5fokSc9RR1/EBR8fPVgDk0SqKofyxIlOdMynQRsDqC/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431703;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bXfIsgDndUYbvYzuUf6626Sv8FSpvTE4Wzc1AP7YLMI=;
	b=tTrGzzjJKcqnaiXCBZv8XcoJKZj0vjD8TOydtYJzQBh2D3EbDmpneAXoPQh1inzpVfjG
	 i92XZ7zKFtb8XZhKyOjzrtP7ddxiskGUTq9KuUHIlDtQXzeZYa/YnfS8BJoXkZZJpCkuP
	 PfN+seXbCLqUZHBA9SVOBpaKCz1Vf/X7mSMXQUSjITGgc7DbzO0DayeiNhN1ajmuQrILI
	 kVsZ917xOkZSefWyffiy3hp5QH/nxtcuYM+USBdtM3kcj4Nz0b7tILR/5Rd8oj7+ZvNYo
	 0NcgM5P0ya/CTXi/mFrZlOS01mE7Kxu+eHidAh7r3nS4RIZ9LybbRbR/wgCszuBDlKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cf82ljgQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IUjsLghT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45A24606A31D
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 14:35:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45A24606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cf82ljgQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IUjsLghT
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbFcV3909904
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 14:35:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bXfIsgDndUYbvYzuUf6626Sv8FSpvTE4Wzc1AP7YLMI=; b=Cf82ljgQADATtEHv
	EghHjNaxwmiRbVywvd+DwYjLYrZKww82U579ZhOck66AWJzlXRChzu3XxUXkIITD
	Rdh9zszmTSGZs/yr9vzJjclAQqYwWEeMoHg2TgbC542A54bTlwYuEa7oE9jBdIMd
	V34qg2Yzf5hUuVDQALW4aqwPQeUdOC2gGHwxMWbVC9io9jcgXU9sJ+/EnrkROIQo
	iG8ezFUO2xcgbPmg4V46PmmYrHD+MzPOhcyQEOVJKm/ZyjU/CsYBO1sxcSCcg3nk
	ujz5jCz9akogNXRyVDR2+rk8ysuutsV/DZH2MmmGSHmbc3GFoR56yauazkKySAIe
	v8cXHw==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh3601-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 14:35:02 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9806e283b0eso1208914241.3
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 06:35:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797431701; x=1798036501; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bXfIsgDndUYbvYzuUf6626Sv8FSpvTE4Wzc1AP7YLMI=;
        b=IUjsLghTjHP/aK+e7+ZirPoJ/FxI8+Uqva7RDI9lKMhf/a4jexrbm3flu3yGFrh87R
         uXSjP2ySjawQxrfLnOEemniUSdjStyX82t1ef7Y0EC8Ca3NOXDgrxOXyC/SNXvWhzXKe
         2VaSLD0R6YYJb9z8J5XSBvhsliau7s+Sy9NdGcB1hWm7m2kE86zPgKRXDJ6Rxnw6Iv57
         ByNLw30yHuHhnYHW1VZ2wSPGY8tBV3b5ZJrI5OaKKO7F5gGB592lV5eFvJ6CKxDWehEb
         X7RfLRumyS3mDSRS2f7koSJk85i0HXkX5ve5I+YKBIx3rE6C2d+RxsuHgzSoh2INfe9d
         s38Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431701; x=1798036501;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bXfIsgDndUYbvYzuUf6626Sv8FSpvTE4Wzc1AP7YLMI=;
        b=gJgfBjh3F9gQz+jwEDJzEjIYbj4s0tIq5/X5GjlZLY5thdcefhPKiX5rwKSHdU51x2
         n5em6BV2feG7+O0fRhL/iMZRdJEVMDS6srQeCkjVbAX2t/Qgad3IWXLH+RthLsjfbEPg
         yI7qSi2IXZ++di9+tFeVDuAXzH6svP2dpgxVSDpBrmeFZJvhPwY6eknl8cNOXja0/Gc0
         WWphTGS9X79el5lIIgSM4PbXV6OjKNO27EjcKueDaSz4UbUPO7s4um/cwGhGcwc6EDYv
         MVRAbOVvX/k9riPRy40IqmEWpW41LYy5fp7gu7C29uOABO4Y0doDJeo1c57q/7rdOjaf
         Esaw==
X-Gm-Message-State: AB4q+uGSbPFYM8A4FF8jvN44eNxaCYxwM0FDTee62IELogKXeJ/u0nWY
	eMS1cnKsegIM1zgYFz/UsE7jlTR0QsTdZztbsAFiRNZKPAQMwsbuGEfjC6bNQTgURiOSapmA4yC
	AmWALyvUEKXac3yWIRJMXxRrMEtc4M/9rkA4n5v+9GQEJxv5D09P8vl4sAhsq6Spl
X-Gm-Gg: AZFdTZfiC0b6m+NBEhbmdNfGgMUfxBEB5eF123f7/1txfCpso3FFSBWeVBXeH3GBTKG
	wbfM0/PmGzR/6CM9WCKiBYTXRke8LSYq3q+WUPYxXNpMvLhAaJREnfVrdcyecD7FAPorsTnWRkh
	fkcZebY78+oiyfya5/S5RLS3d0sIG0KwKtJ/1gKSgjPCvFz87MD9Op2dKimX9JK4jnEO+N06Bu5
	Bn+5rG9qUMFYta2LjvfSLjgu5KLe/u4FIULaTvgF44uQBvDLLYaS+1AAidK57IM61lGEUW5Rxqp
	EBw2PUew9bIcrLODL4METFhWMZhqZcYV+5/iDKyExxPLBZxeOBW/u6n6Ob3gRiev8w+v5iTq5DP
	Gqqi79fuqc9vCbQnJZ8rxncdeL59kc8nUBFaEF8gda3EBDgOkrqE3k9G4DnmiOLuJh8CHpyHl4T
	fRZNwt8kTRa8dxlsUFWTCEJVF6bDx0evVZ7MgHI7/vQaueNznz/+Ba+/i1TTOJJpckF9Re5GiRH
	g==
X-Received: by 2002:a05:6102:418e:b0:7db:e29:cec4 with SMTP id ada2fe7eead31-7dbd259e19amr1049017137.12.1797431701415;
        Wed, 16 Dec 2026 06:35:01 -0800 (PST)
X-Received: by 2002:a05:6102:418e:b0:7db:e29:cec4 with SMTP id ada2fe7eead31-7dbd259e19amr1049009137.12.1797431701048;
        Wed, 16 Dec 2026 06:35:01 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f2722sm5794710f8f.50.2026.12.16.06.34.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:35:00 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:34:46 +0100
Subject: [PATCH libgpiod 06/10] build: don't report systemd support as
 enabled without D-Bus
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
Message-Id: <20261216-build-opts-fixes-v1-6-855d88809c14@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2834;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=ViwSkU6zLqC6i9k+BXU2//LwTRMKGxarsv8BBZRVftE=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIqGGfWh053OE2kHWpw5QKZx4fT+/weboKkN2Q
 ySrM0+pmBaJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayKhhgAKCRAFnS7L/zaE
 w+rwD/4nC9+Vi00DPhEwmyKblAEapvvfX+YPmSWvjF3yjlK9kSWMWF58bloFvj+jzfXyUlG09cV
 Z2piw1rS7+W+rHuy2v9v5EDMxOyxAzaLUO9wGrfiQKGm/dG1poejaTFLrY4QylVStfNtD2mnICB
 lOrfIlevUFA3AaUn/NRThpzLQdeaGSopRq7CtzXtycHO38uijRvpa6DtGyq6ESdNZnMDMeCC33y
 Fx6z3JYlY9Id5pB8uTzwJjy4gXJ7mOjqrBsgip1m/sbOlDj5d3mdU6/bibk8UieeGqH/8+kgtkx
 2EymcWdEiLObSODIIXsQNPu2Wb02QVLQD36JcegTWhyglfbsuU97iaqc0PU/ZMZCuQmYe5s7Bfw
 W2EiBi9KIm2wPh8O382tX4zxsaFy1szJNZlrPvhEopkb9a3GXhgCxxsjvRGGK7PhkByq+/EBvvy
 NI5ljgd/ZaaUlEaHhQM6WbG9KNIihrapLJPUleJK9+xHXzx8NxzF2azVFzBD0G6o9gmDMLMI3/F
 OoRq7iqpDxRgbX7Zo4H9eRYq1BCjqkGUqwl3tpsTRU+0W6RmhGestntC1EgEEFHkWBSXRhvfGpW
 H5lXTh1JAB4SSyE4khe5UnHfO4jq96MNrT417x7Q8mRos7Tk+hkVJhKLWMmxZT2Hpsq2ShgheUE
 pG2X7D59ZQmlRrQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: TGKvTab9v6VGEc0NrT9RKGt2u0cjhdKT
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b22a196 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=Rt2Kf1rFnzRC2ZUwxCgA:9 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-ORIG-GUID: TGKvTab9v6VGEc0NrT9RKGt2u0cjhdKT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX+NZxo2oyg8hI
 +fPyoe/l3nIjaDmqxNXrnVccTBiH1r9GSJBVfUPk0yMT4BfMfqRhRmB17sDatspG1JKjwqgiM5O
 yM/PJlWLStF4Ttw8WCH4BmnzFMK3Qf8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfXxMMpO1blGfx1
 3H9a/bVxBAbqidloOk5jFOWxR2sERotIdkcQEUOtxhKivnIJk1C78/ekUzzmxgGm0+gSFZ5La1+
 PA9vpEt+VCgFQmuNfglRAEH/I7E8IvfyJ4U/WheQlSv5yiK4HNizWEvtMBHJED1IYU5jx9w74RP
 1zc05lxozJy4yKOyvmK7IWZ8+rBS/nwTLwaxA1B0bJSX2mou8v0iSsHS73aWkFn2XdV3jv1oPUK
 Wq/uixiS/ZVvZlRhbQC+qAhOQc4HoRGkn7MtQB1IUmy6sKUOQqWGQ4j2qEiX5lytiC7YTJc5mTh
 lMndn4HqD51C7CEebC2Wnmbt5zwdcUYXGjkE+GMIQfMkgFg4RLlPJ+3LjtZtt8N8u8v1DOlkZtH
 CM0uTvwgUOeLiKNqXtCVd5FW92yLtFgtp9wB6vaN7r4JSdblPW+LlU0xMW12zWcdGcutg41uNjw
 11XfaewRhtyMjO7WHlA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160057

The only thing systemd support installs is the unit file for the D-Bus
daemon and the accompanying udev rules, both done from dbus/data/. The
check for D-Bus only runs with -Dsystemd=enabled though and only
verifies that the dbus feature is allowed, not that it will actually be
built. With the default -Dsystemd=auto and systemd.pc present, the
summary claims systemd support is enabled while nothing gets installed:

  $ meson setup build -Ddbus=disabled
  ...
  D-Bus                : NO
  ...
  systemd              : YES

And an explicit -Dsystemd=enabled is silently ignored if -Ddbus=auto
ends up disabled due to missing dependencies:

  $ PKG_CONFIG_LIBDIR=<pc dir without gio-unix-2.0.pc> \
        meson setup build -Dsystemd=enabled
  ...
  D-Bus                : NO
  ...
  systemd              : YES

Make the systemd feature require D-Bus to actually be enabled, once its
dependencies have been looked up and use the resulting systemd_enabled
variable in dbus/data/.

Fixes: 97bab4cc87dd ("build: replace autotools with meson & ninja")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 dbus/data/meson.build |  2 +-
 meson.build           | 10 ++++------
 2 files changed, 5 insertions(+), 7 deletions(-)

diff --git a/dbus/data/meson.build b/dbus/data/meson.build
index 8af178bb98c12f7d7b25461c445779b1e29dad7e..aa162a516e57356df57360a9be8f55c382655c65 100644
--- a/dbus/data/meson.build
+++ b/dbus/data/meson.build
@@ -5,7 +5,7 @@ install_data('io.gpiod1.conf',
   install_dir: get_option('sysconfdir') / 'dbus-1' / 'system.d',
 )
 
-if opt_systemd.allowed() and systemd_dep.found()
+if systemd_enabled
   service_conf = configuration_data()
   service_conf.set('prefix', get_option('prefix'))
 
diff --git a/meson.build b/meson.build
index 8ba858680aaaa318e75ac64b914c15e93ab23e8f..8813e2c0b66eca9712f6b5749505ed0f54b12234 100644
--- a/meson.build
+++ b/meson.build
@@ -83,12 +83,6 @@ opt_introspection = opt_introspection.require(
   get_option('default_library') != 'static',
   error_message: 'introspection requires -Ddefault_library=shared or both')
 
-# systemd requires D-Bus.
-if opt_systemd.enabled()
-  assert(opt_dbus.allowed(),
-    'systemd support requires -Ddbus=enabled')
-endif
-
 libgpiod_inc = include_directories('include')
 
 libedit_dep = dependency('libedit', version: '>= 3.1', required: opt_gpioset_interactive)
@@ -167,6 +161,10 @@ else
   introspection_enabled = false
 endif
 
+# systemd support consists of the D-Bus daemon's unit file and udev rules.
+opt_systemd = opt_systemd.require(dbus_enabled,
+  error_message: 'systemd support requires D-Bus')
+
 if opt_systemd.allowed()
   systemd_dep = dependency('systemd', required: opt_systemd)
   if systemd_dep.found()

-- 
2.47.3

