Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341482;
	b=YR0ncJAqflGRYx+qFWkLgNabe8i2iZ8svCd/3En7aTmyFqRxooFuQGiyqpq/Ka+AT2ry
	 nhQV0l2tEEG3/AvckWYiTs2AqLpUFCNj+E+q2pHLq5Kb89n0D7GyzX2jceAenzn2YJUpX
	 DFJAY8+uaHKUd45FOsg2xYUPF9oV+hJFMbiM6px2MdJMm4uM6lkCeWse67pN/KvOFvxsF
	 plZFxTxiZ7SUtYBpdVr0x4SjrwqEhGx+BFPamBSQpdcPnwgZUe8Yv121l5y2lT9fZMq8X
	 Yq/tecrKqST1VWbjbguuD9zqgerTERv69mx6NuMo97AqQA/C8zkJ9/dVJYngCDy3HLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341482;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JLLdMMMPkkaiQQnuT3MFut1vXEyiHubr77MsmV52kjQ=;
	b=3EpMjEeuqOJurmIbKqgeiHy1+vkAK2Y/mPNXnFux/ouhy0SMFtV6antRwYYbcXfQc/DF
	 0tZ7YClDCokwh4ijccNVPOwD5ASzmcdLzU4JLzmQTmLD470OA6k/yVZs/4qouNmlvf7Il
	 5gpipFVI2OCE5cK0D/yo/yqNZoUJpoHWPpsMRWSVXxzXHUghU5cOVoc4HCKmUrdlGbO6x
	 FjsltFmHXZ6TWR9J1pi0HJvhEwKRC+LCHpRyr2hAW1A9f4y7APS/yqpVV9ucw9EUKXjGf
	 fH0lVBjM96idONlyDpMRlcMjShUzRX9YJ1lQ03QlavrtmsyoIRkaIIUYOhbdTH65Idg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YcvasTho;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HWceWdvk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E872606A31D
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 13:31:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E872606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YcvasTho;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HWceWdvk
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD2ccb2052235
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 13:31:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JLLdMMMPkkaiQQnuT3MFut1vXEyiHubr77MsmV52kjQ=; b=YcvasThoMSOsDafR
	3TMDsZg21+PdJycFM2zpn9cFxKfghyXyFeCwccDDb1qoRMtqm7eoCFzZPxYtLnHA
	5GFTAKczKU1ZC2D9TBa3Lq0o6ziFFtU+VFdreV37kMzihN3WJdH7szlVoaWQEguy
	u7V9dcPlUAOtuS0n7v3fnTI7vfSw7ANe1xn2hlx5Oq/8QNpFAI1WOPW1c+pMo5FC
	g05PiN7mn1aPwYOsiWFz0VXUUplOvu/YCCANov2z+F9pt091xYXi/H0PXqzqyYpj
	ngPqHdl7ohqygpmS9u+YFGco/GwEP6aHDY3dK9iKzh/qgU0CdsW5FXew7V/GXk2j
	lbp0+g==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhtyfk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 13:31:20 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9a103a1c95eso14378241.1
        for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 05:31:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341480; x=1797946280; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JLLdMMMPkkaiQQnuT3MFut1vXEyiHubr77MsmV52kjQ=;
        b=HWceWdvkeZAJlhcCi1p26/lt5k5X4VrAmbWNHDiG7GWOCrcWtrTXP/bxaVg/qoj6Q8
         6QhtWU+FyddFKBKCbsDuszI7qePmsypqkUJ41sZL3f/QataNWCwWjrvZHZFJAPrBMjtd
         BhMav/DTfS09o7m9LL8es4PV+IECWlToMCizPINlXBMVdUXXLPt3Z/fC6Tp1oz3VMkbm
         q5CFp6b3LKJnkaeFWzNX807IWTfiBMCs+L0T0WVQgQ7Tl0IhY4HJSSGoGBlI+3uiOc8T
         R7BJBhyIdAMiAAj1tHzw50eQpSGtToa9m7v8K2uoAXo0z0WcEjyazdjFtJuMszAL6eXF
         gz7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341480; x=1797946280;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JLLdMMMPkkaiQQnuT3MFut1vXEyiHubr77MsmV52kjQ=;
        b=fkYLpdtOlgGtaXn7Gkcz+JsLRpUzs3FJQoylJEp2/qZtWXQmTPvoWGwivd49yPHIeb
         jiEQjLYizqWALYXg4U4G8R88rXgfpAtJYVEoxD91WLN3EAx7HPja7psU3btcm7NLJWZB
         PXh3iGbIu/7nn6nigNoxHYuZh3LdA7D2XF5yLpvi1044tYIQfrMQU4cFP/jxwWMBQdjW
         kmOf5HVHyxo1b/OHy7kKrdbMkT9jBC1WxB02K5qPbg9TMoMOTm+4u5PhiGxPVTPgTFFh
         mNfdEQVvJxFYyBR0xQE6rr8O8UVaYCpcLUx8vU8gjkqsNzBpIdAgp1YOB0oA0nJh60Wv
         wtJw==
X-Forwarded-Encrypted: i=1; AL+hErFwyN2uQSkzPLdwb96ZznkS/qkqZmjprElDHneeFg4h68gpfpsuzl3Sq3wSdaItWEdOfXO6r8wyCZvI@vger.kernel.org
X-Gm-Message-State: AB4q+uGoMswTaJiM24VmZl3la3uvoVCnOEchRhNAaNSaaz/ON5X6NdVB
	TMU+zXXtIRAQenf+16oZfWmUdMzfzlK3W72ejbOW1g1SsuK+YITilTFJEACm7olERNeA411s5i9
	LT0szhYR/FJo2OxAsvz+eiE30jtI2i9TYVrIO2TXCnXm1K4WTsxlmdMPw1a01gJ+O
X-Gm-Gg: AZFdTZfLma/sdi2TEhFk4rvCW8PYaHcOcoy6yCHznM2k5vxOiNkeLuYAPIhtHcU+qhc
	o8YktZy3ycCzSpn5170hLepR+Q2Zu3v/xIovUezHI8mT6qMl9zAdMBzj2EYFEX3dnMRbQU3YPXe
	yGRHPAgaavpKKf2jfvMVfhYZAud3tWyNeMArxxrDqwKzOKni0SVxLfOK+0cbgw3fSO1KEDrBRt1
	QHW74y2K/8BpjJwQH056icKYdS4FhUhbSxLrmING/j/iwzPb8GtAPWkf/ipk08F/sDJBDE1t6Ue
	DJouDvAenDVpotJKYksu298yLfvR31dKFOpxYD26auEqywbDa1PuF+kAXGqKhYod8Mny6nPTG2f
	8dk3BMh2NVzPC3igNvv5nMUT9+s8j0ZwzMjajzUgnjJC9c5NqQN1eEVBHcHUvRYUn+wCw5L0NNI
	f54N9FU8tkcsMz3f+sIwVg0nmrbwwES+5+Ecma/KU+KtBPWzKCciaTTJX/ubunaGBtWATE9E1O
X-Received: by 2002:a05:6102:a1d6:10b0:7db:c2bf:368d with SMTP id ada2fe7eead31-7dbc2bf3c61mr259165137.6.1797341480171;
        Tue, 15 Dec 2026 05:31:20 -0800 (PST)
X-Received: by 2002:a05:6102:a1d6:10b0:7db:c2bf:368d with SMTP id ada2fe7eead31-7dbc2bf3c61mr259128137.6.1797341479636;
        Tue, 15 Dec 2026 05:31:19 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm80829625e9.8.2026.12.15.05.31.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:31:18 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Guo Zihao <guozh23@xiaopeng.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Andreas Larsson <andreas@gaisler.com>, linux-gpio@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] gpio: grgpio: compare the irqmap size with the number of entries used
Date: Tue, 15 Dec 2026 14:31:16 +0100
Message-ID: <179734147408.45380.16209080109841402552.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261215121136.1731486-1-guozh23@xiaopeng.com>
References: <20261214082312.3537528-1-guozh23@xiaopeng.com> <20261215121136.1731486-1-guozh23@xiaopeng.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX7y3mBAr/1UI+
 CEa1VM1aELGPJHk59wxSomir6ChyVPSkOjpsRFc1Ozo5ND7fYuVK2pj/5Gwj2cHMbYVFz2eL9is
 2qdj9dQ7aM+3FWhvhF0Bn5ZgOrUm0PnOOZPg7jVHwNCVOeF8EAuhdnbdrx4wxnmNWjXvfv/7qvG
 MkbB8NLKjwc9uaDH1k8IGEoRqBWH22KSVdlJQ3Chh3fnah9dIGvGIiigfwSa8RwuRbFVUBqKK+D
 fdYlZLippiPWk+f3J0Z+m9aowAL4N2baMR2zX0A9RItRb+RjdXAASe0cRMLmkid8NYMjSIjeequ
 hD//OqSuDlnbtXpCpULZaRXKrHZqvwO4v1ABoUDw8V723KhHlp7GVZqdGSReR/kVTDE2jK0gfUm
 C5dGHsf2YP0BZxhWmJKc2Qu2ZZW4wfGNxsxRhupX/tf1yNLdJLELeTIZfBa/a959nFuL4KTKQXe
 3gE1Dkoz+QKeTuuxdMg==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b214128 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=flARMFLHyp-X8DGL:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=FHB-i-210PcLyM8bCx8A:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: YPgLGH-7s1MpVmvQVghm0n0RGI2NBJf3
X-Proofpoint-GUID: YPgLGH-7s1MpVmvQVghm0n0RGI2NBJf3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX3XJ3JY9rWEOS
 y7N8404h7YFLVfjNRQ8SmeNekdiXJakln98dja4oyk0FREG+i/XRxQyt1CmLgzix7S5dN2Gvc5R
 iE2wcPrQChRzeBBlp8WHdCSgoUn+rj4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150053


On Tue, 15 Dec 2026 20:11:35 +0800, Guo Zihao wrote:
> grgpio_probe() reads the irqmap property and checks its length against the
> lines of the chip:
> 
> 	irqmap = (s32 *)of_get_property(np, "irqmap", &size);
> 	if (irqmap) {
> 		if (size < gc->ngpio) {
> 
> [...]

Applied, thanks!

[1/2] gpio: grgpio: compare the irqmap size with the number of entries used
      https://git.kernel.org/brgl/c/1538059fcfef8b81de9595a6171172b83b818ffa
[2/2] gpio: grgpio: reject irqmap values outside the uirqs array
      https://git.kernel.org/brgl/c/d001dd2545e790e3c193cd96899c611b7ac3ed53

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
