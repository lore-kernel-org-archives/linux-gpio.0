Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003288;
	b=5obTiMxuvfi1lim/RURWWT7Q1MO0+0t5TpcBv3v17z6inPHs0dW1EttSFWWYyp3MLxXm
	 ErQc8LgTsJ9NSGFdHmyPp3xvzFNm1HIc2FnRUw/7Qlum6AGi2McHRZnb4c/LyrBtDPktn
	 JlowimWNrFTEtLCQah8aZEU6tRkZOtym+0bfOC+h77DbzOIHiivKIwOScp37KsnaZLWzz
	 mgiAe4o3RI309JBxi3MBef7LxeKeXzqqaInLL1YwPOA1HAnuIPrQJh3sRymeYhZQ8/t7a
	 oN8HA64H+fFwA1orzHJ4w9v09Zqb8cLVk9dWw9MMihmAQ1rjDoECVQksRSr3qyhktyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003288;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=p2NSKQliXQdsGvlnP7cn01Ym7VkN8dIs9cRR09i82dA=;
	b=1IGqzpbl8BgZGyr2igzrVvJlhdf1lZ8KDfQ1NIKY7dW7N9YE0UVlVvds8AnLoR+pWJhN
	 Hn3zZJhF+4IhJqWVjhUUH+cvRKExn/P/ChDOCmzCLDVdfjmrjFVmj2bW4o82nMfDV5Ilw
	 czG4j2aOW3iDcpu2WiW/R7pNuTv3Bw5z09zDH18oC1jK8NidtnU6lDBUiLOIQJTv3o4iQ
	 elRBp4oonxPVZVygMzKKiS6ReYi+QNKc72mtPC1BuJM+xKKEWD2ro+dL/lx6QhjbDGFV9
	 XEy6KLdF5RtzDFAx5GbAFXBRMFrYqfg+WKW/XP/+ErokK36xf5djd1MKCVU80BqrxUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VPIusHvK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RTLwoi6e;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED4CA606A31A
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 15:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED4CA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VPIusHvK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RTLwoi6e
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvSHa897028
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 15:34:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=p2NSKQliXQd
	sGvlnP7cn01Ym7VkN8dIs9cRR09i82dA=; b=VPIusHvKKf4unbyzoMs6DjBK5vS
	7wbzK4PnBtktM/Z1QOPWgLYf5KTlsQetI5XEXS+Zc42dILMtMKCNJ70TJPRvRQ5Q
	FgO7IwRpxcI5gR47Sc1drTUbt6YQ3MMArMKRfmXinVjmmkWXf8GO+FsNmWvOASmu
	Dsp+ONp1VArWPJ77w6tikbZtLX8LsbW8nQPrdAp4moTh+eMKjWC8s421jSOnRbjn
	2QB2ql1wEjrIEynnyZb5IlzondjD5LX/gOrnP4nmHGKp/RAFh10Yr1SlSSiU2Sl/
	MNhpJVlUjGW7FU011X4LhS4c45QoQnr0fnYp7m/VY83k47LOPTRqqBS2SGg==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt91w75-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 15:34:46 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce1411068bbso833390a12.0
        for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 07:34:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797003286; x=1797608086; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p2NSKQliXQdsGvlnP7cn01Ym7VkN8dIs9cRR09i82dA=;
        b=RTLwoi6eSJFXXh5hLB+spHN6rEvrWKQdKvKO6JSyFo2OxbqjhMh/5UZP4TqNW1rFlU
         rLJ5YC1ah6JHBKV/KFdP3aQoy3Z8+50giGOZIALQCXugMkHtyrv5dYqOtD5UK2fAQVZb
         EmgnKrr5JHeCfSjPRFUJyn9mCaYeXihaUDLe1//M3FKy3DIePoEIGhBIqS8lG4CqCq5I
         0rkyOpRdsiIWs5pFDhTY2KcoSHUfbb+Xs8TMGR7JgxzA0LRGV0rohERe8tnzHET7z+pV
         Utcpn5oeUgNRLjyS0Vr8vN9h3RRawZI8D87gSmrCZeNQ605yNgn0vKifjCUs5Xyb7gt5
         H2cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003286; x=1797608086;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p2NSKQliXQdsGvlnP7cn01Ym7VkN8dIs9cRR09i82dA=;
        b=JNG38qF28vhU1KUJMKcHsys48cop5YqEUlkHzDz3ycbQg7qzzzxsLYlA2VwEm+GYSr
         FAWsET1nA7BKpmMuQFZzIJ50az53Np/KtrQxrJOTiZH14c1F3Rj37CxxbmQbRF/7ViEX
         cYqoQ9JTIgP6wYf/NInbX4Y2MAm6IzDBmGTuPEo02nTRBK5Q3awkkwyy4NzM5+I1sUOY
         sEUO/ZRBnMpl8G2UVmzuSaKWqYCvLnOOvkrensTcn/mqVUwi6w/lI/6cB5tsmYLtgUDG
         pYxV3ffz1b7vB5vKF+2/lKVUtT7lhgvsCB7ks4F10+vvDmaZzPS1nvDkyiUs92bInhZX
         WHmw==
X-Forwarded-Encrypted: i=1; AL+hErHePqiMyAKrSlCFjMtJJdgHjQPe5g8NUr9JgvMBlKGRBzUBv0+3AN0W+UawbJVIjeqTnxPOL60HXDJO@vger.kernel.org
X-Gm-Message-State: APuU4Z92wg4qXL4H7YYeL1VayNtD6QQNDVEKNHdLhGxJ6dO/tF76rZvZ
	MaTK7NSzoDaa1IbwYdFco3SZ3dcwfF2UtZXbGJR1+8VUR0+0IQE8Tjh4WPzNvzLpB4C5GKvQluW
	fz05TeuDLNlqdHW4ZK/ybA4bKr13cU6h3IUcwF0XRH1Y3l2qm6QuQNEHlXkbs/ss3
X-Gm-Gg: AZFdTZe6CVdyFxWO4KRk0ANLgp653QsJwjXoJncfiLRs18VNbUpXj4wGTIjssc9aR8X
	IWogP7VhT9lGKTnhljc00j5krkk5BNcnY1FgpYpsQOd43uTohMyXpuFcR3xpZdcBK2HlhuCE59G
	4JSmil2ifsZW9doQMwBMhArrFik7aidmA7TEKq4N8r0k6TmlAVZbEOfIi8P7pT2y+fa91YfAWcR
	LaSTIYf+gEjysqImeeYXFWE9/LwX6aupmkMjaQJ1/HOi0qQJao7x/aHs05aW6UmRx9xESzJbnx+
	YQsHzGALllT7oBCdfSF11LUO2LTltyoZVr7HY2qyBPnew6ukf8lm7z9QM0xb2wthYaBuGPCh4W1
	pVoDf/kIma6b7BFRg737A0Ap6s1lqGx+I1EaeE6MV0Wix5KFeVNx/Jo/NmF01cHhtZspQkLoFas
	/MoIiqBbrqNqbdc9wQW1DRFjfIR9N6J7tpIeupHi5GYISmBcSJc7EGfyI=
X-Received: by 2002:a05:6a20:c915:b0:3eb:4f29:e4b0 with SMTP id adf61e73a8af0-41f33cbb2f7mr3389846637.62.1797003285664;
        Fri, 11 Dec 2026 07:34:45 -0800 (PST)
X-Received: by 2002:a05:6a20:c915:b0:3eb:4f29:e4b0 with SMTP id adf61e73a8af0-41f33cbb2f7mr3389817637.62.1797003285208;
        Fri, 11 Dec 2026 07:34:45 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c72fe9sm1804975a12.13.2026.12.11.07.34.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:34:44 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Subject: Re: [PATCH 0/2] pinctrl: qcom: Add Seca TLMM support
Date: Fri, 11 Dec 2026 21:04:39 +0530
Message-ID: <20261211153439.1306248-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1795517583.git.yadu.mg@oss.qualcomm.com>
References: <cover.1795517583.git.yadu.mg@oss.qualcomm.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX69q6P1yRlFb9
 Fcg6k1WOqo2PkPL7vZ3j+zUG0dRhKZyJSzuo6pQBrHCWQ+pJxBSF1dYLMR8i2oIO1jxvc8BRFgB
 Z6vYezdlQiW3lV9pYANr1p+7gkYhRvM=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1c1816 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=yc9kpVLTWR7VttKJJ4EA:9 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-GUID: OrwOjh20PMOJJie5duD5MXdgFK0sSGHx
X-Proofpoint-ORIG-GUID: OrwOjh20PMOJJie5duD5MXdgFK0sSGHx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MSBTYWx0ZWRfX6cpz8lZ6si/d
 xzOZ7CadHo9Yq5drclhWoRNEL9r546TUqfW3REz0gzpcKzSnSbWV5MRg3NucViVI9n42vif8rCx
 klrRv4LGjgsEMP3m22MLmPVOh9Ffzam7cwpSpPcbUDgOlNpWYbZ33id62FEgbT3RM/oFODew/kB
 6qsZ1dH7nM+hOPiufjTug9Z6kF6Q9jmaxjcK8KrnKPR4kSO3aIh52gjBIFnOxkyXi+rFi+o/TLr
 I7RgyYdWcSenQamFM6AeGmLqijXD6YZu0lIyjlVKvhW5m4w+3GO9LrPZS5WLywYQPwK9DOfCEmO
 W5Ln9jiBYPa4hasqTx4t5VtNJtUfVVozPW+ybGc/6ZBTMtMC1qTO8WivD+OxbFWG/CmeXsikUaR
 fDLmKloZHI1XSg5GUwFMyJzON0lGEjNuWsbPB1fbWI4HJTgwEKHmTar1OGNZEBzcV64WQqHoSd4
 jBnkaDjefG3AR4E2kNg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110061

Superseded by v2, which has been applied:
https://lore.kernel.org/r/cover.1796221003.git.yadu.mg@oss.qualcomm.com

Yadu
