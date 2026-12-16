Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431709;
	b=qPYk7WgNjeHWG9B3T4GuFjE8kl5A9hEsCTJaMJQyCex7+LQ7gFdzXFR5Rtvh4lzCCFx0
	 izPTMWEieRX8IijVcCstrcDG3wXV7XNglmQ+pSdOVDqUweH5wgAQFt/0aCfhbJfndEOdr
	 6IadyYJK2/JDPpkN9WUpYb9Uq5aSCI02DidsVMtKS2rTkQ+iBm1LXfvUg9fQfGQnzLfFr
	 WmqDYVmTCgTbIqOiIQYUwa3XivSAbmjTXnMq8Ljw2SSBQpbhlkj/EE9ZdKhTb6SyIzLyS
	 NSA6l6Y6O3+9bqLkQHLodhr+ayOAEb56BNHB2BrjIK3RrN7h3H/rkUUXrakIYFllB6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431709;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=vEjgLiF1b4gxd/fg96TAVfReC7Z2DMq1WZ+axEz+404=;
	b=AOuvysdDQpDgIwH9FsES3Qjh7KOcnDtwRpPuKfYJl/q7gYuVnOFN8Iib8Z8anarTegRC
	 rhmFfuTELOay7xo5k4yDMu3jVO5AW2MvUnsXC5/HsYaV0Hq+/A13n+pDE++3Kw/k/IhUd
	 SpPtxhUHJwIHTYfdxbgEAUuwWRrkgMpZS19jKv6jAjTDmfTPbCMNnqH3a4XFJ2E9tv9Pr
	 gNpRKEHUUPQoabBKrZPd9lr1PN0WrFQiXzjV1hOUFbBwFM9axCkztmD7ELGJbMuDDAjWM
	 RLo2Q/gcG7RbNuY9+X5fi0oWYWGHKcF+hYkwGmVmu1mGfw67wM4kY1McjzuNUeyqXUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YfyOk79w;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JRSTnCCB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCBDD606A31D
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 14:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCBDD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YfyOk79w;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JRSTnCCB
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBawmI102089
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 14:35:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vEjgLiF1b4gxd/fg96TAVfReC7Z2DMq1WZ+axEz+404=; b=YfyOk79wwWDdnzx2
	8QXllffvhTJ+mPCByFRfvU9EQlBeHrVvPBxSSsYjH+rfWF6+OfxendM0vFtDXiJf
	t9XUObkaoReFA5DvePr1h+iG+kEJ7RP7SG7mJH3y69B4xL+xk6qNDREKr2vX5RiY
	Zr0qInbh+LF1LAmjvOBN4fDSb+t8cvrz0skZyZqVLn864ezQDuC+kBbl/r8YyOZx
	G8JozLA0Mp5JNaVw+EJb1S903AV1u0E1IFmP5VzQoMKLI4BNKj2XLlJ2Tv6a1OCD
	1xDX1w8AigH/HPjSk7qX2G36cNO90qDUCPYaGIPSGBkJ9nCO5U0mpMtsNuelYmL4
	hU7Tog==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsrudb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 14:35:08 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a186e39401so50088241.1
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 06:35:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797431707; x=1798036507; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vEjgLiF1b4gxd/fg96TAVfReC7Z2DMq1WZ+axEz+404=;
        b=JRSTnCCBsG+bq9sXY9l/+aHeM1yb5TD1LOTM5vkUEBNRiuPQdqyQa9ginYCCdd5szQ
         M7p0Qugd8TttuIupC5M1g436dr+Mw8TbQAD0qpGa4IFemX8FEc3dPwdO9wucRrjigFpg
         QDLToIdr9uawxdAMh/TU33T8BDS4BG5lIYl18aWDDjgVZnIY3GvXV3p9NZwhZnQKx1ga
         xFwzKo+PmQ5jlE5w7Bo9bGX2V5zqB7W1wv4FNHZfetQFYP42LLLQnvk5fBSvbGQ/Hh3N
         lHWXTP8r23dcdXYaFc+eDLbbc3nMdqGowIRB4mtPF/ihAyeCM6iPuSZxydQ1H9qJsykX
         XOQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431707; x=1798036507;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vEjgLiF1b4gxd/fg96TAVfReC7Z2DMq1WZ+axEz+404=;
        b=vftcnCv4sR7U1yZ5cpSASMJrve44XGcnHhFId6NndBVryO/aeW785TbhNdzUuPy6b6
         3ix0KQ6DfsPcoxT0tywtjCbMF88ja1rirO3EKcMivGrlDKMJqwivquxFoN0C4C549Gu5
         0sDLt6KHMhC6nCQg3+QyhVbgTQU9eXizbCrsrTK9OKeQbbaV0DVlyHDBD8e8tFsX6ikZ
         i7nIt4R0icZTLScxe+87w5kdSEmGXVXMAACLwPureYiY9kmOjuaiPiFQq6TuMN4tZgBn
         0Fu8cVC+9nUmOrSkHu23FIYS9XOS2FJy2FdGx4EHKmGy8a0z/iQdjmfKKSainGe7FOJM
         RGkQ==
X-Gm-Message-State: AB4q+uG1F5vqaZSbTH2mXJKPmrvCl+JTB/n5udA8oH7iwkLmOJgcrVKC
	wrpbf5kRhkrlkbQlxlv/hpc9V9qmIe920y/bAashLzTpsG1BwO2XEiiM94pFolZ2Df9hCjODeXm
	DM1mYKbe5svq1etdzm2rXieXlf+TIHr4pcTi3XFFanWTxpfBm6w2C+KJcvVQ3KuLL
X-Gm-Gg: AZFdTZfqTvt2gK0XvrLv7NW+hMSQgcXK0gDDTEvfoq4QrWQ5n4QAF959CPoECYPwYqD
	6TJfweH0UHoTByKMYON7s3a8d2XiOevoLxege4tE44Yop7Zmj0WR2CUDsIT8JOHX5HaoZ6Tm7yK
	a2YBqt/rmGBIg6aT1LisMRZCfJwM0MVal4Ji1AcvlCNsluh1vYO0v6KBx03MM32COmBZxcpdlHz
	xYiKedj0J1oHSsd+l1pDFoHJ3B8WeZ6Na1Cs1C8ziKbAT8vtYqjM6+sj3qeCJ6UqcHcWFOuKb1Y
	AEa7fjgQryveIJ8u6JeKbCyBHkwTY+7yqIQtQAUXxQWFBaASD7dY3VkdsSZFywVfR2wz4tSEsys
	wRxbIBMYWmDjRArDTJHIsv7JweKxhQ6jalC7ZuJrYkWSj2JFq24vwlLyi2BIfWWmyTSyJjZpx04
	OYi4pm6Z6o+I8CPVUg71dz7WKD+A846aMRHhKVu37zkTk7TqawYZBtPLO07lhNStFId0/M94Rjt
	w==
X-Received: by 2002:a05:6102:5125:b0:7d2:d45e:5c9d with SMTP id ada2fe7eead31-7dbd021e0edmr1202017137.13.1797431707130;
        Wed, 16 Dec 2026 06:35:07 -0800 (PST)
X-Received: by 2002:a05:6102:5125:b0:7d2:d45e:5c9d with SMTP id ada2fe7eead31-7dbd021e0edmr1202002137.13.1797431706562;
        Wed, 16 Dec 2026 06:35:06 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f2722sm5794710f8f.50.2026.12.16.06.35.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:35:05 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:34:49 +0100
Subject: [PATCH libgpiod 09/10] build: tie gpioset interactive mode to the
 tools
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
Message-Id: <20261216-build-opts-fixes-v1-9-855d88809c14@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2183;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=cK0Pcgrs1xaJWpIFT0Rl/uQNO5lebLW5vHQFQOhniug=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIqGHP9AhUDFXdfJ3s7vVZnsiN9rAf9so2W3ER
 gjD4H8U+4iJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayKhhwAKCRAFnS7L/zaE
 wzDwEACI+8FiiIYxKq69oZUDcFUwRTepTO8RAd5CVCLeZ45BdBv0eBDweSnA3SxYuk9wIUDqH36
 NvunoIrCAoTgygvWwMCWuTv9/UidQd89BeYPb2H4G4gLHSiJ7fwDs0m/EzMAbOveOW94ptjvVY+
 SK6uZJespx+dbDHgVE9IKBo/cyIw6dhcfOZaxyRN7u5/Mw+tWqpfybIf7iBl1kwNzO1932XkOKa
 XPx6W0v1WdNO6lpieWOIJnNF90H0sCcgTwVGki60h9Rb/1BHvdliTJDEk5bX/wWRyTBQYtwkNn6
 fAa2igQNOSXPCe/375wwpSZ5yzqxzXiS+52p7u/EI+NookUI1z91O4vAjCDjRoAup7inRReuU2g
 b9pXaP/YTPvXmn/pcPXCBFKcT49DS75Qi71rjIpHMZ4HR4fMpGztBMyU1hQd8WFkwPi3T/iUGj5
 d3WgjgZiJRC22Rj2JiQAYWbyxYVIs/e6L7tKiEB+fMLZkXMNMMZeXAXfizkPcTiDnuJuuujXM4z
 EZFVuw72PMbB8AWI0skaZs/xui+xCScE+RM01VrHQsSb9Fb6lT79HVprbNbF+9zv+sSKllX1TdQ
 Xfgk6DSjViysOI9SOf18cVUQF9KR09B1bzfjl/BCBIpCNiLUl3hbORyQVkDcOPWqHNKPvnOEidX
 2/zlbXhxjXvFnbw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b22a19c cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=QxYQsIEpD-PTEmYaWpkA:9 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-GUID: iGPr6x6KEQFpFMZ4ujhB_kXZJEmoWBBP
X-Proofpoint-ORIG-GUID: iGPr6x6KEQFpFMZ4ujhB_kXZJEmoWBBP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX5mrVunGJP082
 gqU3Uhab5r9qCYvJUlhT76NMtAGtZQKvluz9/XAfDvILkxeBdkLsi3YwgPoYPq1iBFoBn4MgxEb
 pDomYoQXmjzZ54X+9wwviMmHCQRlwOizNUYzvMj/ilq52ZIJA0zB+SZrLgzoHYzEjwDLvpBfiGG
 zQ2NZASHYZvMicaUWmj1IHlSVcp3xmje1kw7jVsDFFzCKnDUU4YXFyCZzfiddYDqJlhbV+SEQbl
 Qwsbgfao62J21OAhZfWk3CjSU5xsoX5NTFxPct7uDaL0pRpbZKYYf94y8htWYYtVjVHYdRxBlLl
 z0GZqZwRsB2/1VuDANNmx3/n5pxX/TTYECkV59h264AXdOOBgjiPw7Y3o7GuymqgGJm9DhFXnAk
 nnEqcUv8PCr8OTbYdOQ3pmBm2f9UO2ddvxCzgY2Z1slJLWC9fM7mvRn1wJItoK/PNWq0SUOHUDp
 v4SYX92cTWJycOhcdzw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX0v9vhgBq2Cxp
 QGfRVpcVK2Iqwg1QZxU/y2AQlF2A/BE1IHxVY2gbO1LlJdDO4oBDPLjIWsPr3KWny7TQ521jpzZ
 CF5fZl20+cbmgAWB7cYh/cjEM14Oe2M=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160057

libedit is looked up for gpioset interactive mode regardless of whether
the tools are built at all. With tools disabled, the summary still
reports interactive mode as enabled if libedit is present:

  $ meson setup build -Dtools=disabled
  ...
  Tools                : NO
  ...
  gpioset interactive  : YES

and -Dgpioset-interactive=enabled -Dtools=disabled makes libedit a
hard dependency even though nothing will use it. The autotools build
only checked for libedit if tools were enabled.

Make the gpioset-interactive feature require the tools: 'auto' gets
disabled together with the tools and an explicit 'enabled' fails with
a meaningful message. With that, the extra check for the option in
tools/meson.build becomes redundant so drop it.

Fixes: 97bab4cc87dd ("build: replace autotools with meson & ninja")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 meson.build       | 4 ++++
 tools/meson.build | 2 +-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/meson.build b/meson.build
index dc7fbbe56389cdb00ef6832f9b4aa3781657ffbb..ae17e284576d2df81f31a9ba75bc53118e684df8 100644
--- a/meson.build
+++ b/meson.build
@@ -85,6 +85,10 @@ opt_introspection = opt_introspection.require(
 
 libgpiod_inc = include_directories('include')
 
+# gpioset interactive mode is useless without the tools.
+opt_gpioset_interactive = opt_gpioset_interactive.require(opt_tools.allowed(),
+  error_message: 'gpioset interactive mode requires the tools')
+
 libedit_dep = dependency('libedit', version: '>= 3.1', required: opt_gpioset_interactive)
 
 if opt_tests.allowed()
diff --git a/tools/meson.build b/tools/meson.build
index 70c4d2fe5484e5621da2184bd6af2041b4fd8de3..f523017101508ed5ff7e499b655c1d4d35184b5c 100644
--- a/tools/meson.build
+++ b/tools/meson.build
@@ -41,7 +41,7 @@ tools_common_dep = declare_dependency(
 tools_c_args = []
 tools_deps = [libgpiod_dep, libgpiotools_dep, tools_common_dep]
 
-if opt_gpioset_interactive.allowed() and libedit_dep.found()
+if libedit_dep.found()
   tools_c_args += ['-DGPIOSET_INTERACTIVE']
   tools_deps += [libedit_dep]
 endif

-- 
2.47.3

