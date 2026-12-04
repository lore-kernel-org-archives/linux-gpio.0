Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393473;
	b=bBBXPrtL3Bq4aPTKlNu8SaItY6uuwB6yEcFjWG+KRxFfaWSR8pFsOxfwJE1ELu+egBHs
	 MhmqXJPxnmSu6HbxGQYfFr+pdonTeJVwofYczs72WFsNgwfIdxSKAeFmRKb7Dl9tJcZKI
	 g+pHWkDc64nElhsIsCHvJPVNDaWKAtR6Sa6y/Y4RHCLbT2FCXlxn9c8J2d4MtbiMjk28q
	 16vQJ6j5oY7thVRtosjM4sdaWsnQo+Bv5Ai+LNGibr6YTMVEUxXPSZyl2pfnU+119AAsr
	 lzyjFBuSxmWm/NklsTW75YhZOH4K+7uGyYkGayRPGpBzgYbLWWTfH1Y6sTBAtDyklGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9DA8KW2Tu25Ab0mjLpIzfkUtUkYEp5dOfrHfODkhw+I=;
	b=aZ8/eIrC2jW6mVXdel+AmWWY8vP5tB8xKjWYwCbtD4iJUdggki1wJAkRpZiNQgSAqjX3
	 KF6CEFDgKlSaX/zGUSknbvMmCi7FuurYr9UYfImT9zpZxmHUdMw+9hPUi8rtWh8F5cSk1
	 vq3tEh74AbjUCAUqpwwUvztPLUbSUkCFKJ634fZcUQo3cdDlALemvCB10VtLJ+VD6McXS
	 frDJDz4naWt7es75QVBi297jwP6FVJIUmFBnsdRbxZQk7TDjyGHxQFLXsYY48Fxw/+mga
	 YKhqVDhfYg/VXmHWG45GsdEocx8mB0r/0H4eo5MT8FD8W+qqqyO+Y4BqukF/A9DcsIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lrQYxttQ;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D28606A32C
	for <linux-gpio@vger.kernel.org>; Fri,  4 Dec 2026 14:11:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79D28606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lrQYxttQ
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so9614705e9.2
        for <linux-gpio@vger.kernel.org>; Fri, 04 Dec 2026 06:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796393472; x=1796998272; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9DA8KW2Tu25Ab0mjLpIzfkUtUkYEp5dOfrHfODkhw+I=;
        b=lrQYxttQ+QeDYcaa5HKniI8B7yKIKOBK4KneBTK4U1oStt50ST9Ab0QQTadVmKkkuY
         4XO9AIFY2hvtk7C2MglNzsd2b0Uez2unSeOMbgBd0ie3+APzA0fPOCHlC4CEBPkkI+5z
         E6XYK6r7BzONfwvU84IpFeWqHRg/AEZZ9460b0npIAkb9V1qpPPKxRtB2Mj6IQirBmbd
         KUyKWJQQftzWgLh+RynPxJkWzaU5R4jp9lZFLx3yCrYByBQP0/4rHTiMOOCAlVBId5im
         iwiiHdl+UiE36a0H0caO8KdwDmaL69oa6XMMeAWG4w26t6AeW1IUiQywCHvXbzcLHohL
         iavQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796393472; x=1796998272;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9DA8KW2Tu25Ab0mjLpIzfkUtUkYEp5dOfrHfODkhw+I=;
        b=P+7Zi2PGiq0F/Db2HEmkrGsFgyXAlqcZoGtlSRO3TcUfgSYckpSdF2ww7ESXWK7PeY
         XN7RCN6Ib7Phn87OIlim6yaphkMSDdv19PZd6ua4+1d1WpM2Igf6cO+NqFsPSWZVYU2U
         OaUwr9WKMOTUAtZ9shjDyAgtzNUUnN0uSbMTTGtUgEkLCOhrKK9l8U7rdil2daQuYpv6
         AIlUu0f4AGXIUxG77jz0DcNcp7j9IyFT6vLgc36nywODFFTWUsXJautAoDSqdDYdgIsZ
         EEqAlnGnAROk3Eycgz4R6AF7xCRFu5S2WiGair+wOqKrpGyice8yDM6Ao58J40MBXFuw
         ishQ==
X-Forwarded-Encrypted: i=1; AL+hErHTjphpLnRjQdUe97RuCr2uTqQAaDLDZ+XWBb89ksato6g8JyxWR7PpmzY70hlk/h0GdAuEjtHUDmq4@vger.kernel.org
X-Gm-Message-State: APuU4Z/y3AaORyUtA7Mp2xQGbmnvT0vWiIkexTlbkAZnPFpn2NH7SOX1
	GA/GL6CERiev7iRBIZmYhBx1R3GLEml6TKwJa9guCS8JyBsQw9Chbp+T
X-Gm-Gg: AZFdTZeL7zaeiQ+lMY2AlxhjxU5qwDpe4DXk3sPP9Qa0LbZGqsKKbB5mqcsx1gf5gCn
	PUIFUoG8pgUQbj9ukpZ6A3ShybDgN4Z+AZIZkQbHlLS/ggskH8j8RvC5+VjoIkrleiw3LxXvnWi
	/zjVylYKqKFVtgKZ4HN2l+1L9lASnAEC7dg6U4hqlwt2uek2Nr2HXtdaWL/WMHgz8BFNJhsIZaU
	SHofaWoPUvi4y7i8kUSxGKP64Cg0mD3VpeDktm+eIrCh9UG9NkJAe9UT46D9unZqKFiSKzwZz+n
	AT+MGWceNTqEVR2OZ/FyhnTI973hJ4asURbceM5rYm6CtXr9bi9+1sP/bxMO0MEMWeQNOjfmJVD
	pxAJ/bazGYnFBagcpplnDM9H7H2vIuxCkIAFv9IW12pCnAkmIDcbuOkRHhMLlcsK7e2km4yljh+
	5OYLlzCiXpp3/3OpipDAhyVWSbUK8wkuFUf3J7s7LRhE6MrGgJoFRzgFrbCdSdB4pImabZE0Lnn
	/1D33+kIz7FPgZIUQSoX/Q/DakcgTgFm9fRBjmY4438cysBcVFLzwvhjpd4bVDVtO8yWREDGwFc
	1gd2SXXqv8nvC3/kXQuuF2Q/lSS0jCnrWgPfV992wLqrPGxeIUC2WdmSGnJ5OvctY7MRow97KN+
	8xvagF5MJQg==
X-Received: by 2002:a05:600d:82f2:b0:4bb:6a5a:7834 with SMTP id 5b1f17b1804b1-4bbeb8ae149mr43950465e9.20.1796393471777;
        Fri, 04 Dec 2026 06:11:11 -0800 (PST)
Received: from x230 (gw1.ms-free.net. [185.243.124.10])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2acc6esm61607845e9.14.2026.12.04.06.11.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:11:11 -0800 (PST)
From: Petr Vorel <petr.vorel@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: Petr Vorel <petr.vorel@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	linux-gpio@vger.kernel.org,
	Sreeshankar K <sreeshankar0910@gmail.com>
Subject: [PATCH 0/2] SM7250 pinctrl driver
Date: Fri,  4 Dec 2026 15:10:57 +0100
Message-ID: <20261204141059.90918-1-petr.vorel@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Petr Vorel (2):
  dt-bindings: pinctrl: qcom: Add SM7250 TLMM
  pinctrl: qcom: Add SM7250 pinctrl driver

 .../bindings/pinctrl/qcom,sm7250-tlmm.yaml    |  134 ++
 drivers/pinctrl/qcom/Kconfig.msm              |    9 +
 drivers/pinctrl/qcom/Makefile                 |    1 +
 drivers/pinctrl/qcom/pinctrl-sm7250.c         | 1375 +++++++++++++++++
 4 files changed, 1519 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/pinctrl/qcom,sm7250-tlmm.yaml
 create mode 100644 drivers/pinctrl/qcom/pinctrl-sm7250.c

-- 
2.56.1

