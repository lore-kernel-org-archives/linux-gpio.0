Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798203125;
	b=lQfNkdwzmaUE2Jtp1HyMI0N1bIaMxyFXgmn0e4REpbDjkYxSTDDVjpkAUH1uquxMmuA0
	 bMISszvrGH18g0v38u6ligyQzYRWw0sxp3xORKZwPMxg68qUnXT9YtInel+vxhPtjAoc8
	 uVCKldvnQFN9YdD65ywkEoZi65onM8KQv/LGNVyR+zuiWo2iy1EPoXggO74+7Wj1KLKgJ
	 rPftq7zCsYJ+bwRSNAhMId3hcmFgm8NS1KVu4iQQsEPGQrguDDUQcD0ZTGnYbyEBFL1r9
	 L1JHIpvqtOEl1huj/2AP9hImfeGVIyxI+R9WXgpKse0/5RIvtivxZbZ0gfOeuwce3SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798203125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Lab3nOm1ZVGko38IPXyz/6nUbXtZXPZ8W+Rc34M1lI0=;
	b=JQc+c890/MsriXGX70Ed9pIfUkx4GppUj8vFuKGPzloe19kvKOaOguKAmusAexQ9CvGY
	 js3m9tONiwQ/QcLdBBin+1gbnjqkagxnox3g5wX5DfWz5UXnzVvvtD1Cjn5dNA1RzDytM
	 I9E0YLDxf6ZDW5JshlqiABCOE8HPo6/KH8xRIp+VdIn+ti+v/6okfGqobECvmqyKzabEZ
	 dyI41DOQONm5bp83ZFFOTSNgO1OdCjEUvXDf9f3SN63CVlm3ONtPRoVPgeccXWQrMT+f2
	 uxAM8loQbrEdIFa2okSgcF/OiqPvGDPmyUKAv220lVYWwyJZIfEfafcZHEGwsb9Aqxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hehLIp/X";
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 634BD606A31F
	for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 12:52:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 634BD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hehLIp/X
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d60183f9so3120985c88.1
        for <linux-gpio@vger.kernel.org>; Fri, 25 Dec 2026 04:52:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798203124; x=1798807924; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Lab3nOm1ZVGko38IPXyz/6nUbXtZXPZ8W+Rc34M1lI0=;
        b=hehLIp/X77NNXcvUQJiOYN0BdPf+RaA+Oj22uSz+MQuG+CIENvijxUJ3+AO7kDee1d
         3mXtCt6IKVq1m0WZTiiqMh0Lv/GHKtKfoXqf2Oz5N0tA10T3bOCoI4qM/L9KWe9qFCPI
         SCaFy/rSQH3/7PzV7KQ1cd6O2hBSuZvqMJ66MnDJVUqsrvNw9iUXKoQMZugt2DWg5JIN
         AhO97wUVw9KeKwNgv9NGek2Pys1+y5pmTa3h5omGeC45+PwnHxD1bN8+wlou+oXHAgg7
         k4WvqpKigauJJrzVzCdcKQFQymKl+wvSJpM7wjlENXmgpT9m8nk1RgKPAYLuLE6x35Fq
         akKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798203124; x=1798807924;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lab3nOm1ZVGko38IPXyz/6nUbXtZXPZ8W+Rc34M1lI0=;
        b=PkdGUA+kQWNoRUqVohlb3KNScvII2oJiiOH9dC6+Dkv0WTX+HobVLhqJkxd/lt9eDP
         FhVgWWzimP0ciaG6YNT7Kq7KltmixER3AjdRoK0RToPUhmI88Z1VebKk/wO5y+F5miFL
         NUwWsMMMnzb0yf83dCxjgU8/21Q2SHByeSjqLa42DVk0qP9EMH5ZaNq0mdmeQDT/TQ2f
         uGiuRFFVOvLl7AdUERa2r7JyBFY3ZVGRbLybeXM6+SrxRsfKD8ugWtdpV+BT5ywHed4a
         5Br26TFGnXBWPpYFfmoLrP+3eV/VrPXDfzQaN0cuqS+F5A1Jmlk7RQkn8O6CYciCfGXJ
         xMNg==
X-Forwarded-Encrypted: i=1; AL+hErEgFtIgjDp7rTe3fmVEHhzvnQjsrE6TKs8BE3lo3pqhYdjAHnQAm9+bsB2q7cF4valbC2lbGaiB0QS4@vger.kernel.org
X-Gm-Message-State: AB4q+uEbPQ6K2/Yx28DHecDM899eL+VN5N6WQKW3WfOK5VbUqMDQya5w
	lz72e4h8SwmcdMB1iS0PlImSpWXJ2Ug8VIJnPUe7gpzMzQ1ogMjiZslnvs99OVCB9LM=
X-Gm-Gg: AZFdTZc/LtsIPaFbEdtjC8nRS8NwIOiTpAaVyZ6/7m7XvrrbctH20rG7ErSi1mL2bkk
	hvgbzfBQdJioTeYBZ5PnzIN4H5Q5euEToDvdcHEK1ownRdz/fAlh1lBsYRoiZR63Wp6VJViTuER
	qz3ZAZMAEUV1ugNJ4wiq/LTGQWB4jJnfo/raohWbS0LIjknrbly5uwc1O9KnyqEcwIgU7Ir1Y0D
	3oFAN1ENnqpaeQ4uiMyu5hRzSITmdmRFEUjG28wU5yjyh7tiL0sqLtdkAoTgISZP8vn8ufi67W/
	38ZhN2B5h2OV40bThgC3Dl3EIjwxj0ETCbD2e7onnC1SjPBsJnBAPeM2UMB6STGb6I9SUPPKtOc
	vNAE32d+uPQ1onNy3PKDc8BZFVg8e4P7lhtUypgbNiQY5DH+7ryanUnCmUc/XuSCwtm2jtjKuzV
	WXFxE7QwZI8LB2zmFpyWZENim1V7M02emMsvjO6r7Q/DkiYFdAqucvI7OwD9nKHxmCiDsM/P3YN
	t2JkRRTF/xSHt683q2g4URfjXVWD0nPJ7+sv42qhKKSU92GT32SEgrDHFWuaNKAqpREIi0SygeL
	m33nGMihFuO1fS5n/uT8qxOSxNNWMerNARpv5GbXByqDHWh4x5BFKhKk7vQhT5X6TwBdIscw126
	FhrdyUj89ngrVVlzo8vJL0Mszo4wjrj7X+tTC8SnBvQtu92PQ71RfnoEX9gNgyq7h/KI4r2F/XH
	o=
X-Received: by 2002:a05:701b:451a:20b0:1bb:163b:d71a with SMTP id a92af1059eb24-1c9b76f9574mr9632114c88.6.1798203124293;
        Fri, 25 Dec 2026 04:52:04 -0800 (PST)
Received: from localhost.localdomain ([177.37.182.76])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm56683185c88.12.2026.12.25.04.51.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 04:52:02 -0800 (PST)
From: =?UTF-8?q?Paulo=20Jos=C3=A9=20Rolim=20Braga=20Filho?= <paulojjj@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: Enzo Adriano <enzo.adriano.code@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Jernej Skrabec <jernej@kernel.org>,
	Samuel Holland <samuel@sholland.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Norman Herms <dockseed@proton.me>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Alastair D'Silva <alastair@d-silva.org>,
	linux-gpio@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] pinctrl: sunxi: Fix automatic voltage detection value on A733
Date: Fri, 25 Dec 2026 09:51:56 -0300
Message-ID: <20261225125156.9655-1-paulojjj@gmail.com>
X-Mailer: git-send-email 2.54.1
In-Reply-To: <CAGb2v64589urv4Uwek-i_j_7ZZWysQRos6d2joO9-Bi0vN+G1Q@mail.gmail.com>
References: <20261221131357.2904549-1-wens@kernel.org> <20261224-0345Z-a733-pinctrl-auto-reply@gmail.com> <CAGb2v64589urv4Uwek-i_j_7ZZWysQRos6d2joO9-Bi0vN+G1Q@mail.gmail.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Chen-Yu,

On Fri, 25 Dec 2026 01:29:57 +0800, Chen-Yu Tsai wrote:
> Norman, Paulo, Enzo, Alastair: could you check VER_REG (0x03000024 with
> bit 15 set), GPIO_POW_VAL (0x02000048) and SGPIO_POW_VAL (0x07025348) on
> your A7S / A7A / A7Z / Orange Pi 4 Pro boards?

My Cubie A7A (V1.10) is Rev A as well, and matches yours:

  VER_REG           0x03000024  0x19038100
  GPIO_POW_MOD_SEL  0x02000040  0x05555555
  GPIO_POW_VAL      0x02000048  0x01045440
  SGPIO_POW_MOD_SEL 0x07025340  0x00055555
  SGPIO_POW_VAL     0x07025348  0x00000005

This was read on v7.4 without your patch, hence the 0b01 fields.

My SPI-NOR results agree with your Rev A table for PC: failures at 0b01,
no failures at 0b10. So please take my Tested-by as covering Rev A only.

I am happy to test a revision-aware version on this board.

Thanks,
Paulo
