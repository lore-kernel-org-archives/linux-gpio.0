Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431700;
	b=dDTtWEEBWAzz8miCJI7Jkib2xQvejcTvAXfWQRDasYK8lKakvjPifFYdnUtpxZHPUMAy
	 5qqD/j/KPW4q78WiWK6tH1cfOVC84OYytl+Q7GHmFy9ySeD+RKc9WP7ADogCqLTJfqWGB
	 QVlETCl2IGiM/qAwv3/LQDCYHEn1LYFS9HouT8sMu7woUZ+HethAzMZxHEp75zc9fY4J1
	 KIhcW3zkNNPIPsC3wRuJ+0sKqUTzMBRhTzNiIwMy1UFHx0+fSJYaqcJItntBtjrRG6+2i
	 /5UpNLX2S59B0+qDGRsK3XWwk4BgZ8ZSSHwHtRqm7wWq8+ikKf5V7pR01oW/lj8iqcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431700;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=mu3HSpi08X7TFdNIH5ecV6jNZAE3AsBoFxtfEaRZup0=;
	b=LEwLgCpWhomz9xbTNUb0Uc1GxTB10LfCuf/dqYDVhebep0T0LY7WfEt9+p0yroT337uc
	 zJyx445aF0mckslva1F0vs8jq6EaacYnx+UL2d3fgr0N8yfYzZujEiCclGyjPCL2xssfY
	 gJD9ghonlRuFTWgIc2AS0eF/xJCYjOr3L2Ga/XTueSeamlgSS8xrMwwBdnQxPbMo8AXl6
	 n1fdFZtBN476T18Sp3/1+QMIbhSyT3RbiRt4rDtSd4ffZjWthIreYIrb1tQRa0Li1j4af
	 qL25M1CEGIWMhX+USmr914x4i7jFdJizQmJ69YRa7ASaOYbIZX/I6CC9qz6OgEPtTwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BsMoJVCR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U1rPQg51;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4364B606A322
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 14:35:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4364B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BsMoJVCR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U1rPQg51
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbORX2030893
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 14:34:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mu3HSpi08X7TFdNIH5ecV6jNZAE3AsBoFxtfEaRZup0=; b=BsMoJVCRXz946Z7x
	j8jUJ9nCm5SuyH0PJ1OH6IPQuhW5snGZ1R5eK0La9OVWGXco9q7i3i6kAqTIYAQ6
	SgNUpYevCCn2fIO1vW+sB02qUPRT8G8dixFYaekvL4ocnxLy5JiU1fHWgVxqEjXm
	fgVpqUAGEW6yfiXfGSwq0TP9nIGaO7l6F+72qLJasDLNUrV3PY4FD3OwL+IkDJ1I
	/yaTHGewXsu+m/Knekpin+45MdF30CbxZ6AJwtSQlx/zJR0Oj4LUUx5W4lIMniG4
	DZguOC8qDCfQxZSU4p4KSQPGh4g6TvSZtrJ+CPfDjwOVi4v0y+nJXpVIoVUuEoDw
	sURq6g==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjjwmh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 14:34:59 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2deae0bbcso340799137.3
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 06:34:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797431698; x=1798036498; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mu3HSpi08X7TFdNIH5ecV6jNZAE3AsBoFxtfEaRZup0=;
        b=U1rPQg51U+3sRuIeXlBpOI4+mTQR4tFppm9Zq03aR5IkdR4xhZKN9YA5Gs+yFVGVZH
         FZYoZpk5qhYiU1xLeuLJyveVyH7BDteQ8l/8LLe3RDPaIeOmsLcYmlw4eUA3BSMJjJ7V
         b7DtLabYiWB9FYyQpv2ztFT+2sFM0yVigTCPVQPAvIQDtKLVCr5PiVVIKuxv2uSG6xvE
         GjrmTtZkM/VXP+w2A/NPyWB+cBYhZP9x37gpbLYIYc9CdWStUH2k8H6VpEHDurKm9QK+
         SkSc91+qpQceV3M8yesM2qZO0SxUzZeUN5dh1NfELVszVBuo7lm9bIQIBNhfuwyRcjxV
         oAtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431698; x=1798036498;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mu3HSpi08X7TFdNIH5ecV6jNZAE3AsBoFxtfEaRZup0=;
        b=LJhG4PoTPCAn46oTPfBsu34NiyG20uQfZaeSqNzIL1DWSEq3RXV0rx/MAYtmsaWbRG
         5RMK4owwwKAFu17qFnYr4jwFlQf/1lnw00rn+rq+GRIRg2hMlUEO9x7g07aBzEyeZYDz
         +666PArnhTPcP2/CQithSMb+rBEPihtt1MV98nfkHjurSaXXjXK8BBY/FGU9cUp1Oglu
         cfAuN3odVOtwDZW9WyKU10kQ+Y8E2wKdq90+TB2G1I5qRKkUuw9KQxg/shhhp0m5EXdH
         SN746pogPG6S4JIMPbQ5N1412r53rKKaC+BRj9TCmcoj/ZdhHpoNBOxSyy6Zsyp4can6
         UfmA==
X-Gm-Message-State: AB4q+uHC225PLijBCPHfSBED7lS0aQXDdkEqwHaIxaaGSvbAqlj1ffsz
	kwS01UKPtZntBZdumlcob+T/seS3tMpIdrz4YPE0pzp7aZdANGZju7r+YrGZIN6Sy5AA6jJG5bj
	JPDt1IphWObz3BHPvCDs16BIIaZYwgag0y1woYFF5sU/FqCME/6qSO0odwyJhhBhk
X-Gm-Gg: AZFdTZcTVU1KGOlpnm9Kda00Kq7+AKr49kuePLlmaMS7XiJHHy0OlTYaOtFrmlNvrZc
	rpyOtgYaNeefRA7N5uqYOIhRkDvJz2huiGhaFKx1Ck+hq42e+SKSRBfN5mP3U2Rj+PS5w0i52XR
	CLew7QYMwFGNYXEjyANXlKS4vlE5QAl1rtHWd7Wj4vasQDRIFArafsqfD0Z9t/jJaIW2UUVsw5R
	Aj655DoHirhFLOqEnpgy2MZUJ1BmsxnIdGdvlqu0brpxBWBiNOdDHteaohuslbLJKa4mSdBZjKl
	7Db7y/k4ow0wmfFV9fAsV0pXYZhyFGSmDm6Hd+PNdiXY254VHDhrK+WbJHt8hfR8UWl24Xw1GQl
	962A7FoMk8sg9jcmqKHSnYvhDAHfweRwhf9FNFjVf13btyMURQjSFAHVVfX/KsUceZa1USse7wg
	QXNNk59smHtMSXHsq/H//0Ln95mBl+j+16GqTCFCabE1PBDP/+37aduLGNo8NTYGsqDBRO7iBUV
	A==
X-Received: by 2002:a67:e218:0:b0:7db:b8f0:ea80 with SMTP id ada2fe7eead31-7dbd03024f2mr1021930137.25.1797431698152;
        Wed, 16 Dec 2026 06:34:58 -0800 (PST)
X-Received: by 2002:a67:e218:0:b0:7db:b8f0:ea80 with SMTP id ada2fe7eead31-7dbd03024f2mr1021917137.25.1797431697630;
        Wed, 16 Dec 2026 06:34:57 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f2722sm5794710f8f.50.2026.12.16.06.34.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:34:56 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:34:44 +0100
Subject: [PATCH libgpiod 04/10] build: don't require a C++ compiler with
 -Dbindings-cxx=auto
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
Message-Id: <20261216-build-opts-fixes-v1-4-855d88809c14@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2512;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=GDCNxOaVZVoiEBH4I0Ifjh1E8k5VO6cHM41u6aDvqOg=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIqGGNjAaIwJy/BdbPYYHIwYlEgda1xJiwj+pZ
 Te9rNna+8WJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayKhhgAKCRAFnS7L/zaE
 w12gEACpEdeBKiBgpwnmMQ7bwXaoMzPpgNH3s9Q0yIJGXtpf+cfdpB+eKqn8xvJmTa1pNKCAItC
 6+2/xS4FakhLJhY7Fe1C0dwpZMraSVMtDEavxE97cRrQPRAEG4GDrVM1hDQ9oW8ffH3Q0NtEAMi
 LecbTaXTbnKYto6Dy32LJLTkeWT1f4Mo+8DIbsEhhatBiv7G3w1m0+TavTdGOQIkpthiTyoJGUs
 /JBBR3ohv/ZR8HfKCBkBRnDWOIajuwqKMT5SJO3xBI0K4LHAojmTsQTm+KvnxvE98VlLghfJI4T
 58YoRm3qiYwPtsSKeqtiDZJD5IjbGZ8XHKRw4xFgRhEKv2jfQkS9qYCGChzqt6SL4OKD7SBG6LF
 6vPSNxiznoA8lC9IXXqoSM6MfDsLhE8BdcMpW7plunOaUXL1krPeuv52CUvSEnUA8e0F7HMGfzE
 fXJHwPcgWU1Hn0oz6EnH0r/ihtwu9ImBktYCeIesdYzqFPpuWMYM+/luG6D+ehPh+EmYQ7J24HW
 yzZqNvYcR9tDMKZBu95uEbr5528wyNruDTkAep8/AQswKONETuBqCH8/7RhvRUbf6fV6hXN69HF
 XIkNYsxGyvg/K981nql9Cg5zDiQWH77COdMdJW+c4GmtPpZYfSeFQsN2kBjczckQcZSZCXKugHi
 5bSz/iwsLt1Sh1g==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: _cbcpBhMGai7sItHZjh-ZHw5L1MSvg8j
X-Proofpoint-ORIG-GUID: _cbcpBhMGai7sItHZjh-ZHw5L1MSvg8j
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX+E1k/uBHo6Gi
 Loy8jRLoTKv0SKk8rCSWHcCZqlVkWXrn2F+mnr4cv4kkipoRTXggm3fMHGaaBVLMnejNN+k5JD2
 H8vRtLROzmAciSATQ1woWJFfb6kmEgk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX2AftlXRzh23c
 bWxaRKzR1eQ6tkXsoIYKBo7r6IpXvEK7Tk89JxdTHOv8MfFfm+WYUHkYQVST/xWDyamr0r/jVzh
 WGMqwpSc0vfw77h22IYXMvPm6jdbO84qYI9+rvT31V9tT+BTTPfn/gcrtEpkSOXoXaS06CLb4Jd
 bVjXZrEh8c+aqDLcy2jPvUryo7cER4dLOCeQpxm59eqdJHl9ov9xKqVkRhPoLfBtlQlVnsFgDjn
 /BhpWLEur8dfUG4VNVtiB7apohvGuyA/523laZlxUfacYqwpaHHH49uONKrCwZWropKer+RaVOy
 n5YHE2VCtsVPGpA/nHhDbZozVnvZVOYKpGA5OYSRz94VJ5QjhfWSMQ8KrhNFx5MpZdU5vfWvGHW
 JGbmvmOxxoa0ofSD7WXEQCRqzJnhKoMD6Xk1D6YHFgLNTy9IEb5n1Xs2YIL7agV+hkb/AhOiDho
 1FxJDQauPLnNHUVIfHA==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b22a193 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=FrMhJ-SSHhib7fbxSwcA:9 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160057

The C++ language is added whenever the bindings-cxx feature is allowed
but add_languages() is called with the default required: true. The
default value of the option is 'auto', so on a system without a C++
compiler the configuration fails unless the user explicitly disables
the C++ bindings:

  $ CXX=/nonexistent meson setup build
  meson.build:61:2: ERROR: Unknown compiler(s): [['/nonexistent']]

Pass the feature to add_languages() and use its return value to decide
whether to build the C++ bindings and their tests and what to report
in the summary.

Fixes: 4946370d06d5 ("build: do not require a C++ compiler if it is not needed")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 bindings/meson.build |  2 +-
 meson.build          | 10 ++++++----
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/bindings/meson.build b/bindings/meson.build
index a278143a73a2f2dbb7ef354312d7734f5f27b0a7..0d8768cfc98dc651286ad0721b35bed18ec0c43b 100644
--- a/bindings/meson.build
+++ b/bindings/meson.build
@@ -1,7 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0-or-later
 # SPDX-FileCopyrightText: 2026 Qualcomm Technologies, Inc. and/or its subsidiaries
 
-if opt_bindings_cxx.allowed()
+if cxx_enabled
   subdir('cxx')
 endif
 
diff --git a/meson.build b/meson.build
index 08bb723ae2ca32437f1c4e3a4a5b4e11f7d4167b..f604584c0d49b44ee83f5a0e035c18f13a0944ac 100644
--- a/meson.build
+++ b/meson.build
@@ -58,7 +58,9 @@ opt_introspection       = get_option('introspection')
 opt_systemd             = get_option('systemd')
 
 if opt_bindings_cxx.allowed()
-  add_languages('cpp', native: false)
+  cxx_enabled = add_languages('cpp', native: false, required: opt_bindings_cxx)
+else
+  cxx_enabled = false
 endif
 
 if get_option('profiling')
@@ -112,7 +114,7 @@ else
   tests_enabled = false
 endif
 
-if opt_bindings_cxx.allowed() and tests_enabled
+if cxx_enabled and tests_enabled
   catch2_test_dep = dependency('catch2-with-main', version: '>= 3.0', required: false)
   cxx_tests_enabled = catch2_test_dep.found()
   if not cxx_tests_enabled
@@ -327,8 +329,8 @@ summary({
   'D-Bus'                 : dbus_enabled,
 }, section: 'Components', bool_yn: true)
 
-bindings_summary = {'C++' : opt_bindings_cxx.allowed()}
-if opt_bindings_cxx.allowed()
+bindings_summary = {'C++' : cxx_enabled}
+if cxx_enabled
   bindings_summary += {'C++ tests' : cxx_tests_enabled}
 endif
 bindings_summary += {

-- 
2.47.3

