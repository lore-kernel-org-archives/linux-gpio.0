Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829564;
	b=viA6gKIqUPUUGzP4SapOZGkt2kZIcQSC+0iG4VsLKGqfY9Tf93RpnhQKenuI4WZInhP0
	 w6lXe3ER/FhAIw6x5/GZjBULUX+WErkfEmnBuaieXTdG/KC9ZrrXQub0uDXREjyHdYQrF
	 Nx/zJzf3hdFaxJJdLZzhuoNDJQYoUx+QW3mZ9lzP0lt0WfEh+kpjXBdTXIvYT4rALm5X/
	 fL94ZqDnV81qdZbbn0LgvNuebkAMXwoYp7iYzLE8XEUvHpVrDWqLB1Rtug8rL5nA/IUXd
	 gFxV96b8LVhFQQhk+dPrZ4bvqvyt+ObO9GRIzekR8ROlq8HF/iOf733nSXEBKhwMc3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829564;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wntK+zeeheInK+g9j9Ds4Lm085QhDbw5liFjrW6KmdI=;
	b=dbAcwNTx0K8vvwW2xyJszrcvyiwJ9uqffkM20Y2oEGQscgSd/yBiKZdVpFiAHf4GoWzG
	 wmwoEYmT8ThIHA/OP9hnvK/IqCTbnjV4DgwH3L/hbuK3Y47D7mhszPfFyHnY8RSazqKWZ
	 6JHimpR3wuN1eNb/QtmY3BwNAm4Tk8sWxJ8RMm2Wdk+nOkmrm4AMr+7P6HmWWk+n3bRbo
	 dUJP78X77ClMZlkx/eEH7juGm89akNRlnttyxBTvVhwJa8xjWu21xlOyYpRGXnzVyR7DT
	 quZMYh0vvRNhzkMAO0Ubw+IidMVK3HdGA8khLwe0OFVPob8+jELzgXQV0EwqfCWOVbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kd5wHdtn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bdA8AKyf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3A0C606A334
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:19:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3A0C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kd5wHdtn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bdA8AKyf
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9BEpwv1063623
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 15:19:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wntK+zeeheInK+g9j9Ds4Lm085QhDbw5liFjrW6KmdI=; b=kd5wHdtnpT8amMwv
	1wgD+b3rFa63rTKue039b7GWDQ7hxO4GbrE0iZ5riK5w03C/V0904EA5qJzhd4EQ
	x9m/NQQ+NmVBY0mjmNLQW5daF5lrZgmpxNrzcVLncw0fysnnqtxXDHT/qMr0DMso
	TBGWGiI0E3QW+DrOoNsNrbCU1z+cr3B2j3zGRNAGlOZnhjdTaVHJsIY8AUaNASFk
	kaVlwfTOZswuVkTxJVPa+WzEAFKUVBszichMZoyz29JOILahNOYYvtS+oVzXEIZb
	HQvZFv2CZ93C1OH19Im+u44gWy1g979Qg5b/RIcGJ8xDnqxSTKqmNnHjB+WbNL0v
	vpJdDA==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqs42m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 15:19:22 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99e0ee0db35so791368241.2
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 07:19:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796829562; x=1797434362; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wntK+zeeheInK+g9j9Ds4Lm085QhDbw5liFjrW6KmdI=;
        b=bdA8AKyfKjSXc/PB7n+qPF+JNRmgsRIB7CE36+doOlyKGceirlzx84FxkEdaMZKNVy
         QEdLek5PcURSO2aw2gt/9eHA9jlEWB0U5Uu9eHCkPA5Gzp8pMh0UtHy2wJC5NWrRp8ca
         kwluatp/5ebE3/+vOIdfe9WGYYxc+mctrVCryklKxWHaPCaGtwLyPHKNFFiXHFU//jem
         K6xliaUxuDZlv/9KJ1we/4CaGJvZxceH1H14iai6RtbNCdLEp9Xsi2mT7SH78EGQv8sB
         bpFNa5MU34WYXl7tZI0AwArZtIA9RaMP1sP2mDEAv11H0mvrNN6dbJs0A27qH55XNJBX
         DdbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829562; x=1797434362;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wntK+zeeheInK+g9j9Ds4Lm085QhDbw5liFjrW6KmdI=;
        b=AyKx+exmLkR2/gFxdieBByRO//sySR0IHvjtJPcWJDS6Dqyt7LSs0NWJj91CoR7OAz
         pDHKYPcum1N74nkzxu6P/nWMAcYFGpkcwdxhGEwW23iLLP4Y6+iN7SNZdMl5/eJr3tWC
         xtucoG1dP/Y4Pwx3lhhzVp94pyME/2dQbs8nftIywauOUjEWnxjSlV4BFjfmv5OzC5dD
         8uZDr2wC+eSf4g5SGTLpW8ZHSQPx6kpZhMoXePvV1j35KRUw2vGu+FFDjNrO7EG2Z6iv
         yu+VCj30RRHHuHg/N04iuzKNex4aOlDFYFj8iB75k3u0NjvyKEl4HbF1u9vyEuZ2IFk+
         beHQ==
X-Gm-Message-State: AB4q+uEvQcXYD6trVLysQNuGA2mmr4pVZsrJGmguD4u1DVzK9x264O1U
	wrXOCOITE4DRBdZvGySCd4IS1VjlN20Fj4Fs1KlT6L947vWv1baVl/pvLGbvHwUrSk9X6TOhi+J
	ZIiP9QXnPbZhVZhL6ndUxLWM4uKLOafQpXgDttJF39D3HljPdcA4A7qm226GAeEDS
X-Gm-Gg: AZFdTZcMzxHP+SbVXTwRmpIhUGF5nGUudXPnpr5vZe/uC6HEhr/Zr+0GZQuZzRo6gQw
	+FQ8QTiisB+Ql0JE24bB+FX0vLdLtz/nOelg4nEiNfJ42y1g230+TwBcI8G28brtpRABrxO8n4A
	SKv3qbHvs/PJX6ZbMzDoJUAXAFHxv34Y3wFTKr3LODSAqOapTDFceS3odA50UmrcOaDrQ3I2onP
	710hkdqozfdMU7+Ks7ws/n5gxTfficCWFH0XKJm5q1Q9gaxHRdRUIqmKog0DphdcEkmS1acuPmW
	I82S5tdfPgGDFkqXpp+wcKSb3MgHrPJK1NTfKlM7oTBU+05XHTqJ5DGApbObV9r9t15AtkGCV5y
	SV6AiT/a6jyJMHPAEu46c1kNk3PAXgXiyzRdUztfNrLhmAae9v2l1e7xUHZ47B2+i/bJtRbCsDt
	DxtrYONdPwn40BviQlm0GwLmgPi74JUdFRg/tHqoPZmuaNH1PR3YLzr6++vD9Orn8=
X-Received: by 2002:a05:6122:310e:b0:5ec:e237:b17a with SMTP id 71dfb90a1353d-5f0532f1822mr1152715e0c.15.1796829561961;
        Wed, 09 Dec 2026 07:19:21 -0800 (PST)
X-Received: by 2002:a05:6122:310e:b0:5ec:e237:b17a with SMTP id 71dfb90a1353d-5f0532f1822mr1152670e0c.15.1796829561544;
        Wed, 09 Dec 2026 07:19:21 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm6906328f8f.59.2026.12.09.07.19.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:19:20 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:18:42 +0100
Subject: [PATCH libgpiod 32/38] tools: gpioset: reject --interactive
 combined with --daemonize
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
Message-Id: <20261209-gpio-tools-fixes-v1-32-e2ffe46c3fc3@oss.qualcomm.com>
References: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
In-Reply-To: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1681;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=mNDCu1DYk/magaAjq06jvKrE29W8ZPHW06Qo1WPQZWk=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGXE/imwxrr0RUSvc09Q2nlQd1LlPqn6ZLJI0K
 Zhmo6vG1QCJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlxPwAKCRAFnS7L/zaE
 w3YQEACvmvpk6oT93OhVBtRt/hbqzrsIpmZr9PKCsoBcpHjuzayV5daVbVOKlxMGir7J45X0znr
 EYBZqhjnOYt+/C4E0+yGQD6hntrgZxddk8CTeI+cifn206Xb4YnT3v7AluQbORHLdUhcZndw6QC
 nXBEJEZTIlIWlRie/khBv/lBDbYC+PJXlbUGTt3iMxdQWfkdiAc5nNf0GiHMFvTJK6g9ZOOg0DZ
 yXmdwwq3CjM5zcsicuS4WHX1BHp3f6llx8jX0rJnRgjTfNCIOkKI25EnmOAFkigTBtoelHZdftD
 Bsro0TznsdWbk22+eY4dY0WscAVMbJpCa5YqR1grogPwOop7KySZFCKTwCwW6R8P3qH71csGGLX
 oUyTtUfF20xdTqixbUt6Ke/li4lx11U9Egwd3Dhj8IpRErgDhfxuNVVDJX9f/SB3YTAM40oJgem
 8uKV1MbCKlkCCk2H74M0o0przSImSpGy2nejyIItoEM0FfaVku/wuQjkNRbrtuIHSqMH9Rwdz/W
 30I56ZhFdp+bP1W2Zno3K+xSFgsTBDdwxtFUKjjheFqWJ3zWI0ZpMIZepCJdvaGHOaR0x6RXcN4
 Zq7aEX9HvQm52mdUoo2uh/V48VPq/x2QFRlKcTZh9JDhSsU4uKy4HLTOJy7vZd/B5ZO4flFCZTE
 OZyX9ns8/V7yzVw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b19717a cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=FlZEPfSjr24FgsHXBFgA:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX3KYwbBxR6KCv
 G6nE2M+DvQ3dRdAliBtXKuc6d9qmGpCMQCAHjXJy8pGk4gmFhWMxmj3WdZECn6oGU/jvbUJzy2k
 5DbF5jQLfsbfXv3LB7N4L2ba2Tv3xbQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfXy5+21P+DwAY7
 DN47XCtjWuBMIHg54Sh/u0DGblI1PllTBagksbXDYCFqArPU3yzd3T5qbu0A94Gzib1jBH/yCOF
 PnVecT6TkT5BCHQTjQ2KiV6uc3ucPOzf9DqZR9lOhnajLdz/UKmfr2gWaxhhhMfU6ZcUhkqRyyd
 RpVILPKAYIYAQdlYd5zlGjKJCsv7aV2nrRC19A2SxDLmbbPvrkrZaB1QrvgDqGoikH7hf4a90pj
 Mfad7Rd98mv14Nam31QrjvGisvGDReMSEjLt0YbuwY1Ts53KdgvN3k1JiIKVZadF0uW7LnTPLmU
 RcybAv48K8Gp8LCqkvfnvwhkT8e2ZHaa8iOkdctq0coEKwjQg7OgWy8KsRpzVHWOtq/Nb028l2e
 lIp07bbInUsJSt1D1qc2p8Pji4uiJl7s727sk0xFIoqAxcGjeRD6mqrS4FSWif8/wV0YVaj0EaR
 8htpzX502ar+4B0lOAA==
X-Proofpoint-ORIG-GUID: jGKngJWgcg4wPEM-NglZoxfjPOMr0VwO
X-Proofpoint-GUID: jGKngJWgcg4wPEM-NglZoxfjPOMr0VwO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090057

gpioset accepts --daemonize together with --interactive and keeps
stdin, stdout and stderr open when detaching in that case. The daemon
has no controlling terminal but keeps reading the commands from the
terminal it was started from, competing with the shell for the input.
The parent exits immediately, so tools waiting for gpioset to exit -
the test suite's timeout included - don't wait for the daemon, which
keeps holding the lines after its parent is gone.

Refuse this combination when parsing the options, like --interactive
with --toggle, and always detach completely when daemonizing.

Fixes: 8ffb6489286f ("tools: line name focussed rework")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tools/gpioset.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/tools/gpioset.c b/tools/gpioset.c
index d9979689df90fb18a08bbd6ca1df75e245e73adf..b9dd17a4964964e44ea24e792d7c1834fc5495f9 100644
--- a/tools/gpioset.c
+++ b/tools/gpioset.c
@@ -223,6 +223,10 @@ static int parse_config(int argc, char **argv, struct config *cfg)
 #ifdef GPIOSET_INTERACTIVE
 	if (cfg->toggles && cfg->interactive)
 		die("can't combine interactive with toggle");
+
+	/* A daemon has no controlling terminal to read the commands from. */
+	if (cfg->daemonize && cfg->interactive)
+		die("can't combine interactive with daemonize");
 #endif
 
 	return optind;
@@ -944,7 +948,7 @@ int main(int argc, char **argv)
 		print_banner(argc, lines);
 
 	if (cfg.daemonize)
-		if (daemon(0, cfg.interactive) < 0)
+		if (daemon(0, 0) < 0)
 			die_perror("unable to daemonize");
 
 	if (cfg.toggles) {

-- 
2.47.3

