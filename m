Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826035;
	b=ERuJPO0DBJiT/CCN2s60Lb0t6eLRvp5zUc1hlbZA35LTAbC4ezpfdoIhSn6GcY49mRr1
	 bCiBZPcVgcn/R8jIkuVtyXOOudwNuWNzcNM34NoNPzYZvOjUxYsGOMFJ/wvraJ+7Eixx5
	 Yb4CFZwNF4YC+d+TYMoNX6pFbmLPc0u6C8P93QqADz2EOPEezs4BVOZf26/l9u234AXou
	 fo9RJ6p0NlHaV/X9tq9dy18Pzw6EjsSH64h5jqNNb85dZ59RGmCI4Jvlg3aPFy9bOYish
	 rs+d5UNjEpXjBjkWtdETwzGteuNjfvsV0NNezVeUXbKF+V3lv8vfh3AahuarV9mDcQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826035;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=W6Ibzy8rAvscyZT+t5W6szvgYABkhN3Ytrxq8+qo59I=;
	b=R81ACP3GmIxROmgWeoJ+CwVssIwsPDt6hYyfTcRgiHhAuUayLfp+9b5k6GhtgU2IZKoP
	 EJ7sptj3ek4WfaUiJlvpsBQgnPnJ/g0Xyo29PUmAhD9WiQRYS4qYjaHZlm5fNVKJqroMP
	 8RxYIXGInm0qC25lvoqUwkqDo+e+OH/42fAoT16hC/cZHojQSsAcVYAjKpp9d+FQyBzb/
	 egHRqkBVPrhBaqWFVvdSsRcCgyX29UX15Icw0dEoJGK6aX8TRVGU+fwyFspbFtejoMn0v
	 JjOJJeXdzY4VNDYXZCH0MmdjfH2/j1upBfIjR05UfL2QmHUhqL5ZB2jPhP3R+K63Omw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b0Hx5RZO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dYS1dqFE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DE73606A6AF
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 14:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DE73606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b0Hx5RZO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dYS1dqFE
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASNIV1498698
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 14:20:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	W6Ibzy8rAvscyZT+t5W6szvgYABkhN3Ytrxq8+qo59I=; b=b0Hx5RZOxvUuBtMw
	/9jv448nIcxdaJoDtY2u6Vh+xqSquwpW6XShDNy2JbU6RCeKT0rzGc68xyyFfKKD
	CnG2H6y33/s+oBTVhHd6FxnlC5JUlqfeFev7R+1vNBxkus5x8Bfh/Ggr54nCl6D3
	x/xfl3bMO55zoqZhTcZB8VbMZbuxzy3Np23eSWGhIGrjn12m26lMYJLCWeez+ghf
	M7JxqWEcHkPaxQOaEwgTg1LTXgldAzcrSDHxAfO79VsL14EHt3V0Tr1WCc6M+Yp0
	s6NySAVUBK4MQoUiCWjRa2WdI+EUYhc2ary8YwCneG1CAHewJi13fXZtHHPxm9Tl
	w2zUrw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1c2w5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 14:20:34 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55b9c13273dso17197421cf.1
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 06:20:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826033; x=1797430833; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W6Ibzy8rAvscyZT+t5W6szvgYABkhN3Ytrxq8+qo59I=;
        b=dYS1dqFETHENbhn5FG8oAbZkXuxOVqAsvi/f5VarAdsJ4Dsy+WdOZ5hYrBr5WCkCyT
         o5UO5Ey6jDPspAd4RahC7ZeES03wDbSrhU//LqcDnPKv3ESViRX4if6j3L2MFfjwHlMU
         evfgjwK3IrAEGBprDp8vYZqh7GQ9niTVVvCUk9OTz8LN0XcpgYTISztg6892PMNpFvyP
         jmDsQ1Uqu/x6XQc+uteOfcOXRmIwRJL77jgHnf5vz9xkQ2nbudiaBwUS20iz3bcKr4Dc
         6UFGDTzOxKmXkX74tHGtjw30AWFvquPNeHekfoOobCJgM+bSXglclhs5HQV/wgyy/gkH
         NTzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826033; x=1797430833;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W6Ibzy8rAvscyZT+t5W6szvgYABkhN3Ytrxq8+qo59I=;
        b=qwcw/4WBoSGh0b7DB8X1Ua4MQcqvRdXNYmAX+6vxtfBNRBA6vYN1eG+ulnKbuS7hUf
         4uZtbr0wC2KYw8FwhCfdnlTXNZsps4wlVY0PmSmCS9eWAJWsVq3ALN6NUja0LTHrfG3i
         KqF6iYef87bUi3XKLSKEj/PzranfHcu2apz4N0l8EHGWSm2KmNZM9dq2YCfgMn31AeYh
         gJnoVREZ/2xLstpkGANHO6O+0r0pOvyu4kZ6OWR0hrF8dxVZoodYp+4eJHwih0GtLBWM
         URcjcbBDtvOEny4oVr/G/QTkuAsO+ekreTdlE5mwGfct64ScQe9wmtjd1R6ZxRYwzrZs
         ieYg==
X-Forwarded-Encrypted: i=1; AL+hErGKCa8GP8eigslEC9cs1p290qNkrLjvc5HvDYlLPYgD7sJWlGe7qDZDkocrwqK7y2T89IB36MtUu9dB@vger.kernel.org
X-Gm-Message-State: APuU4Z9a3uUW629KmGbrDeyLxI7V8lFefFMLiCLG+TaG//3r968mGDlD
	zSjig3NLLQSKJ07tPkg0Vt79/CQ/Y3yQMFE4OXCoo9dsChImWxgDPf7kHKOGnQZjXwX4/AXHy8H
	wY3N36yoAiVQJtg9rhs5RxbMfrkPUERnlbbrV18AVty7AlORIhU4p1y/8t7ZcmZ2S
X-Gm-Gg: AZFdTZdlZ+I/j7elyFjhp3pZLZF/DbHQmpPi3ZNfrZrdR4RpcIU3PJYxxvq3W1NuTCB
	FWrTTr23v2XUWwXjSA1UJnQWWKs5SpsqIaQ0MijixyWiucC83IkbBG8Owh0vYjmDnOt+FD5PJ1v
	ZXMqYcb0XygFf/jU7FZ3s/ies7cWfcWwtND37ScqPbd6KzDizMf0zbYTJbhhfimks8TgfIV2FmC
	CFGan6DX+4mHDg5u+lvC3B0Jq+BZFh0TRNnwGhANL8I+JehAG+m0CQr18aQoGKKii2urZZ67zqt
	nhW1krRwxJqBZEezP/+LAdzv116pvKwA8NvUGE/tdU1hYna0U/cycPiFrZBNu4MnMLxq/2NzgDj
	hj48sbKKQRgXLyt0GXl6Ww7t6OX2lX3tREysn2RJHtkYSygKMcjmNqgU6AfnxJpOGsPA7NhdHLL
	38G+o8RnspMqxg6E2ACSGq4zkZN8hIYv/+lg/h832ypVLCDfvU22WuehK+aX+4dQ==
X-Received: by 2002:a05:622a:124a:b0:537:af9c:1538 with SMTP id d75a77b69052e-55e7da915a9mr37255681cf.69.1796826033421;
        Wed, 09 Dec 2026 06:20:33 -0800 (PST)
X-Received: by 2002:a05:622a:124a:b0:537:af9c:1538 with SMTP id d75a77b69052e-55e7da915a9mr37255071cf.69.1796826032801;
        Wed, 09 Dec 2026 06:20:32 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed116e1sm41398515e9.1.2026.12.09.06.20.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:20:31 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        YuanZhe Liu <25031212351@stu.xidian.edu.cn>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Mary Strodl <mstrodl@csh.rit.edu>, linux-gpio@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Bin Yu <byu@xidian.edu.cn>, Cheng Wen <wencheng@xidian.edu.cn>
Subject: Re: [PATCH v2] gpio: mpsse: return -ENODEV when the USB interface is gone
Date: Wed,  9 Dec 2026 15:20:30 +0100
Message-ID: <179682602795.61446.6697370639702954588.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206163150.3310-1-25031212351@stu.xidian.edu.cn>
References: <20261206163150.3310-1-25031212351@stu.xidian.edu.cn>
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
X-Proofpoint-ORIG-GUID: Dp49X3v7mj7etXhCZFiSEkCvliywxbtW
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b1963b2 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=zHFEvKq4NLa2QZ3oVoQA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfX2fh8tq+UI+nA
 mRE0R1s517XSZkyRlphRliCf95I6JnIE8WCgLBQEZtgdB/Wh4n5tly0mmOs0L1hvCrj8rOjl2Pl
 GNU2pnuGEc8URX24Rj5obovS1uZ57Nal+2Yievu7zySLfT8z3hjbMP6tL4SDsI3bHQkRD0d90qY
 Kt/luA2JD5jUPFPRmlvygNfDdqUCSoW8cS+RCNsdPP5zaksMhBB5qPwZGg/9iVv1E3/bsjJoQDh
 NEMK4kQVjr1U4BlIF4lG9aVQRcIwvdro3EJCh31IfF/UpzM8mCVoS4J4afHzD7C6I4IzvvbpeO+
 YCRs7MTpMeqHvzuGAhWF0gdfNCzcyARYOcawXDddKtRfM66BIl9PyvY2+ahnpHT7QILXwcf4SL9
 riQ8ARprOZ61fyEj9hCDHqEH1vhbNhS84vuaNqURDPj+tIMEOSWqvfteoWeuNlH5dCOyIsmBF7b
 vVrLMZ5XC2LOaKQvwRA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfX+/OT9KUs0YjH
 6ezUSqeBzYDsVbKudNA+EwoZZATQ68gNJW0u6Mwrz/uqyqJlYfU6FPiqWVTPxUYgL1Z1xb2pMEp
 LZ9+RvSzcs/ORH72DnNWP/ozo1c9IGE=
X-Proofpoint-GUID: Dp49X3v7mj7etXhCZFiSEkCvliywxbtW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090053


On Mon, 07 Dec 2026 00:31:50 +0800, YuanZhe Liu wrote:
> gpio_mpsse_disconnect() clears priv->intf and the interface drvdata,
> but the GPIO callbacks keep dereferencing priv->intf.  A line request
> issued while the device is being unplugged reaches
> gpio_mpsse_set_bank() after priv->intf has been cleared, and
> mpsse_bulk_xfer() calls usb_get_intfdata(NULL), which faults on
> &intf->dev.driver_data.
> 
> [...]

Applied, thanks!

[1/1] gpio: mpsse: return -ENODEV when the USB interface is gone
      https://git.kernel.org/brgl/c/ad0efeeaea17057249a7fd126df141115fbcba2d

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
