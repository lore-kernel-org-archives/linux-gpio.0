Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829575;
	b=fE7Xx6gzueauafI2VY5cejRHRXAw8hxfVcn8IwU5aWT/GD/G5NncHxmlmiBtxgnCR1YH
	 7y43wZ7uo0P3igB6CmcPuBO0ZrgY0fDxd+njZVtuaUsXYAjWc/LIsWD499v5p0x/ZgmIe
	 ltM2S3AX4T5MWVvAgqBytzTI0/uBqjv/U+xtiQDOXAdox/x3996+NBhBNKf7lrpx10bfZ
	 5UvGB2BSroEt+8CNS7Sc8aanuwrn1+lE0QVUNmf5MjYy3oL8OJfRIsaozThz2rDz5mjK8
	 xmiuz9rUhJQUp8leMozl+qYns7gMIg3PBCOP2pCLFYWihBnxOWlTaTOB+k+TvD72XmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829575;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UkdA3ZErQRzkIP2OiqkVEAu6pKJIL6yME1zZ+xde0JE=;
	b=k+qpHsWy2J4Z1Q0aBoWOujzUq/GdMhRywRsLP1Tq5zN6HMPy+NHV2ocyGRBZJjcaU/Ql
	 33Nj/DjYqYV3xVgs7Fonl3J4sX184TViymi4S7F5zHgWmglB3LS5aufrNFpbMV09BmDUC
	 ykmPldRi5HtQxB/Oxiiw4iooY3CKhFrWDt7KzNI8ulTagVn20/I75C4cKneqqkzYyVaPg
	 L/OK+kK221cQxPRXaGsQgeEEQIAqtNDy86QREdoPP3Y4c8XHxKxpICD789+IDG+0rMD7V
	 iAC6Eg4gPYMs0BOSO5A2eedBMkFHs44q0hnF0HnUewU6m0qh2AV+Ere0lEmVRylnAQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iu2KHqAw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Wbf6Q/hx";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06D1F606A33B
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:19:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06D1F606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iu2KHqAw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wbf6Q/hx
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASkgk2234391
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 15:19:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UkdA3ZErQRzkIP2OiqkVEAu6pKJIL6yME1zZ+xde0JE=; b=iu2KHqAwz9nIJa1m
	dT9rBYtosQQtZrw9C6xPAd1RNtjW+bhNzF17IbKhKNk/023ZrHlZdRHgET9Ai0IK
	pzO2N87eVmt5joIPgKVyHlRQgD2eJs0n0tLPNo8o8etq+TQsARQudTWRmwWO/fYl
	Uu15UMY/Bd7ApW1AuWNku2sKK8lGTvNOQNnhMFPC+ZlKsXinKWKEjVR+5z9cIV8e
	aK2YeXBErzwiBL27zJ4jRpnxLb/Wy7GfX3U3fkSVp1f4NmNJJchITtuAsvxmY8DX
	AZbFnxl6Bo/EItZNUscqOOsA7yG9GKF2jqCJkGKtNd+Kxsvdp6vSt1QEnNxkxfwa
	Y70Log==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtck11j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 15:19:34 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f02305c383so221226e0c.2
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 07:19:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796829553; x=1797434353; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UkdA3ZErQRzkIP2OiqkVEAu6pKJIL6yME1zZ+xde0JE=;
        b=Wbf6Q/hxa55oF9hKdKgQycoSEVeeXdNFc+9BSR9bCckMYTjUtmTyrbFOck3cyEyACl
         w8mFmLJftPh0+DCNIii/T92xBh8uIWcyJNJVfSH2Ma35f3nH4jP5xbg17x2LELuvHBBn
         Q8azhKJcVruB9koKtHJ0Yft9q9YSKb/1xIXp02GyqfmLT8ZuxDEUJjydLRUGDDw9zyXa
         1CQfVGkvu9sK+dWTjIHBsteqbLI2a/ZdYZvBN/IjgC07sv1MoNoUz0oQR0xhUcbyg+yu
         01rt6Z6lTUZXfyBRgAxjw5DEWWZiEmFIPVmVDdZXdYqXDpuGYzEJ/hsw5qjkySIOwXXY
         h4nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829553; x=1797434353;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UkdA3ZErQRzkIP2OiqkVEAu6pKJIL6yME1zZ+xde0JE=;
        b=0lDuDDZgI2xWOTKh2VOOK+4KDKrbriket7HuNTE3EBdZcEu5ub0QmSKYUXRGOt81UY
         dBjGNlBmJ+d78B63J/gd+B9twGRRrZaPKUrxTLhMjYESPONKxQcmrS95PcFt7tWMBOWS
         INXNZQK3fWuXgsEduWkRiUPnaIELJziYlR9I7yQsVVYuvs7ZxVNUG2gIEm9v6861f36d
         PiQe9azbtEjvRRA55ntDL2D0qhp5MAUa5o5u2V8qn3sk81LH2NRfq842Wwvp1dWm6ody
         EqlMk6jCvo0FejOrd0aBQndGXPIciLA7TEtZ9QrcOPoB1o2RG8hAqhEDcawIvVNrk4Gz
         3BcQ==
X-Gm-Message-State: AB4q+uFtKOoJ4nLoj8lHUQCFzuiisAKTjzBDcLNzOnloaH3Hb4/ABfbd
	6y73LcsDQsZKIDpqxHJW7107gWfrXmLs7e50Vn9kJ7jMYgJD7iqIqcZ8rM/aT/g9fn4mTboI8Ko
	V93K39goTertnRCzk81lTKF3cT+JFNxh9DMtOC2zIIWHUtGP57zPTB/Okk/mltt0l
X-Gm-Gg: AZFdTZeEtzd0DlHPlTw9xDMmp3I+7IayqlUrA6GOCrINeofE5OMZpXfFh3ttC4OzxzH
	EmeRvBBekETXqhNL4jp4lP9QOBdO2pAxgFzKVr7AA0zdQ0txyRrRXOr3ucGwnDRhsoTFHyqtk1U
	YgeVO+4Yl0dLa1NT1gJDSt2XMuELD4//OUP8eq98lhhlQn74rmsOsIQCtDfgGqFsLKkNhUpB/EU
	uztqovyUbNevh83CYMFyrHWuh+hFb0Y6lpFysYT1TdCd5/q8o7yFlwDyJ02GxB8Pr241lmP4+eg
	scGQ9IKkPY83ugagc3FisdY3wNrNDmhwEjlDBb/Jgcm1KYMR2aNg7ZfotYRR93EA6Gs0HCzfh6o
	kUXNpO/Av0XkCexnUouJXtsseTWtAtpMNuj/SEuZ08JjZbNCMBcrHTwQvNcYCye6P5pw/c/SC1J
	1nBnyRn0557nGhSiwzaFOivVvkXtB1AeriutTyCJvEi+fJYGne9ZP9m4BJIlnhJfc=
X-Received: by 2002:a05:6122:21ac:b0:5f0:52d8:1b69 with SMTP id 71dfb90a1353d-5f05337b807mr1054530e0c.23.1796829553467;
        Wed, 09 Dec 2026 07:19:13 -0800 (PST)
X-Received: by 2002:a05:6122:21ac:b0:5f0:52d8:1b69 with SMTP id 71dfb90a1353d-5f05337b807mr1054502e0c.23.1796829552972;
        Wed, 09 Dec 2026 07:19:12 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm6906328f8f.59.2026.12.09.07.19.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:19:12 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:18:37 +0100
Subject: [PATCH libgpiod 27/38] tools: gpioget: hold the lines of all chips
 at the same time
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
Message-Id: <20261209-gpio-tools-fixes-v1-27-e2ffe46c3fc3@oss.qualcomm.com>
References: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
In-Reply-To: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3061;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=ArwUFkAO/bRlaJ7xWU6dRiDABkHBm//1V/grexUqPY8=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGXE+5qL0wW/AJMbpRpgdaRNkBjefToFMQRN+n
 ZJlEr8lQv+JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlxPgAKCRAFnS7L/zaE
 w17BEACZCf3EVByicDC5pG8pZ9dMXsKI2gW5HIQaWSzSUMY0yqJqJOqr3lZKyl4Nf9y5sgs6rKV
 saTchFcrq1d9+AR6zUbD//125qwU/iASf87xPCeCVgeK3F5uWOeDcPUUnqDNIypA9y/qsdWPnaz
 7ms6d5s6j11JsfvImTqZf+Fv134Kp8hgQtBOlq7xKRknZp+2Rl0zuFFvZIehXOM/ATKwGXPj3KX
 pNaCtWFKpqKhpceGIBVUzxM8MCCSdmxFaG1GbZYlR90JbpG7naQYQKBTtfqZJYqOEdzH5zrpohT
 qfzLQwH4PhSlrKVoQHZ/pMJ0gwb/VONRm2u0GtBEH0W+C0LttO7kZBG3Mslw6SOxynzekq5v4nm
 OCU/zATXbzFLzx8c+gA92HXB4gBNOm/rxTThqWVxhYIzkckiiDUlfOJp4exJvjdsKceMOxi7Pdq
 04FXTyYG9YHMuJweO00b9UK1kI7oyHSLkiQPdM7nZa3vju61+1HLqdaU1NTsqXIuuCp9NOyyfKj
 5r4f7qh0Q3YWqJC28qoEDouOBsCOCLgaJnyXR8nCuya1Rj/46rA2G8DSqDSoSd7Dev2odYX0pk9
 frI/5PlGowI/3r+TiB4bMzyfSvrNqEY8Ln7nPQ4Gmcni1CoAap5vPTm3eQmec2GKXB7RzyxyxfF
 SKXUiXp+kXOhugw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-ORIG-GUID: cD6zs1u8O7uoF1-8wWtY5DY9vEwq9hPe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX6pGcljSgodE1
 hTXj3pYshc7ptHBclQUOntVwGPEJwajegD3FFK6wgNVv94jm00t/kzbB5GiKN0wfJqVAsuCSfMX
 +qq5QicBYIQtA5YFY1AQZx03Ve8cqYw=
X-Proofpoint-GUID: cD6zs1u8O7uoF1-8wWtY5DY9vEwq9hPe
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b197186 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=kJwAhlgB2gnhKwzw:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=eJAgyd3ASu-yQVM7IkcA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfXyHKuC7+AvgZj
 1Qhozlblu+4RjygfwQPoXtp2OeNMDl6eRzZB0t2SMI1WQnPsnze2zqs95vyYC1lvCZvXDoZs6ZG
 2sxO2CCDEIOUyIilaSiDsD1I/dfF9W/xzJGop9NCfJW2t9b6puZMAcU1zTfRiX3aR5BCCwmixaj
 ZWQDYMMcPlRUdq96DNnaYpmi6AqlsTAjy6fomdtYCZDkxgrOo52/GgD92e/VwGUc1yABqN7+Ifa
 5xislpk1E465zIyQ+ob8CAjBUsBZszCtugsX2KynTxdyrqWZklezzdTj5nmWVjcHEzyEJCcsOrT
 +axciTmVNJb7SD9TtZuabbwKiJDvV3ixUigpOkj0jMGZTqfoo8m1/djiP2zEI3MiARksiUm6K6g
 kbsUdJCjxPd0jg9G16cMDcWBTDhdPRI45U2X3bUHBod/OGdt4OMlft6t/Z+pmxPc07YMKNFVzQm
 I+TZ6LXaj6m5TpYyyEw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

With lines on more than one chip, gpioget requests the lines of a
chip, waits for the hold period, reads the values and releases the
lines before moving on to the next chip. The total time spent holding
the lines grows with the number of chips and the values are never
read while all lines are configured as requested:

  $ time gpioget --hold-period 500ms foo bar
  "foo"=inactive "bar"=inactive

  real	0m1.012s

Request the lines on all chips first, wait for the hold period once,
then read all values and release the lines.

Fixes: 8ffb6489286f ("tools: line name focussed rework")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tools/gpioget.c | 28 ++++++++++++++++++----------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/tools/gpioget.c b/tools/gpioget.c
index f0257129c060abf942dffef7a7e870cdab1e3c8d..e98e98e47e7bb83b4884a32896ecdb20419cda6a 100644
--- a/tools/gpioget.c
+++ b/tools/gpioget.c
@@ -135,7 +135,7 @@ int main(int argc, char **argv)
 {
 	struct gpiod_line_settings *settings;
 	struct gpiod_request_config *req_cfg;
-	struct gpiod_line_request *request;
+	struct gpiod_line_request **requests;
 	struct gpiod_line_config *line_cfg;
 	struct line_resolver *resolver;
 	enum gpiod_line_value *values;
@@ -157,9 +157,10 @@ int main(int argc, char **argv)
 	validate_resolution(resolver, cfg.chip_id);
 	validate_num_lines_per_chip(resolver);
 
+	requests = calloc(resolver->num_chips, sizeof(*requests));
 	offsets = calloc(resolver->num_lines, sizeof(*offsets));
 	values = calloc(resolver->num_lines, sizeof(*values));
-	if (!offsets || !values)
+	if (!requests || !offsets || !values)
 		die_oom();
 
 	settings = gpiod_line_settings_new();
@@ -199,28 +200,35 @@ int main(int argc, char **argv)
 		if (ret)
 			die_perror("unable to add line settings");
 
-		request = gpiod_chip_request_lines(chip, req_cfg, line_cfg);
-		if (!request)
+		requests[i] = gpiod_chip_request_lines(chip, req_cfg, line_cfg);
+		if (!requests[i])
 			die_perror("unable to request lines");
 
-		if (cfg.hold_period_us)
-			sleep_us(cfg.hold_period_us);
+		gpiod_chip_close(chip);
+	}
 
-		ret = gpiod_line_request_get_values(request, values);
+	/* Hold all lines at once, not the lines of each chip in turn. */
+	if (cfg.hold_period_us)
+		sleep_us(cfg.hold_period_us);
+
+	for (i = 0; i < resolver->num_chips; i++) {
+		ret = gpiod_line_request_get_values(requests[i], values);
 		if (ret)
 			die_perror("unable to read GPIO line values");
 
 		set_line_values(resolver, i, values);
-
-		gpiod_line_request_release(request);
-		gpiod_chip_close(chip);
 	}
+
+	for (i = 0; i < resolver->num_chips; i++)
+		gpiod_line_request_release(requests[i]);
+
 	print_line_vals(resolver, cfg.unquoted, cfg.numeric);
 
 	free_line_resolver(resolver);
 	gpiod_request_config_free(req_cfg);
 	gpiod_line_config_free(line_cfg);
 	gpiod_line_settings_free(settings);
+	free(requests);
 	free(offsets);
 	free(values);
 

-- 
2.47.3

