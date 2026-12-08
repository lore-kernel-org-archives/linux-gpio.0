Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720634;
	b=HjrUibzmjkv2XRoGy7AWWxg+JK6CXMQhnZvnHk1veTACxL/apk7pW+vTemXZdAIVZeG3
	 VzKsE4YdpqVWdcRRy+EOdPi8pUC5Azgao+O2ktXkHEZAMBOc2jzAeSuxZ5cud3bDkUl59
	 F2TErXdvoAFQAoUAIZVXQlzaaggak33RbE0e93gYt87tN3Sv3ACwJlrtB2Sq7IZi0Ygcr
	 uAJqz6EUJXbvxbo2Bp80kA5tjAc7lULUX9+ixBjaBRBqsdhyqQqA1egIfGCwaVvyq7Z9Z
	 lUOzswyytBViLwKU15gXxSgqhVisnf/zaej/EczGgkKCimOf/AgY+ytGxUhLqH/t1DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720634;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Virus-Scanned;
	bh=GAx0cia4tAOQ54mANKiCK5fSDLwdMSbiIuOWTZ6kjfE=;
	b=IqkvewZtgkZ9tcNvyNsLRVeJL3XKR/cPFEGtWQNUvTHQXlhyctYWCdRh9ievaLoSxPvG
	 4AP7aBBHVAioMx69gZE1Mu7a24xU2T4DmjN5BrVw5+xKLzJJPnRAKv04ibRpBzPcw36cY
	 DyD+/VJ0tNdVQHUFbLwTTQbpzMD6nLc1vx/LHqOS6fcMr397TRwJenDE0ZF6n7+m6TPU8
	 8aPmJbVfDj9AUrvDPIwdSDbWKhI+UQulvIHk9i1ADyvylJQfQF6kPKD2oJh/qRD86KnHt
	 7jXZBR2SfpUY6PO1b4AL/r9+pU4aw6kamG4qRTul5W/fRHdWdiHUJMLyIBz54ktDcmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=Uy971Vmp;
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 152B8606A330;
	Tue,  8 Dec 2026 09:03:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 152B8606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=Uy971Vmp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References;
	bh=GAx0cia4tAOQ54mANKiCK5fSDLwdMSbiIuOWTZ6kjfE=; b=Uy971VmpLpOSYJ5VsAYjJQTwZ7
	9VyOaaqdS9EShf3DqJn4XfswGxq6oGUmJuW8MIGrTEzx+FBgAZ0cL5KkWatF/9HNPNVm1hpDrCpiq
	SGxiteyZEVcVD0rtZZdR3BIblmKW5TLMmupRdS3tAoSY7KYs7kqI6Bqjm7CXR7luHXCLjtIqh+yLp
	AqvI1iC2wRpQWbHEFtSHyoRn5amx2d3+cFpL2VOHfKyDljoLycbo7H6jYRMG0Li0qNl8C2sSwdIc3
	TxNgPSL9IA64nN+HTzUuJN786aBUroz4pB6ZAczaPOcKclhWecfpQPMNQBdiB+Rno4tiwYbc9aYAh
	+0xsKoIg==;
Received: from sslproxy06.your-server.de ([78.46.172.3])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xar71-000BYg-34;
	Tue, 08 Dec 2026 10:03:52 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy06.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xar71-0005T4-1Z;
	Tue, 08 Dec 2026 10:03:51 +0100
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
Subject: [PATCH 0/3] USB5734 support
Date: Tue,  8 Dec 2026 10:03:38 +0100
Message-ID: <20261208090345.1441317-1-alexander.stein@ew.tq-group.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: Clear (ClamAV 1.4.7/28205/Tue Dec  8 07:27:31 2026)

Hi,

this series adds support for USB5734 which is almost identical to USB5744.
The feature FlexConnect is hardware-defined for now.
Also increase the reset time to 10µs as the minimum is 5µs.

Best regards
Alexander

Markus Niebel (3):
  gpio: gpio-pca953x: support NXP PCAL9538
  dt-bindings: gpio: gpio-pca95xx: Add TI TCAL9539
  gpio: gpio-pca953x: support TI TCAL9539

 Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml | 1 +
 drivers/gpio/gpio-pca953x.c                              | 4 ++++
 2 files changed, 5 insertions(+)

-- 
2.55.0

