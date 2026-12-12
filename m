Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089563;
	b=FA+iavJWbLXVY9xzM7duFvXSc0yD4gP9P3x/NAgz4FHQ83Np2MvR6KpArxvYXlTRiDBu
	 4bkRspJYabl/uT7nG3mk2G47wRSncMjv43pAZ3sFBSK81JYQjMGHu4ozeydlBVzF87m50
	 OM0q34v4m+cpk+JuPjxl46jQBCN8O0j/mIwV+c3d89V2H1S9OQthXWH6Ms0c72enqpJ/P
	 DMPRb0ddjwtfRQesszCqtzP9rtLk5AifXdQv7bFvkr0XAP7D1sPkk+ws2ppwZ8Wxx0JlN
	 EUBaUAMhDmNmHxH9Cc8Wuv0NfIOaGq9o35vGSXOrgom7bAusNV4L+ljD0s87svYWo8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=GUpzs/y7fETFxC/01eRusSowa37QPFPF4hODM55U+LA=;
	b=T1wARDHaIxPAi0uz8Dsk/a6uffMQ1PG6EQyQtwYeA4JuFtQtYsbz08Jf5OHq4QUDc4F8
	 G4mnMB/J413LTxy9eDZspjF+O6zdVt7kIDos/v9fHFE+WADD6w9CU1AsGlMhaOEQU2CtX
	 e1jQr3x5wRTgQ1OtwwEnLRojohDXEYtpEM2VBB0+HsDtnP4mRS1sKtn6428jGHUvj/bH1
	 mBwHmP1mGOPrAIqN1/s7i4lgyIm1EoBsWfUHuHWJ/3eowJ/mmvkayFSNJ41/vHUp1AzXg
	 2FpBuHHSK0+XTrfDg3HyiUFLIGk+F4DfyqyIyzjM5XGtZOjN6WRLeGfW8MoIz2/rb5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=heUK1nUy;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A81B606A325
	for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 15:32:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A81B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=heUK1nUy
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so2265428e87.1
        for <linux-gpio@vger.kernel.org>; Sat, 12 Dec 2026 07:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797089561; x=1797694361; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GUpzs/y7fETFxC/01eRusSowa37QPFPF4hODM55U+LA=;
        b=heUK1nUy07qSKaeBc1FgyISmx0iQxWXku5lcfc8vqfVz+mhTNiDtQvoP4J29SuJgVi
         UfeZg6MY4TzGb4znr1zbBTn69WqYSGcCoppySpj4TW7cxOajS4u2eTTmHugmTJpR+Kop
         6h0QuBblZe3BxMqhdicw1kecXacLhQd13pc0oG0+1RubWDgqaDpRnog9HK8ArDiD/dMP
         w9Vkrt4Wik42bccD8PaC8SogUPof/17u/jcNJ4BlwOl3qfrYuticneZugupo0nJ7K0Aq
         LQcUOpL2kNfSlIBaFXEKWrNNXyVdu7/p1bB5E3Ew8yf4+NFSK5wJ6IJOLwxjlrOxzaVC
         KxjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089561; x=1797694361;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GUpzs/y7fETFxC/01eRusSowa37QPFPF4hODM55U+LA=;
        b=Ct9c26OqrhVgXiiF2FHttc1tJJJyIwToF+M5Y1K256vdDfeNFF+BTu2FFkFdH+ZGhF
         lEwJ/khjn1Zu0m4lrKEuDhsBL7eEKDu3wTVHUjA183G1CTrW1IjPCuKN+/Ex0iKm8PCp
         YjmFBgJxQZlejFuwo9F7z2DCYBXCfDeOoQdlgKR39y6tPUlc4OxUwJLr7Zdpjwi+88XS
         r8r05XZC16dgfJ6pdvVEC1f7I3idDnKYEPss8f/4TG3qlDLLRSLD0t63UIoTdC6fkHPF
         e/f/C3mmbRaBXvfgdjCs/0Xpts8lrpG0lxkanznXGlEUJYOTArD3XgW/oP6XANsPicSL
         2AmQ==
X-Forwarded-Encrypted: i=1; AL+hErGH8yLGXQNVmx7jyvQrNJQeXKWbQgIAC6YtJbhdgB40cbGRQ9GEVA+iDiGppgJIj+U9oUQpl4X9koqV@vger.kernel.org
X-Gm-Message-State: AB4q+uH+Juz5no886FtGA1JRNfgAS7F5ujipI/MWsRU8Ke0JpAz1g5NY
	WqIai2l8c1C51jrkDrcGyH8hKhzOQoTMW4COvbOg7ApC0tcNn2oZeQ30
X-Gm-Gg: AZFdTZchINQgvt1bXOKAURDXpE255nlwQJex/LkTb+ttOWguB//W0E680Jd/zT+IBhE
	QasWcpsyT52X3xVNd32c6Mu5bKDPoOiq60z/XeAK4d8SB3M5XDOUyBfqaXpblQqRzPup9wphuHQ
	PkyQvUYdYsbmmBghkM47OjkkddmFTyRf09naebVUgO+lCiplXdpZtbY10Dq2mF5h5BwqSDm+PvJ
	u5jcBt16gX1JmBKujgWPEol5fUtzKow/hFSeFuwdORHDWnyNYq91B7j07/IdSgolcqrhRihXw5D
	oRiHcId0cTgRdFnS3h58JGEn3umUhD9U1HUBkwer5SHmHmk16tiw9LeF+LGXhgh1xwccW9yk/ZU
	U36yL6/JnbQWGSlle3BetSXLlA18SF0u8ceQmunHl/+k01GEHgmT6+ihETYLArK5lIpHq8Uha34
	yPLQrfothxjPnZA2+aunKOLWGKq80pIKW0Sg3ouUdUq74j0Fc4CY6KoL4lXEdFvySGFu+efkTIJ
	UPyGnC+C6X0I18ENAUw57q/qWHA7ab8OUj+Wx5pIfoLszviLIbVddTEdvLmxQdhec3CtaB8g2R9
	cGa1lkIUcEVRqplDgBhaa3pFBywKn3rtqhd0+Ng+gNOd9vQL7GdP08O0zX4AgBWNBqmBdDV3qZw
	d
X-Received: by 2002:a05:6512:2c90:b0:5c3:9d02:116d with SMTP id 2adb3069b0e04-5c518484922mr318391e87.3.1797089561125;
        Sat, 12 Dec 2026 07:32:41 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af8a5bfsm152131e87.18.2026.12.12.07.32.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:32:40 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Brian Masney <masneyb@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Stephen Boyd <sboyd@kernel.org>, Jerome Brunet <jbrunet+clk@baylibre.com>,
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-gpio@vger.kernel.org
Subject: Re: [PATCH v7 3/6] clk: Add Cortina Systems CS7542 clocks
In-Reply-To:
 <179706512247.4.6828433271457472473.cs7542-clock-dividers@gmail.com>
References: <20261208-cs7542-syscon-v7-0-94bc3b586968@gmail.com>
 <20261208-cs7542-syscon-v7-3-94bc3b586968@gmail.com>
 <179685725722.364129.13176771017870447526.b4-review@b4>
 <179706512247.4.6828433271457472473.cs7542-clock-dividers@gmail.com>
Date: Sat, 12 Dec 2026 18:32:09 +0300
Message-ID: <179708952929.5.17479795124274054889.cs7542-pcie-enable@gmail.com>
Content-Type: text/plain; charset="us-ascii"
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

I tried your divider model on Almond+. Registering CPU and APB early
and AXI at subsys_initcall time worked with the A9 timer. I'll keep
the PCIe enables out of the initial clock series.

For a follow-up, I measured serialized reads of the local root port
ID (DBI) and wrapper status (APP) on all three ports. These are A9
cycles per additional read including the interconnect and a DSB.
The AXI ratios come from the firmware tables.

  CPU MHz   CPU/APB   CPU/AXI     DBI     APP
      400         4         3    80.7   144.1
      600         6         4    98.6   186.9
      700         7         5   116.6   226.0
      750         5         5   117.0   226.7

The register path tracks AXI, but the enables also affect the link.
In a RAM kernel at 750 MHz, with both Wi-Fi drivers unloaded and bus
mastering disabled on both endpoints, I cleared GLOBAL_CONFIG bit 10
or 12 for 180 us and restored it before reading any PCIe registers.
I left PCIe2 (USB) enabled throughout.

Over each 192 us observation window the selected port counted only
2 incoming SKP ordered sets, versus 37 on the other Wi-Fi port. The
selected ports counted 19 and 20 TS1s respectively, versus zero on
the other port. On PCIe0 I caught Recovery.RcvrLock with rdlh_link_up
still set. I stopped the test there. The subsequent reboot stalled
and I had to power-cycle the board.

I can't tell whether each enable gates several clocks or the AXI
latency comes from the interconnect alone. Is there a way you would
recommend representing this control in CCF without claiming an
unverified parent or rate?

Thanks,
Fil
