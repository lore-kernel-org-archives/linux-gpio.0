Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796293417;
	b=0fEZXxa7xKcTKqgtoMJwOKV8TJI8lLTOmn829+//ECcrZ5wes2Z4IA3VeRXUV8QGXCuL
	 CNRNPHOAlMy3xxqNec5X/I0RwlZeUYAXzv+XAt4hA/26KoiSvt+3ki3nt+xPWw1OIDuJm
	 Wof01NIucZrdDYcxAGW20fzNoed7NrcuGhk7xJHS01PIusWJnErmmu283l0AV3XudOS5S
	 qCjq7H0sQTX3rC8ss2BHzOYH0sWYSv6ARNPSnid1ORUG3DR3nro+aXSERX36t7LtO51Kt
	 HMtftZM1pHWTmPtKyhlKEWFRXlBhlDEuFJ8INdqp7sM+SHKZb+c4iDF7oiFtF6I0zTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796293417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=w1R7uhS/mbNO15nvVpaKltssQ7quSPxOAlfX7FoeLik=;
	b=4iGLRnm9dPQAgXEbkHk3rgVvmvqdI/GsQMRsmV/n//jRV6GH391YDCttoxjxchWhNnTi
	 LFxnzBzwPBagODdRSRh6OCg5m0XddyEDw5O3TLJRPsH/i5r8T3mE6nhcnSuhqhhVRZPHA
	 DauSlXFq6jAgMBhGOud1GDvDPv08Ys8LWVx+CBBq15mTz1yDuu3a96mlHAtOZq+ew01mX
	 GILYNQjLBE3QxQ6YUhgs0OFD2ZTG56NzZWJG0WAyvGnXJOkUxNxM0HxEBpR1AgjG98W2n
	 a+/8wtjZsbXyHjrDsgPoHLhWuTFWW3qhmpR1cdfjQI2BBQHBPoVybQkovJ6D79H5qgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BVaI8Fao;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48546606A322
	for <linux-gpio@vger.kernel.org>; Thu,  3 Dec 2026 10:23:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48546606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BVaI8Fao
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5188e17487so1311118866b.2
        for <linux-gpio@vger.kernel.org>; Thu, 03 Dec 2026 02:23:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796293416; cv=none;
        d=google.com; s=arc-20260327;
        b=HSJ2slFyiQ8VFjVh4fI52xC+wmXs+ks+Qz7zt+ifdCiMaxxciHQMJc3r9SJCC8CeUo
         BI9OTSCbj8b+GAlf9E0nYbsRUOLpmcRASS3Z72BQ9p5DzTqdvIgruzIthGnxYL73XEfU
         FLnjH8iNFAxs2czpGxaf/pZ9V7sURHDq2Ho1/U9Rx907//LWwWHVo6E06TIaKbFpJBsH
         ONFcFeTg2RAScDb1AIRVOsWpkNOSlG26PpNiqTib+PuEWKyPU2pIOZoE2UsfxaYNU23A
         3nSLAiww4zbkb0LCISwoskmcPriMpQmANp6Yj798cSncpRYZc6Z5QWq2v2jTNwkEmRct
         K1cQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=w1R7uhS/mbNO15nvVpaKltssQ7quSPxOAlfX7FoeLik=;
        fh=/vlRfs7cme4j5DBuaaWeFbphwgCeVlEDg7JeAaw+Wdw=;
        b=IpzG2ecUEt41+HMW/ix/Pbps2eoNoIqcWnzaFDdqfawbESdWC8EGEc9DJyiTHyBStJ
         tDB8HIKRlkUfflqUYBEIKrziAS7e9SHZMUocDcRjdGbZQy8SXSpRNmFb+9KUhJeZANxG
         kFoXcw3jFJ88Da0Ev3qFaeer9rTlhCfNY7yXfSWCkmzfpSaQuaaPitwZwvPq1B49FZfV
         Fk+EplSf1Nzru3lobyPiFHnPcN6FzcIYJMKHbSID2erwraPuy1J4sQx6P0LCtM4FTxFl
         ZKBAro8lzu/60/L9KKWbw71IFKsJoEkhztjbMJ6gDD2EDKyZftFtkfK/P3ywlqsBizs5
         xapg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796293416; x=1796898216; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w1R7uhS/mbNO15nvVpaKltssQ7quSPxOAlfX7FoeLik=;
        b=BVaI8Faon56biqxsV9kBipYVYJRBIaByMLBbzzOx80alnE0kPLGzVLUvmv8wWoYWwz
         LCdbkrQepErgBV7sNa9UO5ZdJqzSrC5KPVAOVTriSih/8rkI2bC+dlUEZa4hxedL8/NU
         Q/SPx6CtYs1vOwKAckX0WBZtIwdG58xeui6f5MBmDw7d5gZzpUSEdB6gCvotOmaIVArY
         oq+wZmHqbv5dImMMYUOTpSIAA205MeY+Whl8VRixxiCRvTA7ZF4AFHE0CX4YIUKZRGav
         6T+1951w/ELzoHnHKOsk18JwOb+HYC80ww15xwQ9dr3BVT9fd4bjEvDL+wM5O/H7Pghi
         yYqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796293416; x=1796898216;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=w1R7uhS/mbNO15nvVpaKltssQ7quSPxOAlfX7FoeLik=;
        b=qo5e3pSm0piKbIxzeBlSUUagGxagt1MXjFLK+rBoB1b53I7DfBwTJ75cEgE+Qyk4Oy
         E3S7It2Mxmkqwo7xjaOqNK1JHQjvvAF/ft7x0qOXXisWaApTK1+V396cmU/hy/1yRRcU
         M5nJCdW//544yltCY2nOvl1Rv7tAVvk69edEg5c/1z84t3X8iIvcyiEwbW5O0M/PuVo6
         wpv1vPx/tyGEELs+uBFmnNic5HeFVzHjgNdPNkuPT20QGQg2L4yGBD71TP4C81sIM95H
         00UvL/cF/ybJbof9sLkoEyuaVoSrHSJS6yyRhxom+QFrO9IhdSvekt2CNa5SBDPUZ4mR
         dBWQ==
X-Forwarded-Encrypted: i=1; AL+hErHsXNu8aDw6LRgeUczVBbQcOVwrFG8V6Nh6cLayaQ7mLjMYAxVtJfIxNn0cy1erKUkGdu/zG/ikrZtL@vger.kernel.org
X-Gm-Message-State: APuU4Z//PxnJi93injpp9bNWpSnSDet+AejKn33LkUpEeWbhiRzo6f34
	afQWXnAVXbM9L2rq3lqmkQJg0wxkeUc0goH1So8sn8W+G19nKhL27Qz8XzxZZ4VLvnRDljswLk2
	sAiyvySvmquEfLhHG+2r2zAZVCdSptG+wPWnI
X-Gm-Gg: AZFdTZcS8yIlJsAOtu2eeD/EyU3VPdsDKYwhytROpOuwpckTRl4LKvQk/6Cy65GqgtE
	6273MmeKCYCmKQzAl5Q3GGHAEylboDA2FU6WTedx1WJS49SX3OZP8+IW2pgBjI60HOdASQK+S9S
	dmdklA0C2L/DDRLzd8PUOaxwnseU2jDiInsAh6FXGrVZHq9uKGGrLBARuu5qQ61FQFB/RwGHeQp
	6fs9JTbypunZpvR3nIHTAq54WBXG49mHxl5nP0e1/SakLmQFM3+ua67o9rcYwWifpGf2GWtnJI0
	M/j2gZpFfJQ9+Q48C8xeDIXXHbH14h5h/0OobzceftgD/e4rDj0AsW/ID8Tqrlsrkv/REikmOXy
	vUpx3UG/4xBR7/SS+4yj5KXZXl+Zbb2l5cfluAA==
X-Received: by 2002:a17:907:d1d:b0:c3f:8c92:3b51 with SMTP id
 a640c23a62f3a-c513a47e325mr3766939866b.4.1796293415470; Thu, 03 Dec 2026
 02:23:35 -0800 (PST)
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127105346.729300-1-flavra@baylibre.com>
In-Reply-To: <20261127105346.729300-1-flavra@baylibre.com>
From: Dmitry Mastykin <mastichi@gmail.com>
Date: Thu, 3 Dec 2026 13:23:24 +0300
X-Gm-Features: Aa3M54pywa4IyA_kCiPzMDeRULkizciE_3narb__Sd5yX7xis4QtzghhfR_XMD4
Message-ID: <CALieaedwUOMoyEW-RXh=P8XpS9ybQs7vKMHYLExEQeUXeVuiLw@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: mcp23s08: Protect temporary masking from
 concurrent enable/disable
To: Francesco Lavra <flavra@baylibre.com>
Cc: Linus Walleij <linusw@kernel.org>, linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Francesco,
thank you, I think it's a useful fix. It's good to apply it
considering Sashiko's review:
https://sashiko.dev/#/patchset/20261127105346.729300-1-flavra@baylibre.com?part=1

Kind regards
Dmitry
