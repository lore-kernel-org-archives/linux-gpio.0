Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141009;
	b=F6XqheasSzX4Kt9L+8dLFNxFshuPsd9WD2OEJxIu7nRxw7UGUuN7F81aczjgEdmeTWTw
	 AS5wY0rEWbulxK4fhnKX12TCPdB9lyltWPLvEBf1AvVuxQotRFUiOAYb5rkBF/3r/gz/n
	 Q2ODkKWlU0J8lWm/oB8ZjVxJEYfBOq9+fuSnA84JUh55VWUX3vtvEMz9xhMsBpjXzWXCL
	 Rhu3K7alA+gsFRhKUn0eBWPU+PGXOUo5S9J25lNxPOfKmoVJabhkcPP6BDobZz2xzNnXv
	 fb+uk42TOvcwteM5Twyp24Rzm0U9/y23c/8nNyFFkSbwqs8Wsu6OTix5bsXWKd76Vjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141009;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jlK2iXCwLRe32h+CvPdlSalgDTMXR+vXDhCDl4IjtUo=;
	b=qX4mpjFvzS6i74inWSOM6Z/YRiEGzrNRMM4xSqX+bEKX4W7CTdrUM0b1UvBf2i8LS6pE
	 lYc+1QN3z+8BnzorIZe0OW/lBCY4/I8Jk3G1G8b7Y9N1104DFZL9drVeZ5laUAo9SHf1H
	 sSjCINb65Uc1Uy8CJqvOd9EdE6LWBLUDM9iW79wQ0XQDB/Rp1aXi7dklMjUBtRbIhUSmb
	 2LyVub107mWy3Md3ROAKRo+Mt/YvDQz+faW1MvwG5Aa+BU2t8kb/SjCPRieVM1u6Al1sU
	 /3W4sMmXRWmmm25pSI+HT9w30TBpR6s8ajOV6NTtOC/w2c2aaBD6j0WeJ0qxeTSKsoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k7t3Jnmz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kqMisY6T;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32815606A31A
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 16:03:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32815606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k7t3Jnmz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kqMisY6T
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7Guo2931631
	for <linux-gpio@vger.kernel.org>; Tue, 1 Dec 2026 16:03:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jlK2iXCwLRe32h+CvPdlSalgDTMXR+vXDhCDl4IjtUo=; b=k7t3Jnmzmds963OT
	rc/njdCJxVAa9w5bSPTq0QN9boVz+EX/ya0RauTZOaUZf6deikrWDykEC5002c3A
	CYYwr2ECUUMuG9ToddjZqnp+9Ppcp9lf8UBBS3870tMcjg0hlxepeHg7Ghut35i8
	6kkn53f+8+bxkWmhSv2xCqr/zpQ3epFS9AaRwVQ8LUN/tunp+h+DYcYHdpKhJeji
	0XA5OAnP4YgYQProElcr0wEuX16yw4mF90F4SYGQM2jE2YX5HbkuySOyQWk/syzR
	5Kg1you5Rp9HXIAIxxqn1Kn58iCJINxdVtwjDwmSgNdCIzTcfoMI0ksIIWrZUgt7
	CXHqHA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb636j9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 16:03:23 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b3a74ee77fso7825837a91.0
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 08:03:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796141003; x=1796745803; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jlK2iXCwLRe32h+CvPdlSalgDTMXR+vXDhCDl4IjtUo=;
        b=kqMisY6TqN9/YayI5hVkPXuumnEpm2vhgamOek7s9V+Kp5TC6n2RSv7hNgftEDlhQC
         Vje2dkyBQQnGiZjjzX9IqGy/BchcKujRF/tsGtYWf8l2YkUpjgn5ni8qnEtogpL5RFFv
         +/+b2pdCmvVAAcE2vPWyFd+wQzIPp1017TxrJO+KzilUDR6jmDKmnB3lV4d6yh53pMU2
         iiv76QhVTtJ/AoAVQ54Y2nbsogFKI2FeogC55Y8dHpnwHTVrfEOfYnZ+6DzvdZAzw2df
         +z7l4nPEnbkBWTJh0Yli6jO1ZsCK74zPVc6Kqb47I1xYK8ZrLU3E3Ufus6TVTm/iOl9S
         LPLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141003; x=1796745803;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jlK2iXCwLRe32h+CvPdlSalgDTMXR+vXDhCDl4IjtUo=;
        b=J/l25/9Ns9028SJAVmeDbiIT3gLooMUythAJf2T+5JlRAOZ8Hd7AZPwm9gzoT0zdVm
         X3dHhxT1NuY9rA2GKW8iKvRj3c4kKgOMI0Gk3q1285yxsRy5C9pJHNuYhm13uFV0EAQK
         pxX8KwvNedOC6MWylXEgGGf8OLpwIxC1TgvejVs8xgnNyVvq6YnY+eCmQF8GiWw1MFr6
         D6jJdeNy2+/YuJ5hBHYRjg5BOTIpnqW+bTkzYwcune8JBKtKzZxieK3XpPzCOQ6P+LcV
         M+7MNrSXmaTRQXb2gENQHB3thLnu4KD1WUEBe82NMTD0P9hFdDe1oNKrY5MeS3Ge71LU
         iW+A==
X-Gm-Message-State: APuU4Z+X+LJzTeZM8b/7iVCrJ6GGxsGCvTZ82L5COLk0BkJxe/zH/2UE
	zQNj628bPTwb2Q2ynz3sDbWVcki49v+5sv+DER9+NuId2ioVnrgU4R/BUybK13EIjgUE0mcpnMG
	q7DE5xyoV85SdOpDHIoVAJtft/DcEM0j0yFYS4+JojEQu9+fdDRuWSwtn6tzKMFNh
X-Gm-Gg: AZFdTZfclEuRtZhWq+1F7ST9vKuLFgMDW2F3nTEw6EocOUjaqXw4jrXR6vu18zgMq1Y
	C3uq219dYkq3lHasRjfcOclqwxL86pNgcM/u1PX7+Eyzp2zV/CqWM4MVNQ4FcdCGmYg5gpgKbJJ
	NzBQz5rSGae/ItsCPzp0BorVDw1cLuOX1yhOZqkP5f8jZ9R56RXHd9Ytayi8hixD53zwM4COl0E
	976UZt7lihL97gYKwVwYVZLZmU/1JshKU0P1TF+neanwYfP3zQoUvPvYlzK6Qdcqsv9qfvX8J5U
	yocZEnhq9HvaSS6BozGQMkQg6pGlpt7wOzMP1UtDegPMh2+l0HCnRKkFAU6Vmng7CF4/sZoBtJU
	H4UI3k/qTF+b5YVtwrQeNia4/+pHdHZuR9wF064wy8FH8Fp5NTWc2yOTDYF4ZSpVdoOEatE/fm8
	80c7rMKHVNbU6FmkvatCmEsZqpaKxNlGMaMZvJGfM2Q74XI9wUakDtI6fHErg9F08=
X-Received: by 2002:a17:90b:4a48:b0:3b0:a757:e372 with SMTP id 98e67ed59e1d1-3b41c987b44mr34728326a91.47.1796141002748;
        Tue, 01 Dec 2026 08:03:22 -0800 (PST)
X-Received: by 2002:a17:90b:4a48:b0:3b0:a757:e372 with SMTP id 98e67ed59e1d1-3b41c987b44mr34728297a91.47.1796141002248;
        Tue, 01 Dec 2026 08:03:22 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ad644140b5sm68163833f8f.17.2026.12.01.08.03.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:03:21 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 17:03:10 +0100
Subject: [PATCH libgpiod v3 3/6] tests: bash: allow '=' in line names in
 shunit2 helper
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
Message-Id: <20261201-gpioctl-v3-3-569754d2229d@oss.qualcomm.com>
References: <20261201-gpioctl-v3-0-569754d2229d@oss.qualcomm.com>
In-Reply-To: <20261201-gpioctl-v3-0-569754d2229d@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Linus Walleij <linusw@kernel.org>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1060;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=GgUSXreXgnAStAe6UuNpzHlzcjzVXua6qxjluZB61s4=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDu/CFnNL237DY5zbn4eh2M1LkukaRe6Se17VD
 oR4hy+50cCJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw7vwgAKCRAFnS7L/zaE
 wzUoD/9MRUmUIrOWfBdz1SZCrrWJ65noeQ5Ej8+jOCHCjuc2qpG246MBpLJ96/vCZfBL7cjuXIr
 BWJOtWefMHCLktyVJF9tnyCC3ivhMhv9dHMTkp4+f2Ss7U7hjvr7ifkKrQpZ3AEACzzUmin8VEG
 q3tPE8wkJ62NzMNwVHxcJGaI0krfcsAoMHCJGgPP54ZYG2wr/BYhKldPbD1Ee7iK6tryLdiLcrt
 UgY/Y8XTNbVoytMKu+mNANpGM64i8203qPCYd8ce95/UBCYbVk0QpIsc9It2SKqG7ahPhmzG37G
 klRDQeltfWjEjcPftV1OIsajJb7ijGPhhcBSaLhs5PvP6VH+fAO2H5H4T7ytZBfJdYlQOek8cnG
 cyRKqrqzwkVkZmfzWXIGMiiCt6adtc/zfAGR9nukPj3PywG1rAh9I84c7o2amVJLukmrGbU3oK/
 3yeCe7Ax8sZV3jioxlKYCCWxvGY7TFvogkve1FulfUteAJCihnH+wutD2fuSGjzkVS/OYTrBP3o
 lOGyyOBC6Q0IqX1mGXXcbXqa/p5ilZ5BwJak02ievyUPxSJ+aeNKw/CPEmaBYuO/dB8R7DAeD/3
 STFPs5XQBvOv1x9wkGQIqMi9cwMxw4B3MVWvzTq6Lc1YQldsBL/v4GitzZt1sLgRhXYTzikCMoj
 Cj1mlV9JTHjAcOQ==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX21WqmR27GlGH
 akSrFfbQ2+drbHk7v9FHt4pnWS5EJEsX6gKtgF/a+VFlpi1Pm9zjdyGTrZ56DVeIHoqEq+BiX/M
 onEscwXn1el6LHlg4hTqTphr7knXCmY=
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0eefcb cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Tt5Wqq7xcU21AJpE44sA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: f0MsxgBDIGamfEPUGQeTi8D4bACEoV0U
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX2djY3o9iKqFz
 ArAC4G/CS8IQQtyvzNvkKZmkjTpV52WRz/PtkiuEPRU0/fkoG6PbqNQwXbQKQqXXbYC6vtIHLKR
 EFRJn8zZw8a63qKLdgysgZgULAuLvvFIVpoG59SRxkDu8vNbNymJvdXX0uzq+FWYojsk2gCa6BZ
 YbYR4yTOU4DPXA4kUgS/U1Qc3cPYAZ+2McN28Olk8g4KvMG0LmU8J3vMwUE0lYzPN/F4xKxAhyn
 Ow/enjJiepMjqC+f0Gpck/8ss6d3eRVnExn+wfwWLCTlYSdQ3AGnHvbQQFsbOmv6ZwHkxb4oJx1
 8uqxEY3nA/dM321aBab8dBhWlVLD9EHX8RQsVtLQ7hhqm3h8TXW65tHQxs0CntlTdmD9yFdojm+
 fAHxQHDt9xx7UcAF86R8V1Gkl1hmVA==
X-Proofpoint-GUID: f0MsxgBDIGamfEPUGQeTi8D4bACEoV0U
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0
 spamscore=0 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010063

gpiosim_chip() splits its arguments at '=' and only keeps the second
field, so line_name=2:a=b creates a line named 'a'. Tests cannot
create lines with an '=' in the name, which is what the line=value
parsing of the tools needs to be checked with.

Keep everything after the first '=' as the value.

Acked-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tests/scripts/gpiod-bash-test-helper.inc | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tests/scripts/gpiod-bash-test-helper.inc b/tests/scripts/gpiod-bash-test-helper.inc
index d3c5a75a5d46da38250e39a11af18d09ffaca123..6f36e0a0cdac9a51b4fc932a0c30817803e9214d 100644
--- a/tests/scripts/gpiod-bash-test-helper.inc
+++ b/tests/scripts/gpiod-bash-test-helper.inc
@@ -73,7 +73,7 @@ gpiosim_chip() {
 	do
 		local KEY VAL
 		KEY=$(echo "$ARG" | cut -d"=" -f1)
-		VAL=$(echo "$ARG" | cut -d"=" -f2)
+		VAL=$(echo "$ARG" | cut -d"=" -f2-)
 
 		if [ "$KEY" = "num_lines" ]
 		then

-- 
2.47.3

