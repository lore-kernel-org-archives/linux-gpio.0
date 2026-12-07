Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669069;
	b=GKmFQmfbrpqkPxIZGdSlDXryg1KQOMlSKeaWHYDGLJx89JZHhp9QZ4VyLM9Drwso6U/P
	 rOSenqRkvZy9Gb3pK35X8l5FZ3JlcGQ0KUefccS4j8ilkOOvnEagYxLFkRquGgPsVMXSU
	 0N34Bdqm/KGrmKUOAqeqPNRIwYY3XIzkwQGw/Nr4LdawOLSY77EvP1IE3BokBgdlFua5d
	 +zk6xoTFX8kRPXjvL/VuI1QhsjAMc+uSp+U7nH3rH/6+OCmCRaMK9AKZjTkxCUY3m8L9T
	 SvHf9ouEZDP2lNv1GB4RscfWC4JutNBVxxmYqNdjZrjev/b67shzegmKUeOV9mHC9ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669069;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Rs246mszJ++CczOgTG/F9Q9h34BdcYk1kuX36Q1dcr4=;
	b=jAgHz9aDHpLBlCcglaPe7xuJ1dHXVCLzGm3xjygf+mxgL4VoNI78L9piI/I/GyCANrk/
	 +3rAsh32Q1cq781qdabNrDy4nyHOpgWSUDARde308cgCAT9I+tUzDSJgFAcpdXyx8Ngy1
	 PjTAH7uPIzfJnvX7pIrETwqovANCGRgU7bNcz1q7ZYEc6nJN4FFLuBPhBHFINjlisXZI5
	 dgt3TGfeCxF4IUpWfhWPfhx4AoNHrhG774xqBExTv9rcJ+tih+QYgfQfSAlqaRfmexX5c
	 +oisWv5bUpnZQ5PUDRWGxY5xs1x/bOYXYUy/JKRzbEZagDDqOOwLoX4yTbvci6aCalA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DQGcE642;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mox9mlTS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 336F6606A339
	for <linux-gpio@vger.kernel.org>; Mon,  7 Dec 2026 18:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 336F6606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DQGcE642;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mox9mlTS
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVAs13864631
	for <linux-gpio@vger.kernel.org>; Mon, 7 Dec 2026 18:44:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Rs246mszJ++CczOgTG/F9Q9h34BdcYk1kuX36Q1dcr4=; b=DQGcE642x5ielnhh
	QFcQ9aZsxBytqJ6qmhHrifW3mp9Rusx5eRXwFeO3WAWvZWW7oAri3qC4zgNUNEIF
	zetHukC9ddYex77mOk15LoDHcVyPHtRPSrNTt7+Kh+Pvo/ZaVfUBqsLKeB/VS3BU
	ySYq9yJlGw/tIf3KY0zXUn1pyCQcIJz2tjFsuak+epzzYDQM4ovIH4fdGSXT/tFA
	tBjxUCFLhYkb9e78PSYZmzNvttHoZkFSr/mpy3xW1mK3Fua2rT6bo7eLjbGco4su
	/9iZdUlyKuQ7XkaLagGdTHNaVlf5uO45CL2IM1L0qct6JkrEyonV6hVdjD1BdOaR
	d5dWSg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduayj4m4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 07 Dec 2026 18:44:27 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f3969a2a7so521243585a.2
        for <linux-gpio@vger.kernel.org>; Mon, 07 Dec 2026 10:44:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796669067; x=1797273867; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rs246mszJ++CczOgTG/F9Q9h34BdcYk1kuX36Q1dcr4=;
        b=Mox9mlTSaGGlqdDY2eR5G5LaffgsPQK3SBh2424bMJyRtXwRJwyNEBsSRbz4VwG3pE
         YhwPRrFarH4K3IYLJXnN8WVaDY4w6v4E9qg/7QyZS6+d+zhni+ZIV719aGTlHk/x0WzW
         683uoaYiaqR7b8s7T5Ycikr0En7hVbLkqD/zLzTjQgln1ZVpQkSjV1m/ufWeXAAuqzqq
         IUYpQaIZ730SDYLos84SHQ91Fnnu1aD4FKr7cIqHZnPyENKZSQGqyD/MYjUbMV249nW4
         KBhJgqemVGEnOZzLm0D2X0H0Yg6WHxB/U3IFf9Jk2D1CBEP+DrytqkPsVLYFIJ8/iDx5
         xyXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796669067; x=1797273867;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rs246mszJ++CczOgTG/F9Q9h34BdcYk1kuX36Q1dcr4=;
        b=l1h6hPrKDmtFVG91wbe1N0UBzLxHj/Aqtk2mPMNAjuSamdwE41S5mlc0NdroUnsx5k
         LyHWhY1iJqF38NFVo9oJ5RTogaLJz4ENH7Hs8wfJPgT1msGWmhpWKRZowzbTx4Gv2Dc8
         x8tJ40G9Ug1D3WNIofNYV8jh2HMi/kMZ4km1U5d2LFw+ISkImHTlWX/Gpy86AM820Hkr
         HARR+U9pMZQsAP1X+kRBoSyS68jYSWSrsdXf1xztaUL07F27V6vnBDW/ZiJpv7wHTiIB
         NVqQdf5v9w4eUME8z/1COkn3vrZY4Msree4kksUZw07pSz36khSO9etQb2GKTnerYfS/
         U0kw==
X-Forwarded-Encrypted: i=1; AL+hErH2tXpHoWzC9VZSI6Pns89aLxU0tdufZjAxzHtu1tIN66GN3IAv46HUAXx2F6smzlcGkcif6gu7qDNT@vger.kernel.org
X-Gm-Message-State: APuU4Z9+DsVNVQaoDEyIUxHjJz/3/LkwRy1j9cc7iX6ZyGtYjbgs+wom
	B0xOUhpfJr29U5rQ6A9ZMV+4x6FbEysLrSNo8VXdSBhQ+CGDJzFK8dg2o2JjPC6Z4gS3oIcK/R1
	CAGHMFcoaN8cQAaF9Hs4xfr7f8zLBTWIpG1ynNe4Z0Kp7iN/kZ1APSTigWJ8nI3fl
X-Gm-Gg: AZFdTZcKNYQu6kYUpUZZZimsT9HHgVm1dtu60ofWS3sQJkJMXdQpvwHdDWN4pS9Sd26
	hNFuYs5GwjolaE8fslPLwe7RbbLSxhKqOFdfrobjvv7fWRwzl6id3yfCNMu0JF54Di0nqcj5d1Q
	nyrQd7eXRsnTZ0SmyrDAmQRFVCu5luH9u/XG9dX85n2UNAf/OudKeG6lDPhA9iexjDf7/ZSt7j+
	AGOBAF5V0xAZVGET0QtPpVfOxkt+sac5Q1gkNGcoO6aCmj0dS88vmY1O/zmqS4E/jIJDRpS5vx3
	f7FjoGbt0CoXVq7XJ5wBDRT39S7bV8beE9rcvVdWTY+FBCaU0vnQB+JhSi/BqF4kt1kdHljh+95
	aQQuZwIXURzaMHXy+L0R4jBwtzOj+F7FUjlbkqoo+89O48UW1q0t0PVZjZzC99L/jKx25x1m0su
	PqiD0+lfUOBH3ETgfJTjJAkD/61K/VKCkw614xKbQSjX7M1qA6xZpPrmKstKgxPThzj31nR4uqU
	th/8MZFnRq9FQgrWapyss01F/e5o6GpgReNB2yrvg==
X-Received: by 2002:a05:620a:261b:b0:93f:2d10:ea49 with SMTP id af79cd13be357-94a82dee1e0mr1690789085a.45.1796669067348;
        Mon, 07 Dec 2026 10:44:27 -0800 (PST)
X-Received: by 2002:a05:620a:261b:b0:93f:2d10:ea49 with SMTP id af79cd13be357-94a82dee1e0mr1690780585a.45.1796669066747;
        Mon, 07 Dec 2026 10:44:26 -0800 (PST)
Received: from ?IPV6:2001:1c00:c1f:2c00:fa97:33f5:8404:56d6? (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5560a98be1sm111023866b.7.2026.12.07.10.44.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 10:44:25 -0800 (PST)
Message-ID: <2df09fd4-179f-405c-b3fd-6471978ee0b9@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 19:44:24 +0100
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
From: johannes.goede@oss.qualcomm.com
Subject: Re: [PATCH RFT 01/19] ACPI: LPSS: Pass struct device * in clock
 registration
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>,
        Ryan Chen <ryan_chen@aspeedtech.com>, Joel Stanley <joel@jms.id.au>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Andrew Jeffery <andrew@codeconstruct.com.au>,
        Billy Tsai <billy_tsai@aspeedtech.com>,
        Tan Siewert <tan.siewert@9elements.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Taichi Sugaya <sugaya.taichi@socionext.com>,
        Takao Orito <orito.takao@socionext.com>,
        =?UTF-8?Q?Duje_Mihanovi=C4=87?= <duje@dujemihanovic.xyz>,
        Andrew Lunn <andrew@lunn.ch>,
        Gregory Clement <gregory.clement@bootlin.com>,
        Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
        Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>,
        Abel Vesa <abelvesa@kernel.org>, Peng Fan <peng.fan@nxp.com>,
        Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Santosh Shilimkar <ssantosh@kernel.org>,
        Martin Tuma <martin.tuma@digiteqautomotive.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>, Lee Jones <lee@kernel.org>,
        Jiawen Wu <jiawenwu@trustnetic.com>,
        Mengyuan Lou
 <mengyuanlou@net-swift.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Linus Walleij <linusw@kernel.org>,
        Thierry Reding
 <thierry.reding@kernel.org>,
        Jonathan Hunter <jonathanh@nvidia.com>,
        Geert Uytterhoeven <geert+renesas@glider.be>,
        Magnus Damm <magnus.damm@gmail.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        Chanwoo Choi <cw00.choi@samsung.com>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>, Nishanth Menon <nm@ti.com>,
        linux-acpi@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-aspeed@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org,
        imx@lists.linux.dev, linux-media@vger.kernel.org, mfd@lists.linux.dev,
        netdev@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-tegra@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
        linux-samsung-soc@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261207-topic-clk_chore_nulldev-v1-0-c6e928b44ea4@oss.qualcomm.com>
 <20261207-topic-clk_chore_nulldev-v1-1-c6e928b44ea4@oss.qualcomm.com>
 <axbjbUXrdCii_0qs@ashevche-desk.local>
Content-Language: en-US, nl
In-Reply-To: <axbjbUXrdCii_0qs@ashevche-desk.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2NCBTYWx0ZWRfX9SsUhPq5OSQ9
 aaB0lS1sV1D0uyeOJhnq8mqKF8PVEIEdy8ECZ9XpBgfw8S89qWxgmJfC38XmMUbLfcjLB8RLs0G
 nO66XU2bsueZM6rYuwWVyMF2zrHxKegPnFORu1zkvkoMjZAhUqqpnp6ugVANETtt8hkaFt4Jggc
 XkjEgMwIxGWWf8fZbFq3WK9WLozBYuProQsFw7jucB9sJqIFOlPwXPPsXDEoVdGCmS7+OzRJqoe
 5qzbU75vnGuVpls8sRxFFtsV3ww/41g/fDQM0UQsjfHh5ukHT2v/KPFXSRnJoL7kdvrsSci9v4A
 4JD4QQxtjPWG+F+qiHoOwJFpgBpTr53pqe3qNUHYmoCMexy+nFwa1ynqNUhf/AeimyYKSxcmUxV
 pAxC2vWYHqS5ecb+H1pxpoQzBUz0ZOWMvrkH0BNJUyOMEfB+3A1GqNK7T2zK9mTD3AHADKZx0GB
 ahbdKHWeWo8HOmLnPhQ==
X-Proofpoint-GUID: LlBPpQKgDbpJpyfvA8wvaeG0ftp9-VSP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2NCBTYWx0ZWRfXwhTcmOYltlfL
 xxtN7OEwz+CkYVzKrZa/oKXa0Tii1aNGXMFym7H8TmI4TFVR5+ICZZtis7S+isFkNDk2Mbr6qVZ
 PfL3Bf0rg+3SCHTK9tpQT9QwTER4fw0=
X-Proofpoint-ORIG-GUID: LlBPpQKgDbpJpyfvA8wvaeG0ftp9-VSP
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16fe8b cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=cVjT5PipJKXvpAtJYvsA:9
 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0 clxscore=1011
 phishscore=0 malwarescore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070064

Hi,

On 7-Dec-26 17:48, Andy Shevchenko wrote:
> On Mon, Dec 07, 2026 at 05:40:38PM +0100, Konrad Dybcio wrote:
>>
>> Clock registration functions allow the clocks to be associated with
>> their provider, e.g. to track their runtime PM state. Pass the nearby
>> struct device ptr to enable that.
> 
> ...
> 
>> static int register_device_clock(struct acpi_device *adev,
> 
>>  	prv_base = pdata->mmio_base + dev_desc->prv_offset;
>>  
>>  	if (pdata->fixed_clk_rate) {
>> -		clk = clk_register_fixed_rate(NULL, devname, parent, 0,
>> +		clk = clk_register_fixed_rate(&adev->dev, devname, parent, 0,
>>  					      pdata->fixed_clk_rate);
>>  		goto out;
> 
> I'm not sure about this. I think for pure ACPI device we must have a platform
> device as physical representation. ACPI device per se nowadays has to be
> considered only as a virtual companion. Rafael will correct me, if I'm wrong.

I believe you are correct. acpi_device-s really are firmware nodes which are
also a device for mostly historical reasons, but acpi_device-s should not
be used as parent-devices since they are really firmware nodes only.

Regards,

Hans

