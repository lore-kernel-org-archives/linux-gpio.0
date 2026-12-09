Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829517;
	b=BK+tXXkdsnrSzaMfjJr2RkKHwl1KnFdeuWbf/RU/ffHHv+vr+5GFV4F/M9gTgVorYqP7
	 4PtlqU8YX5+tcSSwsk/RMPpXOINsG68IR31yAdE/ijqBcSmciPx2H4pps+UCbo0SQElrd
	 wFcJx5bq8LMJo7KB1rYF272gnd1CDytaob/fb/YyLoBowTxsZbGCPy7GJNaj8F/R7tHhW
	 67U3IOYGKKJS5tzbOA1JkW2zM34yUsWAzG+PLCBpVH0DJ8VcUKcVSx0V25E1mHeTDfDwB
	 aa6zR3CcaIubqF/uXCIf3w59vTH1lWIeZED8yURGkySJYB/k1UXDeBgskY2+YXcdLYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829517;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YCzMq3Z37hi0dnLY8MSWNHs25vIWvkU1loU1ur9bTnA=;
	b=IDHy5uc1MXkMvV4wH6piomsyaP3PoNb3BgRo0EKOzziPDxq/obw8NJOU6DA6cLLg2+mu
	 mbVdNyx/9MJpPKgq9cKMO0TGg9YkbOS3DqetbnMm8WoRhXP41rovtA+soNr14y7k/uPtr
	 w4Xhc2qtDJxaHwAOVHCZDF1KP6sB190tA3/Hz++N04/Gmid8kSTLW+layMUWCjdA1Ffwf
	 8YXeavijknImYcIHtkZ+d0L84bhI6q7rRmUKJxE0eAFp0CX/RYNI6hu+tRfPFXpwXDpSU
	 ADjr9AKnMp7oS2wdjswRR3qsJSGgDxN1Sa6fvtmFwVuz4mmgidUWT1MrqlRyNu5Sc5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QrDGVke6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=geyjDSiB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CA28606A32F
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:18:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CA28606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QrDGVke6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=geyjDSiB
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASRnb3665738
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 15:18:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YCzMq3Z37hi0dnLY8MSWNHs25vIWvkU1loU1ur9bTnA=; b=QrDGVke6qKWq4Mlx
	fMCvIm6f3j/elpIq9tev5KwNVSEtgf17xCIF21JrKlgQbD0dwLmnhXgLXp9MFtGq
	diOpSKTeglWigznsRHR61X9uuQXmkVx7m5t0KHZ6iqGPhm0AqOj6hnIMQVDWQyqQ
	lE24tnIM8pEoPhLmTnTGqJN1mbyHP8oLJ6ag/x13ccxC/c+aD3w5040jOsLRGKDU
	xtZK5n2nklpyyn7EozRP8L+ZYsP/AKow6rwEonvhKXpuyy7bQHsfhBdcg0+2Fbpu
	sQ0Hxv2bJZYgZBC31g5ns+nlDwquWuruYLHLO8wwKBYk6p40XGTPTtL1ONKl9613
	AVot1g==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9ab9y4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 15:18:36 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f04c3c2d61so273623e0c.1
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 07:18:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796829516; x=1797434316; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YCzMq3Z37hi0dnLY8MSWNHs25vIWvkU1loU1ur9bTnA=;
        b=geyjDSiByBcoTT7nhMht/7hbpgeIyyzi71Ux6KVDf9q3YaiancmwJIGUsd9M8jkYFY
         stvrcrhD+lk1Af4Hb5kKuPWEDgXHcM/aTFnxUSvjot8KCXFx0Rqrp/z658E4Pq3Oip6f
         pSiJeAo0c7jLefF4E1sgAj0INe21lzYd0wJx2JouAby60+j5MjNm+obf++O2PO+mDUag
         KX8Ci3Xqr5aO6NrGjGDFqslnxU/d7s4odudehZi5fJ8wuz27F7BwRquTwumztwAKlm5c
         yecH9d0UCUIlPhcuUy63MvyXzJofPOekTHIqmhbhD6gGuPQdCHgG9Po1cpAOYqrOxBW2
         XKzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829516; x=1797434316;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YCzMq3Z37hi0dnLY8MSWNHs25vIWvkU1loU1ur9bTnA=;
        b=PEl0aUAqNBZ3xYVHnaFN1luQlXyt4J+aSBXfAkgpsjqa0ol4LfkzUM5ut64Zm5JvqO
         jtME+aqzZb24oZc0DAOX0GuOvBQNlMONKwUgIahlL0PMM6gpwdpDe8QxASa26XrG/g1U
         w7miRoFC8FI4Lz8kRj6iHP2mmbVX5gPxxkajTH8/AZjDC9UMBAbSc114nG8JtKcJGnQm
         mj4njWIF2LsZeYMBQg3PugA1ryvi7j88quoFz3HEhKD0STpUHf8KZUxT+0I+aOdOyUs0
         tlyGQI+ikq1vzHc4q6t7sBoLVDfwDfDWZD1dX5YnXTeG0TIu60cET2QtMLJuhp1lHXDU
         hr5g==
X-Gm-Message-State: APuU4Z/2JqQ14w9R7TQ4wPrQH4p4Xk6PryO+4OOzKObY7yPiWWRjGWQ/
	6QE4CbpjDvVkbXxYLT3cmsE8wzrJmEJay68YrCtQIepr7O0tZsyOwwemSMqqp952z/VjhTxg0yo
	ZEobzDCZXgIO3gC9wG2W554PXhOHlcwI9Y9VMPlW2sMmgBUkilC3xK+vlKRqKb1RJ
X-Gm-Gg: AZFdTZcErE5UJ7jb0yxvQPFt7DPmVTFa4b2O2qPL2ukc4ss9kyXDfGjBqrg/ywxUwoL
	50/e+Ql2aQ5GDkZRgLifmfNgTZ89jxnWLbUSSgE2aDrFOUGLbpCXkc1cIs+hnCoQmratGeQnl9I
	h1nXbjJ8bZp/KH9hcrYaf02bh7JhG8s0zVeY00W2U5vD0cPSWB7kjvYZDfEhkiYLCSPbuXJj4NO
	0z5WT3dIBEbJLRxqCtp5VDhRMgFZ/ktoeTtZVTLrj4KVeV8N6sTyDohhYyUU2I5leNa7VyamM05
	OKZ1bn1d+CUQ5GoQUytN3jsXqiVvrqs2jCLCG81ahd5CyxlVk1JMn4Cg9S6Wtvw7ABpBw9WA6/d
	jdq5dDQy7BXzu56CYWzI9IHppxxOsyRVoTEydv+Sp6iC2EDGf5GVor7xNt0MZ8WgnbXHVMu9w03
	5v5/TxuBqtVFO8b4bCJydNdngtwLTqsD14jAn3mODP93xYPV10Zi8GtH31r/wlZwI=
X-Received: by 2002:a05:6122:29ce:b0:5ee:b4a:681f with SMTP id 71dfb90a1353d-5f05339f49dmr945929e0c.20.1796829515484;
        Wed, 09 Dec 2026 07:18:35 -0800 (PST)
X-Received: by 2002:a05:6122:29ce:b0:5ee:b4a:681f with SMTP id 71dfb90a1353d-5f05339f49dmr945911e0c.20.1796829514997;
        Wed, 09 Dec 2026 07:18:34 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm6906328f8f.59.2026.12.09.07.18.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:18:34 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:18:15 +0100
Subject: [PATCH libgpiod 05/38] tools: gpioset: keep cached values in sync
 after a failed set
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
Message-Id: <20261209-gpio-tools-fixes-v1-5-e2ffe46c3fc3@oss.qualcomm.com>
References: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
In-Reply-To: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=6049;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=szXcDKw/NSxW25/ij1u5gaMCPPJKgGYye8YbQaTs9Ts=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGXE7PTL3QzSNgICPzpq6os0fVvp51Id9bKpcr
 Jufp7KDYfGJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlxOwAKCRAFnS7L/zaE
 w6+1D/9GpSUY/20Q5rZm27vckIXE5IaIlTJbKyGcA0rQ3bIc8Qc2kQI1RceloKD5xTpfsvmMj+5
 pxqWtxSnMP6QnLqW481+4Toa3k9OpZJJDwHxmsc17wuOI4tPGMjOQVG7cipBew8DaZmw+qzpC1R
 aLycthTd7S+A2fgeJWb1eMhStUD15np4TM9m8/bJ+nZrC0CO9uKov3/UqWzKuINA6ahc3FfKunX
 Zi26PebrX+ntc5U6kBSv3roKwALl/WNFhtbT2GxGBOyBZxqvselAYkcseCpN23oPVb8PiKj/TAY
 MoxUpRuvngSDjSv1bD42EQ1Ii8NYxzLx2a+6JwQaGg7X4ao4almpYfPPEiBjJAWqPnNmhB8kgGS
 5NAWDIVrlEyt/rIz8mtRPTVvHYylJAMzbyNi4hRuAtgF0+jZWN/GUk+O8NhyDDoQ5UOlIW1Xp2E
 y/faZ8SdgVSeuO4XkDCIz3oI3QZcpfnQ+OK+TIP75/TjBxvUioE74PCbzWKwPKT/G0Jpv4lLQb/
 v1nMfSPaRdrlHkN7D+1iCVgpVHHx0ZdXRH3qKQ73p7/i7oNUfZ8o4LvqwPeYwTNF48bOasaSdsW
 rKx+tI6p7GcHKLBEL7SbCIwMPE5LUlSuSOqvZ8/6h8+2mNWAFVAMcqGIe6Y7YIA6TnYG8mEiv5F
 g2qYlmrcVSjd4Bg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b19714c cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=H3EybkJCPU_HP5CH128A:9 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-ORIG-GUID: ZO4e8npqF4oefr0v3LD_9j2hbeRCRELr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX8HDEg6d0MZDY
 0Y/SrGBY5eDym2X0GpM9Nq9CGaJj7159sbyosq5KaZnFdu/ePN66wFABJCKYpmdyNd2g5yqnrZY
 lTYjY5p6p6Hl808OvJVPqwa0SJD0vUnqBamlw1A6q/eBckrCXbUxbt/t1wgj8RseYCofvbqI7kU
 Lgjjn8ekiPK7/6ExPAQLwJJb+gTZ5OBF+KTui25KaRjltyT6zirBk7nEt3EY5sWP8Fw63c8XQf/
 doC6UPTwmznACPtN5xGyOzvH7PAmIWbdaMjGa89UKMqKsBzIfIp6ia4SOrUaLupUK2lMNdrLNSV
 mKdKy+9Y4K7oDVeDLjWBRQMo1E5J6KJSHMuE9RppbqUy6f/PsEjGq1SvQDNDxTrEAI0fnUnHV2v
 GQ4+miXvtOEKbWuBFm81USNVwgTZzuO/4/CteRlmRrKakR6nP8EDqumqmJoeWCONvSa7kWUqYvi
 /rf4r8n+MqezAH2dNrA==
X-Proofpoint-GUID: ZO4e8npqF4oefr0v3LD_9j2hbeRCRELr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX+6Jb4GJ0n+R3
 KWml2JxUE3VfP7nQB+H0+KR+T5c55KMUvUi9/sHksV6H7+halmEnROT4wtC5UA5vfui7DntvJTi
 COOihzQUPhvowKr5AN7A7k26l5Etvbg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

gpioset keeps the values of the requested lines in the resolver and
updates them before applying them to the requests. If setting the
values fails, the error is reported but the cache keeps the new values,
so a subsequent interactive 'get' reports values that were never
applied and 'toggle' toggles from the wrong state. The same happens in
the --toggle loop.

Save the values before modifying them and restore the ones belonging to
any chip on which setting the values failed.

Fixes: 8ffb6489286f ("tools: line name focussed rework")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tools/gpioset.c | 55 +++++++++++++++++++++++++++++++++++++++++--------------
 1 file changed, 41 insertions(+), 14 deletions(-)

diff --git a/tools/gpioset.c b/tools/gpioset.c
index 97c8238bc4fd32d82ab239c7477dcc51f735bc61..313d2f5a1fe1197255ec0cec94ebc393d0a7bcc0 100644
--- a/tools/gpioset.c
+++ b/tools/gpioset.c
@@ -255,21 +255,41 @@ static void wait_fd(int fd)
 		die_perror("error waiting on request");
 }
 
+/* Store the current values of all lines in the resolver in prev_values. */
+static void save_values(struct line_resolver *resolver, int *prev_values)
+{
+	int i;
+
+	for (i = 0; i < resolver->num_lines; i++)
+		prev_values[i] = resolver->lines[i].value;
+}
+
 /*
  * Apply values from the resolver to the requests.
  * offset and values are scratch pads for working.
+ *
+ * If the values can't be set on a chip, the values of its lines in the
+ * resolver are restored from prev_values so that they keep reflecting the
+ * actual state of the lines.
  */
 static void apply_values(struct gpiod_line_request **requests,
 			 struct line_resolver *resolver, unsigned int *offsets,
-			 enum gpiod_line_value *values)
+			 enum gpiod_line_value *values, const int *prev_values)
 {
-	int i;
+	int i, j;
 
 	for (i = 0; i < resolver->num_chips; i++) {
 		get_line_offsets_and_values(resolver, i, offsets, values);
-		if (gpiod_line_request_set_values(requests[i], values))
-			print_perror("unable to set values on '%s'",
-				     get_chip_name(resolver, i));
+		if (!gpiod_line_request_set_values(requests[i], values))
+			continue;
+
+		print_perror("unable to set values on '%s'",
+			     get_chip_name(resolver, i));
+
+		for (j = 0; j < resolver->num_lines; j++) {
+			if (resolver->lines[j].chip_num == i)
+				resolver->lines[j].value = prev_values[j];
+		}
 	}
 }
 
@@ -291,7 +311,7 @@ static void toggle_sequence(int toggles, unsigned long long *toggle_periods,
 			    struct gpiod_line_request **requests,
 			    struct line_resolver *resolver,
 			    unsigned int *offsets,
-			    enum gpiod_line_value *values)
+			    enum gpiod_line_value *values, int *prev_values)
 {
 	int i = 0;
 
@@ -300,8 +320,9 @@ static void toggle_sequence(int toggles, unsigned long long *toggle_periods,
 
 	for (;;) {
 		sleep_us(toggle_periods[i]);
+		save_values(resolver, prev_values);
 		toggle_all_lines(resolver);
-		apply_values(requests, resolver, offsets, values);
+		apply_values(requests, resolver, offsets, values, prev_values);
 
 		i++;
 		if ((i == toggles - 1) && (toggle_periods[i] == 0))
@@ -648,7 +669,7 @@ static char **tab_completion(const char *text, int start, int end)
 static void interact(struct gpiod_line_request **requests,
 		     struct line_resolver *resolver, char **lines,
 		     unsigned int *offsets, enum gpiod_line_value *values,
-		     bool unquoted)
+		     int *prev_values, bool unquoted)
 {
 	int num_words, num_lines, max_words, i;
 	char *line, **words, *line_buf;
@@ -715,21 +736,25 @@ static void interact(struct gpiod_line_request **requests,
 			else if (parse_line_values(num_lines, &words[1], lines,
 						   values, true) &&
 				 valid_lines(resolver, num_lines, lines)) {
+				save_values(resolver, prev_values);
 				set_line_values_subset(resolver, num_lines,
 						       lines, values);
 				apply_values(requests, resolver, offsets,
-					     values);
+					     values, prev_values);
 			}
 			goto cmd_ok;
 		}
 		if (strcmp(words[0], "toggle") == 0) {
+			save_values(resolver, prev_values);
+
 			if (num_lines == 0)
 				toggle_all_lines(resolver);
 			else if (parse_line_ids(num_lines, &words[1], lines) &&
 				 valid_lines(resolver, num_lines, lines))
 				toggle_lines(resolver, num_lines, lines);
 
-			apply_values(requests, resolver, offsets, values);
+			apply_values(requests, resolver, offsets, values,
+				     prev_values);
 			goto cmd_ok;
 		}
 		if (strcmp(words[0], "sleep") == 0) {
@@ -789,9 +814,9 @@ int main(int argc, char **argv)
 	struct gpiod_line_config *line_cfg;
 	struct line_resolver *resolver;
 	enum gpiod_line_value *values;
+	int i, num_lines, ret, *prev;
 	struct gpiod_chip *chip;
 	unsigned int *offsets;
-	int i, num_lines, ret;
 	struct config cfg;
 	char **lines;
 
@@ -841,7 +866,8 @@ int main(int argc, char **argv)
 
 	requests = calloc(resolver->num_chips, sizeof(*requests));
 	offsets = calloc(num_lines, sizeof(*offsets));
-	if (!requests || !offsets)
+	prev = calloc(num_lines, sizeof(*prev));
+	if (!requests || !offsets || !prev)
 		die_oom();
 
 	line_cfg = gpiod_line_config_new();
@@ -896,7 +922,7 @@ int main(int argc, char **argv)
 				cfg.toggle_periods[i] = cfg.hold_period_us;
 
 		toggle_sequence(cfg.toggles, cfg.toggle_periods, requests,
-				resolver, offsets, values);
+				resolver, offsets, values, prev);
 		free(cfg.toggle_periods);
 	}
 
@@ -905,7 +931,7 @@ int main(int argc, char **argv)
 
 #ifdef GPIOSET_INTERACTIVE
 	if (cfg.interactive)
-		interact(requests, resolver, lines, offsets, values,
+		interact(requests, resolver, lines, offsets, values, prev,
 			 cfg.unquoted);
 	else if (!cfg.toggles)
 		wait_fd(gpiod_line_request_get_fd(requests[0]));
@@ -922,6 +948,7 @@ int main(int argc, char **argv)
 	free(lines);
 	free(values);
 	free(offsets);
+	free(prev);
 
 	return EXIT_SUCCESS;
 }

-- 
2.47.3

