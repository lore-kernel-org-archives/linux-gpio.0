Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829587;
	b=fYY5s7xAvsDDx/WXAGCYM63rh8uPajWgQ0rDqHE8SMgjiTE1Cq6BmNOBSPGcdUh8Zj3v
	 CD7gxs0b/vmakEDFi2WFBKHQ/q10jYGOkbijqm1iNnQ1qYYvVwJVLCmfrmDtLBmLCHix0
	 rDE5CU57SgLdDDRl3I8zMT0Zre5w7HBRpeQys9nXx02uUNJlI3t1h1be4ui43sNvWVtfO
	 6+eTKf3n/u99eU/Tb1Ae8R/03tkZQ/7F+Hvd67S+pTKrGVL3ou6+kkahaAJQx3RimBCs/
	 jWojqq5Hrdr4ag03WogQwOPrGx7eka+6NXAanfYpfG/cV9VlnwUCtSu0QhAzeex3ONg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829587;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=M3jEJUwZIBwN6jgNb8xTPdUY+sQQ9FRaiCjzXno9Q/Q=;
	b=Edf+k7fzqAydyoMRE400EBaVQNVAA7HR8OaSQumMfUfc2uAg3iYRe7FtCCLk6HcZZoih
	 aJkEE6R4bLlIYbjsQYk91yGIBVUXzHF1nlKLLXAWjVg/tjyW8d3I9kh9GAsdU7//29lu1
	 KnePZSGSvsaeLa5uoMjcHf0TeNaTA/H18J49FKkxwchnxyp54efQIQWEOl0bBQxa+E3Ra
	 v87SrrcyXmplwfTx1eDkqOFubjVFu5BdLwd7/gBKjafmR6ILkDQe0kGZpEt5NPXEb34eP
	 I929QmQ88hxJw33kchkUPvj31/BRG/En1yu7rvx7TVJbeV1IUyjh9GfG0b+EPXzjUSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MpRBZgQ5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mgf2hdIz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C2A1606A31D
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:19:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C2A1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MpRBZgQ5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mgf2hdIz
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EdpA31658505
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 15:19:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	M3jEJUwZIBwN6jgNb8xTPdUY+sQQ9FRaiCjzXno9Q/Q=; b=MpRBZgQ5Rn0l2VZG
	xsO+eMvyEsgne2Fq0P+NU/OyT9Fn5Fb0I2RzOqi5GeKmq3tHIolIn3XPpxFxL2Az
	Dhlz8DGkJegZnNxC/ncOAF+wo4AO3rBivF5H9d1C6plv+u2G3wZdffggJxDfVy/e
	ZqSYAspSoBC2yOJGuokGopobF9x00mWQu1k12dMpONjDIDFJ8jmqLLAGC23LqZYK
	bsXYSQyoCrx/KYzgvfc1NUWWe8G+C6XPpwWQUS7Kcse33ZHq2QR/hzTilMykQy6c
	5xoWeg07H2sn2ujnAAAZAMClMvk+HD/N0japRkrCn2Aq3DXRSy3CJ3uI6+h7I1uy
	EKWdCw==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xv86ue-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 15:19:45 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f03d4c196aso1790750e0c.1
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 07:19:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796829565; x=1797434365; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M3jEJUwZIBwN6jgNb8xTPdUY+sQQ9FRaiCjzXno9Q/Q=;
        b=Mgf2hdIzFRac2hE2GNzFedFQBHYOm+d74wWlZ9FvgzRqUHSB6m+lnIEaCFykO34bIA
         PPu0oSBk7crGuowHZstWyQGcipSIF2b0qjpT6qte5rUu4UmPsHA7sdES9WhB0p+iCA5o
         Q9jwvD7H9sSVWDWFZG2FWSFar8VEbxtK5hxeF6oTJoKN+o37De9EzILudxNoCsbbouMB
         MfVq7bNuF7K6aP6ocAzg5Y6yXxZA5qqPaS0MJYT6IfS2pjlQrPZYguZ4mQbb51ciWs52
         mqKYXk5naUkYfs2lS8/lxxfZorH9Fqx+z5nkj+fp9enLf9G6xOFkeF3Tfw36mgyfSnXJ
         Q6nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829565; x=1797434365;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M3jEJUwZIBwN6jgNb8xTPdUY+sQQ9FRaiCjzXno9Q/Q=;
        b=UzXntOVr5IS78GEgyCXaA59rQuHZfxKoyt7vFE34Wc9M4/9CHE/+Ia6Yq89aHu1iKS
         gWa+BxKScAXHxmTG0aR0KF3BMQWlMdXd+A9LSW1nktkI65r5kR7r86CvKgZU5swNvgXw
         TSqPPH1qcX3wGmCWXmhCKXBwomUeoWYU9TPpAsEijWzFJ4/c+PnwT5/TzoktYzrQKg1Z
         v25DaFm6+iqBEjh2YLYvBMYzF7XT2/4ZHIGJNrLYHkZBNKaBWjxCATp61x68Rez5womE
         IURc7+Cy3PedLClC3yoxdVn8Wm5MpPAc/+DNSagqP3cAv8melf9BqvitpNXHV3hAw/to
         2xbA==
X-Gm-Message-State: AB4q+uF6KZlFhKwYkT92ER59VTi9Cm5IkDnO2FWTFUdjhOmhnbQs3PE+
	40+BcejHqwHaGMQ23tZb2YDivBrl/fgvaip6XjiHBiTkYNYauQqDuQA7AKLMkQIMht7yc4SOscE
	aFnt6mB2NBd6PpXuxXMiAoB6/7i+kWYIYwCxZzcTbjMPQ8xR/5GSiXkZb27PVcssn
X-Gm-Gg: AZFdTZdSCsatQfivncX3ai27q8V+QARCCv4QxhxOq43Lvpq0v4ThK4q7vW+A+VIS0VZ
	fqFa4f95fxG0xXgatNkrGZc/+W0isBq87KT4rP3vs5KVJu/m1J2gUFesUA/uxD92RRYieHKCSEr
	fds8fm3PjtQUfBVrtpYogJfRaBGhwx9NE45C5NF2olTcr/vsF6F5W/puOiZxuVSVMIxVwTUKeZq
	gd7xX9fe946UeqDa6GEDwf0uib7wNiIXz+unPSpmf6a+Yy4dIJhAzvw5eAf39IcpnRxFz05I1BI
	3qvzszUOevrSaT6+a6bJIwwYuh7IVv6u6eUeBR0Q1uTwZqDPM5QrlPVm3RfV+tFUHzbbqQjXw99
	XOnzzMCRfhrCtXGBN58EBNV95SXRVA5wWqDegqvt/nwkAnQ/XznyEP/5ZBgxky1CFXI1ddhhzaA
	uCUdkKSR1QA+A7ESmARZIciq+n6bNZyS1jmcMKAh4B1sYnVSwu/D/tYNDR1vcPREc=
X-Received: by 2002:a05:6122:510b:10b0:5ec:d9c6:73b2 with SMTP id 71dfb90a1353d-5f047c7eeb1mr2412435e0c.7.1796829563834;
        Wed, 09 Dec 2026 07:19:23 -0800 (PST)
X-Received: by 2002:a05:6122:510b:10b0:5ec:d9c6:73b2 with SMTP id 71dfb90a1353d-5f047c7eeb1mr2412400e0c.7.1796829563380;
        Wed, 09 Dec 2026 07:19:23 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm6906328f8f.59.2026.12.09.07.19.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:19:22 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:18:43 +0100
Subject: [PATCH libgpiod 33/38] tools: tests: add a test case for gpioset
 --interactive --daemonize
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
Message-Id: <20261209-gpio-tools-fixes-v1-33-e2ffe46c3fc3@oss.qualcomm.com>
References: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
In-Reply-To: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=947;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=OImmn6tUzkkl+c2ubEv1EEKfs/uYp8D7JhcZpMxkXGU=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGXE/OwR1NSpCLKnM8xD9arP6aApMk+A2OViAW
 iVKGNkfrb6JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlxPwAKCRAFnS7L/zaE
 w/M8EACvj2ts/eTQayZBRITxZ4cY3IibI6RfTkEi3X9MCazOKQrCMpbM006Y173Il5UvhnzmmB9
 tKTs4Z6tflaGX/4lj5UIY3uQbOhWnL+QY0KcOjrCGUooChpbA9pd68dtokJb0+01WtT/Rbwoh0h
 KQZLIXtfOvUUivZ4LZ7GRIhsMsJt4bjlx28Ik1fWUHIINr06nrfEoymaEf6Lec8p1sKUkEmNIl2
 FzSadlyISi0H+y6fU4YALMvhwuBhI8VvRfwPTDNbwxhv6/Lxpp8ya2d5+vgJ5c1VTr4W0wAyjK8
 3TwhN9OvnptXabH1zfBQdmO4WWL3bAdcdyUHygvKkp/OgJl1i06nAeXmwAPOehv1KIMIghWIzjL
 T4QSw5JVy3AJWUdR+56yxLzr3H68TU29Q1z3kmcoTMopZaVXuSCc7oB4CPLgfq/JNhNfqrhumef
 +Zl5F6bLwev5+qDqiJzjBsS+f/PLj8xrVzpEJmfY74vANaVVDN2OtFqb4CGZMsn19T3oOI1PwPo
 ztKlcDEWrp4SZ3l+W+BafmAErx5PGz1EyHclAIC2autOp36KnLRmIUbuAMNa7QPQ26h58Fu/W2w
 lS6nQxGd8Ug2ic3heFsR1pp7ZUlztIvXa3kI7Xfw1LMfKLlwGCw69H0xMhs8LREtkXEiKYOUzel
 t+aPZZ3BrmA3tKQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfXzWkYllVMIZEg
 z+z9oHyOoZnsNU7fsfX7sg6XXuHE8eM3tmHV5b1gLE6uAK2CgdBfNl50fZ6al0Ld01VnHv8n20b
 C1NX7szolCfY/XoDhrrUJ80+BxTDXM8=
X-Proofpoint-ORIG-GUID: 2lFN-174DRfkTA7bRTjMIvVWpikss4xj
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b197191 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=Dds_To4x1MgizSFsT-YA:9 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-GUID: 2lFN-174DRfkTA7bRTjMIvVWpikss4xj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX3p3LIRkgO7St
 pVEEeVLM70jg1oVThUDiHVyzG6F2kfep9qiAAVOVGHHfKiHgm6lre8go3My+PNLJI1E3Uq+sZ/L
 wvVTtGCpbY4IgVHA4/SFslqJ3SoOMY+1t6m9MxlZ9tjbeY7JxFcaXdnoDw2/LQbsxhCXNDTrjEi
 te8kUl3T52zo0bNnsnq4rVftrvE828ks+QXur6ZB1kKrBiui7Vq84EayjSR3tja7fPexjpgqA9z
 4w3z7WgRfBtl8rG36r9L8FSA9vHKovRqBwhY0SuFnP0wvZ2sFfQGfJWeaCUl4YqR6ERWCcaybws
 wDrVE9nSuASpJsm50h3QrKjlb/oQUnC8qhokGrijH1cv9puMU4z8LvuH+mOXzgI6jeIOOt4/On4
 MuRmPcngZwFysJvFYicaycbctFW39YipezKeA+VlXYsxGroRo58NnqwBvoMZlvbJu4TcfH7HrI+
 6mIIDweCbXB2sappmsw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

Check that gpioset refuses to combine --interactive with --daemonize.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tools/gpio-tools-test.bash | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/tools/gpio-tools-test.bash b/tools/gpio-tools-test.bash
index a6c72afddb842d5e847863491a235bba13f88ae7..d41a9d6ae8f624d955ec92be669fec3f11466834 100755
--- a/tools/gpio-tools-test.bash
+++ b/tools/gpio-tools-test.bash
@@ -1801,6 +1801,17 @@ test_gpioset_with_interactive_and_toggle() {
 	status_is 1
 }
 
+test_gpioset_with_interactive_and_daemonize() {
+	gpiosim_chip sim0 num_lines=8
+
+	local sim0=${GPIOSIM_CHIP_NAME[sim0]}
+
+	run_prog gpioset --interactive --daemonize --chip "$sim0" 0=1
+
+	output_regex_match ".*can't combine interactive with daemonize"
+	status_is 1
+}
+
 test_gpioset_with_nonexistent_line() {
 	run_prog gpioset nonexistent-line=0
 

-- 
2.47.3

