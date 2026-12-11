Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006199;
	b=g6YhCf6t/xgeWqXt1F7LiPg9yswFWoEYUl/xOQ+oqGOUbgU9OxyReGTkbCsf06X9OU+P
	 cc3JgO8r4JEA0DRuBZ7Do9DDofleUSsuQ0c0QFoTUlRO6hKOfaztYK5oeQVNEvQIKR3i/
	 kxyCzAlqo5CmzNvPUwl1q0k1MPnaJPwYUweYl2Y9pOH3jj1DnQKVf5/O+3dDtvlK+QF9k
	 XXrI90b+2+hgsdtMR/3LvCJh3g11R4OkYwzD07x5bzGQxR6ml4t6m1K53kUOD2UCfif9W
	 nRVDdFN+46JCbOt7CIadoxtnFUrZZy2QztysJteo9Mwib/BKQp6+ORbhiqwMIkhX3+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006199;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Virus-Scanned;
	bh=ywo0psClwa505TU23rUhqoQFTohMOsZZvSDeBgEtEAA=;
	b=wuRPWCvvY4BJ+Quc2bBYkV6lloAysWxV21qX3KHmUJnjrdfkBlj4fCEc23cJ4H6Pr3kR
	 yMI/Ld8z1CqXrze7KGccCSs9ggH/TNWtuVQ+LhdriJDuGfvM4K9KvRvaEfcU6JkoUM0C2
	 ksO57JEBE2PyeYI8P8AubST9IQpzbG1Ei6N4qrNsMw8+LEZDpqEgGUhYcZe1BNYXJe5oO
	 UG+j8aZ0k745ay+zqarybVHK7DJtr6cHWUCtbUfuzxayYbL93CfvosWNj17NAWWnkbMAM
	 Jxqc7arTJP+g0xyZM7mwW+6Uc6pyOJ7CoEF0N5//1OCJYaD7Sc5orssx4cG3FtKJAwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=E21GASBU;
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53E86606A31A;
	Fri, 11 Dec 2026 16:23:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53E86606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=E21GASBU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Transfer-Encoding:MIME-Version:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=ywo0psClwa505TU23rUhqoQFTohMOsZZvSDeBgEtEAA=; b=E21GASBUM4816tKRpBkj6PyGO7
	hr3JCFBoWYRfZkcQeHcU9wlw9ykQZtaUUlhtpYuS5UOBDh3LJL6SqWK8Bg8BpH1X1TR528KP/bO89
	0Qu4kteg8X8ksg+MIbzJXQbQ2T3AqXsmLMEUknLnaA9f+krLInsCrx72jK+0u8pjdMTPa2XaRaSat
	huYZ/RIs8SioUpqO0nJURycdWjTAKwjCguiXIXQq1L9VpUGmtXGf3cG+HEfOuxtDfZNEGCFDAtO+N
	UIGv9lEY2Yn/HVQUl/Yuvm7ZFwncaaj8eEB5N2PAfMxPA0Zvj5gRjQkNF8cSXenDnwDyf9KfsI/3d
	W/rNqPGg==;
Received: from sslproxy03.your-server.de ([88.198.220.132])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xc3Ov-000Dh0-0z;
	Fri, 11 Dec 2026 17:23:17 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy03.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xc3Ou-000CG3-2z;
	Fri, 11 Dec 2026 17:23:16 +0100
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
Subject: [PATCH v2 0/2] pca95xx: Support for NXP PCAL9538 / TI TCAL9539
Date: Fri, 11 Dec 2026 17:22:53 +0100
Message-ID: <20261211162312.972957-1-alexander.stein@ew.tq-group.com>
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
X-Virus-Scanned: Clear (ClamAV 1.4.7/28208/Fri Dec 11 07:28:04 2026)

Hi,

this series adds support for NXP PCAL9538 and TI TCAL9539.
These are I2C GPIO expander with 8 resp. 16 GPIO lines.

Best regards
Alexander

Changes in v2:
* Drop driver modification
* Mark both models are compatbiel to other ones

Markus Niebel (2):
  dt-bindings: gpio: pca95xx: add NXP PCAL9538
  dt-bindings: gpio: gpio-pca95xx: Add TI TCAL9539

 Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

-- 
2.55.0

