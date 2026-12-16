Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431697;
	b=nkHtEUKO+E9P2OQhAHWv9u2K6uD7O0gB/xzjzuQ0b6GHAdG0YnvzfFaE4lx/V+HH3sln
	 yT31F03ZLOiBREJyMMQ7ZQWYwDSdqVwz8WjLRs7aDMH2uhRKxSuPnefgZnTEQfDkcTSEX
	 pxVzjS1ClwNUv6xY4TIeo5/G70P43iSxy/LoFE1BhW62D7x6gfv0czOuiCel3N7nlwJQ6
	 awWDZRL0cHr5N98AcGsddzhWaOLag/UUsrOrLRJERhFkp3zg7gDX9aC92pxUFTxd2VqRC
	 Zut5BT72BV9KRr+9UJmAcM2P5O7k0lmnbuTFFZA9ds5OOKMtZbM5o8i7GaC+75/BRtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431697;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OHMje15FBGy52gOYIjUWvFkvUMMIJjDBFO0SlLNrV0Q=;
	b=WfOswH7i0eU/cItvEGxPfHN4XThy/Aaexa4955KfkUIymcLlAycuGHaOBJhDSL7Igiib
	 8p60wvZe22tG6Dzu3Ds3DO57Yiq5gxMWp9iSVvbFcb/0Dso0rzvV6UduZOElbUuLVlU/H
	 00hHklRMrOoHbsXsglADTfqnUNxxi6+FuECbyZTp1x7fAM7OMDGlO/f78977wlKceMOVK
	 M2s2mIL2LCPEzFEHuoMtvOnRkcWeWPv2mVUeQlZiqi0tujZiBTU7m078c2r7XZXj8r1XY
	 BWEvWZ66xN63aoGmUm99oNeRvrKfJCgguseNIHKcj4gGE0AIjBnF+v9uI98REvCjfEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M16Triyt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jdvPtAzS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF056606A324
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 14:34:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF056606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M16Triyt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jdvPtAzS
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbQ7e2030978
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 14:34:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OHMje15FBGy52gOYIjUWvFkvUMMIJjDBFO0SlLNrV0Q=; b=M16TriytpMwv/awo
	wCR/Ne1r3Gz+1Ajy9/eo5pJYaPfHz6G5IRbrqK3UQpI9epqNW9sa6UFSHWqbkSYl
	/sTcYymtDCL+jL6jI+wCfLWkQx61PHFrlttMRGx2xewx8+PTkL9lISdJMaV4mDbJ
	M8GMTAO7/m8cisbTyMXN5a+mYKvBbvXYTfCu4vNCK6SsH8wyrluZHeqQy9WCfA3f
	PR5kvHz624CZVzU8R2x1alh+Js9YFjt0rekOnpHwel+umsBcUrejuiB3SBJYborl
	OWyFfz8HVE/fLx5WBZBalCZOzGeTl3Vyu/j+T3Ymi8sKNA3an4Urqd43PEPhMfCF
	P6upUA==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjjwm4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 14:34:55 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7db2b6d1803so1399330137.1
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 06:34:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797431695; x=1798036495; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OHMje15FBGy52gOYIjUWvFkvUMMIJjDBFO0SlLNrV0Q=;
        b=jdvPtAzSp7Esc12SBdWOh6OhHtKs1U7SN/MyuMEwafNvwnorqrGula62FO0680W1ei
         P7OROXPlRJWYbEMug1S4ZSMxfdrEvOXoF9dtA+JY2WPrfYQM4lMXoTRIgeIa1KUBcA9+
         Xo7NPeKfbn+h3+pmk254f6ech8Ug/QFyZIGiI5rEfFkxJ8zUP1/NpHdJPzfgKdgqLQjK
         TVa7H33PlaWJFaaK6MxN8S0JtllcaLsXDGOKL8wcTZJTJH8YvB9fVrJRyHLvs+veAeyI
         KwSyIqFdUoly2F/rzP8tLmNfyDpt9KpSai9mKdTKUGKyLkF8NSSpThojvGImdVWwxkVl
         J0iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431695; x=1798036495;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OHMje15FBGy52gOYIjUWvFkvUMMIJjDBFO0SlLNrV0Q=;
        b=dAISi6Lylzu9BuPrS5yoxASfwqcyc/yys4F7wNci2PYpQr9r+pqccDRJwDB5zN2ZMq
         DgVou/NBdyU+ea5AqTDfXwoVqQOzGvxFepd0qs5/oKeTTVeoxudNmAn3HOyIniUxIac/
         sNtARfnT6wWVevTadBIpYF1w02IAkHYpuSiFWYX4Ms89L6UfvE7VMvvz5O2p5Y8FbUpg
         y8Ja5DfJ/r9ssi6Z/n31pljm5cjRGiyQKgnRp89berkejwlTE9oqXjwy9SGvlB5eul08
         tLiwuSomQgSLX26ZnNhSD2c8QMa433DUqquyJHwzO0QXC0Ci3SGPZGWC7+23AZW9DNYc
         afYg==
X-Gm-Message-State: AB4q+uFd8yY1+9vzKsr5BGOW2ukV/jaYNvvrXyvaKJYNU72VY1v34O56
	TlB/BzSKqkqDpXZlzjEjNAOExTAUbo+rPLnmsFDwn/F01whqh4cIGi/Z50wSrcLLEL+Mtedo3ZD
	zINTHCcaDyriP4dLPgA+4IWIBt+ZtoTmqw/bpM54c8TMMo1uiKTEyjPE0P0yj7rzH
X-Gm-Gg: AZFdTZcRIFqTuk0QBbe5dtQbwDjqnYBOeyFkB0quOUruWqoOvi7cgmtxEycy0dLdV9/
	xQWCKuQS/VESlr9tfkowKLJIzv34pV2nJ/gWTSFlRKrAF+JZudcZVAgAEnFnpBa8LAb48m1igy3
	sMRhTY4y2EBdxtq30qgibE8UkqXBXg5n22/GadBIIUWdRTszOZOX9n+1ABo0NhatgMW5kwuGhS0
	fY7sk+c1CgvGgVDY/qhU+4bT/MyG/JBKjmRh4EebwsObpbKd799ocWDsqOeKro2OUc4pTQ4Xyws
	2UgYepxy4LkUrgU6GodN2FyoRfTEB6EA5nXUcsxekohalrKQBT0MdriS6bbJSnpBNCSNQmKqPl2
	k5dKkfgDpSm5ZNd0rWrPsxEa4aMxA92iUgtYwpM68aZLD8VDc82ZK2LLNUNLhqbyOOeZt80vfKp
	zF+LP7YI4ILQHijJa8v+jdNDuULOxGtg4rICgGvR5lMjXkVh7gTA4if+B1b1r9OFJ9c4dwbBc/F
	w==
X-Received: by 2002:a05:6102:50a7:b0:7db:ba45:dd5e with SMTP id ada2fe7eead31-7dbd035efa0mr1433932137.23.1797431694709;
        Wed, 16 Dec 2026 06:34:54 -0800 (PST)
X-Received: by 2002:a05:6102:50a7:b0:7db:ba45:dd5e with SMTP id ada2fe7eead31-7dbd035efa0mr1433908137.23.1797431694228;
        Wed, 16 Dec 2026 06:34:54 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f2722sm5794710f8f.50.2026.12.16.06.34.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:34:53 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:34:42 +0100
Subject: [PATCH libgpiod 02/10] build: don't build D-Bus code if GLib
 bindings are unavailable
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
Message-Id: <20261216-build-opts-fixes-v1-2-855d88809c14@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1567;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=18U6Id7+W5JtYuE3Gkcg2V7IIyys8gqUMerVsPvFGBc=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIqGGgebO5j9ZEuCNGj9TVzeZ+bPyrvNkk9BH1
 PF/+H7Fe1OJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayKhhgAKCRAFnS7L/zaE
 w5UdD/9UoCMG0AvTJKjgMqic1e256+2GGF8uZ+OyLXQ2603BANmtQaGl1NTqmRDrgfSZVGvHmK/
 KIHDLiaTH7xfNm5/DhlwobPW6tkPmsJpD/2A6w7+rx5p8gy+PI/z5s9mVcPOmNaJXj0qFSp5EtV
 Fa09Vej//EXkYNAROCnaICXa6v+3K1yQr/z8mbhh65rOppyW0IRFwwPJ0I4F1YuSRPpMHJ0MDRO
 c88WnZEqhoDUteAqioB071ypqt71bi47z8tgfWq4QC/oXL1Kw4p4C2/SRaa/30CrpBTt6BCbESg
 JoDvBOnzJe1U07oZa62wu/LRcbUGLvc70IbLEyi+ab6rePn4SQH/gEeLrFXWCEEH+LuDTxOFCYe
 6pZtlEvveY6bwU5c9kSPsYAhiW8y4oDSvXNPy2pC0i6C3WRzHGy8HqzPdrVBVEywit9xpmDPJ6k
 ZZXOQvhFFgGc5EHOjZtGfbV+OLnb8BReoieANkbUfjbrBCxl5h+MnlH4Wsu746f+h5EixkeUmSq
 0sR7Eg3r00ALyRvlFpXXFxDmorF9qZIArQJSN006YTdwlUxVLpb4AmnHxNJ/uol1qX+80Xw8W+d
 FbImSKCRfPpVPyZ3nhKQKmyD0oQyr4WbIHDSEruEfhI9WdJfFOsk1UE3wWgT+djFqgS4+3sKeoi
 wD8P4ySqe72lBgQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: HIloohETwR_h3BUQZXI6iZHFkKKQSM0Y
X-Proofpoint-ORIG-GUID: HIloohETwR_h3BUQZXI6iZHFkKKQSM0Y
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX9/fVoNHrU+U1
 f/VGOvQ0Sg/t7kw7hys3tca3aKg8Fy4Bu7qe9dqeq5QWapnqT6IT94v1zOzO3ro/cWRabTNgTLJ
 gBfJAKClAgpzEHcYf8T9TUR2l5BC0lY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfXxMYx1KPExo8t
 S2w6tuCyzxO6h3O2kM8UlpI9ov2KigD2EsDEWSFgFyCihpdVW+pXIOxsXwtrxc0eKZskfh2OVj8
 xSjI5WTVgWp07E3Rj6TVzPWaGgHrL463Jj/zCP4lu94XQsiFyg59l6u4ZEK8TG4j7SCdrE88mmk
 j6oWvH0QlAyyAseLa/TjcquVx1OEaMUNlXRJAIF2QU8ZtZYqhOyshmfbv9pxJlxOOHbBZoOf701
 4LzTdYhZ5EkK2nUtVfM+Sgtm3CMOggg7WQJhzym3cj7lKGgqp3+Snc3L4Z0ZQdCIxP043brkMGY
 76TCKf2HSsAvXvtO2ICeTSrX5YUGhpF1qpJGADfhfaS3c/ybsoqWF8FqHPaTw9g6MC6izh4Tfj/
 WswiqS41agIu9xYb1Hq7CHZTp6iZkvc0Aw502KCpEEJGDB987pmX4yYzvkYhWl4Sn5xOJV+9mVz
 V8fdjcX2Fuuc2RPJHiA==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b22a18f cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=AZ_ZvIE9zWpKH1VptoYA:9 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160057

With -Dbindings-glib=auto (the default), the GLib bindings are quietly
disabled if any of their dependencies is missing or is too old (for
instance: glib < 2.80 which is still enough for the tests). The D-Bus
feature only checks for gudev and gdbus-codegen though so it can still
end up enabled and the configuration then fails when dbus/ references
the GLib bindings which were never defined. This can be reproduced by
hiding gio-unix-2.0.pc from pkg-config:

  $ PKG_CONFIG_LIBDIR=<pc dir without gio-unix-2.0.pc> meson setup build
  dbus/manager/meson.build:18:4: ERROR: Unknown variable "libgpiod_glib_dep".

Make the dbus feature also require the GLib bindings to actually be
available. An explicit -Ddbus=enabled already promotes the GLib bindings
to enabled so this only affects the 'auto' case.

Fixes: 97bab4cc87dd ("build: replace autotools with meson & ninja")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 meson.build | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/meson.build b/meson.build
index 29ccb785008f7794ebeae1f51a8a9fe62461bda4..daadafc04e9173d195045ea1b20b5d9d45207ee0 100644
--- a/meson.build
+++ b/meson.build
@@ -144,6 +144,9 @@ else
   glib_enabled = false
 endif
 
+opt_dbus = opt_dbus.require(glib_enabled,
+  error_message: 'D-Bus support requires the GLib bindings')
+
 if opt_dbus.allowed()
   gudev_dep      = dependency('gudev-1.0', version: '>= 230', required: opt_dbus)
   gdbus_codegen  = find_program('gdbus-codegen', required: opt_dbus)

-- 
2.47.3

