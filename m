Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797576980;
	b=VRdCnlewCq1nDo/ONUURzfjox6/C6DqJUtQ+fYeFI+a0eRRSNTSKOndp5cwhF7cctLOV
	 FyIGRAuJVMX/5KUfPbFyZdPJ3BOE8WIhQVCDbEn5tBPo2kGvOO60IvROTGOeNDfqvKWRT
	 neiCXG1nAVYXK7K0l0baDYaMLo+DFo4I051QT/Q9FDCKvjNjck+BrUj+WWogQoh9yh3qM
	 8f/+9bjCPnBtW6nPxlJAfUBm/uf8Y13EwPmknV3tq+Rx+QGJ111A/m5pnpmGYb5eWnPrP
	 nJO1gx385tBOkKv4rGgvvbXApf9tngmR+iUi/+wBGuchpE1CynSeCTwX7el5rgmyMrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=CP5hNctAOQD78iPTN+t365a3IjW8NWlDiCXXO1FFa98=;
	b=UvsT+UKCl3jCQlsZuODaghbbbxZc/XLrPJAjjgcq/XklDfD/BH8U+3/mCe6KG9ov8H9r
	 P7Smo0IT+ue6KClBMLmvcnbpWnPycc9BiW2isuHrK7fBV4NLHUpCdxTjleL3s+tHbCMhX
	 y/5JUoANf73sm7KK/J0onpu+48u979zGMjpi6DjnhyFQeszkfaTIzYOXSnjg5dBt5JVQt
	 vo40PCuCqJllkGfXuGEbqJ3oWKrer/FUcOF5e6+zUva0pG1o7Aw+LgxB2petP197lLv+/
	 2tw5OnlZk9JYTY0ZsZ0OfUaWZ2tHy5NyzG9qq4dx1vwHfG2EwnMbq7DI+tkW7ZMRXvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yPrUkXeh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB9A606A32E
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 06:56:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BB9A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yPrUkXeh
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-56030093250so24705081cf.2
        for <linux-gpio@vger.kernel.org>; Thu, 17 Dec 2026 22:56:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797576979; cv=none;
        d=google.com; s=arc-20260327;
        b=EmAC9pF3DIHY0XYry9OAxbwZCB/EaYxyfO3JjmM7QPfNY6ROOImtCfZWcPJrLhFhAe
         RDMaBbw/uDOSykrObqGwwI5/zVWWI6XW66Q8VHqVyosW/D43yOi3etN3BrB5PbtIvljz
         Z1SoeIFFfRmw7JAHXtRrbbEAiruCirgjA8vnm57kEoV33tvfh5y20Tucbb9Nz8W9MlRN
         hjj38kHlij/muDOVs2DB1DWSFAtlETXaseyG5kFyNcAGPvoVJd8A9A9NOTihGMTYTJTM
         H6awRWjoR1rByd8/cZO1jkADvtUelD6B6OLg66NdDal4Ov9G0A652/vFVFs4+v/6tTw0
         c8KA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=CP5hNctAOQD78iPTN+t365a3IjW8NWlDiCXXO1FFa98=;
        fh=rDtj/2kcdGfRXTgzvJwP5CY4Fhgw9YixBEzxbtrAvhE=;
        b=at+YAgGAapRtoTCQf+/pkNEMa2zXAy45rCl/D+wiWqBzJO6E1Yh8+NkBcC8vnXE1f/
         t1ofVQHHu0tSwFtREyJ5F8se9LRVAF3hpScSwhkEDu6+t/dbEwpVc5v6xzp5RaV3xX5M
         nQmsWLb0RbGEJ1RXBlR212fvM15hLOnsF2kk+V9uLJ+/ceQeNZaq+we3oU21jL8+EplW
         vNpB3Hb9il+tTYTO87PgfwKHErvScw3OYDdwpSWTlfWW1nsrp9wqTFigu+V7v38AbHri
         /yAVU41E45mJTedI3CPuJIOCB7TbialrOjmPyW8GsiLQPcCYWmiFzslm2iz/jx6oD6ai
         i00g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797576979; x=1798181779; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CP5hNctAOQD78iPTN+t365a3IjW8NWlDiCXXO1FFa98=;
        b=yPrUkXehUxR62IHdkTOOdGgF34r2VBNikX1cphMd9ihigtPv4QDnpviFRanqfXjZKi
         /4Cydmsdv2PGZaV0MtQuuOi4Bi9MYofXKmhF2hEmWVALPZaagGasEZycD4lUBy3u/u5W
         L5bTXaRh1oZoUD0l373XUwsEcslgiv3FbS4s/dLGJ/0Oau0tt1UnRZo2yFaGBYTNABmw
         bueaAiJuwlCTCsblpMZHKnj3iaIb0ymcwLExLYnPlqwVds4p2l14bmv8/eOxfvw6c1VZ
         G1N6Dv0/1qj/lxcYbNrNzKcrLJGzuIadPugLmAVI44bj7c56OqEECe2czPrSACGZjWlg
         +eHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797576979; x=1798181779;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CP5hNctAOQD78iPTN+t365a3IjW8NWlDiCXXO1FFa98=;
        b=UFMEYNZX99amC0LOGoTGWK67Gtf/GzK7dFraRPqGL+VLBKl3sS4prrcH4lLmUk8X/3
         UPx74GHX7b3q2NdFj8IwVECgH7FeDeZ84UuRL0H/IrWVIb7Y9Mk4WKdqZF03aj+pIzj/
         TSlCXrcC0wJP/doOU2Jm5EMOi0ukGAEExaA3SDjTSg01kI9VF+VVV22eW9r9cZa/ElwO
         PA29S5puZOuogXbscUwBE+Ks6ZVa01XuivEOrQjl3b/vsYLIH8IK3134ltSIt0zFcS/W
         VAJZZQNAEBaGvO8fjJK8r39QO+SVfxRhqYWfbXS+HiOC1Dsnt/v5eZEfgT6ZFlc7HIxO
         6lBQ==
X-Forwarded-Encrypted: i=1; AL+hErGTk3ARV2gCXrjFgnK+NZjU8O4Dn96HWJqyR1NRvmejMkX3om6PxaCGW7srSR/HJYKRvi5R05IpWsOR@vger.kernel.org
X-Gm-Message-State: AB4q+uFMFwf7ZYq7FsqrYBDE+n1cUKk2N15F8LTsIk3E2T5M6Yroge4B
	iAUEuoS3AIJPMfiB7hmPgfklcLJJ00ocq2cNihcTHQBMIK0yED7+1fYrXS7u0xTozensmwQ69Lw
	2Oxtfjay9Gx6g+zfsC8CpiAvVyK7r3fM=
X-Gm-Gg: AZFdTZePGThu5nDdtcOtiISvKq1p6G1L60h7hu2qYxEVXf9yMLwoDZ7bpFJ7+QEEofz
	oclZ6yrKW4r1w3QCvTuOnH6chqKoNs6UBYOVqFUCc4aI80j/SjThNODfuTBPIx5I33jCXfh///U
	OhnLCWHoAuvIJPSHFQRVctEKY4GoVH++U/oY/StltEt+nWA32NGi6UFhgaz4pJyJxPlXMw/zdQE
	PAJGZpGmELM7Q4oTwmVgDs4bZUU1DSKVrYZXGsX/N2s65lZlVHF8lFToGCdhQLWZFMC9Kh+INIO
	DT4tvUMg3Bhm6jeO+YEu3ZUmv5nwdlfFPm5Gh/v8l7ZTyb/f5IFTXWdnuRCBZBTnBXKltT2WQBh
	koyKFESF1dVb2+vJsxbGnDraZlptVh46E4TM4tASYbIP5xm1xO9mToE8IFNHfE4cYWC1uDspm8V
	Qjcug4xxdwH33C77dmknBCdEWxk4Az2xnhjlbhtV/MQfSlyxhlymsdhJDtpJ3TmZf5FmEpXPdf
X-Received: by 2002:ac8:598b:0:b0:560:4178:1bbb with SMTP id
 d75a77b69052e-56050a5162amr80158771cf.51.1797576979382; Thu, 17 Dec 2026
 22:56:19 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-mt7623-sort-pull-tables-v1-1-258a58ff6816@gmail.com>
In-Reply-To: <20261218-mt7623-sort-pull-tables-v1-1-258a58ff6816@gmail.com>
From: =?UTF-8?B?44Gt44KA?= <nemu1.2500.o.o@gmail.com>
Date: Fri, 18 Dec 2026 15:56:08 +0900
X-Gm-Features: Aa3M54pTJ02w9SlrPPaRbAgT368IEX2Fw6SMbltvlOwz0ta7J0waBq1IIoS6adA
Message-ID: <CAPYgxok6APzxfzh7k0cV7g7i_TgrBLE42XxeXJ+L1x2ZnziJrA@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: mediatek: mt7623: Sort the PUPD, R0 and R1 tables
To: nemu1.2500.o.o@gmail.com
Cc: Sean Wang <sean.wang@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	linux-mediatek@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Please ignore this patch, it is wrong. Sashiko pointed out that
sorting the tables makes the wrong entries of pins 108 to 110
reachable, so pin 110 would then write to 0xc60 instead of 0xd60.

v2 fixes these entries first and then sorts the tables. It also fixes
the same entries in the MT2701 driver:
https://patch.msgid.link/20261218-mt7623-sort-pull-tables-v2-0-c82592633af8@gmail.com

Sorry for the noise.
