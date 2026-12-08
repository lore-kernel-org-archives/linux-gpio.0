Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721729;
	b=vicPJ7thRW0yIORJh/hJUEh18y2pZGMKf7M9lkBIDUSn1zNmoKLeWqUSCd2NShO6OCof
	 8lSMl+FhxqdLWLE/OrMAurOJSOBeRm6l6xqhpRcPSKJURxg3gBowysWwMMGEQdlZ5Ua43
	 4WjP/3GK/KIM9dQIlSERcRcCDY0vmZhMN8hoSMebbdbv1wPqR/dvX3uYxRad2/Joi8uWY
	 R3/gbbtf0e9YWQinIE08V+diEHA3ypZd7wUlWL+i98S502ON3w0Yp9OxsDJNguLcvgiDy
	 D0tjZAsA4pxczzQTvQL2/pJrUPu10lpch/PSzNQEmm2z4G4dsuvKIuyxCSXFGm5YUzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721729;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Virus-Scanned;
	bh=b42fIIWTBEjFdFAThWozQLZ2NtYXUttjX7v5UXiqN0o=;
	b=VwvROJ+06NPSERAwBaEFhsl/kgiQx+Ss+g2zCr5DEFLqwDRWqL3PxVAMgljYXpTdoSXR
	 uknOH2h6pAO+imKMsKW3i9e00W+xQqfrZP4yq+Boi3uRzrRbNIVqzBmHbywqAKU3PfT94
	 NUfdUJwZfXEHZXt1tMqYRLg0pels2IZYECsLkciqTOCph0wKKaRwdAbqs4BFS7+AW/T/4
	 bUL2nt9q1W/cYYU/Iz6X7AWAINNv31WXYyIoa+L3X24542YOYCBQScDQQzJQcdDwnR8pI
	 w3wj1fujZD6DAjeNHeomFE6QvXowAdv+UidsjF84wJWuR64ynhGep9q/4fPcWVJugtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=LQPkIykD;
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5AF7606A32D;
	Tue,  8 Dec 2026 09:22:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5AF7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=LQPkIykD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References;
	bh=b42fIIWTBEjFdFAThWozQLZ2NtYXUttjX7v5UXiqN0o=; b=LQPkIykDoMAPBYetEc5DjMpMZw
	4RiiZquOrrg+BaSFBzHNaMfKTlW8Asp2orsDggVTveQ8sCXpwvbD8AAuO532IluQx1ClrwrL6fqOb
	dklnQdklS7DGfQJYIGfIynbzqSH9VN3Puu8ijcJfBYB7RyoeO/j0VJ4lBaktA9vRJpNytb2B+DLQf
	HF+qrvZgzzGYikjasdsMhSmvxxxwKD4yAULrY6nqyfj4qkMl0sxMFdE0N4hJKuHdrbU304AZLPy5a
	7nEJkiuRTl9t6S4W+B4mrX220Z745Br+/JlyW9GgbcQ9wjCGz6m3a1vxw3r/4p+NN7JedkuvrCWqI
	PgjZE8eQ==;
Received: from sslproxy07.your-server.de ([78.47.199.104])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xarOh-000FXq-0B;
	Tue, 08 Dec 2026 10:22:07 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy07.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xarOg-000Bkd-2D;
	Tue, 08 Dec 2026 10:22:06 +0100
From: Alexander Stein <alexander.stein@ew.tq-group.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Alexander Stein <alexander.stein@ew.tq-group.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH 0/4] pca95xx: Support for NXP PCAL9538 / TI TCAL9539
Date: Tue,  8 Dec 2026 10:21:53 +0100
Message-ID: <20261208092158.1474516-1-alexander.stein@ew.tq-group.com>
X-Mailer: git-send-email 2.55.0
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
X-Virus-Scanned: Clear (ClamAV 1.4.7/28205/Tue Dec  8 07:27:31 2026)

Hi,

this series adds support for NXP PCAL9538 and TI TCAL9539.
These are I2C GPIO expander with 8 resp. 16 GPIO lines.

Best regards
Alexander

Markus Niebel (4):
  dt-bindings: gpio: pca95xx: add NXP PCAL9538
  gpio: gpio-pca953x: support NXP PCAL9538
  dt-bindings: gpio: gpio-pca95xx: Add TI TCAL9539
  gpio: gpio-pca953x: support TI TCAL9539

 Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml | 2 ++
 drivers/gpio/gpio-pca953x.c                              | 4 ++++
 2 files changed, 6 insertions(+)

-- 
2.55.0

