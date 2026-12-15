Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797293616;
	b=Ak0zns5ET6vIzeRnSUCnnDZCMhEEGBds+6iwNrqxpqqEe6eU910KwF+LqoeDsjCstbSv
	 UjPDxb9+uSDp9em5iKPAKgj4fB1UesRYRzTihggyBm+iS+89TsUwnRLGqXKQNcIleKFPV
	 8QSuQUFs6V2QvMT9t3CiESBBcJR6GbVfsrn+LYpM2IvWq3JS4cSB+ExKd2pIEH/zFA3bZ
	 +2je/G+S7VN3wmkhPJLJYDmu8mgtC63+TnrsMtujco46K1Utgtdi3v/IcFMwZSdGvDslB
	 ZdkhoIMFyqDWZECGla64jxe5WvlTMMiQiO1vxLfzDgEnAGnFGV2r0Rxh4GFI+y+Gfkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797293616;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3KxGr5N5BR+YIMkne4UREY0pkTiFmfhUBWWMuqyvZno=;
	b=VoM6yJ+ZMf3qu/zAl8R1XskpOUCvbp1u7dZa6v4YbPuHhKrx7Kmzrr7tiUQTd0QD/qq0
	 IGaQ+h/MBnny/sx+bub8+SlAh7Ilu51ohEkdU14l4iZnnkRQG1oC5NMQmh5WKJA+Uce/K
	 m7lIjBxe0gUgLRuWiXuD0GGhP7jRppGpl8l2+SSa3+UlIclS6ESzz/nKHDD8egeu3kyz6
	 8ftEA+SbqfKRTl+uqy1TF1uiHwYO5U4ZRVMB8D/cld2JQ1rA39J3ErzqCQ8z4gM5eEMXy
	 kKuoKISwBZes33QGfUC+xymc8bBeg7eWbgD3o8s6Q23kgLD+T5YTk4/0DjavApDlnlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iLa0jD+7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C1B606A31D;
	Tue, 15 Dec 2026 00:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iLa0jD+7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B1D11F00936;
	Tue, 15 Dec 2026 00:13:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797293616;
	bh=3KxGr5N5BR+YIMkne4UREY0pkTiFmfhUBWWMuqyvZno=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=iLa0jD+7YLhUhvzifvjkGMlgrvm3DNLKa3Eh88SMUfrBDrAtYlo/dXyCANmBnC9L9
	 ziy4idEr37ePJulbhlA4PD1vvq/PRY4JI/Go5O4btGIFL6yeYr1smyoiK4hajtRufN
	 8RQTM55ZD3J3FKH5bQJPdP+4oRrS5nBQmtr+A0rO9Hm7KklJzfOSAIuvGuUSroUSfU
	 35BX44mQlJODoqYc4WwEFLWMGkz2cpCt0vqXBClJgwh4xNgq1nrFzdjvcMqo3efOd8
	 tktJUXLsCFFLQBC7gLOQdBS664d4oD5xhCJWMcGvS+26En4ykE3zmDZ/iKHBDaXf7M
	 FurrGbHmz8Orw==
Date: Tue, 15 Dec 2026 00:13:32 +0000
From: Conor Dooley <conor@kernel.org>
To: Alexander Stein <alexander.stein@ew.tq-group.com>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>, linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v2 0/2] pca95xx: Support for NXP PCAL9538 / TI TCAL9539
Message-ID: <20261215-identify-harness-af3a342cd924@spud>
References: <20261211162312.972957-1-alexander.stein@ew.tq-group.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="DzkgrHhFCtYeuXv3"
Content-Disposition: inline
In-Reply-To: <20261211162312.972957-1-alexander.stein@ew.tq-group.com>

--DzkgrHhFCtYeuXv3
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--DzkgrHhFCtYeuXv3
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayCGKwAKCRB4tDGHoIJi
0nkoAP9KEgRJQXC80vtlhw7kebyyI+J+GVTSpqvX8saMQQkCQgD9HQDMT5aNvN3i
/tYx1daGYAcin1Qiv/93X525xxIWzwQ=
=t86A
-----END PGP SIGNATURE-----

--DzkgrHhFCtYeuXv3--
