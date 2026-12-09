Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825628;
	b=Kw6de4NUCpn1U7iIj0q96ORj8mbKk7W3DEWbYjI4IMUoBN1neRC6KlL3+bUZYCQmPMIi
	 yNidDdW+AI5p/51Mb1HuTesLwcDOYVWK1MBbIvzZTPj7wXrdZzghRONAIz243k/jwJhLo
	 1zmyAaXF8c8lFcgcF9bmEGvSWXsZbGojin5EjARueCSJC5EMyNnR9EycsSq47TcwH8pgs
	 E6iAg/1WokMlAJSVcabM1CMVuM8K9FvzGlLu/ScreiGnDsBsiFwdCkHcLhGIC+bngjAyO
	 40AF25H9pLxDsSM8A0iqNCxgwHHj1LSIORhmrJpHCRWddfl7Z0ZbAfAEAQvmqi5Ej0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825628;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xMUx3I+NuzDNv/3RdAD1q9vy2zRe8cipWUumBs94/GA=;
	b=J14R7J8Sb3wfQLCYiXyQFEVHqC35B17Mq6L9gr9C3fzv391lcqgF4Mpk9SFFbk3cc8ec
	 D8COonAo+gFNZPqepg8GMqB+ysoNUiIAny+aaNe2XHKCHYAcNWb92uIDYS4WNE8TZDbIm
	 pIoH38XzCGVS0BFVbP66xxbN4oBPfV1CyNpJ2bPADOCGsqc+MtTO5mqziGXBBJp1I/v9o
	 A6rxFJHHTJVi9+ev4WHgQxGanJYNL9jYECdfx4k9VwBC14eFPoK4TYxzw0PFG0BuQ+kgx
	 1r6IGPL1zWl0VBbG6BoUg4yfA/uHX1nTfqi6XU52tMrXURcAjp5xc9qwQ43Tgt4VVqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o5En8B5x;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z7Vj4tqL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B535606A31D
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 14:13:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B535606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o5En8B5x;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z7Vj4tqL
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASXuC1407295
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 14:13:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xMUx3I+NuzDNv/3RdAD1q9vy2zRe8cipWUumBs94/GA=; b=o5En8B5xDmJiIfiq
	++n+zhzwS/ox2guvQrg49mQQvdNSrmraUdnzGmMYRJNiMYem+Okjjpm0xw+sKW4G
	G8Mf631Kimou+fPo/Ats1GWZRICCxNqIEF8Tu70MNlcPjYEpE3QgU1qyIHF0PmAF
	qs7yC65XAhwNmDpo/BD4oGu3PNQjeLesmNYlZVyXDrp4XCpiKcpPjXuYpBikb/Xp
	xDsA/mHgrYxtaGUpwlwPfENFGhvc+hbYM0SEXyrB0C9/geQYPMIq5XTWs5OhmCct
	zJvuSX7Wo3euUt/RxhzCKakcOPc5Kb9J5oVRLkCZPQL5dhoYZE0SoZd/9O7BZPMC
	aR6nJw==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeresbuch-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 14:13:47 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99077a0be0bso143099241.2
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 06:13:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796825627; x=1797430427; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xMUx3I+NuzDNv/3RdAD1q9vy2zRe8cipWUumBs94/GA=;
        b=Z7Vj4tqL2nPYkhHUFW9LRaW0PF2SinhSVACmROaMMM/iVGghdUVGqQSJ1fq/xm9C54
         5C3n0cqA0VXhocHkfn4XRNi1/bxkRx6M4Ae6ye8R/yOahRO3gIeeUs8tkp3KVMXFMmV6
         1nUUhnbQHR4yj9fqZBaj/+4JSCdc4+vMMFboFmIqFjUwAHtn4opKPsY8JLiUtyOdzfTo
         XBT2nAZeBI/xjT/OdtbiiNwyg4L8OvNrndKnV1M0+X57wxh4opM2yQh2k1zwryagYmxf
         /mYEj2ID5QC3nt+4PljOJZwI6WdflqJXXo5x+2gDdKLanWB6m//VdInHcxt8iAvPCl1J
         e2ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825627; x=1797430427;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xMUx3I+NuzDNv/3RdAD1q9vy2zRe8cipWUumBs94/GA=;
        b=szmh5chO7UHTGaIzDZzfZunGMTrYyxz6qmMHHtIdBXSSDz27476LAObsW2ZAjrFNU8
         WdL2EMcWB5OFmWjT84bzJ3ZFPF2HMnkczyXrCC9cy0+/ybMG1gphyNpABs1NpZgpNoPM
         +PSQ96LEdfQAw9WcLQo2Gji/u57IkOmkuUkZEPnIgC3MiF1b79UrnQY8/lQFp+ZmKc9W
         wSV1/s+WhZ1ajdnngGm4c8LDzAsbDQfKnPoIHSIW9N5vLEDLpxFp1JFsihFoL5VKjsVk
         +4gx6pdf4ijcX4D5kia6ha1BtKZE+3g1xLjN+5I6IeRWm8mYLDvlQeDMTL9t8Fg7j1Qf
         L9dA==
X-Forwarded-Encrypted: i=1; AL+hErG+UGugm8SMRw0p+PnFTPr1VfFlAu2DAlFDSTj8470SzmrrCDXPB26jxgVkQTdsBVJne/lNUVsCW/qb@vger.kernel.org
X-Gm-Message-State: AB4q+uHnrTrDyIsi4ocufkeHhTKPlCTZ84DpcHUmqN9KgcKOtvm1sC0M
	x7iFw/ExKpr1aYW7BamPIaNkaIA8QGew3Y9XwmGwQlrNsBy+HbJfjxqLXRAaR+D0b2/sG0gRKXJ
	vyyc9wxcsBIg/Hn4HtnhVbigtaZJVrpJmfxEK96G8ni7mQpFelNX1sA22BDTppmDh
X-Gm-Gg: AZFdTZeP7AwH3qyl2joZVNaey+jjCrzJxdW6z+y3U2y8V6pm2mXmjiDYJZmiKMHCJDz
	iKmNrFL2HvTplQqOGqUaEa4XY3gfulOiNRJn5vOGDkL1vxGJ4YzXwVANK7VoXp28su+bCno6wPn
	RqOydgwV3k+HfP555Cj1jV49bQWDrxhENplut7+EWUW/yYg5AAvwRl4F2ADwq9753LD5CiqrhY5
	BNzQUcGY0m45iyTdjtntyJd2l6wdo4bPu1HpO0q2bhT+6sdG0oc9A1iNsCi3V/xpRXsC04AIdDo
	tQUP+6iYkqq+xtKPVnEPK5SSc+8DYPEfzquN4eRljeKA3LcHy8xPGxVej7MhfUuy8P1bTfBdBzZ
	Pcmk6ZPhqwFThYHhBEZlfcBTKAoUEmfU3/TbvZJEpNyQJ+lEK2FL+036jTI28//UTXPlKm7iPm8
	36yvjNa0tDmunFI9STn13yhtJ6P1szgpk+AQd+OVMLssC7AzmBRB4IjP7wQpjPIA==
X-Received: by 2002:a05:6122:7d1:b0:5f0:4c45:79f9 with SMTP id 71dfb90a1353d-5f0532b4cd0mr903590e0c.5.1796825626678;
        Wed, 09 Dec 2026 06:13:46 -0800 (PST)
X-Received: by 2002:a05:6122:7d1:b0:5f0:4c45:79f9 with SMTP id 71dfb90a1353d-5f0532b4cd0mr903530e0c.5.1796825626199;
        Wed, 09 Dec 2026 06:13:46 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029006aa2sm6932756f8f.37.2026.12.09.06.13.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:13:44 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Benson Leung <bleung@chromium.org>,
        Guenter Roeck <groeck@chromium.org>,
        Stephen Boyd <swboyd@chromium.org>,
        Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        patches@opensource.cirrus.com, linux-gpio@vger.kernel.org,
        chrome-platform@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH 0/6] gpio: fix firmware node reference count underflows
Date: Wed,  9 Dec 2026 15:13:42 +0100
Message-ID: <179682561941.60750.11879208105143838005.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com>
References: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfX7TBXQbpfQwjl
 xwWScD/3k/sEwe8Np1by7mlUnd3Gjgqx2fPfpDlg3QT12xaZn7fgsd59mcJGlFdxffI0SDg79Jd
 F+2axmfAC+QrbXrW6Od0uJeFV4t2un4=
X-Proofpoint-ORIG-GUID: 8yKH6om7QfqRlUfSVDKxQacKdQdefP1b
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b19621b cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=l1JXMoQDoIAOFqskHboA:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfX7c71Rwaxo1Ud
 TmY0wkiL132C0z5IMilrENJoarfDLlASUwtJXOGP/EYptNYe0yG+CvncXwjSumDlAUYKDuAs30i
 jzKlXnvmo0K8BZBQDbQ3BF69S9Vz8/i8nlTjlyG9P4z/mmUNLVyDaIAVavXceMheqjoPcm8klpA
 hPa+lHJFy+jReyUcWKbAhWsudFIJa2oL7jW9mCO8+XQ1NApz6UIMz5rIanad9lB6lYzedfzLTTr
 mnbmwIhglqQDHU/h4acln4EmZEPwy4Nzv3Fso6YHDQxVWk4jqt+COKCszwfuwEuUQs9Rm7OSbFo
 BKpEW81pI2MyT0MHOAy0ET3Ij6rK35e1BVNHvEBviZ8L6QwvQk+xJ55Y56oOGMUUelarSbPajea
 q5qd6Zkq62BqYFhXH3OmifLJIKi1WS6z0gsg8x2fSMLzyMiGcmpBQ/kZ7iecGpfEC9u7cnsIxY2
 XyGJgpO9sHtwSHJsTVg==
X-Proofpoint-GUID: 8yKH6om7QfqRlUfSVDKxQacKdQdefP1b
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090053


On Wed, 02 Dec 2026 22:45:45 -0800, Dmitry Torokhov wrote:
> Several GPIO platform drivers attach a parent MFD or underlying protocol
> device's firmware node to their own platform device using
> device_set_node() without taking a reference. On platform device
> teardown, platform_device_release() drops a firmware node reference and
> removes any attached software node, underflowing the parent or protocol
> device's reference count and prematurely tearing down an attached
> software node.
> 
> [...]

Applied, thanks!

[1/6] gpio: arizona: Fix firmware node reference count underflow
      https://git.kernel.org/brgl/c/8edce2e7f1d290d35a51655346ac688586626085
[2/6] gpio: tps6586x: Fix firmware node reference count underflow
      https://git.kernel.org/brgl/c/50bba14282a4310dee292d6d915454bac4a94825
[3/6] gpio: tps65910: Fix firmware node reference count underflow
      https://git.kernel.org/brgl/c/00fdbd466ed9d96d7e4b3443cf616e222118bc34
[4/6] gpio: twl6040: Fix firmware node reference count underflow
      https://git.kernel.org/brgl/c/c34e9d5ef37bc50fd37dbb4667c6314140ce8336
[5/6] gpio: wm831x: Fix firmware node reference count underflow
      https://git.kernel.org/brgl/c/6c1b116560b1173598d32418526df872fc77c861
[6/6] gpio: cros-ec: Fix firmware node reference count underflow
      https://git.kernel.org/brgl/c/f4ee27857a15981315d22368eada361cc21a988e

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
