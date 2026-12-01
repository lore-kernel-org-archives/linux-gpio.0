Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141003;
	b=Xbg+VgMMZS9WQIMW+OxYU+FSwww1tGiUZ+PasIey9OqQz4GrLHkLCPRSzZDi11m7xAKY
	 qjqiUubY0FteHG+niz59cGMzJsJAR0EyE5WtOKigvfbF9t+bERN46mkkmxSp1HxsvSiOs
	 HuO/WAmt1Gr9tHAG6FfGH6Y2qjiadyivnRR0izGgYiAXtIt+AGpM9FsY3pskFzDFP48cT
	 3ZzJg+XCp9qY8LDlTr7xQkAopkd8cdmna5MpvGi8Gd6CuHjLlTdiXOsJzuKw1n8PNAPgQ
	 /MWc2zaw1mq1ryNrN68p89aE23Sc4Xig/sI3lCZ5x2rYhoAfZ64UUt1p8g6aaOLnCig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141003;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VLX/B3cAnnLe6iVf1+NTHTbgPArav4nxf7KIqurdhHs=;
	b=V5iEVUIjogsglBsnvsDka/FAG3oNfZWK5hDIP+lZIcBaZvLXeagdVtcAFj8SkY+hOg3V
	 3ULrT9UYY91PMF2m7ZJiu4PxUr4R9REL4JD+1I/we3ho7iCOrFf5znBuHOfK22RyLVrXb
	 6t9fAhA64NPqiXIYIItkZ9tbppy7KufbZvNsf1rpdorDlf/iiMzXzb15LtgDViCd1VDHU
	 QPKdFWs2+291R6VsTrHrnmoD4GoD9lgvXoqacyqe8U1f5CMic2SIbTcgo39viLUn+7lrK
	 rtGj2OjrBkGyquQR2lMzErpcAmCvgXhDBwR7rsEGmF/xr2kzyNw+TkAb0hCo+tdAnUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FMa4ygAO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hxIpSK1S;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AF28606A32E
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 16:03:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AF28606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FMa4ygAO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hxIpSK1S
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7cBa284068
	for <linux-gpio@vger.kernel.org>; Tue, 1 Dec 2026 16:03:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VLX/B3cAnnLe6iVf1+NTHTbgPArav4nxf7KIqurdhHs=; b=FMa4ygAOXQwH0q2+
	8kafc+qg6RrnPvDMBVVpjcte5O4MtkiBx6jXh+8N8+uwLRZGsjH8FmMbyOykHO5e
	vt500hx5hmUrnCZSGLzY7OOpQH7qZ1un/LLaSXlBZRcUmya/TRL3THeDvwG00m1Y
	2l/A+SIn05t7uotrVWV1HVlhQsKlng1SnSKVV2ZxytNdYb8Sh3rz7HhVrhbTxCGX
	s8drUSF4Rj6gdnEXh1zXxL8QTl1NAGqLoW0d6G1cukPkSCuVla8Gkh9Y3KxTAg5g
	4TxhFzTODLMtJiTHOcOjgK3i6/mMk6jj65FF1ge52ftkUjDazoBdlwTIl6ukeSJ1
	jC84Tw==
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng1ygr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 16:03:21 +0000 (GMT)
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-571bc0b66d7so10334626b6e.3
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 08:03:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796141001; x=1796745801; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VLX/B3cAnnLe6iVf1+NTHTbgPArav4nxf7KIqurdhHs=;
        b=hxIpSK1SGTOPSV78cKAe588ioBQktgx9G6QTkLYN7A+UEtcKTf046VKYp2zpYXNv9j
         yWw6pOCn7AZuLsTLRJ7Lw5g1M0bTRIuog1TzKhwoSk6FjRbmLdgesfFA+d5XaFumHo/9
         deJQmhf9XjTY0MLop+PAYK1EsnyBw/oedPI3aNIVVOot/zbCAckh+3y43NEgRhwhyV8U
         V3h6Uf2Vk4Lj+d+NJeWSFasB4JoAOMHzxiEnDS6qSNkBw9B9+50oObSoMjHfYpIH+6C/
         omuzwrwratEBwcChvoSMjvEXVElMZNxz2MFEtZgjsGRuwbu9i/T3qGTDNvNoBxUdPgmL
         OH1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141001; x=1796745801;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VLX/B3cAnnLe6iVf1+NTHTbgPArav4nxf7KIqurdhHs=;
        b=c/Ebw+Dv1lpSDlfixyTWswYb7oFIipLZhi6WDqAOUoaCW2NXcAIc0Kgs9Pu7fxHtcL
         Swsc6prJ81PuRkFuIQxivzs+RGm1PmhUsan+W29feGSD/D18rGdiuSkkzOpPDiFQxvmm
         EI8aOlpXfsMJLeJWB238FqH/Cs9c+VKS0UTS0ch0cDF8PX3saUhx2SX28j8KJCs8Xdc9
         aSWI8WValjHDl6hMvSxEtgjy6ApkgSFmqpQoXsxU28LrVXdPWd+itdVrLQxDV0lKUdhk
         5hcnT/7iQJLPFmARpCSlBiOnK40qX0U/mz6tDCrD4gVJjMPoRrSdZrIX+EU5paCDle4N
         VPwQ==
X-Gm-Message-State: APuU4Z9R1dSv3SJDoCuS5f/noPxPoMkwjhNyNpIKsPukvEKyCr4skTsR
	8hT3tO+Nh3LZNvRBKL+166SGDb6SHnevYVZI3rDd3W0++z2ch4wfsm5qBTwfUTbrLH0zfdwKZfA
	0F7h3qlwzROE5zQtUhKgeTXUfi8VglY9wAsn7zEteVdyHMDf7U2MKne4wlFm8GnjfCwjC6ps/
X-Gm-Gg: AZFdTZc42IenTuFpvoRSm87/bVuzBdeD5LerL8gH+xhLxsvCfXXAMk+amX5eA1tzZ1z
	dJSb5SazNd84spx/VHm7W1X8ZScqrIC39b6IP6cmbME5T5kEgVrSBARRFBxToFS4XJvnzb0UmWe
	mejkyW/5rNSK+a1vTUPTZOhMJ6njLwcXY0BffPjQh0V0ED4263+6mBgP6LcGTlnQFMMSxfI6MSc
	o+89VUoLRLNaHZcSoVl9WaQv+SjtEsGKQV+dTAlaRnh04w+ithmjGbwl3oPh18F29kitqjaQaZo
	ic7lqxaIgaYg/2Pxw1fRPDNjhuETPoqrzu59vOiWnnRIuDMaPSE8Z0PKUZil3veiWZ0Q9IBs6f9
	kc67H9wp/EIFkIQetMmdnP3jVj17pniyG0fNjmorrZ9qeYHRRwA3AFNlN4n0lQLEiRYj50JHXuU
	OR+NwQFJtdTPugtjcoLFJb/pLEBWCxE8LQD4fAca2Brl8y8AwX353dUxuxezJrigA=
X-Received: by 2002:a05:6808:4f65:b0:4e6:e72a:1ba0 with SMTP id 5614622812f47-57a0a516e7bmr39991846b6e.12.1796141000872;
        Tue, 01 Dec 2026 08:03:20 -0800 (PST)
X-Received: by 2002:a05:6808:4f65:b0:4e6:e72a:1ba0 with SMTP id 5614622812f47-57a0a516e7bmr39991791b6e.12.1796141000283;
        Tue, 01 Dec 2026 08:03:20 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ad644140b5sm68163833f8f.17.2026.12.01.08.03.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:03:18 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 17:03:09 +0100
Subject: [PATCH libgpiod v3 2/6] tools: factor out line event formatting
 into tools-common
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
Message-Id: <20261201-gpioctl-v3-2-569754d2229d@oss.qualcomm.com>
References: <20261201-gpioctl-v3-0-569754d2229d@oss.qualcomm.com>
In-Reply-To: <20261201-gpioctl-v3-0-569754d2229d@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Linus Walleij <linusw@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=10625;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=YggwjJqakCp9g9d1UOt5rHU629TvlljNXnGDFEzUpeI=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDu/BVLE8mYFvRj2U4DIVD0yZtQt7lwnsuUWZC
 NV6+FCejZCJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw7vwQAKCRAFnS7L/zaE
 w/iAD/4tuTs2vHo8HA0vUjzF+GTlUukDntFnhvc5oin0Kls8Jl5fyXHH9iG4PUEZOShIP2ymusg
 JLvFJn/jvLapeqVQPSecREXzJGbFtN1/BVX9ac+TXnHuFFGdEDwXmuEPKfHNKB7BJAOmwDMpjDY
 zbEZo1UfqdxMJs8CrcYi3oaRBNuwv96booXGBVRPWTogxigqRXdqgvMUmG44uD2+sKXyu1PXJk1
 3wjPrtLZBThCq+c/LS8qMxLXncKEfOiSrlAuGToFCAMpV7dfJjDvkRCa1lz80eUjfACE0fNk6i/
 FVFR3IvuHnemzDsJ40VNlB4yig7dqYNzcld4Qdh+ke3mXeIuHuQZYfXAmQTecAIwokG4JqstafE
 QTo3LVk29swyXSAqaTdCRXkEoRB5OYU/ArM+bR5L/vVW3q4OLrQ/S+7RcH9gY91N1mOAos9dE/e
 FsNJXOswuRBfTlWcu1mfbNMxSspAbVdU+WkQAz85IaTfis1I/fOd7+/5WXNv/8lBulgOsV/MSAe
 oapFG5e7NKCovTTmXo2VnFsbHEUtHkVkGe8Dr5H2i7Nb3luzPAlVbR+s2B1LMqG3H0sT33b+MKg
 hRzZSvrcpf7HgrUeQ2lwYR0xaY58G9UM0NCKI+mFE10Vt0n6haqkcssXZvekcDk/1nZXKhzMqOL
 PcqDkkldUImysow==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: JKUQWwBRf9jsVxrrBa5S9JsFEhdTvl3A
X-Proofpoint-GUID: JKUQWwBRf9jsVxrrBa5S9JsFEhdTvl3A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX4oEABtCU9bFN
 Fzu4nZNdXlLOAXYF4e6hr6Pq+FuoJPyQNdy3boNiq1Wrodle7lXoWKmMiM6sMAQFNtgr/XeDZgX
 vWqrN0lLMqluVG9PSGG2z0b60pTP6WZXaKcHgeh6g9pqAcS6+OvE47eOc5hSAKA5L1eYtv9przo
 Nsh7syvtrst3Tz/FPX7kMR7PaejZITCXqzVQbiFh9QmIiebV3HZ/zL5pZQSzIkJbP3w8asa6fgX
 fKIx/ozsn+z7EQY0zlN5eEAl/hYRiykkMdE+8iz98BWSzHvvHPmz71DgFGaT8GgTIjg4mqJT42n
 Z/iG2eRcVmeK4odGXfvyjyIg+8Wo/o2Q4HlPnqVI8KR7sBPX7VnxXP5H2DsNhMCyuAUTkKXYY0B
 5g0vD9GyjA9Zrt3Yw/zkeCQoT2uR73fqJKdSFpMCFKmu0x5fLgZr9h7GA2BWSd1CixANa4quQKP
 jGKbS2tLGB4t/8DR5MQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX8DdMsDw9XHuz
 uD4GHfHRrbX2bgJhq7ptunredBGhVzofUfZVzw1QjfohYMcaX+Z9KSUzVE50IN02qN1YEop3X18
 4zjofvuMyBui7BzKWFNgxZ+PkFs3vxQ=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0eefca cx=c_pps
 a=AKZTfHrQPB8q3CcvmcIuDA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=uYVbPbFms7MKtc3rY-AA:9 a=QEXdDO2ut3YA:10
 a=pF_qn-MSjDawc0seGVz6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010063

Move helpers used by gpiomon for formatting of line events and printing
of the help text for format specifiers to tools-common so that both
gpiomon and the upcoming gpioctl can reuse the same code. While at it:
refactor the code to avoid taking nine positional arguments in
print_event() in favor of structs holding the formatting options and the
event details.

Acked-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tools/gpiomon.c      | 128 ++++++----------------------------------------
 tools/tools-common.c | 142 ++++++++++++++++++++++++++++++++++++++++++++++-----
 tools/tools-common.h |  20 ++++++++
 3 files changed, 166 insertions(+), 124 deletions(-)

diff --git a/tools/gpiomon.c b/tools/gpiomon.c
index 2b9a69b8aea60d62d42b34dae510ac0a83e0f013..2846603173ec3ddf44d79764e027cbead751d3ed 100644
--- a/tools/gpiomon.c
+++ b/tools/gpiomon.c
@@ -79,16 +79,7 @@ static void print_help(void)
 	printf("  -v, --version\t\toutput version information and exit\n");
 	print_chip_help();
 	print_period_help();
-	printf("\n");
-	printf("Format specifiers:\n");
-	printf("  %%o   GPIO line offset\n");
-	printf("  %%l   GPIO line name\n");
-	printf("  %%c   GPIO chip name\n");
-	printf("  %%e   numeric edge event type ('1' - rising or '2' - falling)\n");
-	printf("  %%E   edge event type ('rising' or 'falling')\n");
-	printf("  %%S   event timestamp as seconds\n");
-	printf("  %%U   event timestamp as UTC\n");
-	printf("  %%L   event timestamp as local time\n");
+	print_event_format_help();
 }
 
 static int parse_edges_or_die(const char *option)
@@ -254,115 +245,28 @@ static void print_banner(int num_lines, char **lines)
 	}
 }
 
-static void event_print_formatted(struct gpiod_edge_event *event,
-				  struct line_resolver *resolver, int chip_num,
-				  struct config *cfg)
-{
-	const char *lname, *prev, *curr;
-	unsigned int offset;
-	uint64_t evtime;
-	int evtype;
-	char fmt;
-
-	offset = gpiod_edge_event_get_line_offset(event);
-	evtime = gpiod_edge_event_get_timestamp_ns(event);
-	evtype = gpiod_edge_event_get_event_type(event);
-
-	for (prev = curr = cfg->fmt;;) {
-		curr = strchr(curr, '%');
-		if (!curr) {
-			fputs(prev, stdout);
-			break;
-		}
-
-		if (prev != curr)
-			fwrite(prev, curr - prev, 1, stdout);
-
-		fmt = *(curr + 1);
-
-		switch (fmt) {
-		case 'c':
-			fputs(get_chip_name(resolver, chip_num), stdout);
-			break;
-		case 'e':
-			printf("%d", evtype);
-			break;
-		case 'E':
-			if (evtype == GPIOD_EDGE_EVENT_RISING_EDGE)
-				fputs("rising", stdout);
-			else
-				fputs("falling", stdout);
-			break;
-		case 'l':
-			lname = get_line_name(resolver, chip_num, offset);
-			if (!lname)
-				lname = "unnamed";
-			fputs(lname, stdout);
-			break;
-		case 'L':
-			print_event_time(evtime, 2);
-			break;
-		case 'o':
-			printf("%u", offset);
-			break;
-		case 'S':
-			print_event_time(evtime, 0);
-			break;
-		case 'U':
-			print_event_time(evtime, 1);
-			break;
-		case '%':
-			fputc('%', stdout);
-			break;
-		case '\0':
-			fputc('%', stdout);
-			goto end;
-		default:
-			fwrite(curr, 2, 1, stdout);
-			break;
-		}
-
-		curr += 2;
-		prev = curr;
-	}
-
-end:
-	fputc('\n', stdout);
-}
-
-static void event_print_human_readable(struct gpiod_edge_event *event,
-				       struct line_resolver *resolver,
-				       int chip_num, struct config *cfg)
-{
-	unsigned int offset;
-	uint64_t evtime;
-
-	offset = gpiod_edge_event_get_line_offset(event);
-	evtime = gpiod_edge_event_get_timestamp_ns(event);
-
-	print_event_time(evtime, cfg->timestamp_fmt);
-
-	if (gpiod_edge_event_get_event_type(event) ==
-	    GPIOD_EDGE_EVENT_RISING_EDGE)
-		fputs("\trising\t", stdout);
-	else
-		fputs("\tfalling\t", stdout);
-
-	print_line_id(resolver, chip_num, offset, cfg->chip_id, cfg->unquoted);
-	fputc('\n', stdout);
-}
-
 static void event_print(struct gpiod_edge_event *event,
 			struct line_resolver *resolver, int chip_num,
 			struct config *cfg)
 {
+	struct event_format_opts opts = {
+		.timestamp_fmt = cfg->timestamp_fmt,
+		.fmt = cfg->fmt,
+		.show_chip = !!cfg->chip_id,
+		.unquoted = cfg->unquoted,
+	};
+	struct event_info ev = { };
+
 	if (cfg->quiet)
 		return;
 
-	if (cfg->fmt)
-		event_print_formatted(event, resolver, chip_num, cfg);
-	else
-		event_print_human_readable(event, resolver, chip_num, cfg);
+	ev.timestamp_ns = gpiod_edge_event_get_timestamp_ns(event);
+	ev.offset = gpiod_edge_event_get_line_offset(event);
+	ev.event_type = gpiod_edge_event_get_event_type(event);
+	ev.line_name = get_line_name(resolver, chip_num, ev.offset);
+	ev.chip_name = get_chip_name(resolver, chip_num);
+
+	print_event(&ev, &opts);
 }
 
 int main(int argc, char **argv)
diff --git a/tools/tools-common.c b/tools/tools-common.c
index 4a61ec672576a19a67b909603c83019fc2b9885e..eec51acdb3110bfeb940f4ff0f925bec1c639b7c 100644
--- a/tools/tools-common.c
+++ b/tools/tools-common.c
@@ -325,6 +325,20 @@ void print_period_help(void)
 	printf("    microseconds respectively.\n");
 }
 
+void print_event_format_help(void)
+{
+	printf("\n");
+	printf("Format specifiers:\n");
+	printf("  %%o   GPIO line offset\n");
+	printf("  %%l   GPIO line name\n");
+	printf("  %%c   GPIO chip name\n");
+	printf("  %%e   numeric edge event type ('1' - rising or '2' - falling)\n");
+	printf("  %%E   edge event type ('rising' or 'falling')\n");
+	printf("  %%S   event timestamp as seconds\n");
+	printf("  %%U   event timestamp as UTC\n");
+	printf("  %%L   event timestamp as local time\n");
+}
+
 #define TIME_BUFFER_SIZE 20
 
 /*
@@ -357,6 +371,119 @@ void print_event_time(uint64_t evtime, int format)
 	}
 }
 
+/*
+ * Print the line as 'chip offset "name"' or just '"name"' if show_chip is
+ * false. Lines without a name are always identified by the chip name, if
+ * known, and the offset.
+ */
+static void print_line_desc(const char *chip_name, unsigned int offset,
+			    const char *line_name, bool show_chip,
+			    bool unquoted)
+{
+	if (!line_name) {
+		if (chip_name)
+			printf("%s %u", chip_name, offset);
+		else
+			printf("%u", offset);
+		return;
+	}
+
+	if (show_chip && chip_name)
+		printf("%s %u ", chip_name, offset);
+
+	printf(unquoted ? "%s" : "\"%s\"", line_name);
+}
+
+static void print_event_human_readable(const struct event_info *ev,
+				       const struct event_format_opts *opts)
+{
+	print_event_time(ev->timestamp_ns, opts->timestamp_fmt);
+	if (ev->event_type == GPIOD_EDGE_EVENT_RISING_EDGE)
+		fputs("\trising\t", stdout);
+	else
+		fputs("\tfalling\t", stdout);
+	print_line_desc(ev->chip_name, ev->offset, ev->line_name,
+			opts->show_chip, opts->unquoted);
+	fputc('\n', stdout);
+}
+
+static void print_event_formatted(const struct event_info *ev,
+				  const struct event_format_opts *opts)
+{
+	const char *prev, *curr;
+	char spec;
+
+	for (prev = curr = opts->fmt;; curr += 2, prev = curr) {
+		curr = strchr(curr, '%');
+		if (!curr) {
+			fputs(prev, stdout);
+			break;
+		}
+
+		if (prev != curr)
+			fwrite(prev, curr - prev, 1, stdout);
+
+		spec = *(curr + 1);
+
+		switch (spec) {
+		case 'c':
+			fputs(ev->chip_name ? ev->chip_name : "unknown", stdout);
+			break;
+		case 'e':
+			printf("%d", ev->event_type);
+			break;
+		case 'E':
+			fputs(ev->event_type == GPIOD_EDGE_EVENT_RISING_EDGE ?
+			      "rising" : "falling", stdout);
+			break;
+		case 'l':
+			fputs(ev->line_name ? ev->line_name : "unnamed", stdout);
+			break;
+		case 'L':
+			print_event_time(ev->timestamp_ns, 2);
+			break;
+		case 'o':
+			printf("%u", ev->offset);
+			break;
+		case 'S':
+			print_event_time(ev->timestamp_ns, 0);
+			break;
+		case 'U':
+			print_event_time(ev->timestamp_ns, 1);
+			break;
+		case '%':
+			fputc('%', stdout);
+			break;
+		case '\0':
+			fputc('%', stdout);
+			goto end;
+		default:
+			fwrite(curr, 2, 1, stdout);
+			break;
+		}
+	}
+
+end:
+	fputc('\n', stdout);
+}
+
+/*
+ * Print an edge event either in the default human-readable format or, if fmt
+ * is set, according to it.
+ *
+ * The chip name is always used for the %c specifier and to identify lines
+ * without a name. show_chip only controls whether it's printed before the
+ * name of a named line in the default format.
+ */
+void print_event(const struct event_info *ev,
+		 const struct event_format_opts *opts)
+{
+	if (opts->fmt)
+		print_event_formatted(ev, opts);
+	else
+		print_event_human_readable(ev, opts);
+}
+
 static void print_bias(struct gpiod_line_info *info)
 {
 	const char *name;
@@ -493,18 +620,9 @@ void print_line_attributes(struct gpiod_line_info *info, bool unquoted_strings)
 void print_line_id(struct line_resolver *resolver, int chip_num,
 		   unsigned int offset, const char *chip_id, bool unquoted)
 {
-	const char *lname, *fmt;
-
-	lname = get_line_name(resolver, chip_num, offset);
-	if (!lname) {
-		printf("%s %u", get_chip_name(resolver, chip_num), offset);
-		return;
-	}
-	if (chip_id)
-		printf("%s %u ", get_chip_name(resolver, chip_num), offset);
-
-	fmt = unquoted ? "%s" : "\"%s\"";
-	printf(fmt, lname);
+	print_line_desc(get_chip_name(resolver, chip_num), offset,
+			get_line_name(resolver, chip_num, offset), !!chip_id,
+			unquoted);
 }
 
 void print_line_vals(struct line_resolver *resolver, bool is_unquoted,
diff --git a/tools/tools-common.h b/tools/tools-common.h
index cd07530b8842be005a5875d347040f88e86a9bf1..e981c7c74a98ba4e0cdaa19361e8229a2ecd158e 100644
--- a/tools/tools-common.h
+++ b/tools/tools-common.h
@@ -48,7 +48,27 @@ unsigned int parse_uint_or_die(const char *option);
 void print_bias_help(void);
 void print_chip_help(void);
 void print_period_help(void);
+void print_event_format_help(void);
 void print_event_time(uint64_t evtime, int format);
+
+struct event_info {
+	uint64_t timestamp_ns;
+	unsigned int offset;
+	int event_type;
+	const char *line_name;
+	const char *chip_name;
+};
+
+struct event_format_opts {
+	int timestamp_fmt;
+	const char *fmt;
+	bool show_chip;
+	bool unquoted;
+};
+
+void print_event(const struct event_info *ev,
+		 const struct event_format_opts *opts);
+
 void print_line_attributes(struct gpiod_line_info *info, bool unquoted_strings);
 void print_line_id(struct line_resolver *resolver, int chip_num,
 		   unsigned int offset, const char *chip_id, bool unquoted);

-- 
2.47.3

