Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329229;
	b=CYqOHwRe9b8rDQsas+TEND0V2pcLveYfJ/6UuWjaItGTyoz3YXdn/qKy4RB6uKuQSNv2
	 I9rzhI79ZpFwCf36QfefStJaz3GcRmiAGsK/mv+boWPfpk+Oaii19IUMZGZW+Czgr+VhR
	 VDwCcaMprHGyB6dL3eDUnUPdY6BWJ6r9W1x/jAHLSz5xF8ei6ac62vd1WYWzBcXpxhMr+
	 0jp3FDw3lyqN2JAzDvVO5ArmX3fEjN9pG/xlG76hosRx1PaT9pBHaB4FxVG7VqmSITjue
	 PdJM4QGoNa6jlkDt/ePP5ITgSMnrr9wPAk7wo+iAF7V+je2r65N/Rlq9d7d6s0h4rJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329229;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=P672ynRoVDAgCWMkFpkLRTK5j4RKhmwVsnwqpo2E7lU=;
	b=HCSvkj1FRFb6ox15VltcNSYdMu/5j1toPZv5YnE7ceRkedIllQmAmvFapydpJ1C7pcWR
	 pE2WHMnNrWKtTO2lAIQFn+T9JXA8th//5GZWriV0tvhS/6Sc/GogDMPH2l1wVwqPpNWG7
	 CPHutxhxcOBA8xEY3gAlPxDzam8z0C578rRVYn+rymnjWVePYClwcDjFB31v1FWSzpJ9X
	 mPrGoFnE9YzVJCnlzSiakn/bpDnmzHOxquQJaAuQc9coAyuKmQ8y63OaWOeO7HGt10AOe
	 XJoWfB40Zi+YTWPW6arEOxKhO5gyY/OZUbUMtkIn6MwZtqW71eSmG70AiXzC1dBIC7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l3ZUidnY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fYnFgkoI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D736A606A329
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 10:07:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D736A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l3ZUidnY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fYnFgkoI
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7cmXi3917498
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 10:07:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	P672ynRoVDAgCWMkFpkLRTK5j4RKhmwVsnwqpo2E7lU=; b=l3ZUidnY7WSesjlu
	WV7jUzS2cjBoMFz/OJxqALUYh62znGDcyvQOOa2OSJHODDhnviFj8BQ6EpK543fR
	YQlS47eLaKFTa7ao0ROhex50rf+fxTsg3d+Pkb/9Rdmm39gYBr+zOm6QKM7oj8xH
	9Cf6rtMWEmxlxhDu1ayKNDnhKMtFD6iNk1w/TxPZse2GnUUILX/JaEXuAwiyEu0S
	tU50gl4rajQPXwCKHZtvK7LstLUGvmaAgL22smg8EnoSiHIH68UKFtKmFpUSTQlx
	mw4AmsDbphXhINTgfAXQv+OB3FStIik/8Zr7wUvqspG+bGR89gI01Fsq4ik4c8+s
	+pgwuA==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgrpyg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 10:07:07 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a103a1c9caso236424241.0
        for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 02:07:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797329227; x=1797934027; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P672ynRoVDAgCWMkFpkLRTK5j4RKhmwVsnwqpo2E7lU=;
        b=fYnFgkoIxCBzIneE/ZekYQMRd3LuI/+4XjXTZTNYv+oh+V/VFNkYJQzTHihxoY33FQ
         iEfSX9ra1A9ARgaSzD4bRW1SrqDFb7tlL58oa0VvHyxZ00WWwj7hkmmnViH9/6NppRrM
         bh34E5kIhtbLi4Y7RZmAvLBNXd1BHivYYpfFGROsXzNwNbSiCb3JyV74E/r9uG8xhd8g
         KSttfYLVcGxfQP9MO3afVw8Ae4Idt7UvN7wFfy9SQ4tgekzzbp1DQEj9DJxoVAYLdiuH
         PbUl1D6Ki0IMCI+P7ngpZ3RVA5inse3GaWhclA0bfyeDNHw7YHdDzWRwf+nwZS/n8iEq
         W6Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329227; x=1797934027;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P672ynRoVDAgCWMkFpkLRTK5j4RKhmwVsnwqpo2E7lU=;
        b=txM9AMkXH38MTpMdMQfS4vqLTScKnxirfzGCHfbxBjnvfuwOd6LnmhkbQeKetNN38o
         HhrwelqDMfHg6lc8TEmdTo92duvliU5Ff4RobKQz8pa5h6spN9UM6Fr4DG+j57d2VJQU
         GhWhyXi9T1oNkxlInrFI2TFwRDdW2pr0rjy/NZT8yM4F9P8ipnfINu+cEGrk+ZPu6WNI
         AkGv325lQOhtAaC8JzIUCT2ekoDJ7eeUW3ltubt63VSWtlLJu4Ba9O/jm2rEgR2pcQC8
         lukFlPkXsWhLQTnJrhOCtmLDA8TxqXQ3H+YRWKlgjAI2GgtElHzv/f0XB04v/nv5mVWe
         cMcQ==
X-Forwarded-Encrypted: i=1; AL+hErGmS3XZ/NiI9450fILS/BhLqnjQRgrW4RPI2VeuSOHJBRKrASW7IJpx6OMRohbLKUs6yXpJtwqlmuAj@vger.kernel.org
X-Gm-Message-State: AB4q+uEfDqlp1LH3GKoYLTcHqL4JwhwKdFXW1XYC5rKEEvmbsWddOZSt
	vTz0uvcZuX2cO4AN7EsNw5HR/lPLKTw5puqzY1FMZGTq4yMWdqg48smrqLVJckPIBNR3vEhvYRM
	7owkSkPGIZMX+bRIQ8G0BpX4/rQnQV6wjqFDMXEWeex6ACa5a6tqiP8kqTCmjgEeQ
X-Gm-Gg: AZFdTZefRUOp49t7gHgUExsdQe6Zs6DQ/76XobTmmzMirUPNLPgUM2rZ3ab1fosUH8N
	XnkKlmNYSaX4cd4f93fEyqGhNxg8eNIE1+B3ZDM4vlOvTJRzFnjUIranTbZgQA3Mh3DKJLFvu/O
	S1rjyGn2/nOvplNka42OYYHRLuOP2QLY7CQI/jweTd2/LCfG5+lY/EbaiNRN0jaw5Aj/icASYIu
	gIC2oytmd7ueZCc8rHDEJmOuI5C1icYfz4akqFNz7NES6wZ87Xz4JNsK1cedg33PW6TuT0ffk+N
	JDdYejK0IyumCoXTQ9He6qdmx2cqHTZyNIYfwGQbuAFv+ukum5bTpiIxoKK4V2QUHrgYLrM2DL2
	qppo3DvulLNms715cztakZXG7GAwZf1NyF8ZYnqc56V1WG63s+PwlUbuFQ4jrK3AeUIWBTzYDEy
	5v1IARhSnqTX3EszZ2bWbOb8ouSYPaYJnslJYCcbXFZ6wU3zmiKJ5603L0/lGBZiL1of3/zj0+
X-Received: by 2002:a05:6102:14a1:b0:7db:1e51:2732 with SMTP id ada2fe7eead31-7db8e1dcc02mr4350252137.27.1797329227346;
        Tue, 15 Dec 2026 02:07:07 -0800 (PST)
X-Received: by 2002:a05:6102:14a1:b0:7db:1e51:2732 with SMTP id ada2fe7eead31-7db8e1dcc02mr4350235137.27.1797329226728;
        Tue, 15 Dec 2026 02:07:06 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b22sm2570260f8f.13.2026.12.15.02.07.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:07:05 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Jacky Huang <ychuang3@nuvoton.com>,
        Shan-Chun Hung <schung@nuvoton.com>
Subject: Re: [PATCH v4 0/4] gpio: Unify the GPIO controller node check
Date: Tue, 15 Dec 2026 11:07:03 +0100
Message-ID: <179732922036.28335.17257779225243665950.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211173923.1607892-1-andriy.shevchenko@linux.intel.com>
References: <20261211173923.1607892-1-andriy.shevchenko@linux.intel.com>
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
X-Proofpoint-GUID: XBy3MVk8kCflIzvt93wfBvDfOOV93EAV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX4yUlfnyDSJxB
 u2cBLPYKw8gjQdPkCHNNcJqyqYR2KULuRLowy8ltFVRY3PHjg6AWtZvVXGMBic2A/PxMe2mHJVE
 zwGstq6kApgHiAOuxgW9pdHVmQIhAIY=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b21114b cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=XCrOjbesM_wkHfyrbAIA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX34mB+eVkMpU3
 47qc0+ooN2Lgmqe0IQ65OUg+XiQ44aonX785mU/CJJiWDNegbglg3RbuUYgtrGlO/YQq+05Z0NM
 mlfpGDJv/47EApvRIyarJtZ4iEPpL/iIDC8HjvuQw6Ru4ftiG4jfKMVf2CxPwVuFyFhZU1ZnvDw
 HpUQH5Ce+Ft/YaKMybgQj2s23fEgfj/3PSEcW7G+f/kixJ6pookyAyczyxjnhy87NoNfKVrQx/f
 emNU8SqMxyRn5rVwjnbdPBc+kU92tW8xN/Kldw/Hg7nJTYtQpH+xUL9C0/s2jQeUUGrf72vBEmZ
 drzAqQifGG6+2U0ugU9KSuDGjE6bUCBlLhj7HmYOAnfOGSzv7wFCfNG4LbIfWWFImYmki5I7GpR
 PA6NbDYAU4A6kDzHmlIsGVDrwk0a2YlyU3x49irXFl5w8HOvuoMgehexX23bum4xwSuhPe3GHOG
 L48xMInd5RN/a44On6A==
X-Proofpoint-ORIG-GUID: XBy3MVk8kCflIzvt93wfBvDfOOV93EAV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150040


On Fri, 11 Dec 2026 18:37:25 +0100, Andy Shevchenko wrote:
> There are handful of drivers perform the same check in different variations
> over and over with a potential to make subtle mistakes. Unify the check by
> providing a new helper and convert a few users as an example.
> 
> Changelog v4:
> - made parameter const (Sashiko)
> - followed cleanup.h recommendations (Jonathan, Sashiko)
> 
> [...]

Applied, thanks!

[1/4] gpio: Split fwnode_is_gpiochip() helper
      https://git.kernel.org/brgl/c/c6e4ba665c17edb32e7edf595c084c4fa75e86b6
[2/4] gpio: shared: Replace open coded fwnode_is_gpiochip()
      https://git.kernel.org/brgl/c/ca74577da542216d04b67f725ba83d493fa51ec8
[3/4] pinctrl: ma35: Replace open coded fwnode_is_gpiochip()
      https://git.kernel.org/brgl/c/66cea8567ace49f67471cb3c4f23264129297b75
[4/4] pinctrl: pistachio: Replace open coded fwnode_is_gpiochip()
      https://git.kernel.org/brgl/c/ba2e471fe1e7d8a2ce4f2880f225fae3de0b334c

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
