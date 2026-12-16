Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431702;
	b=uCFGGAn1Nvl2/s8S31GFnj3XF2Zpuyh2tWEWhH7y0YCqt9PYcS3wqvJEJ2oOsrqqWvff
	 V0orMgbiwegMIsCjLFno09UQyavRZzO391oWTSsbOurcK+XtZ6VZmJz5Hw35PL4M69VOP
	 2WttFgxsArvjSM/Q8ltx3QtEJex08JofxrLuJcVJRmECyM/iX8aWzV82xp1u2p7zzQ5we
	 aA/+HY5mP7Sb3kzmcA5nTTj8tYJEFA7ukhR9xJckOvHeEUNbVVaO8GGvwm30ATPIxMbL/
	 +hq7O+an5oaIj6Y2vh4U7hxrO4b9ha48JRZVcULeOyYurMH4Xyh4D/YSteWH9HfZPVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431702;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wbpR8sm/evYUMVsVAStP/s2Uk5ybrSyKXZvq5IgEUrY=;
	b=hT8I4A5ygm89c1hc6Ylr79mOrgIKDsnBQtMRJT76Pir4dSgqM6PzeBN0Lo+q8wqe8iSj
	 QGdaBpEacUcKzrhKq2Xu6wp7VZSO1qJBJPY94iegpKpLtq2BGDlLZcF9SzxWl53jeDtKS
	 SEsb2z3E5R1qW9sZze2zJBZilJIjeWg85Z14V7QUlTRIH3Xh+H3VlvjR3YxG3I7y/knN2
	 +ulchUlX7MEFfUUA23FY2tjzEJacMPC1QNUy9JywqoUBuHYND2np8qyqf4hm0pPKBwjYd
	 cGu/dOljhxI0zbU7u8+tWRa0wETA+Ib23+JMT7HlGz+wwHbphtIgzEk0fUsq90ul2Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KLGNx0PQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="YfCM0t/l";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8836A606A322
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 14:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8836A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KLGNx0PQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YfCM0t/l
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGEHlSp1762040
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 14:35:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wbpR8sm/evYUMVsVAStP/s2Uk5ybrSyKXZvq5IgEUrY=; b=KLGNx0PQs5N427i5
	79DMQI4B7iLRjIf8SLl2KIpjlPV3RcBCGj1edLjuPnJRtlYqvtUk0HcuXVAgFSql
	a1JPqWLmUkXCim2iktIUHE62H4OcopDT1F9qgz0/yfHejV1NqpV9lVuThstXPeE5
	/KT7vRh9M9OlL6jSbzotqLWlnlZ8x4n0Zc2WBaM4vuoHgQW4rJjATLj+SUykUGY6
	FZcLv21dHJE7a7fVsDnLy4TCUPplUePfriQe9bG/xnW3lhsS4YWePS45fcHKkMZI
	XXliAiD1IGI1o8EsZjgFRsOSNi9237eDRhHVXasMMfY5Z017Wcp+32a5bgerSSx0
	avLXFw==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h024b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 14:35:00 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2cba05824so1322715137.1
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 06:35:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797431700; x=1798036500; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wbpR8sm/evYUMVsVAStP/s2Uk5ybrSyKXZvq5IgEUrY=;
        b=YfCM0t/lqwACU8rxCqV/T6pe1Cr9j+WqmAvTJRCT2FE7p08YPvnjPhZ4Y9ClZhW0ig
         b6Vjv1/VrSvJ05gtMxlOfKLrS4yIe341hT7iE2l0EN8a97u6SJNWo0guayCQo064EcAv
         otqYSGI7a09j4HNmTbkzuCgQSARrOFEFYurOPime7gCTCBTyuXwxUVh3AsHk3CAwmlJR
         0iCV9QSe2OF5F/pE3dJQG3gmUk1PSIhXlpl/fM08FiNda0Z69ckcPdE6XbFYYPPFwHZs
         OyEpdAG970A59RkuR0H+Xq0ocl+E7YyCOSMJuEXvFYHvk6b5+iMgdI5mM5PXxB/qa/7W
         w+pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431700; x=1798036500;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wbpR8sm/evYUMVsVAStP/s2Uk5ybrSyKXZvq5IgEUrY=;
        b=ENsX/g0zaB8tIntWKuHJVqZw+r+PLtmNLLZrH4oEQGwhMAj1igomhJ4Lb8KqR85N1s
         AX0zsf/TJR41YQLBIhAVtVFRZT6Qd+YIk7UH6RRfyEmhWRa7NatEmzD0kReheES5seIv
         g8OoD4wl9PFZDYsBJV4UyyJekFOJfINE1ngfXXXuaJlZleAWry5+OYrzR2gMsUnfKFCr
         6gAulTxp6L5miboT7sy9BswZkLgVilLMqVgYB4jaOfKzO9jGz17/cGda2Afw30UsR0P1
         Rjma3S5kWipPF/xH+kQQjNiFYAZDM59wOMdx5aC1z81uIliam2x3IaEa65z53mre8Um8
         NttQ==
X-Gm-Message-State: AB4q+uEuqesADaFR2YWkwQsGl5Vh56tnNIM6AlgilNrHLIl94E7cUrC8
	Ut3cjS0jwntQvvVbGNhUu8a48DTN6NrBJB2BTtHMRe8AbRFJ3YkhU/Nq3sDmTQXrK5D9oN1PSlm
	i+XdZjzNORxvNDPfhi515vqr2VPhr8rUFFV5UN1pVpjBWkgJstLexZKSJKzN1GRB+
X-Gm-Gg: AZFdTZfCLtBBpTKdn0MnvlNNqKQgDvLVJGGsZcG9KAD+Lja1qvMarIFebFvvq65hurn
	502YPQvHw+zYgHhMuE5FGgCQ5rc+QUcV5j21l1kSoAWD4cyp8rwbAFT1gf2ZJpXQVJeEfN/OhDh
	m2ePO8Vp6y8AbcfTp7Dglz+2oE1YC75TfPeKWlWrnIPz+B+1oU7zb80P39q43RHewPo4GRq1qgI
	VMTbPZgN0DSA+vmJUNaxIzq1W+97Teo1rqwpHQXt3k5IFemxoAVbSDgsT7zHjTRGL0CkhroGAFr
	PVyhrFkvQ1EDrJVIwBufgx1kTuHBUe4DDmHAeBtyiA4J4h78K+eHOgHgMHmmGl8FDIXTMQ2Qpkl
	UpdjdhGbW9T4c/cuQ4Vi3L6/UQr8N9yaHdFx/SBthcP1pgdqp2u/C1cg1QM8TLeT0pcjxzZKxO3
	GYUHyoa08mpkn3tZRdEyxVtdh2iV3kZqNZTte2C6KQAM1LA4R44C/5z3sEMNS9Gni8mur6V+GmW
	Q==
X-Received: by 2002:a05:6102:3ec7:b0:7db:2856:2dcc with SMTP id ada2fe7eead31-7dbd2633523mr944762137.27.1797431699628;
        Wed, 16 Dec 2026 06:34:59 -0800 (PST)
X-Received: by 2002:a05:6102:3ec7:b0:7db:2856:2dcc with SMTP id ada2fe7eead31-7dbd2633523mr944752137.27.1797431699168;
        Wed, 16 Dec 2026 06:34:59 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f2722sm5794710f8f.50.2026.12.16.06.34.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:34:58 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:34:45 +0100
Subject: [PATCH libgpiod 05/10] build: don't report introspection as
 enabled without GLib bindings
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
Message-Id: <20261216-build-opts-fixes-v1-5-855d88809c14@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2274;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=kTZZp9cSDzG64F3+oGMPi0Av3Km1A8uDWS2u4GjfVyY=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIqGGZNp67F3bwPk5ZGSb9V2dMXUCAi8R2VnY8
 gbirgzUlvyJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayKhhgAKCRAFnS7L/zaE
 w1jmEAC2hjH16NZB/cQy8eM+FphqSxI3fm3T6yzIj60DWQl8Y+boZmHKe/c2BBzK4ZNBZ3mZ0TX
 5Yx50t3//en//zms5JhjSfelDRc171CKOKMqy8B2+Mb7OfLCQYEJ8eDUIFkS/J0xwdWIrOA9uak
 s6DjXDAmfQ+8rWW+c1Ox9g1Jvrsav2aMfXWyGSSwVg8cvw/je2yjGtrR/yXldT9TuQRiYmp6ZFJ
 eSbvMTIEhjY12JNYm1/LB7QCGkUjJ0e7yyBHneioJxtEwi2KBuuffvv+crC7fKtmWBBOXhwI8dz
 2C5pODxLw7TBg7lxlcFE4gmbkKG6nJR5YZXoQc8ZdUPMoBWiHGXNYH58Cw7KYUageHsg3FQzwPX
 1+EqOji6pjG4sDLzVxis9JNcCuzGEsrCbcKts84CcFXkkCtSw0VE0y+9rfH+pVITsJnithDxp2h
 1XCwLT95WLok9u2aP9LuDY8VESDFIN4o29/Mc6/faEdJO4+uqvZmkKA6cVi3DhkIZ1Jak1ma8HP
 dCacwPQtOd/MIaVFsnile+vmTTiYb+xnIS7yuMNcfkW9mUiIZWvPt9UykoWJ7+zFMDUBXDcN+6n
 mWkYpsGWzEanUMG7QXjtiE1E6fMEeXMGicJGIikGMzmmpLwyXPqVOJ4TGOV9hcQDt19ZGZEXLbN
 fz0mfBZERxk9MXw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NiBTYWx0ZWRfX5QnFb+hEid9M
 tyfAWL123ot3MKG1O0MjrCaNNzb0mPXMhDRRiq8JzQNSB+f/v3G7XuTx/wUhvBeCdtaPIzfXBgO
 5SiNnsiAdRMbUySKqa+QJfFLP7GcXvb4XKgPEH0XCF+QaXBtUiJg6Z/q0hcRGo8S/GPsmSrYsEZ
 +DxIPGWIL7o8psRSuWfNbeyDMlVpEZ4VdsIJmpB4kvUbfVgzLMAp7w0e9zTGsc9FAsKOeErPBYo
 TOGs19Y5LHHNpAXmYIzxRMXEXbLAdEqpRRcB1wkhOcNj8LAcwA9VY8X4qLFCxlBB54/le+eSlnA
 eFbD8uTMHCcAiEOTiKdr3ibLFQblrTjdmU4d3YlAx5WBLzRXDvnvDOmZmLjazRnK/o+JdMRJGEj
 NJ54SBZdofyaksDXcpRJ3KS6k1ZmT94SyB3YunfNUoGiVXODpumwJ8K7rSfOw5ISrjuOny/C708
 hmCN0sw3FGjdE+CU+Sw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NiBTYWx0ZWRfX7Uh5pqSANIuQ
 rhXTfRo5RYCEy87RwcGPXvJXYx++2j2KhzN93fl1bG2qhc+cgkOqbsAgi+C0s4VPFr5LfknZxaj
 bobSJ54rNAZv3qir/PQ/uhe8lRMijFw=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b22a194 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=W4_7hGD7uYG4AskF6ToA:9 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-ORIG-GUID: UHq1tRebA_rlnrpsWTRC_HZbqcX8cTNo
X-Proofpoint-GUID: UHq1tRebA_rlnrpsWTRC_HZbqcX8cTNo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160056

The check for whether the GLib bindings are available for introspection
only runs if -Dintrospection=enabled and only verifies that the glib
feature is allowed, not that the bindings will actually be built. As a
result, with the default 'auto' value the summary claims that GObject
introspection data will be generated even though bindings/glib/ is
never entered:

  $ meson setup build -Dbindings-glib=disabled
  ...
  GLib                 : NO
  ...
  GObject introspection: YES

Even worse: an explicit -Dintrospection=enabled is silently ignored if
-Dbindings-glib=auto ends up disabled due to missing dependencies:

  $ PKG_CONFIG_LIBDIR=<pc dir without gio-unix-2.0.pc> \
        meson setup build -Dintrospection=enabled
  ...
  GLib                 : NO
  ...
  GObject introspection: YES

and no .gir or .typelib files are installed.

Make the introspection feature require the GLib bindings to actually be
enabled, once their dependencies have been looked up.

Fixes: 97bab4cc87dd ("build: replace autotools with meson & ninja")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 meson.build | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/meson.build b/meson.build
index f604584c0d49b44ee83f5a0e035c18f13a0944ac..8ba858680aaaa318e75ac64b914c15e93ab23e8f 100644
--- a/meson.build
+++ b/meson.build
@@ -78,12 +78,6 @@ if opt_dbus.enabled() and not opt_bindings_glib.enabled()
   opt_bindings_glib = opt_dbus
 endif
 
-# Introspection requires glib bindings.
-if opt_introspection.enabled()
-  assert(opt_bindings_glib.allowed(),
-    'introspection requires -Dbindings-glib=enabled')
-endif
-
 # Introspection requires the shared library.
 opt_introspection = opt_introspection.require(
   get_option('default_library') != 'static',
@@ -158,6 +152,10 @@ else
   dbus_enabled = false
 endif
 
+# Introspection requires glib bindings.
+opt_introspection = opt_introspection.require(glib_enabled,
+  error_message: 'introspection requires the GLib bindings')
+
 if opt_introspection.allowed()
   gir_dep       = dependency('gobject-introspection-1.0', version: '>= 0.6.2',
                              required: opt_introspection)

-- 
2.47.3

