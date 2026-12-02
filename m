Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201420;
	b=Wza8jKIwr/JWQjURtxNDMmBzAsiRjeZU+74x1B6d7fOjjTa3CgEVH7xiXjAnKxGJLf48
	 mXU7wzAeNpJveEdXcfuV60BEtmxGcTwq1IVPuvAHwN5TKtTXMysJxPgRSB/Au+OIjnv2u
	 NjKgXFp+gpOz8KFyWrUFbq4vm5hlTAWZG3dip+jsTBwviNBefS3fXC3nGnhGdEgoWlmdQ
	 DocSUICbVSeM0/yHCE9Z8u07QyD7nKRhB831ZCpqDE3dHBV3QNPDF9Ir8tZAoMN02zHpp
	 D2biV2h/Ug3YnKO4HJU6Rej6LyvKcgezRIH4LKqQ+q9homQdyzus8pGwNHe1xcQqB9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201420;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7yitxnxLFUQ/bRLm12vXgvSmjas//43PISVUDfWs9HE=;
	b=1gfZFoebPYlUFDWfnOJqalMSce5AODiHCuGqVXhU0BXGF6KHJxXYyxaElQJE7YD0dgiC
	 eN7UsBfT5dvcfuIwvj48b4EZKPkRd0jEK/0a/ZkL+guHD3oB+vhOkNuLJFX0sZYFxnMqq
	 16j18eQVqNmrJ0TKVK7ZJG8XyeUoYxR6cC6fvWNc0VKbkvsIpzHzrFLvqUCRRLOu8CYWc
	 omhsb0GjrT9E1o4InS7IWmv2AALMxewEd2meutMJF0XcanAPH5SQDlWGNxB0byHM2KXYt
	 XTak8QmwI3jzXvd7dLRr/NktIV13X9SF9MVfQL33IbDbS4YAbXkuKj8JtLbyfN8dz1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j44sgTwP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="W6/eEcUd";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 094BE606A695
	for <linux-gpio@vger.kernel.org>; Wed,  2 Dec 2026 08:50:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 094BE606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j44sgTwP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W6/eEcUd
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p2Ro854614
	for <linux-gpio@vger.kernel.org>; Wed, 2 Dec 2026 08:50:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7yitxnxLFUQ/bRLm12vXgvSmjas//43PISVUDfWs9HE=; b=j44sgTwPZiKPmbnl
	ueVVEYoHP1UraAdTZ7QPHiOOnnCWRjmjbGCJ8pSC3ign4YqVAOPa+kQsR4GnPe3K
	Ko6kAcTwg7Em3Iy0hfOOVTfBO8HwwB16K2IdNrcaoZoXixmV/TuzDdLyx9hrk0Je
	mq4iSkG2KxwQjoraSmSToPkSTWS5yijUqj/y5qFtmJnFCa9ofg0Ebt0H7v7bNXo4
	bFUA8HBS8R2q77BTkt4d8+0T9NwK3DZcZfnEDvwlqE46/3Cn4E6VSee/xf7y+SOp
	RMJKSqYCN8fN0B3+CfkgzVf2iBrvCsUHufFuyIqaWcP0QQApq3lqcNWMRPNjwO/7
	dnFS6w==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4kyaqfr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 08:50:12 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9495c71055bso1418573885a.2
        for <linux-gpio@vger.kernel.org>; Wed, 02 Dec 2026 00:50:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796201411; x=1796806211; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7yitxnxLFUQ/bRLm12vXgvSmjas//43PISVUDfWs9HE=;
        b=W6/eEcUd1D5YT7947OKdwtvZYd33A0cVDa74iY8iAE2TL0i7kQQ1ukCBM1zKDOlcSh
         oz940EtD7UW5z2qRjjc3i4nAnhVZAJsRe8dU4Hj0UOPbNOb08/0KqyJq3U4s2GDBJSwG
         bJ693tk66vzrfipH1u+4PkCuqDbs8wmztAFNIClV3cWZiGruuZ4tDvntH5GraZgxUfmE
         pqGfXabk+q9dg855wAf6A1xA4xCeIP1zKZSA/YjELceQXLUaZx9kCfsxw84jfmXffTir
         YesDBGmwUPpckcEjd7RpZ0sEhjCQ0+ct6yPiMpjno6Iv3YaL/LU7DL1bkZtjiaxreOoD
         vGxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796201411; x=1796806211;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7yitxnxLFUQ/bRLm12vXgvSmjas//43PISVUDfWs9HE=;
        b=diAqHL/0LTJzjlbx+eo3jCcZhp01n9RMZAho73jUiTLFozWhPt+kznA0PAZLWJ0v6h
         RlpbfN9erI8mA4gdkeewzRVlnmbgKFbY+9ca/6gr36uuqQHIx0h0T/ExKsry4Zpdsr8b
         3+ToXdyak3zPAuyhGLK7RMn92XWJBzuAiY4laSyYKg6tuaxewzRoiR777GfQC6r9nJPU
         6yYrGsiPFtaXTEDZtpFmP/n1Onb6dIMhIxubQQipwDa2V/d91cxJkl92kkuKAHj3x4BV
         N7oBOhp3kooMrkbBZ24TyZJCn4BIvhKm79fK67sQDDdy2dfMTo2v2vhPnlW2UB28JbQ9
         14Vg==
X-Forwarded-Encrypted: i=1; AL+hErF0EYVNrRBQgvZjQXLbHTtE93huDZ219Vq2ZqvKrd1mpWA+8qfYBnSTwEIRRXcUodMWk7KcPg/Y5vGc@vger.kernel.org
X-Gm-Message-State: APuU4Z+Re57wrWvEnrR9rwcj9xAPAVbgY3bwvUbSRArzGjECVB5Zvqx0
	S8x/OOhUjR3iJiECfrOhNpQcUTzRSaFftALOWzFhGyWESBD18nph9CNFUYrasmxDe2H75EaUn6F
	u1COIJVwUx+rX6gBk7/WMZRdzuAUz7vgZJQk9OdObqvGMtdet5cpPwWNZ8Iw96h17
X-Gm-Gg: AZFdTZflEUEFhArPqAov62T5inNW5caI5pMNNBYheLV/GgjTuRKYOkbK/n+I4SiTLaM
	Km2VC/EGXtUmjAjoVlSyb3h4Rgm7DoODRaW1r3OflCU/FfCBMTB1Rg0RuwpSOpxsUuBai1YcR96
	scMEim9rVHKPxsjqyYUCcOrcnBjPHcorSywTXlolbZdwp9s/vnkdS+3z/FGTlV0Oc6SpTpy1kdj
	fVQd0kcgl7F4wz5mPzPlBtbczmDkVrnf4jRDMbLUSMLZHKuReCrHpy5RzmCi83t3uQWYTwkqMAQ
	o3b3EdnvrH1/mNFc21NSXd0/2DU77arOpl061WqBcnhUSpIgFjl6FIhT0B49mv5yxWRQPXGfizA
	SfhfOkskP5zMIZO6YKs4h+q1G+CIsCg2+yy84UfArUpbk3FAibsFrWdpsskKZlKUhHa4YkleKA1
	XL
X-Received: by 2002:a05:620a:700e:b0:93b:db80:e0cf with SMTP id af79cd13be357-949bab5101emr6924730185a.60.1796201411255;
        Wed, 02 Dec 2026 00:50:11 -0800 (PST)
X-Received: by 2002:a05:620a:700e:b0:93b:db80:e0cf with SMTP id af79cd13be357-949bab5101emr6924727585a.60.1796201410869;
        Wed, 02 Dec 2026 00:50:10 -0800 (PST)
Received: from brgl-qcom.home ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b10b1ebsm75148157f8f.33.2026.12.02.00.50.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:50:09 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Arun Iyengar <aiyengar1990@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH] gpio: sysfs: free the chip attribute group name on unexport
Date: Wed,  2 Dec 2026 09:50:07 +0100
Message-ID: <179620140571.6479.5878144745339910289.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130-gpio-sysfs-unexport-leak-v1-1-cbee5951fb00@gmail.com>
References: <20261130-gpio-sysfs-unexport-leak-v1-1-cbee5951fb00@gmail.com>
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
X-Authority-Analysis: v=2.4 cv=O8ysLx9W c=1 sm=1 tr=0 ts=6b0fdbc4 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=0eNmO--dWUG6IiZMcBkA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzNCBTYWx0ZWRfX8DzlgfllnGOU
 rMwcdsGKKGqUo59/hVD5fR/i3c2JSjmwqBhf2ST1JTkzl3OTnBJjUOI9GRK0oV910XDK9BENJ8U
 os2SpUCbLCL/qLma5AbmXyEUXSFX5tw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzNCBTYWx0ZWRfX74hAeQ6PW/rH
 ebAYPmURWO2ELQxQVb/4NwNbNfMlO30jyJUO+GxjyaXwsCUPDC1EQPKlGVa+CpALpuvjCfMzgC0
 60QrBEo8AgXk4BBjTuNE3rryln2XI+T1fiBquFmzslZ5PDDLpvp8p6osIjzqPfVloXBCE71YLoJ
 /m/IibkZ1vHlrHQkzC53wv07MbD3kcgbyVzImFzZm/y2j0xseRp6ISPN6pGyH2ubPMNTHNaVUor
 RO70FwZbvJefM/P1KhyeGOyid3Z3eqPaidGR8gYiNp7TnWuEdh2nI43hqAwZem8Qp6XKraabJcp
 AQVQ9aFHKrNPVl/EvySrkcInmhcsPwd6w4moqsXzkbskI8Fp1tj7WvAxS+7c3C92QBdomLby0AV
 bMR+6EwQ6k07J44H6iKHp0eBv4Gi0rjwNUX8o14KLs3hyhs+OPSAAZlj1U60vgOL+C3Azg+8+EA
 dMZSUe7g0oe/ICvYeWA==
X-Proofpoint-ORIG-GUID: 3xmhSDzrZlpGm9JdL7W_XTtagqzCyAJL
X-Proofpoint-GUID: 3xmhSDzrZlpGm9JdL7W_XTtagqzCyAJL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020034


On Mon, 30 Nov 2026 20:20:19 +0000, Arun Iyengar wrote:
> gpiod_export() allocates chip_attr_group.name but gpiod_unexport()
> never frees it, leaking it on every unexport.
> 
> 

Applied, thanks!

[1/1] gpio: sysfs: free the chip attribute group name on unexport
      https://git.kernel.org/brgl/c/e3bff42c728585cadafee4b18db9386408465cfc

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
