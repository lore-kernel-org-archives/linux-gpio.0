Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796690578;
	b=41i3SqoxmRn6nE6+lg6tAvxV96rVWM9sdk/8uZFprzU5cYZ1o3lj2nMUygRF/EC6oC/7
	 6oKPTswYXnoSMJ/i1D1mpR6wxcO5obaepAof37B/NSGtY17vPJ51ewXZF2QlTN/YFxvQh
	 YDXlMwF4Z9JqLRdLcrUKYqVc3CZsGx1gTrOmYAr2NXpvM5sCo9dL8G3TjFZ6oj4eXyNmk
	 KpYjYkAHn7lTyhCVuNmKN4GgGttlAPaE3Vuiex89AI/BHG3hVYdu3NiABDrA18l6BgiQ2
	 0Uyllc83BX0NzIwcFqe0RSqxMvn/NYDqquqWjWbEkiFe6qyzRpdKJzbA01YWiJSMNQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:In-Reply-To:References:Cc:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=w/vcgExVzMhn4py/eo8F13hLxmnk82TNCGyImh9iL/M=;
	b=anWqdc8B2n7XM6BL5ZyqMRXIWXXLgvqVttUqtiaGVmGNh7YOhnRKleefomeROw0Od8Xj
	 c0H/7YvpEiP4vAgxxYsTUagvfpHZYsH9rikn6f1WxiEvUrxH7pWlF2KZAU8RAn55K8CI2
	 t4/wI+okaAPcYnb52izbpSf2c3ZYpsno/1nInC4DDyRySSRj4FtUGdtZcr5EfYn6D9skV
	 2Eg6IJrzSDwCvlKBXuy0DCkmc3tuvfDPwDpmw2nDjnxEQA10Prv5UVcB9Z8MVJmGeIjYp
	 FB91h+vqwRL+XZvLT6MH8Of1zTvwlNWAZhaOjP+DuPDMSGS0f9EyeC0ak2Y0W5pC3RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uEbYLdx7;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 284D3606A32D
	for <linux-gpio@vger.kernel.org>; Tue,  8 Dec 2026 00:42:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 284D3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uEbYLdx7
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c3a2d841d2so932933e87.3
        for <linux-gpio@vger.kernel.org>; Mon, 07 Dec 2026 16:42:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796690576; x=1797295376; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :cc:references:in-reply-to:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w/vcgExVzMhn4py/eo8F13hLxmnk82TNCGyImh9iL/M=;
        b=uEbYLdx7ZUgq3rG+uMh3FPiBrqJXQ2Vba9gNjaMR2IvfIyN1lbu3zduMMjD3ng4nfc
         Ir/OPCEJen+9jCd4GZHuOqJHtnZM0gl7TgVDkf4oRqgVBu43kblcrj6rYzf39F6Rjsz1
         EjIB2une/T+BC/eCjjjMjET8tNQ0ggYmGkulEI2wF4OmPqTVEkV70OT2w7Sa2fV/8SZH
         e1KMLpjpbLgmyzdhN8Wf6GocSdymUx9YmlaIMu15i87TkuCCq2UVWO8yrCMllbxOgfkK
         UGKZkkTB4lsW6rfGEpKnbOESO/yRYn8IWi4r7lWlp6qKRXpJiE2I//xyuuKPnOhje00H
         iRZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796690576; x=1797295376;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :cc:references:in-reply-to:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w/vcgExVzMhn4py/eo8F13hLxmnk82TNCGyImh9iL/M=;
        b=tSyNe9A8d5aK38eSkvgyshLhwbduXSRPNtCvfMwIexT/IJRrs/WXgWQkI4HnP5kb2l
         t3jgG5zlOC1FuNLnY3AtxnH9ZqA6WYqVbN0rW9aYltXLGZcaEkYOSE9e2zWga846zW8x
         St2inqdUg0hAAAF7aISYv+05PU5CORqJJ65aljlS8mmx/ipRusdq8S0nxp9JKh/bhyPt
         1CtqCGsdv5EwnR8IUk6FV2a4UfGuOy0wlySgYDi26Gmg3p61GfD2kN9lZPO9ivFxiAz3
         dShcoeshAAO0wa/kQm1A9C3TYtHkiY2gPHWBUzQ3PekxVCc/Ki0GDVq6VBUkQ9+V9bTs
         4nwA==
X-Forwarded-Encrypted: i=1; AL+hErHRy9k+7G8RvJXhUmSujVkQwn+OnIaAx93Naux2rdIxoHNgFce7lwP/Rfgq235SWnVu4t9qEF4YNdjL@vger.kernel.org
X-Gm-Message-State: AB4q+uEZ4XB+3GbMGaoW36m9dnWQpn8kp4yyVcjYqHBScu9wRwLeEtCM
	EXiWX9GxV/PM1bztG7HfpXCACka10YiSDdN+Dk//vw80IEcuWKtK/Vv0
X-Gm-Gg: AZFdTZfqoByFhmIipMWfsKbLbRu8PgSLejWyhVB2eExowqOYqMuh4uiFo1C42WBLP/b
	ge89MAjEC/XM6PUUHez+a3DPkw3KR6IUI95IJy8CwWMw71nJ8erxJbt5qj63/6WvU0k9DcJhpQQ
	KW/qtrBtrZSprj+DNmQhGl0F9CkDLiJhiEhZm4WM2Ujn90HCSktqPh41XIvZl1oX5GAbVkHZxv1
	DBhjEXLwBm6TK+I/tjIsqmwq/3e35NrtUS2nCcDLGjSjNUblPAKSP8cw823X+udOOYRsJhGkm9V
	MijJxNl/cvxzztkeJ9Q6p7l30q3UKFZ/LiCQynH+RJ0gwAn/i2ruFN0d65T4X1pJBih/LgMNGLn
	aLu3DbEK1luvG7zPMaO+v+dK3fdT+GAoLRdv5K5YyiBQ7Vr/aDNmrVzXRnJP8DEzCAEJqYj0OlX
	K1WztWblFUKVaef9PdamgGShzrsC0FgBmCI+2GCc1TaIModQwUJkvA3DSLzFRY31d7kGAH4SG2p
	xw7XbtPggCPGdFQ4oOSOvvoahxepmbwOx/dLBCkVFvnCg/FTEmt7HOwMIitGd4h5Q9j+rVWbh9O
	i05WwcTnbuEg40bUVvuHxyMxJ/hPrhnWL2ff7Rn+p7zdMqhgks7nAEg=
X-Received: by 2002:a05:6512:b14:b0:5c1:b12e:9767 with SMTP id 2adb3069b0e04-5c3861c9e10mr3137938e87.51.1796690576172;
        Mon, 07 Dec 2026 16:42:56 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3a96ebd8asm198109e87.42.2026.12.07.16.42.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 16:42:55 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Brian Masney <masneyb@kernel.org>
Subject: Re: [PATCH v6 3/6] clk: Add Cortina Systems CS7542 clocks
In-Reply-To: <179668337328.43109.6911296838204536087.b4-review@b4>
References: <20261129-cs7542-syscon-v6-0-553dc4c01460@gmail.com>
 <20261129-cs7542-syscon-v6-3-553dc4c01460@gmail.com>
 <179668337328.43109.6911296838204536087.b4-review@b4>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org
Date: Tue, 08 Dec 2026 03:42:37 +0300
Message-ID:
 <179669055753.4.13751204587311899583.cs7542-clock-review@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Brian,

The ARM platform series adds ARCH_CORTINA_ACCESS for this SoC. I will
use ARCH_CORTINA_ACCESS || COMPILE_TEST and default the early clock
provider to built-in on Cortina. That also avoids a recursive dependency
when the platform would otherwise select the clock driver.

The global syscon platform device already has a reset driver. I will
put the clock platform probe on a clock-controller child of that syscon
and keep the APB clock needed by the Cortex-A9 timer available early.
The PCIe gates can then use enable/disable operations on the MMIO
regmap. I have sorted the entries and fixed the register name and
local declaration order in the draft.

The vendor U-Boot and Linux code both use the same seven strap-selected
CPU, APB and AXI rates. Those tables do not identify their physical
parents or the input to each PCIe gate. I am checking that topology
before replacing the table with clock relationships.

Thanks,
Fil
