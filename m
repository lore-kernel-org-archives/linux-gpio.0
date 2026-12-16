Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431698;
	b=rWJ1TAnvDbw22WCy1buvnOugA6/f40ctGUg0FKArYmEcYz6CFs3B2437rYoFpyskTB0a
	 s4xAtdJg+QXdd1o9RkYM4s+zSvYsKchhuO4E8J5d1HNyxN5vL6S/5CZtIqgAj9d2AXKG2
	 +nx/RYijg39UYwiEtYqfLIK6aqMtKQvjOYUovAdkIpAxswWo21643t8oCFh9YOq3PmgvZ
	 mCxSA14k2LHVVyFqo0L01OCtp/J5aMGbHl0NCfPm211bc5Y3WPMfMs82AFI93Nz3B/6uh
	 lf1h/XwxHYk5kzoODRNiWd1FeJNCbKoJHZVTh+39sFIA5ldpdt2t0+zNdWr2OaLrhLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431698;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rGsqCMcBtBdsOCvho2nq5vb1mWd8bhlEWc2tv8XpguQ=;
	b=0OvZiadNPVMd3d/LQ8CtEHKOKEa5kyyjVowPC2jqAhU+PbhV0tA6yWCgVSnSO15wOW5I
	 p3fq6Nw800fLOQ9RAdvmnUCfEUBg7zx+5xSOj2r6drnqudpwVxjZgnOAe9aomvWF0yYaQ
	 IFtPy/JM+kw8wS1jwp/NL0L3V22oDOWRk/JCOZLa5eddYKFpMsaROkDJJcCSq8XZRr4nV
	 9sbHBySve3cp3C6PRvdZJUIaHuLMjE7DaN/48mSTn+yrPVg5zfU0N8BTxq/MQJWyqWTWV
	 ohRufxqR+u+LnQNfnv9D3VIbxe2do9TrU1rBipMdFIJNGJssFyKzaf0BbjPPAl0Onyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wnl4pLDK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DqvMgglH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35505606A324
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 14:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35505606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wnl4pLDK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DqvMgglH
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbNnW2030869
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 14:34:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rGsqCMcBtBdsOCvho2nq5vb1mWd8bhlEWc2tv8XpguQ=; b=Wnl4pLDKGH2fe0vJ
	pfCI82bwkeVOl94WCWrqjUvrs+X15ng48CfFqSZ5PoBTz+WFgJsRNwR7go2YTHUP
	VrkKowLHbypCw1FyG/NNRMg+0W4/rICPv4lyXZrXb8YuU1FlqG3d1nZNlEoHLAyc
	WvknrP+QRURKB5FKGd3aO0cI28D3wqqdQUum/fBHJ/+t1cegelmqg4r66tvL4+mo
	jatFV8LloyHAObqNsKoVhGWaFKESjp+SXFATC+ZPFYU1MhytAJGe9D/UthQjzglJ
	jK+ISqHqPTHVNT5OBEuLr8uYFXBPUJJVcbE1PB6J9vfVBhFKBoQgoFzCKYnx52Se
	KtnN8g==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjjwmb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 14:34:57 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7db10ddf63fso344550137.1
        for <linux-gpio@vger.kernel.org>; Wed, 16 Dec 2026 06:34:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797431696; x=1798036496; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rGsqCMcBtBdsOCvho2nq5vb1mWd8bhlEWc2tv8XpguQ=;
        b=DqvMgglHqd4A28Uhed4rJR8/cV3HthbtMJPPKdjt2tKczNOB26Zevqjq83PprCpFHk
         Xt4reI+/l9ogrPx2etdxNLwwnhWfwb/UC5dxlMjAMi4qMA7hXlzL1YZw3zY0XHcutPVp
         9MboylYy8UrcEYoSVyiCLBdN575Jx/z0mK/vnbcVsRut6joZS/VVtUBKq3dNp7x4WdGx
         f+5hA62E+klxI3f/VOpV4JBxUfKdhFL4KJKNJ5E3Qbb+yDs1FUpkUSEOkOe0VjxQ55RB
         XkPZJTfIidDi3EaGpxwhbesuyjDlKm0lKJS/pxNrOu3vQ66GsCK5nMFcn7w7jWUZy0N/
         Qoxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431696; x=1798036496;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rGsqCMcBtBdsOCvho2nq5vb1mWd8bhlEWc2tv8XpguQ=;
        b=qddKnlTwDXN8+UfHkx1c5h7EkjX2JIWKHLpZlqf/zbUAwiSJpi0Ck26bhsT0reDcBY
         78kN3hj8MUoJRPpOOsm7wMmq7TSK2bPs0qkAYrOo2NUOeMxksG3kol6grDX6aniENoYW
         UcaHfCJndkdIgKc8n7JSK9MGhGNqdke8EJ/geoRoTIiNU3jR3SXWt9b58xqIf0f1Fxvk
         J51KP4+gvz7BOhQHXCS7GyySGj09NwVA5wtnVDB+ky5O7xopxoKgFBlqObf1Pvi3W0m+
         NkkZeIHfLCq56jyoeT+dAd4pBVpzn+41U3kijgs7PVP4LjJ2Un5CKndHybNKwMD2zRLL
         KETA==
X-Gm-Message-State: AB4q+uGw/PkftihZAEu5L2cd6AQMDvmmY2GBCFA3ZegJ0WEkm5d7hpph
	UiMJwgyMgjolvK1Ifakv3h62m/pQxLdDtovO5Uw8bWqC3+2qyVGBUm9fUW2XaQqJECpSxtCMUzI
	AMVcku5Ry7HP4iU9qT1+e6lhz0qhSPqzpqmhsOn2RmWxj+RC3/r7EBLkj5OK5kFpc
X-Gm-Gg: AZFdTZdfGI73+dYXyth/7rwIJZEm7NfvJuA4QvyaYK3kcLCn/W0pr2QygNhatwBw7SV
	2SkMBJd2qYTaJTDGCGOU9UT/jn4rfknvUfSsrq7Rdj6qS4Vp1JsCYsq/0wLgsmJiROnK1tB7Tms
	ltGiBc+e3DUe3vNmwf8jgy9glRR3taPNlovy7Zc3yrLHDMYttAE48V2/I5tBf5XjIDwFXXtlis+
	PK3GPwXvbdY3R5FTfQ2i75smSeu4q7K2n+6KQPWLIurcy7sZJBPv+upEPZeWIZl2hRff87vwrSH
	brW/gstgI0hzcTvRADLCQUAcHnQbYAzfs1rGlS59iugA1B9P94pX4pI2WWOuUEE/6xvDJcTiHpI
	5r94Dwh4i49qyC+gCs/w5DnJEYJgP/aR8trvIt7xuIRay0WtQuLEl5M58ItmZhWPNdL3BHckYWJ
	uC7gqkNhkUthfl0qBvOZn8uKtSSkcibbP3rDjfJRyo9OJdCThSnPvkDpjJ74XNVBXxZYEse+6wF
	g==
X-Received: by 2002:a05:6102:c01:b0:7cf:61e7:e789 with SMTP id ada2fe7eead31-7dbd25c93b3mr800916137.24.1797431696403;
        Wed, 16 Dec 2026 06:34:56 -0800 (PST)
X-Received: by 2002:a05:6102:c01:b0:7cf:61e7:e789 with SMTP id ada2fe7eead31-7dbd25c93b3mr800906137.24.1797431695967;
        Wed, 16 Dec 2026 06:34:55 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f2722sm5794710f8f.50.2026.12.16.06.34.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:34:55 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:34:43 +0100
Subject: [PATCH libgpiod 03/10] build: make Rust bindings depend on the
 test suite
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
Message-Id: <20261216-build-opts-fixes-v1-3-855d88809c14@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1498;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=kTJyXd3FpZYAjp6HJhaM4WcZxHCnn1wftlk1aylfQpM=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIqGGRefg9znRvVo0jrfuNVdoBlAOVYKy6m1M4
 XvbxtG++T6JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayKhhgAKCRAFnS7L/zaE
 w1R/D/42D/KsStguxs3LA/XH3iqrn/ZHJcfZepZ08RZGGpc99U8ET5ORxhih6mCd019oIzzMfHq
 ETely6iAL0s1xwmBs8piDsIA7SkVuLux/TJ61nXD0iBlB4XnGpWsiXnoRtl/AGjcyIrJT7+4M0/
 ggv6F8YAo0opkeHAFDIJzbkc1hjVVfbLU/HkF3bZ/+ypUbfV+K6kucd88s02Afz4oZev5s6fYCg
 IXog1zMt5RX2scuV1nEYNXBTh8ZMppizpN+gfflKbTluqa8/Q1m695A7DTGGUejobRBOAhcTPkp
 56GbyxvjSzK6+/6WGb6kxn+aUDM44kkuTmwDRirjRm4a3X1ftPU/VoDIVFXfd8kjd61VqMSWNTI
 qj3HuCnxisU4hGzkawiGvbexGpOvWD/OQpYh7wBU//wNjvzXihTA6tl6d4pyXIcZcX/IGzCjM4O
 7ZQbni3CM1IFt1UrrJQtjp9fSJYodgJVz/5n3mVIN93UFKDWboTSRG24MA/y8Q4PebtC3M8j8P2
 u24c/rOpLnvKuNjcp1d4K6keRFLQDX3hkiCCIr50Bk9qFTuLtXNOlxaY8++LHAVs+zu2GkFQdsp
 zwMzbvMoMkI5/ZlDJwFDCUhR3AkTMy8tHrKrw/+ezIGzpVouEm+D68YowZfuRDW0JGiEqnUrRoh
 9N57XeUF98yhE/g==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: K2-KWiVcNY5eow0lu_Mi0n4XvUro8dg5
X-Proofpoint-ORIG-GUID: K2-KWiVcNY5eow0lu_Mi0n4XvUro8dg5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfXzT/Peb1bmIKt
 RKO2r36pWGFBxcyywj/H7y5kteM+tdFqMjd3PP5ka+r2s+39A6C6Wxw1jXlnsAXaXOmaa7hnRu/
 AnlllUucsNXWLhB7kzoeFriOLVPOEKk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX0+oZw7/ewTNP
 gulm9C+z3I822i1gk68x4FuTjQsF28AOIMmzPqCLZP4V6oj3fqx+LFQQnbpthQuAe7jqzhwYTrI
 6HJvhtwptw8iSE9Tdy2IESOv3iruvPCMZSXfhE7qa/zjMhemhRsJQi7lYtIWniGz3+ELnce2aQC
 uHp3zP0bI7X67K1VruLIjRmuer3vt7iWnOAVpK9OWjn5mBEz+UoNo/CYq6cunmRIqVtATO4zm9V
 GrI77sBH3nvXT6qQo1ZMGG6gikBioEViKvBaLXttw+MARNHAQlaCnmB/VbaEwmQJLQrl6VoL/em
 K9aSSZ117VfrBOSV0Mu5ZrrTzu5x6NHt5eUf34QiRXy6DSSaNWXJtXDhaS+uCY4F6QR7tMqAyA1
 mJQFBJldttBt4FBr4UiXXX/F5KWxXE5m7mSBclxua+QQxFOHl5TKIGiX1v2g8Fy84lGvc/MvwUF
 g/rZUGEqtUlfMUZWGtw==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b22a191 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=T8Atp5iixcMzgcoy748A:9 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160057

The Rust workspace contains the gpiosim-sys crate which links against
libgpiosim and bindings/rust/meson.build passes the location of its
static archive to cargo. libgpiosim is only built as part of the test
suite though so enabling Rust bindings without the tests breaks the
configuration step:

  $ meson setup build -Dbindings-rust=enabled -Dtests=disabled
  bindings/rust/meson.build:6:47: ERROR: Unknown variable "libgpiosim_static".

The same happens with the default -Dtests=auto if any of the test
dependencies is missing.

Make the bindings-rust feature require the tests to be enabled: an
explicit -Dbindings-rust=enabled fails with a meaningful message and
'auto' gets disabled.

Fixes: 97bab4cc87dd ("build: replace autotools with meson & ninja")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 meson.build | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/meson.build b/meson.build
index daadafc04e9173d195045ea1b20b5d9d45207ee0..08bb723ae2ca32437f1c4e3a4a5b4e11f7d4167b 100644
--- a/meson.build
+++ b/meson.build
@@ -183,6 +183,10 @@ else
   systemd_enabled = false
 endif
 
+# The rust workspace contains gpiosim-sys which links against libgpiosim.
+opt_bindings_rust = opt_bindings_rust.require(tests_enabled,
+  error_message: 'Rust bindings require libgpiosim which is only built with tests')
+
 if opt_bindings_rust.allowed()
   cargo = find_program('cargo', required: opt_bindings_rust)
 

-- 
2.47.3

