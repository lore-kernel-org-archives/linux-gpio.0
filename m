Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431705;
	b=p5LUrTFWOjiG0fIHU55dE9+Ww1/2pd4qu2PhQr0uYAHdIzZ5xKRz2411U2Dezw2ZJZOq
	 X2ybhN8gyPCboZJquV3JE2vJWzW0x/2Q9P0uyX/KbzNGskPY9Ijp7UZgobfh9FlQmXuh1
	 w1Q/eUM0/nzSCCC4XwyM4P90ujUss03TM0sc9+yx1SCYrz2062a17DK1vkVvm4hR7yjTl
	 CO/rEA7CMHavtk+L9r2ysTNNtYM2FqmTZXiSr6hTRfXNY7tiuMRfaoBn3SPa/l2xybheU
	 yFxCsrJpfz5lWWER9a+2sqlDLJ9McYfgBmWagqNRPHPwNCY70Bb00kYrHDnce0dwDIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431705;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=l5NIAedWFOojM30sYTavS3c7F+7goRVJDn7Ck9NNiUk=;
	b=tpby7G1+PF3KJkt2Q2HRCMTmy+XaFBTcC5U/Gc7xbuWVQhtg2sAsJ9AyJiapqlROWS9W
	 XQzPjchKwPkbPrQCBWg5GcOMgF6xttHsi+A9J8TyQdyambudVqj2LXlzIN8JBZ/kmSAlv
	 9whiM6adAKAG31RMVTcoNNXweS+SnH6eruN+UD4fY+MumwDNF81gT+Mu2geNpsJySmwPw
	 WA7SQFeIvIwQRx0H5ymuv8cNCnMkuXpi5LOE9ATpeYf/4nzdJskEd/nO3BQ6S+tzlwYCV
	 X9JrmTvcfRbEGs7ejvnj9A6KRbR6So7GV98mTkMmr3c4dGuWYeGdojJdvwzgU6n77Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S7AeXqi5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FSPZkGJ+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 451B3606A31D
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 14:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 451B3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S7AeXqi5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FSPZkGJ+
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbESf3909878
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 14:35:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	l5NIAedWFOojM30sYTavS3c7F+7goRVJDn7Ck9NNiUk=; b=S7AeXqi5urDAQz7T
	LfcgE/2h90gRRZMskMGAtBW6bRI/bTkujhZl22toUPJpg/XUJCRfta/zg6zbDsc+
	JwEAGbenkvOaOXaGjF2EetnNWWQNRtBbRxpoCJIZRGH9Ay/BVTRuS0Nvb9nC02VS
	cD0gihTL+8TSavRJjAqCM9k09A97cXTCkR4vKL0FhJgqbmuKJSAHsK7C3DIV6mjr
	YxgfFMNm0mdnfEv3ZxSyP0ytK2718f3a5HqcY9JoKsPP3M36Cv/9Sk+YejJL/uOE
	Kb2Xz6RE30PiEbs6s4JNUu5mwps4RURlXGs5DwXFMG0CQz0T/R68+05kdAB7koCF
	iHoWPg==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh3609-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 14:35:04 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-998a2b06e4eso216337241.3
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 06:35:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797431703; x=1798036503; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l5NIAedWFOojM30sYTavS3c7F+7goRVJDn7Ck9NNiUk=;
        b=FSPZkGJ+PeGF3FJYS0npo7Gax1YJc/rNBddUNPQ7JmMfgdHyLV+m98EkPUU/0qOBql
         e7LTsFUjlVl3uoJxawQf5Coz1VKw3jIeG9vLMudvT99+y2kwL8h3g+Nfgo6aMT5V167Q
         4a5INFy4MrHY1/fwSIF2CS/RhVDmsvgoBpCGY3CN35RsWwK+2zKDM5R2olylSPpevjW4
         w550lGr632k9kn23gCltHAoluybfhQ7Uv9SwVR0Y7+oowaEWVsUtQVwHIT2D/5xbbOaB
         r+l9S3wOPld/D9TQnobfllsCxQWMSwY4QxNdTTvBsnOb7MNAf9BGNOeuBoOrF1GvvfwA
         yohw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431703; x=1798036503;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l5NIAedWFOojM30sYTavS3c7F+7goRVJDn7Ck9NNiUk=;
        b=nSgQmmdd7gbmjozeeA7sza96WagnCHKs7XrEKTAT4PWFi2u033icPbcSpgJb/dlxVo
         3CTjMkodz3akCuIMLy+dgahuCTsoILFlVjXwm8c0gYtC67/3Krw72Mzb69cfDW1ZdL+M
         XfQbsa6dpy2/uH7dr9iI6ocsMtAn1fOKAIEfP/ekFtAFBXlS49hR0hmUrSOtrDsZUpbv
         rqim541YFKqy+waL4IDZsychAYnc94r3/o5HBIKELmO60tJmPVZP/nYSsV49uZI51Y+b
         4ba6koo48nm7hY60y7mmr9lC+SJgplEp0Uh4P0GaTi0iTmgzlS7HDQDkU1+q6VIiOzuL
         j8aw==
X-Gm-Message-State: AB4q+uFIBhj46hCH6NlUv8ZTSXf9xSCRyI/TPG0EfIe3xGG8TvenpZlQ
	71w37aBRdL1TMhz1s2HbUiXdn/8CaQMySy2um+Xu+CGh83YAbmp87IK5sIm2ip9iTX3mvrSpLmb
	Hv2UqfpwF+pfAewnUuOY1drM/VU1Xf10ohxZ+vZkMREc1mFm5ekT7pQWOtd1GsVWN
X-Gm-Gg: AZFdTZfalgD8ioXdH4xjBjdXZ57q+PKm/xpnhqN3/8cmSFi+KHGKNQ2xRHmhGpIkO8M
	nalP3P1e3hdDBnjFInadA8WbhrVKJHl6FE7y3tYvLP6l/qG8OXu62+Q4gsheSk3UldcRA6aYL9x
	R6VwqeVMiLqTC0DpiER4FkiQz3418W+p7oUs+d1c1LwCDnEV3bgE5oLgeFqe1H7X3F97UU13ddb
	/2u11gwqBcnP4XYSkuVYHiqYlLb+RET01JfdyPfzzWjjPS24kQR5P+SY2+AOAW4qOhLs8ll5VI8
	O0KY8e9IyjSazNJM8Uq8ISSc2UmHQKgJP6nWoXfPQYoz2KTrDgtPlN+vz1d6nHKml8+Xyy8doUl
	d5MTcJ2evc32v3HuHvMfoGW3LHwKwdrNlPhEu5fTMgFalK5sARiFEAa2bN6wBf6wxtgABuona3s
	SDvHF9qtdTAj2Dpj/kVEDgtB/V3cypxIg76w87xtM31KOc64VrqzVb/+stLAnaumdZosIQ2I2+i
	g==
X-Received: by 2002:a05:6102:2923:b0:7db:2f58:6641 with SMTP id ada2fe7eead31-7dbd258d247mr701263137.33.1797431703384;
        Wed, 16 Dec 2026 06:35:03 -0800 (PST)
X-Received: by 2002:a05:6102:2923:b0:7db:2f58:6641 with SMTP id ada2fe7eead31-7dbd258d247mr701239137.33.1797431702864;
        Wed, 16 Dec 2026 06:35:02 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f2722sm5794710f8f.50.2026.12.16.06.35.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:35:02 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:34:47 +0100
Subject: [PATCH libgpiod 07/10] build: don't require systemd.pc if
 systemd-unit-dir is set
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
Message-Id: <20261216-build-opts-fixes-v1-7-855d88809c14@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1989;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=V5lEc2JF846hvUZEdNfejnmZV6r0TVqOUuEXOl6PabM=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIqGHyTyc1spLM1n3cvUFDLCJ+XZwLv/gUktCU
 VRGKGIiBj6JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayKhhwAKCRAFnS7L/zaE
 w1pyEACXFENeiGy9d5p9odwI7nkvT++fID5SNld5023tAJ26fWcUG0SRo4/EOvaiyXhCFppKKFV
 rnDSbAOgAdDfXd0kD6wWhKSLwFB6H98GUCsll6+LaG1tXudh//k3uXiRri0U3W2Yfcy06nO1ujN
 Wb8TTG86pK+Y4kM2BfUX2KQzf1fRE9RIWP83W5yp68o+9bB8unnP8ddpHNinmQei9INOGDFKXKO
 I//gSnllawSEs0XcRwUYqavVyND5elhItIPsYVxYqKscWivlQ7TUeQ6RHgn3DvjAdxoeRZ79ao5
 Rgmp0+HCfN+c9xRK4bPmFKf54TZtD2GMWHnysgBegPXnTUiIjyuTJ1r/DDBWljVVdSXm+APZ51g
 7UguVTQU96emXa6VWEK25pWcJUDi+rd1Pxna7B6rubauNPzJ6NOzNu6Ey3adwb51J6SixzpSufC
 RsLZTXO0NcRWFkdd8BzP+oNufoMZROFxDfcG90kkpJKj3uKBdP590bzcM5I2UaxWzIXEFJq7pOi
 qCHHoceJFPDhnyx5G4qGljoVJMvdV6JeUlLdqQiQe14te8iL8fkneaWbs9FePp71LV7KT52ogmx
 /MemW6VnuzBqH48y18PnKVERxbBpOA8jMgQhNGxXsPA/2GV1avkXTZwRWZVAM1F0bbPJzldBPfk
 lE9pNyq66Cu1VVg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: 8XAHqduL2T2Q1kt5XN06PoZ6oKHWQ-bc
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b22a198 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=rqrFsE-lVGDV2ldcdMEA:9 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-ORIG-GUID: 8XAHqduL2T2Q1kt5XN06PoZ6oKHWQ-bc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX9lfjHicnbG4p
 3g1DTZSUkvVV+rdfrQ/o+lkRmWPtRRfyW69jKCdYriaeycahJZq1w879bCal0sTWoDfVYA90z/0
 WM2V7xg4fbYr2JlNPlJQ7Wn+/reaH1A=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfXz3jeasd26gVk
 z0UqE4HsL1qVOx/Y6G72ac+r286veH8Q+ScUgsLexXBAe5LCPlVFPpmnNkGVgbh8XCm/wYmdP5W
 RdfG4A36GgADg9jSHpkHulhIj9w7gC4wpVIRzQPqtTr8hOtTTodukFwyny8vHTxp+8xQD93NtXB
 pm9PHPJaB9KYXFLGpj/dijX+mkpTBmcVlmes9a88oBTzwIEcEMS9abtusxzzC9aqnNDILBGQbMf
 xQ/zp3bo6QkjEGjyDXQfmPQcFEUgRof1L5SBpofpwciXygEZ85CX8tDtavDCE/311pptrj2jE9+
 Oc2B6N3TaK0WU3dBC5qHjcbnLQvlkuQJYvo0xbEKQRGoZ8x0b7+QV31K/OYPVCXGKVBFtcWecGG
 w2uDEJjtAqtV0hTWWdbkT1b5glS7fv5IzFffo3cSFuHJmtkHFxnSskkL+ubq5bT6h/D5C9YF7tH
 xE0ECvgkV0gMKp34JCw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160057

The systemd pkg-config file is only used to retrieve the default
location of systemd system units. If the user passes that location
explicitly with -Dsystemd-unit-dir, it's still looked up and required.
This makes it impossible to install the unit file when building in an
environment without systemd development files (e.g. a cross-build
sysroot):

  $ meson setup build -Dsystemd=enabled -Dsystemd-unit-dir=/usr/lib/systemd/system
  meson.build:169:16: ERROR: Dependency "systemd" not found, tried pkgconfig and cmake

With the default -Dsystemd=auto, the explicitly passed directory is
silently ignored.

Only query pkg-config if systemd-unit-dir is not set.

Fixes: 97bab4cc87dd ("build: replace autotools with meson & ninja")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 meson.build | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/meson.build b/meson.build
index 8813e2c0b66eca9712f6b5749505ed0f54b12234..0e08336a3fc42aba3d0db6c333de23c362aa77c8 100644
--- a/meson.build
+++ b/meson.build
@@ -166,17 +166,16 @@ opt_systemd = opt_systemd.require(dbus_enabled,
   error_message: 'systemd support requires D-Bus')
 
 if opt_systemd.allowed()
-  systemd_dep = dependency('systemd', required: opt_systemd)
-  if systemd_dep.found()
-    opt_systemd_unit_dir = get_option('systemd-unit-dir')
-    if opt_systemd_unit_dir != ''
-      systemd_unit_dir = opt_systemd_unit_dir
-    else
+  # Only query pkg-config if the user didn't tell us where to install units.
+  systemd_unit_dir = get_option('systemd-unit-dir')
+  if systemd_unit_dir == ''
+    systemd_dep = dependency('systemd', required: opt_systemd)
+    if systemd_dep.found()
       systemd_unit_dir = systemd_dep.get_variable('systemdsystemunitdir')
     endif
   endif
 
-  systemd_enabled = systemd_dep.found()
+  systemd_enabled = systemd_unit_dir != ''
 else
   systemd_enabled = false
 endif

-- 
2.47.3

