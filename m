Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829531;
	b=mwGLn86NgXXkRbLlOXes0+e1abM0KapmcBBeZNo9MsQcmbUHtnDfA8R9iwhpXEHII0NQ
	 +7mXS6LJ7uk61Jsm3IQGwenFNTwSiaO/XAZj+PTf2riVit7rVtCofCr8gtm5gI2ixSMaN
	 sqjTDpnMx5lLbY0GyL3lvxL2lepuDuWcui3Jo0sFW5/tMbA7e8Xn335B5EW3e07HWS+Ge
	 D+KQGIFnclS/9xjox7Xuo8M3Zxp73hkMTArip04sCEIJxBfxu1fDW9ZgOTBQujg0MWEHg
	 GRyL+RQRUTa++enGyHbmbkJllLbVpg6jnG6nQCHHBbxa51BDpAIBpCW+a+RJ/VO4XpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829531;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6feNYxH3TwZJTVzXfcrrnbrrj83ILDb7Xv45FPtKPG4=;
	b=2uwXrTGbjppGAYoEpWlvvja4BQLzmSp2L6+E34kXiHDwQt2EWIJImcRkq+BbJ2jHa0bV
	 +SeMyoWl5ue7JTGM9cxJ3Gi5jznG1TJu77sz7ggneWtI9H4SVfEm/A4nn3P8+dv9UpVp4
	 Eya4+rIcyuZK+mY8NLwTK9jmNspQVsg0zxBDNIbgNJ5RwgohQNFBHyHbJ5cJz8zpZAxJU
	 EX7Ud0CMrpp25GmcVS0CHwUxeEjjemNpSJkxqtPXN3zqsF4+A8GD4xCVLChfqZuMBvGNn
	 v7jbDNVm7Mb9gWMcfvyd2noTu0RSe6JpVdZGGAzCQy0hd/IeEVpxPYW625UflzDh6eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NIwcmN9r;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KhNjERdv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93B4C606A687
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:18:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93B4C606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NIwcmN9r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KhNjERdv
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASRUE3665745
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 15:18:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6feNYxH3TwZJTVzXfcrrnbrrj83ILDb7Xv45FPtKPG4=; b=NIwcmN9rkXLTQZrx
	UXa5BIRgJH9dnySibXQwx+KLPclTjkhqOeuqObiCRS5hBIpxjOanmtjNpse99h1u
	JtQAQcMXJ/8aAbtkjxeIlIaMske8E3gpNk8/NKFHTkEWkRwQtcu1JG/EbutpUH0M
	g6iGSRHqHIyzzRHssRUOmCHF8iM04DiY2m7g8xlnkbwLjPsVD6W81yMNgIqawVES
	rf4thCkyg0DsfJ/1VRXvozOi2ZH0hlaVb5gd9azMSfIhWcy54ydwmY0rAQ2FIdMP
	gubiYR9c2c+JIoQtnss2hhsngEAWKJ4GX953J7gjjIJ9DWvuhU8H2P9SUGoASeNW
	damofQ==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9aba01-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 15:18:49 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99e0e6de971so238853241.3
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 07:18:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796829529; x=1797434329; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6feNYxH3TwZJTVzXfcrrnbrrj83ILDb7Xv45FPtKPG4=;
        b=KhNjERdvDUg5XFZOObxbEERKTAnPgPDiAzIu3sRM2sTbXjpZvVRFw63Lrqo+TqPggl
         bz93rkPc7sTbILd113ePNX55Wd9kVKgYsSDnt5GM+g6JDMskBsQeERnaIIoaTCvllohd
         CUWy+DsxaZ/VAEZum3jSeyx6cGVH6gT08VuDnuyKyG515HqtIHlP+tnPQclEgBxbKRTZ
         /M5nr7sjuG36UUF/sVtneDYrF2vlI5FZjYl+g0p2ZVYwaUZ7omX/3OQY2VOBXE1hO9Ez
         Uo4ZYQZtTQvMcMvUgYjWqKxp1XPdQX8n19A+TZJAueDK304+49XLwQ332MaNDuV8Auhq
         aY4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829529; x=1797434329;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6feNYxH3TwZJTVzXfcrrnbrrj83ILDb7Xv45FPtKPG4=;
        b=Hg/r4hMo9+VIDNFd9wgf2ziouQ17KTKvWDIm+Dmykth7G1GFPqROwcJREmsQAPuqMg
         0J9aAFSqOebdaF/yRuRniNh1b/TrBiVW8woCVrXp4wARvz94UxFOaQkBaqMUgbjxaRa0
         7S0GTItsxqtk4wY9AZEuihnHs/m9VjdFlH9he1RgUufExra6hvMMvA7mAPOFC7grlrFm
         4XaOqQIcKhrkS3lhoMSDQIu+hnpKr88s00HN7AQQPi/FX8plN9Kj9Q+W3dftHHYXRKK4
         ZoSThnpbfvvB5qDXYo2YffxDf5hzeTbEprdFZ+th6sKJ+JqqhptkhWJ+9xOzM8BexKaR
         pdOw==
X-Gm-Message-State: AB4q+uET1w5fIvCpW1HQHSilOaaD6BjKzKGqOmDCNRgi4E3QmjiMMupG
	P48ivyit4gv02eMxHT77+G8EUPlp3bAdr2y5S9Jwq2H1UYFWJty4sWuhy6Yxqr+HNj1bFoZkiAf
	6hPMvzGOJMcjUbObX6mPNeC6a6m4DmMZR5TmC7zySwj+sy2NL8O1v91dag1tub+3fWBQ3eCF1
X-Gm-Gg: AZFdTZfGbl8ew0mL6t1q9o9EvLDth0Lcq9V0DpfVL+W9/hIr+OapMgza1ygURdeUe1q
	Dyb4p+q95XB6wzlWJ7VLBQ9qC58x/D6Rd45uTEv0SsDj7A6FnCTkK/J3bUPlnurOLwHVVH3xQ/F
	JG0GIt+d63M7rB1bdWhH3wRNvNqgFolsIZsyuUvf0RG1G4K7SKBgJmQAp1Q+l2SU3K51EgIP3mT
	b0a+ZA22P2X0Cbbcoym4LYPBl1Epj9MMgdIPuJzCBtENtHRqqTHU4Q+Yqt3MqmK0lY6QRT0H49h
	PGDv/uR7oYtpcvxKo15fN1HTNg+ryv9MXpfq+Vcbr7b7R4N28wApCv+BzkXtZPtRDowH9TWYUoD
	4e34o3nAslpxI0REW10cvffwiMMV3TCRa8ufNgNneQEIJqpQ4azaXH5yHtt/4hCb0YtSlJuu9H/
	50RFtAilhCgkKkfycsFWE4zp0UAAdwyi6Lz2llsDi0J8+gxOebb0Pv9s6r2+hDh20=
X-Received: by 2002:a05:6122:4892:b0:5f0:2081:696a with SMTP id 71dfb90a1353d-5f0532f7c6cmr995828e0c.17.1796829528499;
        Wed, 09 Dec 2026 07:18:48 -0800 (PST)
X-Received: by 2002:a05:6122:4892:b0:5f0:2081:696a with SMTP id 71dfb90a1353d-5f0532f7c6cmr995794e0c.17.1796829528075;
        Wed, 09 Dec 2026 07:18:48 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm6906328f8f.59.2026.12.09.07.18.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:18:47 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:18:23 +0100
Subject: [PATCH libgpiod 13/38] tools: gpiomon: print initial states once
 for all chips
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
Message-Id: <20261209-gpio-tools-fixes-v1-13-e2ffe46c3fc3@oss.qualcomm.com>
References: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
In-Reply-To: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2474;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=64xHGQep4r2sZUkYndwmLbE47txeUkwNQFjBLHrB+7c=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGXE8ABZDSOU+spMXmQ9xu1UzsmCWmOnXYgCb8
 vmr92bQIXaJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlxPAAKCRAFnS7L/zaE
 wz/gEACprC8W+kLlNHZo1P8CNFzh3c2Pq749+kiUzvIfvnk1hFftFB2HpAorDG6NHdVjIn7qVMi
 dze895b9D0ibM+fBXfwSahzXSCOoBMn/E/nw5bB6bGWeexe0CsntDCavr3zCmkuuKokbFiR1jPC
 Oqmi9xgbv7+EKcElLV2g2bCjmzZf/W5rH5wezhDP1RxwaaLULoPOyQMdylTOc4Dwsup0lsAWl1D
 UF3E/jU5ln4dVjaWtJNne+LKtRsXm67pa2vZmXZ5+DVC7ABYtlp51B+gg1kqTKP1TR99vt887kZ
 GcgcyvSZNgjDMjxzbsJiCdmodki5dVOk3Am7yzDX4LdjwSXKMRevOUMciRTOZ8LaP8VOUeAhBry
 wVhQB+v4C5Aa9i1pilRfPClrol9S6vxbVbZ8WkyOKdOOD0octUvzUwtxqcg11cgXsMo+zYKl0Xe
 ZQFbbIp+Ra8gafXVRex3j8nJpGpZVODeRFtVHpT/Kz5kmnsS2vOKa4jdvmOn4N8MDPDQE43aT9T
 rY491DERKh2zA76WSsOZYaN6hMrQ6Fwx253S49YEiAYNNWzZVnj09Xns58JOryRHD3LTXmcLgRh
 p5kOpAz54GGOWQ5uYzvxMRzkCQ6m58SmVb6hSV2yiru0EzMH450ZVz2dm+Ze1sR4KhhkCAEPqy3
 9ZO8ur08baDcGAg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b197159 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=fmD0-YjBsbm_-pzDhqYA:9 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: nKyTYcrSAt7kaaEriXEkvKqWttU1mxrZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX3GEAJ0U+DBPa
 9EvchxGwXx//3hLXf1hrb1b4VRFg5HrTVQunUrG9gEM4YRiudb9QpNS+N12MOBomaDFur5J3qCB
 d7oJjRmo30Jq/mEeNRGx21agnPuysIpdKoX3zf4FDPsCQNbkXIz/A9Xeogjri03QIkbR4ea1+2u
 mQgd1Aet0U8DPrOIm18iA3f5JeZCkUx4FO8beOe8jsh44DeSeIhDxLkkPBez3EMAQ0e1o9sCu+e
 2YUJdW8l0jG4unMu/S2tT7+jHlAzVbX0zBmZQnKGrKqN4ECPDHA+BVxl4PjKPGLUW+zBZf+UnTB
 iDC/Cf5W8XlyKXzP1Zh0D2b9oQtVdRhsNrf2y9cRww9PKnXNcVRVrroTM5BFMR7xb5lDvsWXhXE
 zLO0MMiK4kDmVAm3JccaXTVHE2NKB/1Z3jWeNepwePItvon8AFPwVqmT4LoMdU3WSdtExOG2qSA
 tal05MPpuWAo0r8C3mA==
X-Proofpoint-GUID: nKyTYcrSAt7kaaEriXEkvKqWttU1mxrZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX8GD4+sgIGgvG
 wVLEddjgJvq6rPUIS/3tBfb81aWrytLABJds7+jXipOw5x5ls/hpNVi5aWKUSBYfoHk9ppCil3V
 lJChBbCh3cQE5le+y5ySDj0IoWlt9UQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

With --initial-state and lines spread over more than one chip, gpiomon
prints the values of all lines after requesting the lines of each
chip. The output then contains one line per chip and all but the last
one show lines on chips that were not read yet as inactive:

  $ gpiomon --initial-state foo bar
  "foo"=active "bar"=inactive
  "foo"=active "bar"=active

Read the values of every chip first and print them once afterwards.
Allocate the buffer for the values once instead of on every iteration.

Fixes: 39a1b67b3a02 ("tools: gpiomon: add initial-state option")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tools/gpiomon.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/tools/gpiomon.c b/tools/gpiomon.c
index 2846603173ec3ddf44d79764e027cbead751d3ed..aec465b436ac9f33888a2b2908f72d1b244c58d6 100644
--- a/tools/gpiomon.c
+++ b/tools/gpiomon.c
@@ -340,8 +340,9 @@ int main(int argc, char **argv)
 	requests = calloc(resolver->num_chips, sizeof(*requests));
 	pollfds = calloc(resolver->num_chips, sizeof(*pollfds));
 	offsets = calloc(resolver->num_lines, sizeof(*offsets));
+	values = calloc(resolver->num_lines, sizeof(*values));
 
-	if (!requests || !pollfds || !offsets)
+	if (!requests || !pollfds || !offsets || !values)
 		die_oom();
 
 	for (i = 0; i < resolver->num_chips; i++) {
@@ -364,17 +365,11 @@ int main(int argc, char **argv)
 				   resolver->chips[i].path);
 
 		if (cfg.initial_state) {
-			values = calloc(resolver->num_lines, sizeof(*values));
-			if (!values)
-				die_oom();
-
 			ret = gpiod_line_request_get_values(requests[i], values);
 			if (ret)
 				die_perror("unable to read GPIO line values");
 
 			set_line_values(resolver, i, values);
-			print_line_vals(resolver, cfg.unquoted, cfg.numeric);
-			free(values);
 		}
 
 		pollfds[i].fd = gpiod_line_request_get_fd(requests[i]);
@@ -386,6 +381,10 @@ int main(int argc, char **argv)
 	gpiod_line_config_free(line_cfg);
 	gpiod_line_settings_free(settings);
 
+	/* Only print once the values of the lines on all chips were read. */
+	if (cfg.initial_state)
+		print_line_vals(resolver, cfg.unquoted, cfg.numeric);
+
 	if (cfg.banner)
 		print_banner(argc, argv);
 
@@ -440,6 +439,7 @@ done:
 	free_line_resolver(resolver);
 	gpiod_edge_event_buffer_free(event_buffer);
 	free(offsets);
+	free(values);
 
 	return EXIT_SUCCESS;
 }

-- 
2.47.3

