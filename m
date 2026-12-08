Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721291;
	b=yjXfpSo1R0fw532qRjwyELvIGfqpKipGkn9ifpX5B5/fvSywSG8C2Tcw5QkERsTEtXgz
	 W3/x1yD9QDN1P7rBZScyZGDACPBv0LbS5Okw8bkfdAi9Jl7FfbyhPaLIr1PVOwOh7Sw5n
	 /QI7xurH8TRQUwFNAi1sF75mDrwfCa/R+FP7jHenEMSoXwicF6Oy6VoUMv6TooGMTDNYp
	 aSquwPh4i2MbhXHwzSCec8dCBIJ3J9pz2518nMX+HiDx0uX6eo35bpgMeTURA2N0ohQs9
	 Ad69YFi+0KD4/GKEpb6zammesd6duuqlMzNxiajvTfdnJ4YWRyXs6Gka03EyWCXmqXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721291;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Organization:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Virus-Scanned;
	bh=C5Z8zPA70+d6c6+n8LBnIXy2ZP4wJwRIqse0vPHYTnE=;
	b=HaLXUwn7ozc6ZbgZZwj6ETRP9sA9wnMcIK0HNyLauN8N4vYxS2qHKq8pRkgq496QT1q/
	 9ctKtCbpMMyEAsyPIKr47/yMuSdAatR1MRzrL/dM4XjUvM4BVByJEUEGGtgbV7k3/njT9
	 wUaTy1jWg5tSgB0ucPBVhI4g7Xq3pYMFG+N/Ngr6Tyqc7HvR5O/xSGWeSemwCyPfRIWbF
	 oiKtHkPSDQnsA6HrOWgwHB8+e6PKyWVxVUrzXFSspOEfklepfRoHedzbmFw+ACTHX8xsN
	 aZ8PdGdOMI43nosjiLQY/bnswjZnYamVwOIjN/xsvnmde0jYQHnXT/wLJWFEAutlFvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=d6tsyNNm;
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A487606A31D;
	Tue,  8 Dec 2026 09:14:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A487606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=d6tsyNNm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Type:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID;
	bh=C5Z8zPA70+d6c6+n8LBnIXy2ZP4wJwRIqse0vPHYTnE=; b=d6tsyNNmX6l3PA1g5r2uQ6oB75
	wGv0nW48N8eGNMpnH6QDw7c2fyswUo9Sfs5r4ZPBhsu1rGoT17CjzPK7YVXnL1dSJgBbzLgDETUYl
	92utSiO4J/ufs7/+NrkNPF3kpasmnNTQoSJ/1G+AOmReM8Xtugg4cWQZubtTcYMRDHVy2acXCzEqM
	fCJ0DEuRQhxHI+NwILGjh6V66juCxH/Qn1+irTYQs/qNyNwlN5zJLPEDeCEqsFElSq0k3bYPxeJH/
	Skx8+pOvilhs6aueY+k/6TBPeyNI8ZpeWKTM75sbFBWDx7+h86sGdxE60XEMhwAvaQaSjKYIugxqZ
	zCxJxZjA==;
Received: from sslproxy07.your-server.de ([78.47.199.104])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xarHd-000DPv-20;
	Tue, 08 Dec 2026 10:14:49 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy07.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xarHd-000H3c-0r;
	Tue, 08 Dec 2026 10:14:49 +0100
From: Alexander Stein <alexander.stein@ew.tq-group.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-gpio@vger.kernel.org,
 devicetree@vger.kernel.org
Subject: Re: [PATCH 0/3] USB5734 support
Date: Tue, 08 Dec 2026 10:14:47 +0100
Message-ID: <4167873.mvXUDI8C0e@steina-w>
Organization: TQ-Systems GmbH
In-Reply-To: <20261208090345.1441317-1-alexander.stein@ew.tq-group.com>
References: <20261208090345.1441317-1-alexander.stein@ew.tq-group.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-Virus-Scanned: Clear (ClamAV 1.4.7/28205/Tue Dec  8 07:27:31 2026)

Am Dienstag, 8. Dezember 2026, 10:03:38 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Alexander Stein:
> Hi,
>=20
> this series adds support for USB5734 which is almost identical to USB5744.
> The feature FlexConnect is hardware-defined for now.
> Also increase the reset time to 10=C2=B5s as the minimum is 5=C2=B5s.

Sorry, I messed up creating the series. Please ignore.

Thanks
Alexander
=2D-=20
TQ-Systems GmbH | M=C3=BChlstra=C3=9Fe 2, Gut Delling | 82229 Seefeld, Germ=
any
Amtsgericht M=C3=BCnchen, HRB 105018
Gesch=C3=A4ftsf=C3=BChrer: Detlef Schneider, R=C3=BCdiger Stahl, Stefan Sch=
neider
http://www.tq-group.com/


