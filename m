Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797247515;
	b=Djwm8ggDh2rma0Do6E62JXuSTQrsC3TIl/ayjCqxW4f2Uy9WnPGX9DCQwiGfAetQYIkE
	 sllnBJseSyAiAVeIKwgncF6lIk2pTWcNwgQcgXP6YGaX0Lij63PutQ2iLUy1z+z1D5Yep
	 J78CrwZsZiBYF4QTJITjxKl8/9s7nh0GZIS83bDp8edcRzIVw0xQLUX4YAABzpXBPZ/4+
	 VTyGBkyDD0ym/6BF6fKO1ZfAp/BcafvpYus2TsKmMqBs1dPA+WR7EoH7Q6T8///83qina
	 ZvEmkXh7Gvz2D1Qa/X45fnhoZHj3cFtQA2hqtk8i2LHwK1hFE9PaUvabrN2xgCAnIPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=P3D1LWG7qQxUIFdIWFNyHfPfhZZvRObyIqNf+PrqeZI=;
	b=zWU6a5TJjfk0hW/R1YeqrlGlasfdM8hVM78iDVvBsfuVGLoqZixSDDamvc+xB1aLnlme
	 XysfRSOyj9IcBLxQrxjiHTkthDlEQFyx8GAntrhV7m7Cpu4kFOCxKHNQCyXMJyQKtd1Q6
	 pMAxSgymXI4HL3DjJaJRKJSpwbZcYCgeuOBq+KWXD3gCMzMXljDJGNjVy5/ohQ3fPpqJK
	 hZmNvEeTX8QTBvKTw9J7IEDjeiBmblVgWfkAfsiS56RL4E7JdSsr0SjMGVzBN7KPZ9N44
	 JzfTMoudAV7tLDYMWRLjJuW/p1zbfga7J8oOrjNEs0Wmu3To7upChG8mkIPpTD/oIZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QPv3ZJCQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 292B0606A698
	for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 11:25:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 292B0606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QPv3ZJCQ
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f046b0adc0so18943455ad.1
        for <linux-gpio@vger.kernel.org>; Mon, 14 Dec 2026 03:25:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797247514; cv=none;
        d=google.com; s=arc-20260327;
        b=k2PERnDBvKG/TDMfPorzs6+cBC3294Uhg9fubvu10L8sPbZayxmgSvHbm6Gu273nIn
         U4SmiTK+KVWnyfJ3JmgOwTFPul8fmFwFKJGpEkusGihhJo8woGnK1d+Q8DhRfACMOppR
         uxtYJeETXc4Da6L9OUD1MRfmErgJ4F7FzCgKsio1pDc0VVy+2XjcqzTCQpDI8XPS3puB
         N+ChC/TFUSaDoCFu4G0YGS3xvx+3VC+RP0n461ORhAH5sWff7QI/h0YUMwKraLSYH6+u
         jOTi/ICB2By48Sfof6wxGDUN2HxSFgRUusIti5jmJc7IqH6ksfVs1zAtG2aHco4g/oBJ
         8jVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=P3D1LWG7qQxUIFdIWFNyHfPfhZZvRObyIqNf+PrqeZI=;
        fh=45O9Or7YLA8ALO1KA018BeQo5RJbxpp0O8PpoTaMXKA=;
        b=dEa7fj8F09ufW+RLzgK+CMuNmkOK9zfVm2zrvTNoficnmT2PjXi3RsOG+2rA1CpBCa
         SXZkFWJB+BeeyvF/yB5qjIiTpGEC+VqLTHSslWhhVvdu4sYkG/2HS/onKmeG8a0+6Ju5
         lcU3v64/eHBGGKb0n//DpxEvHlWtUoO77hzXtr7NMXRMZmCCwA07pheUP1d4WpIUmMY3
         lu679H58db+81jh+MES/BdDOEOJVpz7gF6sWsCW7nqSKTxfmEYWP2qwq2qeHIaDeX97H
         yp79DSa3/1Z3ICwiiyyHt6oZJg4s3ExCV8V+CwAK7Jh1fMOCMOcn2kgsUea4Zsn8BeoH
         g9oQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797247514; x=1797852314; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P3D1LWG7qQxUIFdIWFNyHfPfhZZvRObyIqNf+PrqeZI=;
        b=QPv3ZJCQiBRflBvqGpgj5GqWC8LF7nnJ8EPJ0g3ubkQM8ePh0hOc9WoRObYR5x6zIh
         2dVqTgvfgVgSMDDL1aFXnkAzM7mO6A5G1QZNSiwRUfqqgIvnGEQjwseSaqK4H5PT2nNY
         3UBR3Wa6rK5/sLaLpn0+5IIENqnLCb34GRpEbeQsVOLjOLqdQKEOB/5rRxQ3ReoSnvAL
         UeZ2F1IDn63daerTomD8ajCvLfQrQCNVVY6sx7hN8B4viO+mZKIRm8GdVjRijnlokKF8
         /XCllb3EmhzL2Ftaov9IyYIM4qSlR8juIbBKfLrPjcblodF1Vmuy83C7XdMkpjAQXqR3
         vr+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247514; x=1797852314;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=P3D1LWG7qQxUIFdIWFNyHfPfhZZvRObyIqNf+PrqeZI=;
        b=YABfIFCssz2pV4wEWXlcf4set+Heb0HHz9crNArFPGSuZPDPvXOUbLun5JlZaAdopm
         59Xmm8/LB1XVY11yrBu5nA+Dw1dyldpbUKlK2o5XJYY+GouNm2qBaBG/b3oewSTcZVMc
         r7ngirTTpf8rwArmplG5Tz1t30oScDQFU9w7gqjHk0piCKfu4/epoREPrtGvb03jwy8q
         bI15p6GbP+fiagKdEmF8eGippQiNqc00PxfES999PipeTHJQ062gYqRXQC/xf+fa2ZYn
         CpTVbhA4GJ01eg78OcGUVx/LZmAHXC7Hk21XX+yU+u1B/H6tD1X7aSwLGtKgnP1JlQBg
         9QFA==
X-Forwarded-Encrypted: i=1; AL+hErHwRlfJLe3507j+xYK4LvqGXSB4dKo7R7sWNrs56Xv5d1fyRYcY8TcZOZ0k19a4xZoY3JxljXokYgTT@vger.kernel.org
X-Gm-Message-State: AB4q+uFVoYjTphKNTA/2M+H/EpSZoWO0QNTIqgx8pewIoqQ45ibCQ8FV
	Y/Fcx0qRT2ftGLUGQHzdEv2zo6VUj5UwlZgQFfT7fIV3zQaTdkTJOTdJbH0ut0s9sw5LJ6IRhRF
	GtYmaaFkAKRJoOEr1kzSBXEIln2aSdAbL8BzMn+T+rNel
X-Gm-Gg: AZFdTZdSi3dGXZdpD3uxdjZKCg3DDDgvK7yolTYZ0DV3XKGxv3OX6beejNs0DmjLeoy
	tzKhfHvSLTleVnmtErOLzKx25AvjCwe6T3UimEFSh/EJdQ7zv53MQvNmpZh4er7+9b0HbIjB6K6
	bApKgjpQQvzYof6epUC7IvjNzo/rkiY6Usm4a1gu3KuIGTNkHwSanTe+dlCuDyU5tFqQXRSgchN
	/YbsuBBxQjSUao1Egt4L4bYbYwg4JJCHb38iRzHItis4pUa57c2x0sJp6KD54VaRC1ubc2/pP+a
	1VVxZ2jNcAXIMnBDyeB7EtY551evMIkcnHMOxHkpLIwqCN+nYnfqHEXi2Z8coldccpvrZnX+UKi
	pbMpyhRH+0+TFoyLJRH4oE6OFXME9mGAxcUXUEPtgQ/hHHYS57C6j0og40NceFCgosNVgqXtB7v
	0GTI2mtE2gpRiv
X-Received: by 2002:a17:902:ce8c:b0:2f1:950d:f7ef with SMTP id
 d9443c01a7336-2f49f53cb42mr49620815ad.34.1797247514395; Mon, 14 Dec 2026
 03:25:14 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210182619.377618-1-pmazzini@gmail.com> <20261210182619.377618-3-pmazzini@gmail.com>
 <f48a2b76-24fe-4240-825e-8e4f0182e199@kernel.org>
In-Reply-To: <f48a2b76-24fe-4240-825e-8e4f0182e199@kernel.org>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Mon, 14 Dec 2026 11:25:07 +0000
X-Gm-Features: Aa3M54rqMHittXI4yqsGSM592jWvU50Unfhd5UfQFjJz1HnJEj1R-UI9LkKsGII
Message-ID: <CAAxh=jtci-wmVAiQy7dLV_FHGYvwvOW2hfgQU4nxW0c5ngV9Fg@mail.gmail.com>
Subject: Re: [PATCH RESEND v5 2/3] dt-bindings: pinctrl: sun55i-a523: one
 interrupt per implemented bank
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	"Alastair D'Silva" <alastair@d-silva.org>, Andre Przywara <andre.przywara@arm.com>, 
	Norman Herms <dockseed@proton.me>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On 14/12/2026 09:41, Krzysztof Kozlowski wrote:
> And how does driver going to behave with older DTB?

DTBs from v6.16 to v7.1 have 10 interrupts (PB to PK) and work again.
DTBs from v7.2 and v7.3 have 11 (PA to PK) and break.
Their PA interrupt was added to work around the off-by-one numbering
this series fixes.

> I see no driver patch (#1) so impossible to say.

Sorry, you were not on Cc for it: "pinctrl: sunxi: dt: number the IRQ
banks from the first one that has IRQs",
<20261210182619.377618-2-pmazzini@gmail.com>.

> Please start using b4 to send patches correctly

Will do.
