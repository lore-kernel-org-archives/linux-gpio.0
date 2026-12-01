Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141007;
	b=LbZL0j0m3HWvtHZ9nCdC+YDfiLx0iTA1zIR2MpqcXVig5n5aW4yR3aC2Ll3Dpaw7BCNz
	 RQPAYRINuSQMMFWTyZOlGRu9nSH2e9Zx1Y+DMGISo3r+FlCLhK/aEwS9rZfenUTPG/eh5
	 4aGcjRajsawe7/ipK3qZDyr48O4T+ts0veWmgHVbCrOwV/7ADVysSHLlez4pVu+0obaLh
	 CAskK70Yqet+3sTBPeLH2r8EsZK39Lff0WrfuWM+QbjIr9uPRLQRs8LbJTQQi0tCUtuDX
	 waJlTw7DzqXplpUJKp4W7jfFXB5r8pvKqXapGcpZ6B/l5LcT+6j98txhLLR5YK1Zk5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141007;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=+cNp3U2wKXVTIhqQ1KKbG2DjNodkTu72+qLnkbGg4iU=;
	b=UTa9wvv/uC0F7Mhjm6tEu7InYh27qEun9I0fcY4vh0RLDuPg6ILrtpjW1EnME6XvF8t6
	 pHEG9gY1DohlGQP0rcy3lN722XYzMli/ljviBF+C3sgzi/sK6zlr5rcAwipJiF7joT+TV
	 7YHnltfPpOLX7k5MX/9/5i/3kiSzb68v7E6fVJrv0SEhebZrSjX7yN0vQZnBD3dlEpMgO
	 eEgJhtsjOJCsZ0lmhapXjDHm9UjyIUWoX1fVL0+zlJTmlpF1vEITrx79UyTW1ftGuozYo
	 WuTt51Y5thO2JUx8/W6cZIQT0T3eeQHNFNsqnpOPXSGXYasxuVCXDAFlNbq1TdD23qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mlm90L+G;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YFrnw6PO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAC62606A320
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 16:03:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAC62606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mlm90L+G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YFrnw6PO
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6jZm1996718
	for <linux-gpio@vger.kernel.org>; Tue, 1 Dec 2026 16:03:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+cNp3U2wKXVTIhqQ1KKbG2DjNodkTu72+qLnkbGg4iU=; b=mlm90L+GAboq3DkJ
	PVMHQs6lsJxtV81c62RFrs7xy1UJfz8TE3cQAi7XrB7rSNCXLzvceCialkVZMjap
	cZ7ppvECI07MUg1KTNTSjpe3/KE9J+glRsIHGTzArdso8iao4hTaTUen5vgPiucW
	hzzHqt0k2kjs+9llvv9x2IR8p2n3SVeMFbZd0NAVsqYBmNVUgqNrpwwHjYQxfrka
	eAuyFGZiXftSgVsP4ium4CbV4FSuyNWRSfumtwFK7CnQF3TBBDp8Nv0aiywzcjAy
	8ZvECnEL7j7V7fF1t3Ygt7FpvxJQDvsqi8Xz/xu+L1HjlBOG9FXkQg7OA7DX4Q4P
	g6Y4dQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbm5ck-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 16:03:25 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so9915956a91.3
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 08:03:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796141005; x=1796745805; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+cNp3U2wKXVTIhqQ1KKbG2DjNodkTu72+qLnkbGg4iU=;
        b=YFrnw6POAuFDfhaZubMlemeTRLQwc58jq3eMIzNaQuZ8ifwXWLBQ8Z5cLDx/iwWyLB
         NvLy1BL0ppiaVic/1egGROwef3nY62hz+MSodroXpJWaDmBfiu1bb4Fonh3oXLYrmDZK
         21cZTRe/o+bRJ92cW5XLFadvmDBeD4EJ4qK2wDfON6tVhjOfX5sYAE9GMI/Ls550FZXm
         RAzBg683UdEhO6N2zDkzqkVlCfij1d2xF4NPvNt+FrqhClMgppnaPr82+56AWUijdp/w
         4avJlwtm94hvdsiqwihfZ0v/V3k+orCgGni5rb3+qcWXnomg5g2OULiSoq4VepbcJt1a
         3I3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141005; x=1796745805;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+cNp3U2wKXVTIhqQ1KKbG2DjNodkTu72+qLnkbGg4iU=;
        b=UQpHOoL/SI/nQARI46vyZU9X29WKFXgLVtpBW2Fk6Q/VipfYG1cYR7/ugtXGpkmF3k
         GAHQPvOXRW1NEfPR+tH0/1f28IS6Vgo9gxBmzxo0nv8Tswn61UUiTAlwTEEAkvTov0Ng
         90yvuoXtvnZztXdQsCcgDm7gZ0wfavXBOaBfnDGaPZ7t/XtUmTPTXuxAAUMs7fWMRXoE
         u+FoB3r417zsnAVmuthjtq0o47n2V3nNhIrIsswCK7HQn0JbiLw9/gb5hHtdyp/iRWuU
         CO91FKEpkhBoNyzZAHu7djFBXzea8SH7sYGj6IahnbrssB2363WPZhphSlpNcR9sRR1s
         z93w==
X-Gm-Message-State: APuU4Z9i2YRUrTo5rGqpkujYiG4x1N5AGCzs0D+3Rwoc3QE5qoW862mM
	Vs/rvUvV444gi12j+w0tXII7B97YiHsgPspaVNWuXo2ykyW1mZX6rj3WRzlRGSt/XRgclQdoaDa
	sagTb2EDPeZG1toNRS4bsIgkNLOvqClPwJvTkRiLpTGNHweRCB/HcJ68c0sIt9Aty
X-Gm-Gg: AZFdTZeBGY+0fKWW1upmSv9mzfFSt/Fj75IfzTX631cf964BMyMyKua88WwI0r3vpES
	nwmJ8xUkPq1d8HiX5MXDVzB9AyKBsJn9eBy24RLsvVus/5j849P9Dfn9Lw+oqsTzzJ1OWPUHndA
	S+lWJ0FJgO/+M4avJQB6j/YNdd4H6W1BECXt17mICyHsZqq57lZGn/gTgNYopACahGHvpfN4E8Y
	hrxA8eTrPpkwYIaxhCJ7v6RSSwmYkNeCwf0RJmXsIqNalY7hMCsV4KYEcpcTTJCVT1bxon/yaJB
	pauRlBe7O7U12YvVckMvQH/NOFD+cMX7YN2AddkPJXFrBC5EaeQ+HUa03p36YeKN8yBZbVriQF2
	FdCoWVDtAdtTXIi9xg24WO7VJHLDl3EgdgYIGH9/mdeA7ZbndoJWxHX6lXAp7u++B6lZctJcLBo
	wb3Xz8p98xxXcvCzVeZJ9r2l1Ccw/CRNGJW2sxDw37ZlLQVfg9/oz+MjU+HOo1yf4=
X-Received: by 2002:a17:90b:586e:b0:3b5:7edc:2f7b with SMTP id 98e67ed59e1d1-3b57edc307bmr7413040a91.45.1796141004563;
        Tue, 01 Dec 2026 08:03:24 -0800 (PST)
X-Received: by 2002:a17:90b:586e:b0:3b5:7edc:2f7b with SMTP id 98e67ed59e1d1-3b57edc307bmr7412994a91.45.1796141003969;
        Tue, 01 Dec 2026 08:03:23 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ad644140b5sm68163833f8f.17.2026.12.01.08.03.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:03:22 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 17:03:11 +0100
Subject: [PATCH libgpiod v3 4/6] tools: factor out splitting of line=value
 arguments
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
Message-Id: <20261201-gpioctl-v3-4-569754d2229d@oss.qualcomm.com>
References: <20261201-gpioctl-v3-0-569754d2229d@oss.qualcomm.com>
In-Reply-To: <20261201-gpioctl-v3-0-569754d2229d@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4190;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=o5kCqhd9C8yuFRGuMQDRIDf/S3s2e2rpj8U11kxvU9k=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDu/CZhZSNQzAqPI56AOED4XedWamfJ/PBTTPR
 yilRG+ZqjqJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw7vwgAKCRAFnS7L/zaE
 w05rEACIbyzWiQU315ssOyXn4YtI5B0lYHAPWij6oo+6C/m15yEIiEjhV7cPqXe8Ic8sotb7skq
 MEFzgOb1Purru4NDCkFlEaC51NLsnwuTiDlZccvYFEKDfi8opPo6lKRD4R0g7oPit2bWNEyCx0/
 NmAvKzj9Dv4mCFUZiJDYJ+6Vv87Cn/Yk+sMyRI3qbIREBm0GIqigJ2N81XZX1BEUyp/LxmixAcP
 19HvBDzOikwKRbb5pxg5MNpms7ZPicSqgHOKAzL0U4f8rCIbsPcWUrtjF2BwnfxsUFVCVL7/pHU
 slJG9BFKkjQXFJ4OHohjpoVQ+1YxEwbeYfq8i3GEdMJEBIFMZCgHpDkjhH664DDkzXdN4OargpW
 g4ycEKA2dBQkHhpeVsnwEVQ2j0zqApAyN7wlakILbjnY5opcdp/Pzc/oYQePWBKcr2QlKutqSxC
 a/SfSAVsQBqxk75ZyvH5KmTWJAK4Z12xOtL6BIzpTzqyZiKWxNlge2ubRCWZlgV7c16p7T7Ph1q
 rKX1DAZfZJJDknB0BhCGmRUENvffjWxDSubaum2/+pt+gEZHbxz1w6uX18nmCzAXuLrkBEEp3ji
 oVm8IaAI6tdb/Ocr20k4bP0GliszxWnIsD8ZkZ7b8OcwgvDMbccSpsEzEIsXJJ0Qr6LjtafYZh8
 YNEDmpE+hQFgA1Q==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0eefcd cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=_0U7Fp_aYVQWCFKS-OAA:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX6DGEOYbA3t/W
 d33DDqQ7ZuZlVsOyLnOw5n8IO7+1/pAnlgENiDVERvi2rQXlMPjHaoUSPRX/YSSmRFKRqiOrgAD
 1E1r/L4p6xLDRuwmObtM1weqDeeFPoY=
X-Proofpoint-GUID: 4NGcmnXZMAoUx5_SKg2Bs0eqQkrZnUg2
X-Proofpoint-ORIG-GUID: 4NGcmnXZMAoUx5_SKg2Bs0eqQkrZnUg2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfXyXcuef+uBoXF
 U8jKybgmdIFd0dr+umWkWyTfwN18mjfP35iuQZFBt0hjCOhgAYgJzYBZWRdiwbMeTexkbfYgwfL
 fndu2pKBPyfviQrBYLePpcp8nWTLYpLIzzNg+KE9BL0lt4rjUjktO/Q6VmaCZ6UgfnlkfOvrzv2
 E5bDkwA57/hfCSNQy9RxzN1N2P8fosBIf4cr/xX+4oZHLr6JB23qWHM8Qfh9lT+A+IZ5ZN4mGB4
 aCHaDkVhzjA8cXCLoRP42I3tOoBzr4A/6TI/HQ09Xh5gKKspQjERI4pK8Pazgg8j9TciyPS+CQS
 NtU4wcq7+72zxydJkgHR4vdm4xgXA/yzd3W6ckw8LeKuq/kwAMuOw8/rwdD7Y0tgNNTiHnes5TI
 4UMqMKLOdZJuy8uqCJGsglT0xMuLEWTXfUURlWjtKfelOJjpOcYweGSpF8RUBdRLBNlMNjgFoQG
 VMFq/z1uyxmcWjEElMA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010063

parse_line_values() contains the logic for separating a line id from
its value, including the handling of quoted ids that may themselves
contain '='. Tools that need to treat the value as optional, such as
gpioctl request, cannot reuse it and have to duplicate it.

Extract the splitting into split_line_value() and make
parse_line_values() use it.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tools/tools-common.c | 73 +++++++++++++++++++++++++++++++++-------------------
 tools/tools-common.h |  1 +
 2 files changed, 48 insertions(+), 26 deletions(-)

diff --git a/tools/tools-common.c b/tools/tools-common.c
index eec51acdb3110bfeb940f4ff0f925bec1c639b7c..12b0245bfd6a3fc291fb2d671de7e0c5f9ee89c9 100644
--- a/tools/tools-common.c
+++ b/tools/tools-common.c
@@ -138,14 +138,56 @@ int parse_line_value_or_die(const char *option)
 }
 
 /*
- * Parse line id and value pairs from lvs into lines and values.
+ * Split a single "line=value" argument in place.
  *
  * Accepted forms:
  *     'line=value'
  *     '"line"=value'
  *
- * If line id is quoted it is returned unquoted. A quoted id may contain '=' and
- * '"=' as the value is always the part after the last '"='.
+ * If the line id is quoted, it is returned unquoted. A quoted id may contain
+ * '=' and '"=' as the value is always the part after the last '"='.
+ *
+ * The separator is replaced with a NUL byte so that the returned line id is
+ * a valid string and *value is set to point at the value part of arg.
+ *
+ * Returns NULL, leaving arg untouched, if there's no separator or no line id
+ * in front of it.
+ */
+char *split_line_value(char *arg, char **value)
+{
+	bool quoted = *arg == '"';
+	char *line = arg, *sep;
+
+	if (!quoted) {
+		sep = strchr(line, '=');
+	} else {
+		line++;
+		sep = strrchr(line, '=');
+		if (!sep || sep == line || *(sep - 1) != '"')
+			return NULL;
+
+		/* Point at the closing quote. */
+		sep--;
+	}
+
+	if (!sep || sep == line)
+		return NULL;
+
+	*sep = '\0';
+	sep++;
+
+	/* Skip the '=' after the closing quote. */
+	if (quoted)
+		sep++;
+
+	*value = sep;
+
+	return line;
+}
+
+/*
+ * Parse line id and value pairs from lvs into lines and values. See
+ * split_line_value() for the accepted forms.
  *
  * The strings in lvs are modified in place: the separator is replaced with a
  * NUL byte and lines point into them.
@@ -157,26 +199,11 @@ bool parse_line_values(int num_lines, char **lvs, char **lines,
 		       enum gpiod_line_value *values, bool interactive)
 {
 	char *value, *line;
-	bool quoted;
 	int i;
 
 	for (i = 0; i < num_lines; i++) {
-		line = lvs[i];
-		quoted = *line == '"';
-
-		if (!quoted) {
-			value = strchr(line, '=');
-		} else {
-			line++;
-			value = strrchr(line, '=');
-			if (value && value > line && *(value - 1) == '"')
-				value--;
-			else
-				value = NULL;
-		}
-
-		/* No separator or no line id in front of it. */
-		if (!value || value == line) {
+		line = split_line_value(lvs[i], &value);
+		if (!line) {
 			if (interactive)
 				printf("invalid line value: '%s'\n", lvs[i]);
 			else
@@ -184,12 +211,6 @@ bool parse_line_values(int num_lines, char **lvs, char **lines,
 			return false;
 		}
 
-		*value = '\0';
-		value++;
-
-		/* Skip the '=' after the closing quote. */
-		if (quoted)
-			value++;
 		values[i] = parse_line_value(value);
 
 		if (values[i] == GPIOD_LINE_VALUE_ERROR) {
diff --git a/tools/tools-common.h b/tools/tools-common.h
index e981c7c74a98ba4e0cdaa19361e8229a2ecd158e..b142c7d441030a54685da042de7e8d9c7c43cc03 100644
--- a/tools/tools-common.h
+++ b/tools/tools-common.h
@@ -36,6 +36,7 @@ void die_perror(const char *fmt, ...) NORETURN PRINTF(1, 2);
 void print_version(void);
 int parse_bias_or_die(const char *option);
 int parse_line_value_or_die(const char *option);
+char *split_line_value(char *arg, char **value);
 bool parse_line_values(int num_lines, char **lvs, char **lines,
 		       enum gpiod_line_value *values, bool interactive);
 void parse_line_values_or_die(int num_lines, char **lvs, char **lines,

-- 
2.47.3

