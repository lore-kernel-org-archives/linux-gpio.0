Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835281;
	b=uLs18dvmXnmQiEYyuEYVuNz1AMjBDdI6Vt/DGiCoCpbmCbviFtJpAT4L4L1eanvnvYYF
	 cExOLvn6T0i5Hn0Ed7ID1awDLUEl1IdUnHPXHmxC2JAoSKhhPQtfbEYaujV37Ei54XVyL
	 tbRDkKiJw83KnnCLNd7a2bDdkPP6/XCQCRy+mLyf9tWR413MYlwoHzcyF/WS1x1fSd5KU
	 nspXvjUGTHmUahEcM06Hj6CjU7jRUdp60CQ26DTB0qGmerunx5MZK0tyMrP1OjZf87N7o
	 6LkTuzbKqdl/YnKHjbMIBtX81BAPXwis5oQi6SIUNx12VbJkZMknmt5MjoNProhAwuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835281;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=7k9htjMntuPvW4QXzjxKnfTigg63WwDbF7+0DvT6caQ=;
	b=cEHmiVFX3g/bEkQXwFw7hPNt1mbATnxVbTZrxklww6fhdio2liZhXbKiyKooQOk/wTJq
	 OrS4MnrcxhLiWHLp8KRic7xN9ofvT7SUpCBhw+0CKhhLlQ0YKbidrjnJjqCzK+uEmV9ck
	 jxg+JOGTxa0dHTOZCOWO9qfSTSk9OQVqVpl6qqTVOF2GjUlc3VqpXsp/alEoBleWrSIzj
	 P3zdu4UNlfhhvnC9xiIFLVk/CsCB3EOwJug1vwrv5YzkdjgIkqq13Emu9ycqTFJLyORnz
	 0+tTfcyJju141bm8ijyriysnnuF2AAjGg3C7lA2qAitZ1XNOjVrGJE9E/7tCzC8eKIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XthKuicU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2AD3606A31D;
	Wed,  9 Dec 2026 16:54:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XthKuicU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A1151F0092B;
	Wed,  9 Dec 2026 16:54:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835281;
	bh=7k9htjMntuPvW4QXzjxKnfTigg63WwDbF7+0DvT6caQ=;
	h=From:To:Cc:Subject:Date;
	b=XthKuicUHZL7TTyXVBHRZqo+vt3DGsJF+lCXveZ7gxNT97qr02/2vf/ybr6twceKz
	 vr/bf8aMnyCYH1PFcnBlr7OrwHYCtSWt+nRbmsi8FvFEiTd7drVd0lcrl17HJ/TV+i
	 anRylgemH6GPaUEvtuSMXzIvGOdaMNloSE/ch5IMnQ/tBCNZVtWOsodAeku4d+Va6t
	 8eYgvNoaTFyjGMoET+bsKt6oBw7hSnIDKGTc2UOwg0kPV1lK2AHgsvZJr+HCH1YA/4
	 1YTnv6VIBP8ntNTdzrUtNE2ZVtP2LAevStzuGojhWU6gdnYRtMQIBiCQw1oS6W/iJ6
	 HfWymNgliBVlg==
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
Subject: [PATCH v1 0/3] more mpfs-mssio pinctrl fixes
Date: Wed,  9 Dec 2026 16:53:56 +0000
Message-ID: <20261209165355.3775544-6-conor@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1020; i=conor.dooley@microchip.com; h=from:subject; bh=g9M7vD2RXsMr3sJY8c+i93avtDdqOxZ4W4MyKXvrgYM=; b=owGbwMvMwCVWscWwfUFT0iXG02pJDNmS7Ysrls7pKTvM7LMipJJ96trrE85oGGTe2Xh/X7J/q PJJ5X3sHaUsDGJcDLJiiiyJt/tapNb/cdnh3PMWZg4rE8gQBi5OAZjIr/+MDA+ViyZ1/LcISI6w OHsl8V+sjxG3PU+V/bdb1zxmOaxMXcXwz0bOi913utrJMr1fp4NtOsKOzvD4K+y/cMLUAz/aTIz DGAE=
X-Developer-Key: i=conor.dooley@microchip.com; a=openpgp; fpr=F9ECA03CF54F12CD01F1655722E2C55B37CF380C
Content-Transfer-Encoding: 8bit

From: Conor Dooley <conor.dooley@microchip.com>

Hey Linus,

Some more things that were spotted while reviewing the u-boot port of
the driver. Only one of them I think has any potential for impact on
any actual user (the array size, although it'd require a non-compliant
dt), but I don't think any of these have a significant priority.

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

Conor Dooley (3):
  pinctrl: mpfs-mssio: fix bank voltage array size
  pinctrl: mpfs-mssio: fix fabric test function "spelling"
  pinctrl: mpfs-mssio: check bank lockdown before trying to modify pin
    configurations

 .../pinctrl/microchip/pinctrl-mpfs-mssio.c    | 29 +++++++++++++++++--
 1 file changed, 26 insertions(+), 3 deletions(-)

-- 
2.53.0

