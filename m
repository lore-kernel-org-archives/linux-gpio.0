Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703507;
	b=WX2cQZni3w1l724hs5lAxvLudrXF+URPnHCqc0VXZ70pqUKp0MsoRk+KpZNoF+yTaJW7
	 CdwUePFbJoppECVHRIQvGS5jbGI2f3uBdiMgLRXCNe0IEFgQc05GmvLET8UzWzP5p2SkS
	 brDrp6OzVWadSoxb8NCoDejEBCNikqAf63t3uoIOiQoQs5N/oMrOixUtf3tHyCuzGq1x8
	 lla6gxZo6taO6ITvbLBO8eIVjJkzKgRRCU75xpHFK6krCpOiK/mckXAHeWpztq0zf68UT
	 5UWSbJGC3YHtBviWMMcn0y/zvqzc+cFp3aVb2FG/F5UgRB+gIy8yxuBMUY50UtwOWJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703507;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Fj1D9pzfXZUFJdyyTN+rqbm/5H6RcLmuFFP01bU2DZ8=;
	b=0m9A4WS6BNma/urQ8JFtIHTydVO+XoAtPk6LgX+c2qUvqfR4hg09/IPaFIgf1Cj8EFvE
	 bL5Py8QpzqKTmKkSbYTSkDOIIUcErzDfYZzQdWYpUbvl37cFdzEoV3JQ4GHm19RsWVMel
	 YuEYfnu3BhBIR+9KL6rch//AGS4uidetDRtwaa8KycwloRyCERgpHcWkRZdwwkfx291Wi
	 KJQ4PSAzwAb9TU0QDw0wSxQ2aQxO9liZKfY9eAFBeakTFlEVP90AqfKwEvVv8AGv8zxVO
	 48BEaKPMm6QLnSfC3+ZM4O3FvKGIgfNkIlclSZoMWiqJnwMWUnefEOFjbBPtZO8p81w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=akGwBuvs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NbP0Ldxk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 943C3606A31F
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 07:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 943C3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=akGwBuvs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NbP0Ldxk
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV5uHmM1118639
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 07:51:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=Fj1D9pzfXZUFJdyyTN+rqbm/
	5H6RcLmuFFP01bU2DZ8=; b=akGwBuvspUnn59qBeWcLgPTJj70/Sp2wS4vveIJZ
	yFCguHUKRt3edYUVELqtAsZ68Rfye+XRnxkk2hQy/O1ujD0RF8XcgSZCCbI/NZx8
	JKNUYBmkkrHogf0DHZePd8MpCTj88OadHjgD6qi6mInHEzebi3TJyAJACEZXSLzx
	qgI1KlEf5ofjyy9fRAS9cRq8Fx20AMj1zyHSQqHFCv/s14mofb0wNbM1IVd4/22D
	iKwXOemSYf0+fvXjUzwsObd5YBTVAg4b6yI7l4QoOxkyNM9CBlCk5qSFkmDRALoe
	msUrh9cNrGR6xjFsYo+Gn6F7dCzRHDoxs2wPcVNUoFuyKQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m3a7nm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Thu, 31 Dec 2026 07:51:45 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f7622d0c71so68763025ad.2
        for <linux-gpio@vger.kernel.org>; Wed, 30 Dec 2026 23:51:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798703504; x=1799308304; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Fj1D9pzfXZUFJdyyTN+rqbm/5H6RcLmuFFP01bU2DZ8=;
        b=NbP0Ldxkio2dfkyXnY+59MfHznMA8x/yj15vo1hXv0YR5Qdfy4AG8OluuGEMon/MKZ
         fZRI8hTquourjcZjfEbRONgnQekAc+hyvjKDbTx+rWnvtkQpDdfgY6bM6PxTb8zoiYXZ
         K19aQi0iNThpE9jvx9jmP3B8aP9A1btHnonDu5jOs9JxAwbG5At5MuBIpva/772Vsmpb
         hGBgh327k+bldWBxR62oTDw7gYB/q8cDl97gSpHkUX+G7QPrUwT7DyyZ0QFLUJjCVWDU
         VDkz0eAkbEl6LVfCpEu49PTd22LM/PS2Sip6pqNYQ4OW721QH8HUfov4khGzRaWYxYNr
         qA1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798703504; x=1799308304;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fj1D9pzfXZUFJdyyTN+rqbm/5H6RcLmuFFP01bU2DZ8=;
        b=gk63f8p53N+IaWkq/w7DgtKksXyVQ3RPkO88Hp1Ag7gfHjtgzeQ5PGW+LAO8yKYH19
         mB++MWf2Kf1TeTmq1XIf3TkUqwOfHo5dqP7YE6pc2yu+G2jm8G3BSbnBYForHpTsvQfY
         2aMSaQtE6EfNvz2wVt1iifBBeVW/OncT77fdlA1qwayYXOceC3IYm1xdP5pVfw2s+0BH
         mLL4Jl/RS+EYSIWyydIhfY/D/WWN6KxCoFWJ0JwwsSu7Nccbe+56Ct1NQlxVgPY+uPKK
         AGHsaLx0a6Dxl8rPu4UBI25O8QXwiLiLX60SeOtqmJbXs6cUqw/2402jaRVrsNknLr7z
         tqxQ==
X-Forwarded-Encrypted: i=1; AL+hErHNtxU2ykKO0FMO28yhpWoCLCZeDyBb54atyrTDNoOLqOl3CCZI5cjA9rd0mLs4LCQ5K6zP/vmRK7Kh@vger.kernel.org
X-Gm-Message-State: AB4q+uGt16/ctuVnmGAxf5Gd0jbdu3toWdTbKs9UgJBLTuNY6YwdC2Cd
	9UMIX3Na4iMf7kFEX5byozhPKCxEe6wk7lVtupZVZVLdhJwG9QwlRHS2i3y90WZ35yAJFXdq4CT
	jU7tHZFG/gz3pBhBwCty6zpDLZ5Fcy1BaVSL3KDjyTotfOJfv4Be4DxtktE5hij86
X-Gm-Gg: AZFdTZdBgpiQtLnfBJ+26DEaFtyGGiN+fHf8EWS4wMvGApt20XlkQxgplEL+S/JuXoK
	0qa5KVrmUyiaFiuF9zVUWPgCcqXHbmvufkyrJEjennW59PWVgV3gCu01jdAII0SmvWzyGuj92Ie
	0gub7TwD63GCcF+A3VV8mgpIyWWqXFpLhoQLYrqbfAAcZCJro6m1pDuwLM10dBOyt+v27brRS+4
	s43E9EScaMmYuuH3bT0HwpcqcjcCz7v0lBIdNcAI/FIdCmCb57qLheP2q6664PADRqv5ZW7MGWs
	80sUDWBOhOW0MbIRZxTMv10+68DO9aB50erVNBSj9OXYFCc769afKnM3Y95nuCunQTGGGiY3FIa
	s0LNdACD/4NF936CO5GyEPSo4H0eL1RvbTxIQKprdKxIzLp04t4gzDDgh0Ij1qk2AB/oB9ew/Fb
	L9nfSzs4YnwAYdgrhEwD9UCjg=
X-Received: by 2002:a17:902:f60b:b0:2f8:8b37:5197 with SMTP id d9443c01a7336-2f88b37527cmr22100515ad.58.1798703504317;
        Wed, 30 Dec 2026 23:51:44 -0800 (PST)
X-Received: by 2002:a17:902:f60b:b0:2f8:8b37:5197 with SMTP id d9443c01a7336-2f88b37527cmr22100385ad.58.1798703503833;
        Wed, 30 Dec 2026 23:51:43 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.na.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7610e4ff8sm197094875ad.31.2026.12.30.23.51.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:51:43 -0800 (PST)
Date: Thu, 31 Dec 2026 15:51:37 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH v2] pinctrl: qcom: lpass-lpi: Keep the LPASS votes while
 pins are in use
Message-ID: <azYJiafmeRgS7ikH@QCOM-aGQu4IUr3Y.na.qualcomm.com>
References: <20261231034240.2253853-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261231034240.2253853-1-shengchao.guo@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=KLTPn1Fo c=1 sm=1 tr=0 ts=6b360991 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ReKTXr2ZSnWCZxxklgYA:9 a=CjuIK1q_8ugA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzMSBTYWx0ZWRfX859GlAe4Z6bV
 H7EBXP+u3NWpcxV4O4OZDViqI3NyoSyNP/6gNsF/0pJ1exZ+K8V+gCdgfEnlbsRy6cST/C1KyN/
 QJMnrL+2DIc15UL0tFJZiw+fqYN9vNI=
X-Proofpoint-ORIG-GUID: xnwjqI93WTROg8PXqA1i83BPQtWJS8iy
X-Proofpoint-GUID: xnwjqI93WTROg8PXqA1i83BPQtWJS8iy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzMSBTYWx0ZWRfX0EXOCcg4mO0m
 eSKHIEsf6InRt2y/+81r98EaB5wFC8pW/ZO9sAe8FXlVZUsRrBC1sRNZZiXOYJOhvT3ZrSQTw/i
 OhTBS4/3u9lU7I3dQgL2Y4W1bz64OQrkVFrq3d1Z3SRX/QTpKbQJvBohVH3pARRlGKZf2WjQ+J+
 c9Cwx3qBlLuD/lV+TPDsmaI30TrkdlEo2hNaayIwX3fl+e+01vDK6rgkFfwS4DFmXSQ+iQ+2+Ij
 JDevrALmYFn6wQMxyFiadlDycn9d5tMSjYoEm3djdKHIwxpGLINWtIbIJOsgongdANbOfb3bOCn
 HeHyL5oJ/CRtaodr82ToWv/F6WB1HVhgDhNpjkfV97CCyISnhF7oZbXRBewNC48ch0kts9Z+3gp
 81HFSLTkrr3Nfsv/tXm7w5h+p/3SLWiHaxFhWkn9TivJgqH3iVfbP0S1g2FThlWNtmQ4ELt/Rf7
 R17mcRn626ws1gUNhxg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 suspectscore=0 adultscore=0 phishscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310031

On Thu, Dec 31, 2026 at 11:42:40AM +0800, Shawn Guo wrote:
> Since commit b719ede389d8 ("pinctrl: qcom: lpass-lpi: Switch to PM clock
> framework for runtime PM"), the pin controller drops its LPASS clock
> votes whenever it is runtime idle. Its consumers being idle doesn't mean
> that its pins aren't needed: an idle SoundWire controller stops its bus
> clock, but expects the peripherals on the bus to keep their state.
> 
> On the Lenovo Yoga Slim 7x, the SD_N lines and the SoundWire clock and
> data lines of the four WSA884x amplifiers are LPI pins. Once the pin
> controller has runtime suspended, the amplifiers are found reset at the
> next clock stop exit, with their device numbers lost. Enumerating them
> again doesn't always succeed, and when it fails, the speakers stay
> silent until the next reboot. Keeping the pin controller runtime active
> avoids this.
> 
> Hold a runtime PM reference from when a pin is first muxed or configured
> until the driver is removed, so that a board using LPI pins keeps the
> votes as it did before that commit, while one that doesn't use them
> can still drop them. Drop the reference from a devres action that runs
> once the pin controller and GPIO chip are unregistered, so that it is
> also dropped when probing fails after a GPIO hog was configured.
> 
> System sleep still releases the votes, as commit 55d571be69fa
> ("pinctrl: qcom: lpass-lpi: Force runtime suspend on system sleep")
> forces the pin controller to suspend then. Without it, the reference
> would keep the votes held in system sleep as well.
> 
> Fixes: b719ede389d8 ("pinctrl: qcom: lpass-lpi: Switch to PM clock framework for runtime PM")
> Cc: stable@vger.kernel.org # 7.2.x: d4a6257af491: pinctrl: qcom: lpass-lpi: Move dev_pm_ops to the common driver
> Cc: stable@vger.kernel.org # 7.2.x: 55d571be69fa: pinctrl: qcom: lpass-lpi: Force runtime suspend on system sleep
> Cc: stable@vger.kernel.org # 7.2.x
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Please ignore this version. I will combine with the change below into
a series to make it easier for Bartosz.

  pinctrl: qcom: lpass-lpi: Restore pin configuration after LPASS power collapse [1]

Shawn

[1] https://lore.kernel.org/all/20261216131607.242430-1-shengchao.guo@oss.qualcomm.com/
