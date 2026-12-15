Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342397;
	b=Nk5rAwRrH7UxZRFbltHzaSyaS2vuID+gc8vy64/GC2nmpTzTNf1watp5jNeRH/PjNT6O
	 udxKrD/Nn33kz7EK3Np+ge2IIU7g4DCb3HpI4Dwwz+3mqCtVHo/JF5Ee1vF09wbpByZ9B
	 RO6fnfeb5wPetOsxJ0ZbmgqhAn/wXMacOlpLsuzmBWK4quucuFv07d+W7d/wICDXsaOlb
	 j5xuI/IuW8mfO+PHieYRsA7QRo1Dy45O66k6nhfZAhAHHOcGOLtjwa3WCD7diHKHD3glo
	 l7/Xeo7ibktYq/MCmG0uw9zDD52cFpsUysCOu/MRIz8G/1R07/G9HvyBxEX6s/PWQOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342397;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0UnS6oiTU/HLW6cRqeoHyArM0s13m02MAxruLI9iHjk=;
	b=YK3RDIfJ877KxjCuSJ4/uo2ZCXURXdWE+nsr5fXwHhiQ/f+hMqTfW1YHRVfxvkNqoWkY
	 0prC71J5CBUptO+fJXfoQyJs6LPoqVwbIIN7C8x32Li1XLmEcyJ3SBtmqwjKTJOs7j4HT
	 bjC7pMTLYrOPUDK8882MhedeOFI51CkYPAhLH+hFlhBf/pTwTn+miG6WBNGwqPS9SgFeV
	 sSn0S07vnu/Wif/V1sYy819Zfe96zEE/5KZ8JydjvwIqzGoDOYD2nLmFo4VhW5+caTnHg
	 cu+JU4VRRGiUWwtBlUkk6RQj7h18NS7bD5t95JKctD0NVLra82k1W2lYk13OLxeY26Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X0Q0ZcBM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H4vdNkWb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 813CB606A31D
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 13:46:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 813CB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X0Q0ZcBM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H4vdNkWb
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1rqL469295
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 13:46:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0UnS6oiTU/HLW6cRqeoHyArM0s13m02MAxruLI9iHjk=; b=X0Q0ZcBMX3s49Q+X
	DMsT5JzeWlZCBxf8dQIKEZCi3zd+KKbTKH8AK/p3ZrsCyjUrziPWN9WLGMdGZ84h
	C7me6Vl5zA0eNKUdnygnZDSQAedIYQgFR00Gf852IUuaL0SGsg1FiGe2ucttfhfP
	6IMkFAVc5caBcD4jvj4l5yX3C1hgzBtCzsn5l30Z3+IHr6cgdAxRK2lIqgndQidz
	FJ+znwf719WHrakL6Bt+tLhlhxkz7s53joVUUYMDFGIyIalbRaUO4iUD9aKk4ILo
	froS0rUfybp24lIyazzY3oHlA13/d8uqxFWwYxagTihwbWkxyR/1BWm+KRtDrkeY
	uRhi5A==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgsna4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 13:46:35 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d57f6ea49bso93070137.2
        for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 05:46:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797342395; x=1797947195; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0UnS6oiTU/HLW6cRqeoHyArM0s13m02MAxruLI9iHjk=;
        b=H4vdNkWbHzWdOm3d9WGkjHr9ebc2nR15C2PqA81vHEyfQX8aRertixuHxQrR9xIoK9
         OFLn+/Jk2UTjpl1EhEVQN41nh9dxORaSh64w/Qf5IOSCx1cYk0iIl01knCYaGW6zObZP
         d39Z6n7lcFZaF6cyX0BdaAGKqb6I3mAWVnowZAJ/HiNKubmYAJ9rIwLxgDOKA5GTbjf8
         zJxfkt48m7+mNQPywDDziochwJkBgsKqVih185Aahkh9tmnQnEy32LKmxXO2IlLfg7Ot
         WlyqxfV0WvSqJ11jOKNlIie+kIcCUuvVidZF9BZ36WeZr8EcXPmVnDd6bEilYL6o/Dku
         +ZAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342395; x=1797947195;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0UnS6oiTU/HLW6cRqeoHyArM0s13m02MAxruLI9iHjk=;
        b=NNFiT5YkGBUUSYnTJNbUWq5WRe7H0YXBJHzcVlpngI9gI08uA5DSUCYpeFLQrq1UOA
         n2frU6/LQ6M7oG5bhNBkRtTE3yHSJ7nJotKd3sVnaxS1kFiAhjT/Z0OpbsLmfvoH4tWW
         BQj+HIMvfbQScx71b0qGybQ0GjFAvbFOdtohyz8/ojhpfe08IiBJeCQ/6OCVju2PCAkV
         3GwNNIIhW93ysn9cZFfnLh8LvlMfwj3NpGgDnROfoiedNM7tIaiMAH/vIjFF0F/ze+OB
         3QTvON548Ur0HKkPzBDAtpZ0gyk5Nn15E0qh7Z5eKX0IxtLROooYgycYsODqycHuhdYY
         5czg==
X-Forwarded-Encrypted: i=1; AL+hErHVpgDJq5aojDWb4sRiWA/TjmusxMESTAbR1aEg1VH/V65himmKd+YZAnrtnUnPrzTfs7cxlNP+/RZI@vger.kernel.org
X-Gm-Message-State: AB4q+uHDyWZ0OtQH4Y38hnePnJwmKJbK5E0GPojoZBxGThTarDJZlqNh
	WpuQUqp3+wwazMno3dQk72+pkwamIQzvasn8sY9CdRzm0c+C7JdXO5tE/UEm5Uox6Z2Pf/XJui2
	2Bd/p+6cNqGgpa5QNKgZpj+iJ2AGHl15C7HU8XUARtiXtXNt+1mn7ktC7WC49fDIG
X-Gm-Gg: AZFdTZcWGyBMb0KpI5EnHNphCXyrHrkLuKwIFfqrxe+sEpbuuJ7WHwfq8Jn/9Cd3Jr0
	oU9ng0cclQWh6fNVoxqvr1N4PNjSVWTCeCGYTMKuIM/0/6hzt6Q5GRzg6lJvjWs/gfqcwbK6e+h
	zaEg2cuZFCB5cRpcQTkHy8KQZRlY1bJPpHZy8H6Gx6nlxfs26LMwT/qbD6pXS8eLKin4OIq2kax
	4Vw+5unho3gXh628JiXU9qMnsHJs2NX4KS2XE/0bYc5kin2H8ASt3V7zT84xcz9SAop9aal8IIU
	ZJLER5pQEJxFBa831v/O43GoZIJjT5ZR+xtibyILSnfDNzXiP2IbCQ77Sd6q6cU7yN2C96TJ59D
	Ih/vFToRA9PkjaFj1ZVYqo3v4viRTqY92DXhzwnRJ2VA0X9X6UNi7qevLSTnvmiPbekssb6yjL3
	TOGIgBitlAnapfGza1F9DBi8EKemlB5nbR87SxRKGs7oajLEAj7EaFqpm9CYIeoa8I2YMiJbCv
X-Received: by 2002:a05:6102:510b:b0:7d2:d45e:5c9d with SMTP id ada2fe7eead31-7dbbf2c1ca0mr580701137.13.1797342394695;
        Tue, 15 Dec 2026 05:46:34 -0800 (PST)
X-Received: by 2002:a05:6102:510b:b0:7d2:d45e:5c9d with SMTP id ada2fe7eead31-7dbbf2c1ca0mr580581137.13.1797342391601;
        Tue, 15 Dec 2026 05:46:31 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2898sm54187365e9.12.2026.12.15.05.46.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:46:30 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: William Breathitt Gray <wbg@kernel.org>, Linus Walleij <linusw@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Michael Walle <michael@walle.cc>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: William Breathitt Gray <william.gray@linaro.org>,
        linux-gpio@vger.kernel.org
Subject: Re: [PATCH] gpio: pcie-idio-24: mark FET outputs and isolated inputs as fixed-direction
Date: Tue, 15 Dec 2026 14:46:29 +0100
Message-ID: <179734238725.46796.6057392340643733801.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211-gpio-pcie-idio-24-fet-outputs-v1-1-c40a31513644@oss.qualcomm.com>
References: <20261211-gpio-pcie-idio-24-fet-outputs-v1-1-c40a31513644@oss.qualcomm.com>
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
X-Proofpoint-GUID: AWTa4GqYA7a6QhSuOXTjfsk-Y4x7_m68
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfXx965dC2bMv17
 DFDE+pNxs6NPIZ1F8ipO59/EIXTgsxCmcyJZq71GMqG92gIrj+qR+oGFDz6bz9fGKNJXPcLFEiT
 jepVbqMpe11uSQkeiNM7HIgaPB0n3Tw=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b2144bb cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=lSoFIVYQE7Xad3-lC9UA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfXynWDPeb0nCYI
 S0Faf6WxWWmBXxfwsWaJ0nF4RU9GQFfVww6TZAdlUFKEWn3RG1w7iAA4u1RgYIP3t9aVz95vJok
 WlJCy3bhjCWFu5hS9Wa2PBgudepmGMVm7q2/bgpsyPF65SH6iNNxypyG/0ZN7XwS2yQXGNwubQK
 AWOdO8DEuwsSaBnua7SHFLVCjYE+si47BeMnUFGsBvoCOUIbC9Et8skwHy+tTfz5L9ekszyoGHo
 1J9F65+340/JezFII8ve5df5Hq2gSQ1Bc/xWed1FsuolZXGPLw/aX16qSnH+JOsumtHvIZT93mC
 RsZZXtCGGTD7sEAohFQBr5T7wRUHbEt2aS2jodmgiWh5l5gY3PQSm9OHdzgYTZdRvT7scgEmyxd
 0TmvEiEOtA/ItCpfi1ib66fF24tgMv34QSjQvHJ6DWtJWGRKakMxT/4yVCoLuZvY7+UGCxy4blG
 fpZbZbZCSxeX5EDGT3A==
X-Proofpoint-ORIG-GUID: AWTa4GqYA7a6QhSuOXTjfsk-Y4x7_m68
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150054


On Fri, 11 Dec 2026 10:49:06 +0100, Bartosz Golaszewski wrote:
> Since the conversion to gpio-regmap, getting or setting the direction of
> any of the FET output or isolated input lines (0-47) goes through the
> control register translation which only supports the TTL/CMOS lines and
> returns -ENOTSUPP for all others. This breaks requesting these lines with
> an explicit direction.
> 
> Declare these lines as having a fixed direction.
> 
> [...]

Applied, thanks!

[1/1] gpio: pcie-idio-24: mark FET outputs and isolated inputs as fixed-direction
      https://git.kernel.org/brgl/c/aee7ddf6f8e25e94717d50afbfaa8bc19d8f854e

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
