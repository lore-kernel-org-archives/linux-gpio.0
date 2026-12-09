Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815188;
	b=J8yK0byniP1czTPArGyHgnyTq0UEszB8m7l9mnJc75E0gWo1JVh+9Z7x/8ie+bh/xcps
	 3bIlaZVDXadMHHuiBeg4iIsdSYRu77Sx914Iw2XECUoRmxZluK+ufnQCl8mcD9NQfv9g9
	 ory6Ux/0unvCQZu+zAXJD9h7Z/Tbb2+R7Bx4/MakjN9dXTthUThi1duYxndDyBuYhAoxu
	 P0MNvPE128WYxig6agF2CkgEXDPWIFlfSLwO1fmAVhPRUAmvLDX3LG5yWF1OE2EsSzsXc
	 ck9bFxjtq1jl1oNU1QOTH9Z1q6s0a3P4UkjBsLa9ifZsF05FjtS6G4jtg0KuSpO5xTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815188;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4lzjxwP+z79zziMsS108Suya0cEGoz8v1o1VPTcER/Q=;
	b=GLSmO7DEJuRMBWBCj8Q9elj4Wn2XYv8FPg+lRE3iBz2tBBb5QMvbslCwp/hIjCgQvMFx
	 oDq3zDeUyt0GsU9HmYwhZklA77Qo5uGJLcNF5ILzc1aSRUgTUsY07qYIjSl3z2cbGflR+
	 ULywCXsnqXENImNTQmlWfrpaX1wnZCvPgUbTWr/CnFQFWjE3S8mnvC0ocxK/5cDl8O7Zt
	 HKOumqallG6Vynw0qexi9c9a3t8zZGzAQpYru710hQ1vvea2Q9nnNh1l/OrnQRRplM7Y7
	 cOWPJN5Wbl2eY/8yRiaAWKHRwU3sMAmacUhe0iNfHBuFg+Gx0Tkds4fdIiHrt2APXNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IBCFWS97;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R+im3OtN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87A30606A334
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 11:19:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87A30606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IBCFWS97;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R+im3OtN
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASVNT3721481
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 11:19:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4lzjxwP+z79zziMsS108Suya0cEGoz8v1o1VPTcER/Q=; b=IBCFWS97+Dqa6A57
	kWcW8CSAfLelj9G2kk2ypT79GTvqeCoigzEFw7PW+Zxb+yM47iMO6r4kHJlNgUNy
	Ff659VFKfeNsjd8kWUMT9qQViuPY0gsdlZNMj1nzQ+3mAmDaZadAOmWMu5Rehc3K
	e6YSk43ozmhStlASrsYNdfw0cYxvBM5YoRkSygO0lYoRWLW2RGG61EptDIqZc+y7
	aTThynbVmoOs4uPGj2+24s4js544l1Ob4wyHg9paapAu+Es1u9XLxyOqJ9QFvl1A
	zz5NEnm5WFLXPf9RTk075hsfNUXTF6Bk8w9Y02b0S7sbwdin0oDFuRKWKmH+XpLi
	35q0+A==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf2341h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 11:19:47 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99e0b2d9ba4so633214241.0
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 03:19:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796815187; x=1797419987; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4lzjxwP+z79zziMsS108Suya0cEGoz8v1o1VPTcER/Q=;
        b=R+im3OtNfm3f+YvpKtYx2NerpAaBXodd/6EwOlDfOXbVjaOyIQgsyGRFFWgYL78RIz
         3d3HSDy0qz6rMhFpzhM2mH6+TT0KbXQnCbNYZNA1+vsby5VZo5JMIjCPeYh//PIhfDJV
         5rlPGiHrpSalJvXHzRpYj8jCy9xfSR1zyCndabpNa+UktZ0uFNrvG/Q18sPsHklqxYU2
         +0zc925zrgMA+j7ufi+IDSR1uwCEaH+y2eSWwxa1R5JANn6ddFtk0xkY4VMgMLQMcFL1
         VERVRFN2601UhjZOr1nzLYZC95IPFvKOwNkp61Bae6zPjpSrTH/UQO5JW3uTsJWzvrGZ
         qaxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815187; x=1797419987;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4lzjxwP+z79zziMsS108Suya0cEGoz8v1o1VPTcER/Q=;
        b=GPecba7zfQpjFIwyYjAhfwl+2ryEV9eipW8B0aysDzKftaZhPiVzKmz2DUwgOBS5WN
         p12EwxM5QrDBHxCDrYvydMhaftZ8NZq1kaqHvypXhzUx0lJhC/EGebjI0N3YhmbARYzC
         gwEpehlr5q0jy3rKySythLrLsTcH3y6njBOK4ri/v4KWRP2su5NZ2PXspdhr7sv15Nln
         TR2miGCU56aJPL9bThZoz0YXRczTDucrTIH2HWlxzfxfB0Cg1jOuyfziEs8kP8vVNbMp
         QgaPOwOaJ3eYdtVSDsxeMoxcgavbku1Uiyk3eIG/WGcOUfLEef6VuA/9mivfaI7sL+B+
         uC+g==
X-Forwarded-Encrypted: i=1; AL+hErHujCMLsY5Uo6DiOHiwxazfA2tplcT2wCVtmU3vNmllwJMElx7dHm1tgc0PWMC2NNdAC2bqdgB9uJyB@vger.kernel.org
X-Gm-Message-State: AB4q+uGwQjxYTC2Qz7Ddm5M/InTabgMNddYWMxZBM1oXyZ+oKMUsOvUr
	waLQzlnw/wGj1q83aZkMv57gH6gQkaN4VtnTuWwJfu80Z8Y23DPr9wVxhdbWDNW7agpPiMKCAH8
	Xfx63ljPkJfrUcW1OPgrniijf45JSUHH5JboWMXSp0z4hr774lyXLk1/qNpcgxCcb
X-Gm-Gg: AZFdTZe7ccOf1yZlcZRV9h5jaICW4u08zW0B6uwM1wgPx/LlTBWDMQU3s9AdazLrmzu
	dfBI5UdtsHBPfPl23MID/CjuiuFDpjgr/B8TxWmHo3oiX8/12lxwGbcq/Ou8d8labKZr3Y8wgZO
	FS5RLeOTuohhVZqGxN8HH+zT41bC7DyhuqHJvRaYUBAfNJF3l2x/9UrtkMHWBAkdLIow2+4VRrP
	EXgl8REOzL8pmsduEpyBVMjgoIIVqaBSy0ZJS3EJJpkrgFiYJ6CQOY6wKWOIXES4rgADfcratxT
	DK8O51QKpTMSOOGgD4Y3tyZj3ZULM6JjX32SGt8FtuFBv/T3/fFY3IHT1IosqcW3VjoBQ0Yfdit
	qfrkv16UDGA41eA5+1npTpUSCxuP0CpXRbHHZd3P/Q0PcJN6DkLUj5Kpy61cp78VMYlTxxYdFha
	fzvPExYwMY/gUJAGNKAZ4K/x6IW7aMasRKOy20lV0K/kiBDy6PliKrAG7zc85HYg==
X-Received: by 2002:a05:6102:26d2:b0:7cc:2c52:47aa with SMTP id ada2fe7eead31-7db4887a12bmr1003167137.0.1796815186621;
        Wed, 09 Dec 2026 03:19:46 -0800 (PST)
X-Received: by 2002:a05:6102:26d2:b0:7cc:2c52:47aa with SMTP id ada2fe7eead31-7db4887a12bmr1003157137.0.1796815186221;
        Wed, 09 Dec 2026 03:19:46 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa4cfsm5733105f8f.44.2026.12.09.03.19.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:19:45 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Daniel Scally <djrscally@gmail.com>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Sakari Ailus <sakari.ailus@linux.intel.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
        Kees Cook <kees@kernel.org>, Andy Shevchenko <andy@kernel.org>,
        Len Brown <lenb@kernel.org>, Rob Herring <robh@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        "Gustavo A. R. Silva" <gustavoars@kernel.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-acpi@vger.kernel.org, driver-core@lists.linux.dev,
        linux-kernel@vger.kernel.org, linux-hardening@vger.kernel.org,
        devicetree@vger.kernel.org, linux-gpio@vger.kernel.org
Subject: Re: [PATCH v5 09/10] gpio: shared: remove unused field from struct gpio_shared_entry
Date: Wed,  9 Dec 2026 12:19:42 +0100
Message-ID: <179681514904.54133.11469910087885381930.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130-fwnode-for-each-prop-v5-9-2eac6c4937f9@oss.qualcomm.com>
References: <20261130-fwnode-for-each-prop-v5-0-2eac6c4937f9@oss.qualcomm.com> <20261130-fwnode-for-each-prop-v5-9-2eac6c4937f9@oss.qualcomm.com>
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
X-Proofpoint-GUID: q48S-fA6hLvNY2dYa0RyrhT5NXmq7dhZ
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b193953 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=RlthYGfdBLm5Zfim5RgA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-ORIG-GUID: q48S-fA6hLvNY2dYa0RyrhT5NXmq7dhZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MSBTYWx0ZWRfXxPVhxeRjnop6
 5Ebtg0jON/tmHRdixG95+a71pkUyYccIgr2HDkWE5Hn1eSxROPLMbSnFu58b5inm+eODyj+1WLu
 A5UBXz94fK5Dtm9AHsW6NIflm1lyGKzQrpEbtHZTrDXKzPUdctLJh8A8a+RwaLD+Yia8mqviT09
 hcQa2RhP8qq22WpmXEBD2cGPxVHMgR6pRXCPoYevNHOKcPWliAfG8DTTQhx9FyJlNHP5sZKw2V8
 wmoHtFFFY2WHSq+HWIFKs+Stbp8zl7/f+RmntD5RszuYgwQ7+ZRXjDwb+8e2clNCsUBo13GUkFn
 wH3HLTFVfsY2dRgoygeDmymI8SKIut77XkNJ72OsJa7fjw8Ya9zN48eY+xt5vfAMdnTZ4MYwQmp
 3oZpM+Lrb2FHoknKTr2p0rwPURKkQVGBqxEJJ8vyuSVas91GzHI3ywCLV0g30Hk8/q353gnzhVK
 H301vzZdgaLmmd0FTUw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MSBTYWx0ZWRfX/XWOU8h3diC6
 axUobwZeMP9AO8UoAKRlC0W9dDWNS8804Ywt3G1CQNnNhPJV8Q3Ts8bpwTcJzEOrKG/g2Tkbrsv
 T49pVrK20Xkaw/K8CrcvsU3uGmsYlvw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090041


On Mon, 30 Nov 2026 15:47:58 +0100, Bartosz Golaszewski wrote:
> The index field in struct gpio_shared_entry is an unused leftover.
> Remove it.
> 
> 

I'm queuing this stand-alone patch as the rest of the series likely won't
make v7.5 anyway.

[09/10] gpio: shared: remove unused field from struct gpio_shared_entry
        https://git.kernel.org/brgl/c/4e35a458f32e59e22c5a0b3e13f418e3e5122852

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
