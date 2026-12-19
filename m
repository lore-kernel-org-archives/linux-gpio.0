Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797675602;
	b=JiqOgEnv6yKlTm+WCKlWUv4zVwNe6V86XRtYBXrNEBIAcn37BDt6PI/uqvr74ukBYAlI
	 BYGnEWYed6WGhygxFbkRN8158OzhG5LMz0bBHddeLWLL6k2MN4QkYWZIulrT/Lu0APoI9
	 LxpouASHeVbjNxjEtiWauPTiRyufYXSsf027yERGbpLYE2lUGWuX1ul8E5+bdjWCeHi4t
	 F5uWfDnzJQl2H5DFReVTm7wwLW5vaLcOTGN9dKWpnzYx0YJsLHK0gDN27KyRUaSIsh3iZ
	 QhmTc9pZid1draqssu/173CW+WFh71jnwtB+QbacxxVgwrGB+QVnIQmUIuP0qiHyHIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797675602;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EwLE3ND0vDf7EZNSFkjQmfcR7I7kbzPAGOmYWNDeC6M=;
	b=4uCaK3JlQ0M7whUGdZbghm8BAsN3+96CLqc67XZGCRveNTqbfY7Uzm9Vk9FVhj261XBI
	 SCq3TyRkTe7tLp1xqt5Zw8Q5prROQbSQ0N8OqhDn0FpegN+V5P9uVVqEu5C9ggotlArvQ
	 Egwa1Cln413Ms4hUpdwWlghDhxhzMAFj4PyLwzXBITuNIByiZS7jP+XBaMmaHrr+M/Ly/
	 PSXQ7Em+EiQOS4ycnEtlnnjMJfMbQCG8NVTkHg5KQzmLp4HTQweNbdNd3gC7gGwSXHC3x
	 RUDfcKHNzaah3aryYMsXt4hSIY1XG/MGqlQpicHXSN62Z47Zqh6xi92KbTkaWya7j1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eJ0VYTsh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DARVIsog;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AC1E606A332
	for <linux-gpio@vger.kernel.org>; Sat, 19 Dec 2026 10:20:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AC1E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eJ0VYTsh;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DARVIsog
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uK7B2074008
	for <linux-gpio@vger.kernel.org>; Sat, 19 Dec 2026 10:20:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EwLE3ND0vDf7EZNSFkjQmfcR7I7kbzPAGOmYWNDeC6M=; b=eJ0VYTshZAmLa/dB
	jiu8K76JabQRgnu9HSPGLzDyoJngNxjRUJJbZSHugAEf0GeEMHrUiOGVO5BXaL73
	7AGcorB5vEd9lfVxqXuMyRmpku+h6R5QwoDX9g9Vv08fKAnlhvCCRffjdP3VKcDX
	LnpF6UneJMU2iTUQTkfZnuzWJwMbRa/JDAqE2m2gzc5Y2QOVC9CDDLHz3a7KqpV2
	efLdZ7HriUfhWkMUmbGMkrBzndgfaNqoALxN4gEYSh0xTre30zsHfnb/fHBLOyfZ
	LlpqCtCASoOsExrGIHi9LVSjiuE1QdRLIIysVGeKHYFcVDK+6a8XadhCUJT0MNmW
	2W3TDw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k0j8c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Sat, 19 Dec 2026 10:20:01 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9524467e85bso5497485a.2
        for <linux-gpio@vger.kernel.org>; Sat, 19 Dec 2026 02:20:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797675600; x=1798280400; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EwLE3ND0vDf7EZNSFkjQmfcR7I7kbzPAGOmYWNDeC6M=;
        b=DARVIsog2yzh2BOicEg+IaY/YkJ7cQO7vjXStirLhtnSxOZTsTmO1eZm9Be1IaH5+m
         mmLOY2A/qx4OkRAkqrhVmzRR3B34GeO8uEal095FPkxGn+t0Ndpn/2QvipNEFwY8v1BY
         Z+0n48CyKJJrL9qUh6hNnk3TMPc4f5yxACDYdJeaXbd6VCDqO/eg/rZQLgb36LtwzyWx
         xuM3NvoW1ChtkwsNHda53X8aEw8ou211btuANw9OETzx8mqfpXkLFq+BgSPjizfzE9t3
         a6wGfX6SF9aqry4xErDqB36zBkPRVHBrmJivMiWJ7iOGcOiL2hJbtU17xgGbcLzD59pj
         ywxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797675600; x=1798280400;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EwLE3ND0vDf7EZNSFkjQmfcR7I7kbzPAGOmYWNDeC6M=;
        b=KOecbokih19nfa+uurXQESGrduE7JwLhezHBiKOD4KP1HBXr/KL58NubHevZI9QtiB
         zoK2HxYhzdWN3mO1wCsR2LJsCGKF5GzzD3TZtgpigQJiS7XwxhK+MKJpUYXq5SyOwxKa
         Se+sc8QWj2n2mZLqpNJgn8ezCfSrtB1WE2Pw62ZgxnTWRVjL0Zb2C4bKpTEYxAwxArZY
         Zi/M8we/Y0G7Ccv5XYBlmwgKdLl+lo6sKXMH1BpTrS+qu3NVEAxhlf494BVZj7g8eKQv
         9GgBjlJ9v4y8aVEFhx8ZGK+YOyqQ6+rPbEG5S9wcWGKYVdFsnbZ/QvQBZ3n2d2GQMjIf
         LQgw==
X-Forwarded-Encrypted: i=1; AL+hErEeGJlzGtD+vtXl64W4MuiAwen1oC0mGYKJh3AdqHNqN98zXhepuzSgvS2gb3jFlvwVEBn6tEwYSvoK@vger.kernel.org
X-Gm-Message-State: AB4q+uEN/rSwIOm4G4HbixbXdqUKyxyp3DWZ1KrtF+oAYwUlIHlXpeRa
	nnLlFbchgwS7bmXrT/RcgJiLkZprq1NtA3Zskym64eNF792r8+RUrb6sH7tpp48EaJAFVGYm2SN
	FqmHuaCA4FhsRhcCADQ+pl8V2lGTqvrn9S7IaMD/AGsefsAWUww6dEX1kYl6c13aG
X-Gm-Gg: AZFdTZf4cEkjm2Wp4+eiM45hxHQX6iFChqXjZ4HsK6CCbzxmHRMrm9h+F6y6geDG/s+
	kIkxpMSpY4sMBjZdH5pMVxdoUzEVp5qktclOfhs5sI+bd2A0xPgxeh5E1NROWbKYJR2G7PGFW1H
	Lg90skhOsjN7wpgX7g43ji4azOj51T5nfQ3rw0l31UrV4vJYoUjFkHwlK3JB6nUwi7G9XiSVFfY
	m3aI8kKMcANLnfo3oCiX9NFJH/lLQ16IBoD7AltGut1IDXGFiIkBU1WeXgko0bXoxTYJAf2guEI
	oJ1jmq95JF3hN/+9aH9/pygcp+j09TDfXjU70QV5VhOyoH8L0IudAuIH/uP4c+6NJh6ItRf+csT
	+yUwtvVwN8FVgTFrXpZqgRrshK6hqq35d1WU+o9BQlCL2yVbljfFGFzeNMddFADUVBKKqe1ZRJo
	wBcFRM0w==
X-Received: by 2002:ac8:6391:0:b0:560:48fb:6f4 with SMTP id d75a77b69052e-5606a64d51bmr23718171cf.3.1797675600268;
        Sat, 19 Dec 2026 02:20:00 -0800 (PST)
X-Received: by 2002:ac8:6391:0:b0:560:48fb:6f4 with SMTP id d75a77b69052e-5606a64d51bmr23717851cf.3.1797675599766;
        Sat, 19 Dec 2026 02:19:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3373sm30310166b.44.2026.12.19.02.19.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 02:19:58 -0800 (PST)
Message-ID: <30202df9-7a00-4ae0-bc1f-08a4907d24c4@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 11:19:54 +0100
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] pinctrl: qcom: hawi: add the I2C strong pull-up bit
To: Tyler Baker <tyler.baker@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>
Cc: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261219011332.67049-1-tyler.baker@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219011332.67049-1-tyler.baker@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0MCBTYWx0ZWRfX+AqvfJf0G2t4
 6XFC9AiWbjYDztsz8auOx485AYtOGoKSQYEPk9jS2yrKmo1hhOjJC/HVFkIx45PaEO2PzH590J8
 V99BDt0rnrlc/C6smv525KC8vA4Ri+w=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b265a51 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=oY3gIKAgedOVLBA5agQA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: 4baGvd4qZlyiFzsfFLFFCaHLHoVZLOeW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0MCBTYWx0ZWRfXwh+5lMO6mlTL
 45fIyaU7Soj/AQzVwtshTEBfl0gRohJ69Aub2RribAAUTkDYOA5r+CbfuCYPClSmwOXh/OBQPw3
 lyKdZzq0OyGNggrjbBuL2sN7syfFLXydgDsaUa7YZFDoNu7oDRnL15iwaeG1Y/2y3aJ/yKZ+EjB
 m+KTLDxO7LYJKzHW+E4EYRLKQSMY2Zxg8MFZmiy6mxv7YUqov34icLxyUKuD1QULoT9hA0cemf4
 HDl32bQBTb857Mi+6c9LWKrCup4LBRAQj+mWYTsJlGYcaK75AF+T+I9obI6Y6XUeixWCaUxwHb6
 7bZgTyvZOk1+F8hvYqEuNhhCjOj2R96QCe//TO4wLSh1tb8Pfb6WOh1Xtz0vqeN/jDMQX4n+zMa
 xa4jWnx/m9EyaTOL9A2BdpUKLL3KbqHCYrzAc6yFHmn4xG69gRbyibjJM4vcfvcFRTzrcMLo79F
 MVeIqW2JPimp1dXQ3Tg==
X-Proofpoint-GUID: 4baGvd4qZlyiFzsfFLFFCaHLHoVZLOeW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190040

On 12/19/26 2:13 AM, Tyler Baker wrote:
> The Hawi TLMM has the I2C strong pull-up control in bit 13 of the pin
> config register, as on SM8550 and later, but the driver does not
> describe it, so "bias-pull-up = <2200>" silently falls back to the
> normal pull-up. On the Hawi MTP that leaves the camera sensor's 1 MHz
> i2c9 bus too weak for its firmware bursts.
> 
> Describe the bit. As on the other SoCs, a plain "bias-pull-up" now
> clears it instead of keeping what the boot firmware set.
> 
> Fixes: 90700e10d2ad ("pinctrl: qcom: Add Hawi pinctrl driver")
> Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
