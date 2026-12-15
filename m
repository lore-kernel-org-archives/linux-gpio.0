Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350765;
	b=c9mbuk09VNT38ySh9u2PO9L363AwUzJo19YOTsq67sPk58eolt8c1q+iVMGZZLrvkksl
	 kg+W3cNlhHG51MX34O2ZvJZeuqfe09x5QR0hAY/Zg9xkRoF0jDRXNDxP1K4pZ/v8ZSzfW
	 LkZG8L2hb7v2xY41GjXmkn7FiORqIj3g5tZisPV+mpT6oI73xBKeIgKT1vqwUS0JHFcfg
	 AJnWaNB2yjR/dE8tKoQOU4DnJ4ANlnEc1gRotRyWb+6rfGocNT9G1nZ108SozueM85kTY
	 mcK7Of00FnZ6V9XmLPeCeuKKR5mIgItnJf7XLWcpx2RXmrlp2SeIfit1Fq6JN5gBQoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350765;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=5AStmGyDSXCNz6Zwa6NLqYhbnd7MykR/LdLE7UnPfNg=;
	b=sztY8UOuzGf8B9Ub2rsY/CXFUYHQtfyfkDC1FbSj2FaxrQoGPJh1kd6dU3y7Dw0QiTyl
	 ScOtGksh+ifVLKp8ZYriSZiOAbGMoKAHftQ766lfwyq51zWco9H1n9PLBKs3SlJlJTr2U
	 Mz/Cc9FDX7bwINjrJGd/2sMdBdZi+kvlj/QiakN1bIw2MayT5/dKLyCFMmps9l/wP04yI
	 5BHQba0RKseaBjP4P5n7tTbBMyiK8Ecesa5js5z+EtmBnuPFitz6RSlIUmOd/8KMYxzhN
	 PU5Gfqk91WpSNGjgELGwTL2MBrD4VOi2zHfLnyHIJDcXlgaUG3CP8uSgH3q7tWMIZ+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XorE7qQl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 700AE606A31D;
	Tue, 15 Dec 2026 16:06:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XorE7qQl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34B651F01564;
	Tue, 15 Dec 2026 16:06:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797350765;
	bh=5AStmGyDSXCNz6Zwa6NLqYhbnd7MykR/LdLE7UnPfNg=;
	h=From:To:Cc:Subject:Date;
	b=XorE7qQlTv625Tj3efmXl8tvFsWQGVZvio1VZPdq7biNSKlgNq9q9Jw/frMw2XlYL
	 0j1qUK6Biyy+cFc9gIhh7aaN7ZPWHLeBUiRSsrY61utYoKbX1wBoDrUF1yALu5C1M9
	 KcT5rVvmqguhhJ5lq+TzBqLG9kvegZSd8dBJMhe/6FZp94Gum2oWj5VqPkMabIMUYv
	 sG7pFFEEmEEevpPkeEvBdHLHRHjvrvTcxfrDjOKOzXt0FoOgk97ZLfpvInmic0WCkE
	 EZ4OQOQyGHI1YW0dpRnXrt/5k0P0+qxr26lhq8XQ3bMn4L/Pps6g2mTmoffHhluLTp
	 mjUe2+yYSB6bQ==
From: Conor Dooley <conor@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: conor@kernel.org,
	Conor Dooley <conor.dooley@microchip.com>,
	Jamie.Gibbons@microchip.com,
	Valentina Fernandez <valentina.fernandezalanis@microchip.com>,
	Daire McNamara <daire.mcnamara@microchip.com>,
	linux-riscv@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v1 0/2] pinctrl: mpfs-mssio follow ups
Date: Tue, 15 Dec 2026 16:05:03 +0000
Message-ID: <20261215160505.2816313-5-conor@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=775; i=conor.dooley@microchip.com; h=from:subject; bh=eq3s9vDAHJgrugdkpb1k3jBxj2X17Hu0sdI/XDVB/h4=; b=owGbwMvMwCVWscWwfUFT0iXG02pJDNmKqYZHNI+aHvt0Wf3qxzkME+62f5OTyDO63BolwRH4P WHa5oX9HaUsDGJcDLJiiiyJt/tapNb/cdnh3PMWZg4rE8gQBi5OAZhIqyQjw8nKKJMZ3U+jQrMk DovNrny0X24br9avmcanlJcxx0btjmNk2LPOJVpw+79MCcmfp6pftB911b7XdyNi9qGJ1nwxX5+ +4wQA
X-Developer-Key: i=conor.dooley@microchip.com; a=openpgp; fpr=F9ECA03CF54F12CD01F1655722E2C55B37CF380C
Content-Transfer-Encoding: 8bit

From: Conor Dooley <conor.dooley@microchip.com>

Some stuff pointed out by Sashiko on my recent fixes wasn't worth
dealing with (IMO) but these two are.

Cheers,
Conor.

CC: Jamie.Gibbons@microchip.com
CC: Conor Dooley <conor.dooley@microchip.com>
CC: Valentina Fernandez <valentina.fernandezalanis@microchip.com>
CC: Daire McNamara <daire.mcnamara@microchip.com>
CC: Linus Walleij <linusw@kernel.org>
CC: linux-riscv@lists.infradead.org
CC: linux-gpio@vger.kernel.org
CC: linux-kernel@vger.kernel.org

Conor Dooley (2):
  pinctrl: mpfs-mssio: check return from mpfs_pinctrl_set_pin_func()
  pinctrl: mpfs-mssio: move config lockdown check to the correct
    function

 drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

-- 
2.53.0

