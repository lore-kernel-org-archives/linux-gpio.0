Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829560;
	b=n3tSPkmVWGiiYz8+pzXsfbkRGPbZqNhVresbuMnoxH/I90NaGgn3d46bU7udo+hGXIC8
	 jO2gu8a8DMV3Z6i+arlY6KtOSf6qXFtnFGjX+29WLkeVlR3fV0tAouxDaT+RduDOI2Ne5
	 6q8HzFK72GIon2wgdZLbDKNX+vPONRqxwZtsrwebNbAxvhtyv2od+hwoOs26i43LWKe6i
	 Kn90E2KO5jIfsw4ADjse2HB34Q4yoTanUqG8hA4BVoMsfN/arRoheAZKL27k6WIho/SnK
	 vj0TN4sdIHJY/V9CsQRIQJO6SA4tr4osK+HQ5Twgkc9+GK3lge9Mx3WAg7MzsmWy8bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829560;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=WsNCeWEEdap9z3FS7Pw77bZmRSK0swcafGCsUIXKfck=;
	b=k/m/GiZE5yvE0mpX2gz8YCrrDQK+es+i9dwHxFYoIKTAv59iCEySKjH9fZ2j/OPzme4F
	 J1DtXf9bQx/AqkzJfH8ZiWn1J9/UlgbSNBuuszQTFJ1XpoYUv9HnJPUYgRSn86IFTR4fC
	 XHNuYIYaRkLmH8IhZzuZ/6wn4tX7miSztR+3Ea4rX0+Z9JWx8wOUF/w5pmO47445yhYM4
	 iM2PKhdNyDeZ6Z3yxk7bloamjCRxaqowu/lIXefJJ/7b3C/1UCpRTJP89Hgi4L/CCkurC
	 nExPxsPk3uM95u+bho9+XDPxwUaJSrPDl30FaE1+nWgI2hDWg4xxHO6ErY5eGpM49yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k+Vd75C6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=azMsr0dX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B5C4606A32F
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:19:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B5C4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k+Vd75C6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=azMsr0dX
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASmlo2234455
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 15:19:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WsNCeWEEdap9z3FS7Pw77bZmRSK0swcafGCsUIXKfck=; b=k+Vd75C6xH2NKn1p
	JL90UtnG8rV7Kzr1p+t0XtsPnjgpqqCb2q0bf3FErzNBfYXcHcl2xeDk/166EwWk
	kdn/p3bD89kOXziNASMDXs/bdvJKrsLGOVeTd/RHLBwGYsCvBa44ls2UYpvGlCUQ
	/MzF77Tl1w1lSmJCsMMkZW21gQnfKFCMWRKiycHi5tUJwwxJbPzQdfeDJPZFO6Nl
	pgDMZTofWh7KEhWp6j375rcVS/PhKHpOnjpyPbdnc0T4aNX+DaZcoE5I5oG+Km7k
	TLCnZMKccLB4IYGW0isEmtdPOKzNhFiWm+zyeeGb7bMdByG1QQBiR9WBAQeIovHo
	engdpw==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtck10k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 15:19:19 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99063f4065eso148472241.3
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 07:19:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796829559; x=1797434359; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WsNCeWEEdap9z3FS7Pw77bZmRSK0swcafGCsUIXKfck=;
        b=azMsr0dXsx1nu7bODBqsztsZmidm3C7K/H262pG2o2IGDsw4hvRnnq112PX2/6Z9oR
         Y5IKntGm5+qKNcCZtEA9rqWIJPgil/FB7JTI6pgsSbm4/DG/60ZIfTalUMFx16ltx+Ik
         hD9RzDqH/oezuA7Km0/wIjRGuPWWWBm9tdYX/CwDrQ0ToeNmUwBPX5HQqaq4aNl6DOwQ
         tD4RNkZawryHDipBVHdJE4MdDxtQgpi3Gb4CkFKhcWtosx2J5mz+QvnUGXjt8wloJzWn
         slHzm2lAjtMb0V+Qb0BOnnBST4ajtocpdxleakDcovxH8o4iLjI2E0zn71KaPnk80ndm
         KnjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829559; x=1797434359;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WsNCeWEEdap9z3FS7Pw77bZmRSK0swcafGCsUIXKfck=;
        b=KzYFHsE47AOrxwP+TcX7UqAS+L09ti4RTvCIu9G6/KKt+AxeqTRYe3tPc4sZjrPTk5
         kXFA4WZ4+PeVdXyTYT/7WOown4hvCTFe2yJsVlucBz3spjD83x5Fcl48FDqNTzM73mQa
         Lf8w8WLcrNpOPR4EHvngkwTAVPmj3JebRC1YRRSHVQE4Zpf4sLBbYxFw1ZR9KKmMwy81
         nh6q5K/fFKbD4L6mZXzt952hP1B8MNkO/QY8D9HgFhI27PW0QRbLQbAoM65+PShcgX50
         l/J+uMMtCfY15hJ//FFFvXvdFJJCmyL+toZAJ3Gr72nMDRhCBqvAh0ImPMnu3fOmMkk5
         dwVw==
X-Gm-Message-State: AB4q+uHcLwkErawUEtNfgPfOF8Xo3u0cBQSgH3WCn1Aq6bxWxOaMkK2T
	pCeCitXNrBvR52g5KWQtdJhDWCwkrFdDPlQkleSpxe0CRpm+1Uk6YLE9tc4ZaLcUcT41DPVXUo2
	afMSGxfWOYTI8P+PApfBpZXVG+ryd54EesVT8gSw/Oef7zER9AocMwnD3HPAOQ+cE
X-Gm-Gg: AZFdTZd3MrNiJ29tInp3nkno8fOaZedi/+0WysrLXvH503h0PEb9/jcShOMV1oBTN65
	81Efp5zg1nYckTAVsblgPYZ/lrYm+QicmVc8goQxY8do8SQhPhqSacNEF04jwMdHUn2gYT5pZ91
	v6wDAAXZYYge42OF0A/iaOthqfYySuo6zBqOVDtoH0McDpjbn4Z5yRnVGZf/hJBXP/HW64H/buo
	/PVRZT4XEmIVQTieS9NJZSATKs/Gj0SipHHhrAhZoqVjo/6hLXXKtl8uJJpRWJbm91KbDWqu8p4
	WkEkyauO2s7jFSKPiNo3YT+4nwwSx4RO4XcGn6+8COF4GzuH0RkafJL38Bsh8dGtTHPkHN1n38N
	kTwJ0Gl3FlWnfp4lrhiNw+HkPiwjAbAkjwUp0Tk6cDzRcraCj2OTgz/9H4QMwqNsgDJ4MEH//C3
	ZsPE4Wo6jS6szXj+NSx4U976alqt9yphJXBQqhG9bMTE7mfISkGKPH1+jJBoQGjNc=
X-Received: by 2002:a05:6122:3d01:b0:5f0:452a:7a14 with SMTP id 71dfb90a1353d-5f0532f61c8mr962753e0c.9.1796829558780;
        Wed, 09 Dec 2026 07:19:18 -0800 (PST)
X-Received: by 2002:a05:6122:3d01:b0:5f0:452a:7a14 with SMTP id 71dfb90a1353d-5f0532f61c8mr962702e0c.9.1796829558289;
        Wed, 09 Dec 2026 07:19:18 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm6906328f8f.59.2026.12.09.07.19.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:19:17 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:18:40 +0100
Subject: [PATCH libgpiod 30/38] tools: tests: add a test case for gpioget
 --as-is with --bias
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
Message-Id: <20261209-gpio-tools-fixes-v1-30-e2ffe46c3fc3@oss.qualcomm.com>
References: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
In-Reply-To: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=867;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=bRwbQXmfHQUukUGYJvGl30e0RLPxizS5FqV2qPTNyhE=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGXE/v3FzGgl5O+pmEHguYZf5bJ98mTXhTgUSt
 bhHO06MXXWJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlxPwAKCRAFnS7L/zaE
 w9zvEAC3yM6ux8Jnq88J4RmcitKpHPO566AkFC6eL6ImofTkVf2ff9JL0unKSMfcM3/3oCRY6iz
 CgnfZcBoLXVh8dU3fTQeo+GyJIKJ/jVmSIJ6Pn/eTzxSr620t5dw4HXCKYcePa/ENKmlvfjfORr
 U1ltvd83tLwdshQHEkfbzMc7W798SzQG0xBRFui7uHSwLoCWS2VxjpPw+WJ3c0s/HmW4yh9ZBLn
 PyjkxeoIayDjoY5hy5Ke3bN4hseBcqk5320YyEHTmryufZnH/+rMuwJNgeSFmZSGj5ONG1oYhaX
 ZJQHouV0m2WvKXqCManTcOTL6TOjowYSPjLpbO2o2JvmF0ZNRu0Qm0O4/Efxo7Lp32GvvvyrD/H
 bDXac38ANgrJmRO3Nu4Z5HlnMSCT5AjPqGn59cYIRUVDWHEISKeY4I/Dt2em+PS12BZ8aUP1Lne
 GcEOl8XeLugYVYR1+XsldiXT/+wXep3qV/yDmks4DqKXu5DXAnGeKJHXXu7E9AfdauggNgRNaSP
 gfauS+KHfVBM1UZRc31CAJb6qmn4pF3b17mf+8IKEQgjCUXgBJms1RX1Kz9gQtD/QvcRca7k4tf
 urDsBo4XRMwtV58FY9ZQjVFW1WO66+uPEVQJx3za6eMUshs04ruho6xoo08Zw1jtogw7CbiTHRr
 AlAIxe3UzosoBfg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: MYcfTLXSdwUW_Xj6cUpo8hLfSfq3S9LL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfXwlqXuKiFWlqY
 Y/r/ct1ClH0tK5ColBKK+C0973AC5z4cqPYQkr80okx7+Dll8wvLoVYWAjUUvD/g2nWURT1WvUo
 R3oZF3RLjm2/gjfTNM/kBkusUYJx23k=
X-Proofpoint-GUID: MYcfTLXSdwUW_Xj6cUpo8hLfSfq3S9LL
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b197177 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=9fya8hugKP-Q1dXcufsA:9 a=QEXdDO2ut3YA:10 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX7WHl/bEmVFto
 ejMJiYXWtvCqQEpWxlwrS+CvWPzoh86/sVN7HxrLUSR4Xb+yCeX6VBuYGV1tHiNN9xIJu0PDqVb
 o6ieCeaESd3YJehrJyV86LUO57yF0IShb38xlZzrIUi6iZmqCmfYyIq92DpoMwo43p3mJLU177H
 HSImMaxFcFmkPO4Kgk3siP+XKK3DZ9cQ2/YWnxZ5SG1LXUhy2pfyNsuIG1XKZga37OULFGJ+QwR
 cxdMA49+I24ZV73Nyo7I9vqVIO32UOjZLjrqlFi4egYSyaSmi9B2YK/N2Q5dUKagXKxhOXhs8eK
 98mfEiShIYEnWFp4+W0yrTB8tdQi3K/IWhxD87hRPlQ6geyMgkzmViGilZgdDPXZvChK4bH4fV6
 RiAechNcnR+6fvABwhYLPsdrSyrwPGXzEQ/OngtRLwxnn6mdZdrd6MeDYixXYHx/sySnNTzRFvp
 ju25ObP/wpRdyCLdLNg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

Check that gpioget refuses to combine --as-is with --bias.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tools/gpio-tools-test.bash | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/tools/gpio-tools-test.bash b/tools/gpio-tools-test.bash
index bfefb7a0f08ab96c13f6d697ec4ab15441a5322e..5ed0af5525933812e032356501bf6a2e825045b9 100755
--- a/tools/gpio-tools-test.bash
+++ b/tools/gpio-tools-test.bash
@@ -924,6 +924,15 @@ test_gpioget_with_invalid_bias() {
 	status_is 1
 }
 
+test_gpioget_with_as_is_and_bias() {
+	gpiosim_chip sim0 num_lines=8
+
+	run_prog gpioget --as-is --bias=pull-up --chip "${GPIOSIM_CHIP_NAME[sim0]}" 0
+
+	output_regex_match ".*can't combine as-is with bias"
+	status_is 1
+}
+
 test_gpioget_with_invalid_hold_period() {
 	gpiosim_chip sim0 num_lines=8
 

-- 
2.47.3

