Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431707;
	b=NX2E9Bd+dQr9yRZlIp0MWH0xoJPtLGhR/Qh2ZoY5L+4p53h0h1P5PSLOiiA8EVswMxqE
	 EhQuH+NducKlKi/Zxz+SLJ4kw9nT//AJNvmLOPFsRU4thwlGFXZ6XDttdv22xuwkVYFK0
	 v13GpXm150b2J/rQenDAcEQp+zMJ2xhqpSC2g7mJRvCySWeUUQnFkRpOvWZukoDW1Nv5S
	 AB5rZy1KT3qNGkLX08VJvI3ZACnZb1XXok1b8Fy1NZu7WWM9nPFIUM5DZF6+u/GEb+uPv
	 fJoxkdEJB0uVlzMOMH4PJDM6iuSF7v8SYaIZNxdB2HcXqtGcnX+Kfo4lcOSVHIP8gew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431707;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Y7SAT2JOErrasmzK2Pod6mPwK7RWsy9Wu9J6uG8yiyI=;
	b=YTrbaqftpDkS3m67Nde+3FGGziTr4/nkyw/lJdAB4cWjLmBUcenccUA7ntjKbAFfT1sb
	 KvUDW8CGDuFQy3yJlJByoh9aUwIs0MgI66kHCno8KZvApeasAanvSLbY0sp3dE38AyO0f
	 B2ZXomKiloqIgMTtnphDHw0NYJdx2XhgbrYY+utMNyARinKArxQsFJe7sJQ77IsFqv5cG
	 VT7g3q7aP0QzGYKg9qgUuw5u+VVzLwZzGfogOGlwOF2gmfNcN45kJEOUQCChPdvsCxjDq
	 aQgyFTYpvKMyvmUOqERYbRSVCQhz+M+/V9ata8ThmDz8yDP2kbiT/6OeUgHbTs5MUwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mxh3HEsG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="QgDPX/Ja";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D83C2606A31D
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 14:35:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D83C2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mxh3HEsG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QgDPX/Ja
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBavZF102031
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 14:35:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Y7SAT2JOErrasmzK2Pod6mPwK7RWsy9Wu9J6uG8yiyI=; b=mxh3HEsGbrWoCTKx
	7x9p2tzwIv0aWUB+bF5cv6bzkpDqJkgu2501RpjLuciCaflroUOPbaOtTskPi0ST
	9IfUu3ahEE8uYecsI/1Rk3q9+xEHxksIl5P7jUhSrES4Y+St9pAGhyqEz/Mk7BpL
	UZFp04f+t9xUY9zti9lBFQYIvAilwDgtl0Th2rqHO4VtOeLBd6DaRVzb+7A00zaH
	xGZt9H+b9bBZYW1VgClGDTc3Wcdhsow+LoQzbuC0pWtvWbmD1VR42iu3wOADOwK4
	mPM0FqDLOIoVrbUX/AbWI5sppseFwzQQ3huSOXEnVpSnXcYUa5rH6hdqTosS+afF
	onwT3A==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkscsrud5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 14:35:06 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-98a829c43f3so480087241.1
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 06:35:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797431705; x=1798036505; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y7SAT2JOErrasmzK2Pod6mPwK7RWsy9Wu9J6uG8yiyI=;
        b=QgDPX/Ja48oZtPulBuCzGqtVvGQLkkYY1DgooAzFSjaGeiAsa8c0A4LT/kLp8BwagV
         60rtUraU7/wPF3MKM+N/jEkxQbYjRDSZnRGIDBpyqDaANUVTlSB3dkg6G2SIg82Ol6X+
         Nw01m6GepANwNoll1gLD8A3r7HNLOBOZE/GZxwVPlLdi+iNZy1t1Shs7bIX5hf41JZob
         kKQ/tP7f5CmNv6wmlHh5N5OdymBgjcnwi3WYpNpKEfEonKPC9jsWefp3irY+9mADioGv
         KfuyPgenExK3QC7+XMj73C51FzDaTRAufGMDP0GxcpppyHZjyvUyCaOvuP5edjw4HDrY
         v0jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431705; x=1798036505;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y7SAT2JOErrasmzK2Pod6mPwK7RWsy9Wu9J6uG8yiyI=;
        b=TVbDRv2DIHB5HE3v0/pRuE705jAro4MrbQ4MkYtOLBSMLCsxtAmq9u/obzMyFjkLD/
         qutTIJjeBfJw+RE1GagahilVRtdcheXj5HJA3qkstYzIJrf2Wj01rN8AS3fgsoA8A8zk
         XlOjwamXnnuoxkTlgHgn9jVqH6YdKTSSlxtwNXgw40V452ClfmCEbQs8UT87/FEzvteP
         IkkP4RoJyvLi/v6JSbo8hrWBSjKJN54GDBwya77WW1KlBx2SkGI0tV6Nt6+0i2yySinS
         09UpMUITIgWNpA/eqmjRuMchVLVQBD1gIi9kVA1HstszlIJb+QprDd+WHzeZAneXOCmm
         EaOg==
X-Gm-Message-State: AB4q+uFsMYbFeTuCVNV59A+89SEntsA9csIV1+dwOWc3vhpMeE5eBShv
	axw1TUtV5IgEeH9kDWdCBpqKNDYJ1NGhp5fQsm1ISYLWHDNJ0y7qnwbD+ciOO+Eu1w3zJezWpx5
	VF3h/m+fT+36Gojx92qpnOBW30mFJbnkf/V6NhZYocbEbaqlVjGu4bNb9K+v/xLVV
X-Gm-Gg: AZFdTZeGhGoORC649NfBCuROc3Jzd2qBLYnqctWvTtHMZWcCl/437L/rC0yXxGDFgz9
	SYhtie/Oim8EBnBhia0v5zmr0Mcgz8VPQYesswjEnUtCO1UyqmmHMsojgX5LnDIqVw1gMFgFlkY
	7+hEMz2IG1THFxhndx70/130ScT/WTnL6CGOnh9dM6A/xKIgTBWDHqX0QQdeVOIdR0cXP2Mo244
	vm3EoWp/Xl9gX4RlM/CdIqhG8719P7KgLq9wHzbYwpQud2VlklUtFqKlsxq5QU5DIRjWDo9HOpi
	Ck+AS1K/CTAH0Kj3GXuioPcZL9iNTWThKJouQMcn3MtTi+GAxdYCe9ZyTRxfHfF3JNEaNiXMHmx
	xGuLxDz7rFCI+3mcqo5D96eUAELfAGDLFC8z5pEnZOA+HiZH/wFjYH0M1T+S5iQegoZWvhgMFXp
	3ierrmn3Gbkk+pWvgDPDXB2MYTQcAnOd108IQd79XPeSetNRm3Altaj4IVmwqeGNWYa2zvRXIjX
	A==
X-Received: by 2002:a05:6102:578d:b0:7da:da9f:f35 with SMTP id ada2fe7eead31-7dbd257feb8mr940441137.18.1797431705203;
        Wed, 16 Dec 2026 06:35:05 -0800 (PST)
X-Received: by 2002:a05:6102:578d:b0:7da:da9f:f35 with SMTP id ada2fe7eead31-7dbd257feb8mr940424137.18.1797431704742;
        Wed, 16 Dec 2026 06:35:04 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f2722sm5794710f8f.50.2026.12.16.06.35.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:35:03 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:34:48 +0100
Subject: [PATCH libgpiod 08/10] build: install udev rules where udev can
 find them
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
Message-Id: <20261216-build-opts-fixes-v1-8-855d88809c14@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1983;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=rGxNQU5kX0TeW9nX3Ds8dGLFANaC+FmzW9pn6/oUd/8=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIqGHL7ODmaxdXCJhNIhHorz87vc3P412vJMsI
 wtqHpO+Z6WJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayKhhwAKCRAFnS7L/zaE
 w64pEACz/kp1USoveFTgHwyWwVc5y6lfkrpZExm3mxscOgbD77LwqLRwmYI3Wrvino3KCo6Qt+4
 7FMOieQbM6+Zs4/t1rqxcyYRYu6N/pOQgBkG34r7fOVj0uiZuqmr3IQGkpDhVe495ULz7UsqPv+
 YgsF1O8fCxEw2IX5Jc32bmn10pSlQOnemffMjDUYZ0Fs0JRNO4XivhmXUONLCa5ZTem5faL+0uR
 TGgGJZTEZbDf0+6sttXiIG/0WEzLAichJo/4667yRFXtTm3jUUI72Olh+Fbs3SdB+INLhFWbu9o
 g3vpIHT1E1WGk45v8HIORZmpitHOeuYqmj5D9AeQ2fpt4pX257LLsg4RRiNuC4SsVzGkLDulazV
 zd49sM7vMOk5gLXA2EoXUl34n6D4n7ss1ppXNan3v6u+U5VVTrvqR2UjxHv6LYyjU3mphK9lA04
 NcU8xJQSgqRVr5FN6VFatNJ6b/cgqsBtt/erf3TIQ2aMIui9XLk09lriuCkhMFd2HljOnzEoxDd
 +pHsCU5uGsCpWN/sCt1AAUnzqS8QoXA/qOjg1VY8g1N/GBFZ2MRZU38JlL1rpRN/AEZsYAFlVf8
 gsvK7WC+2JPVnE3R1A5oUHh6Adpc3lxFepY0Ni3oBTWbgqoQI9Qg4ihCu1cktQKLsxG/npqiqVV
 46D0e4XN7nuZZww==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=K4+3jCWI c=1 sm=1 tr=0 ts=6b22a19a cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=FHF3UtaTB7HIMG0hu80A:9 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-GUID: Rt_jesWSfeY0ezIun6o9CbLqazStmiZS
X-Proofpoint-ORIG-GUID: Rt_jesWSfeY0ezIun6o9CbLqazStmiZS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX4e6+6x+6cRFm
 TQXVjFRCwBUCNbE6/F7WUAYsSiWY1nDi7oG6gG9dmku0tBulhnMZ1qjP4gbom74X+mRRQCai6pI
 B0+PViSZV/rO8mYeYuF1YmvpuE1RtPetCJgepO121RRblaqSug4b88MCiH+Cn0lDHz6x8QUy+h0
 Gn+dch/FAo5bNovP+YWguCFBomaLWmk94syGtoMlhsm5voHCqhr41FaLZYyq45AqusVXWoc5si9
 t7dppsoUoJgAWwvGK9Ed/0shq2hpeV7dbz+VS2+lJd1+FNOPBmfhK141QF8yrVXKUmnbinCMSS2
 6KHJ3YPCsNF1jMRes/V+pwdnWf95kPEv4N5LPJArDTRamJJaVFYsroknO6IysKhOfUQfxejXNrF
 Y0NPU/oh4oD7lYWi8L49IElmQAYpTk9sAv8L+iY6ER4AcDgKIH5P99/iNnpFu525IIxqMJR8IFr
 bIA4fsWINXWh3hotezw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX18abUFT1O0J0
 9oKnxVxV7itY8cl0zEfFabPF88HuNdWcIiXRds2Cy4cyhLWL433GbkjvrcJLpyrM9gSPhWYGohR
 LzUNLorey/uNd3KLvVgCIN4h0Knwmso=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 suspectscore=0 phishscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160057

The udev rules for the D-Bus daemon are installed into
$libdir/udev/rules.d/. On distributions using multiarch library paths
(Debian and derivatives), libdir is something like
lib/aarch64-linux-gnu and udev never looks there:

  $ meson setup build --prefix=/usr -Dsystemd=enabled
  $ meson introspect --installed build | tr , '\n' | grep rules
   ".../dbus/data/90-gpio.rules": "/usr/lib/aarch64-linux-gnu/udev/rules.d/90-gpio.rules"

Use the udevdir variable from udev.pc if available and fall back to
$prefix/lib/udev/rules.d/ otherwise.

Fixes: a5ab76da1e0a ("dbus: add the D-Bus daemon, command-line client and tests")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 dbus/data/meson.build |  2 +-
 meson.build           | 10 ++++++++++
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/dbus/data/meson.build b/dbus/data/meson.build
index aa162a516e57356df57360a9be8f55c382655c65..9cda510adbd4a0bbb66b15e773bb947abbebfad0 100644
--- a/dbus/data/meson.build
+++ b/dbus/data/meson.build
@@ -19,6 +19,6 @@ if systemd_enabled
     install_dir: systemd_unit_dir,
   )
   install_data('90-gpio.rules',
-    install_dir: get_option('libdir') / 'udev' / 'rules.d',
+    install_dir: udev_rules_dir,
   )
 endif
diff --git a/meson.build b/meson.build
index 0e08336a3fc42aba3d0db6c333de23c362aa77c8..dc7fbbe56389cdb00ef6832f9b4aa3781657ffbb 100644
--- a/meson.build
+++ b/meson.build
@@ -176,6 +176,16 @@ if opt_systemd.allowed()
   endif
 
   systemd_enabled = systemd_unit_dir != ''
+
+  if systemd_enabled
+    # udev never looks in multiarch library directories so don't use libdir.
+    udev_dep = dependency('udev', required: false)
+    if udev_dep.found()
+      udev_rules_dir = udev_dep.get_variable('udevdir') / 'rules.d'
+    else
+      udev_rules_dir = get_option('prefix') / 'lib' / 'udev' / 'rules.d'
+    endif
+  endif
 else
   systemd_enabled = false
 endif

-- 
2.47.3

