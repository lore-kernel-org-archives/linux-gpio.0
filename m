Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721729;
	b=YLgnbsloIQMjmu63i78/3mEyde+v/UHON/EC8inH1+quVmLHSBmHfL9HIAgfgoxZBoZy
	 C+GPng9hF8PVDfCiOlt4x/aby5bBNNUUMKbSMelpPmrjAD/hNwmwaMA6YADcjLPd4Qo6l
	 ZCfqw+OCcSXlF3JCq57W1dO4IYBJrEDlFcsounM2RdYa8rjoTFfjX/oMqQmopht3aJIGt
	 ApWSjxHjgURwNQb6OVYRYoUbwFtdcIUQrCQkUkIyHeSD7EDyIBUuDUoBpCNuQY3a2+BRR
	 JOmEfAu3Io5B3mMv6eaWya85JwZCalzAKETfxEy/w2qQKb2ysLCanHVn45LkqSIEHyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721729;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Virus-Scanned;
	bh=K0hvXO9wXzTgPwzjJiDzECUONXSARpHhp+l0KerFB8Y=;
	b=lgVuZh63w8wmjGvhc0+Kl+t4f5LSNOXmX+mFivZy1jiIh8decNasoHYNifYVzxo5BAKL
	 xlW8x4FoL8HxEjqiK5/HnATcPChowxE0+V3FF8OvxuzAE3WEkGhueBGqoo2JI2yVW++2C
	 AV5iXoLUDt9vs4RtR0xXI5WVaTW3G4b+ijRsuLnfedo+pgsHsMMkg1TwYNx/kOCn1ih3t
	 fjqHaks3VvljhNu5jDrCVtivR/2H1oVqThSPPx6RhA+IgsW+YuhFEWV+3IpSbwAGonKBh
	 VQwO/S5myjqA0z7TsFsrtBy8Moxr9j7y5miEaQZ9u0inq7HlEs4I2JJ2CTlAEeZShCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=A9eKdhp9;
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5BB6606A32F;
	Tue,  8 Dec 2026 09:22:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5BB6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=A9eKdhp9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID;
	bh=K0hvXO9wXzTgPwzjJiDzECUONXSARpHhp+l0KerFB8Y=; b=A9eKdhp9Ukhw3NXr2UfwVU39S2
	TasfmHqbe2nKPNyyC+WzoIsjZgVlWb/DU7SYvMCPU1W3Dah/sHqwJx6vWD0aj+2+4w1FmtPzXY9wr
	ye0HZidaOt573ZO2XVZeZQC9xMA9fXtTOXOiBwNlWZxIcOGOnKeRK6Ld3bJQBbWni4o9ChwYY3/72
	m51ZrVOUk9Vhm6OYxYfyrFGsEhyWmlGkkvT4VcWqb6pqiE97dpf37C2nCBokqgV7V2nqbeLnaiVze
	lGC3v4RlsbZ1q8kKYxufznegFhSmXZJ+V9P0nSKL9UwsXRUrvdyLuRVV1EtxD/lUhMCM79CvjpvlR
	+GV+Ar4A==;
Received: from sslproxy07.your-server.de ([78.47.199.104])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xarOh-000FXt-1D;
	Tue, 08 Dec 2026 10:22:07 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy07.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xarOg-000Bkd-38;
	Tue, 08 Dec 2026 10:22:07 +0100
From: Alexander Stein <alexander.stein@ew.tq-group.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Markus Niebel <Markus.Niebel@ew.tq-group.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	Alexander Stein <alexander.stein@ew.tq-group.com>
Subject: [PATCH 1/4] dt-bindings: gpio: pca95xx: add NXP PCAL9538
Date: Tue,  8 Dec 2026 10:21:54 +0100
Message-ID: <20261208092158.1474516-2-alexander.stein@ew.tq-group.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261208092158.1474516-1-alexander.stein@ew.tq-group.com>
References: <20261208092158.1474516-1-alexander.stein@ew.tq-group.com>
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

From: Markus Niebel <Markus.Niebel@ew.tq-group.com>

The NXP PCAL9538 is a 8-bit I2C I/O expander similar to the
PCAL9554B/C types.  Document the "nxp,pcal9538" compatible string.

Signed-off-by: Markus Niebel <Markus.Niebel@ew.tq-group.com>
Signed-off-by: Alexander Stein <alexander.stein@ew.tq-group.com>
---
 Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml b/Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml
index d671aaf83bb7b..ea8aec989a8b5 100644
--- a/Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml
+++ b/Documentation/devicetree/bindings/gpio/gpio-pca95xx.yaml
@@ -66,6 +66,7 @@ properties:
               - nxp,pcal6524
               - nxp,pcal6534
               - nxp,pcal9535
+              - nxp,pcal9538
               - nxp,pcal9554b
               - nxp,pcal9555a
               - onnn,cat9554
-- 
2.55.0

