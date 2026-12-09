Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835286;
	b=WpC9ITqXpj8xQWzLXKa7Q4Ch4P+YN412EMPmL9vYdaHfYBXIP/1Loyp7GaIENv4SXWFM
	 iNwm3T1ZjuOBWaxHkh2Lbd0ruCk0vq/NxJ/nL0SKIZg1rneIbOgdhODqP/AJKSjVhXseq
	 Q9CrmwktC/Tvr3ExW9nz6G4tN7zG+mIi2CM+qwqdB/34QrW17PNTsg1YAL6pvB0tH+loV
	 F5pEJa6MEcpM54mK0qiBH3Srx9zlCWtbcBWGH9aqnay8UP6gq5t1Hi2wIyte89I9yuapE
	 1WngwArKWijW86LDOtHM0KUdBfDuhhbV6nbBUduVgPVGeWiTA7ORUxW/jjJDFU2zvXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835286;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=C3hzpVCYAaBOWiRzeqO80wnEAiF3HLcp8qWOhsDb1OU=;
	b=gGOJP4NUXnVePZJloymLiy+NyjmbXkAU40Awt5yFafCITerHQp/VbfRwT/NDkYSJxrFD
	 /DifYnmQtgQxTcHwpGk0YcBu0V8P2P1ROgaH0tPAI7e40ndX1YgSqXIwhhikEcSXdxQM8
	 qdkRpn1BprMhIbDaxWnCPfp/IXiEErLODoyK5zJ3VAoGcxg/2HMYGbW8dQz9cAwosoanw
	 wS8q2kF6bjBjO8RpvdePtJKntRfPcq53vuNxtEBQKdBpvHvA0Oh8gK90shnZ1wwhS0HB7
	 HHmWL+GJB3yo7mCrs4ekn9mr5+Xzk06U5Xh2gOVwNW3U2buutyK9JrfbeslZ+xZLu9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DIGIf7vj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41CD0606A335;
	Wed,  9 Dec 2026 16:54:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DIGIf7vj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7D991F00A06;
	Wed,  9 Dec 2026 16:54:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835285;
	bh=C3hzpVCYAaBOWiRzeqO80wnEAiF3HLcp8qWOhsDb1OU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DIGIf7vjeswaAWQk9DMGEldaOO8IIVY7vStExeRSd/TTaHjo/oi+h3deXEeE3LXv1
	 7TjhI//88VVS9GUXsqbKehUz31PqQt4P1YcG1hM6cWLzd9Yr9BwX1SxsYZTB/Il29l
	 PO+8DvlngCzQIONoSkgz+39F1GKdDJtIbcdElArDBYV7SFUzMFDB8DM9cj5t2aFnHW
	 5muuPdl34xb2QiqUKXxnY2N9wPKMPIg0Zntk7K1vAnpvSBYhA+1YXGN3swdjWAO8Mf
	 flIt7KePLgqDYvcZcnHlEMR0TBeZxOHywbbnGflfzbxdgemWOXbtOA/Yshj8jWZon6
	 xuVqmjbVz1AIg==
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
Subject: [PATCH v1 2/3] pinctrl: mpfs-mssio: fix fabric test function "spelling"
Date: Wed,  9 Dec 2026 16:53:58 +0000
Message-ID: <20261209165355.3775544-8-conor@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209165355.3775544-6-conor@kernel.org>
References: <20261209165355.3775544-6-conor@kernel.org>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1086; i=conor.dooley@microchip.com; h=from:subject; bh=+qeZ7AtJgKwhpToicvH23tSl2g+W3RLmP7VPjnItwNM=; b=owGbwMvMwCVWscWwfUFT0iXG02pJDNmS7Qc5nlavkq54vGeDWeez6rvZbiJNjFeYbXdc+rJro +uiypR1HaUsDGJcDLJiiiyJt/tapNb/cdnh3PMWZg4rE8gQBi5OAZjIET1Ghufh31OOiBm85+ri 2vDng6xESGnjJ4v2Q1MfmPhJxN3VlmNkeKYZ6PHzxMYTszJu/50w54e03IWcdd7OhsJFiT9Sqt7 0MgMA
X-Developer-Key: i=conor.dooley@microchip.com; a=openpgp; fpr=F9ECA03CF54F12CD01F1655722E2C55B37CF380C
Content-Transfer-Encoding: 8bit

From: Conor Dooley <conor.dooley@microchip.com>

"fabric test" needs to be "fabric-test" cos that's what the binding says
the function is called. Not noticed, because there's very little actual
use for it outside of the internal validation team. "fabric-test" is
used for the I2C erratum workaround on engeering sample silicon, but the
MSSIO settings are programmed by the bitstream, the one opportunity to
spot it was missed.

Fixes: 488d704ed7b7 ("pinctrl: add polarfire soc mssio pinctrl driver")
Signed-off-by: Conor Dooley <conor.dooley@microchip.com>
---
 drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c b/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c
index c6849b5fc621..eefc5755c32d 100644
--- a/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c
+++ b/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c
@@ -176,7 +176,7 @@ static char *mpfs_pinctrl_function_names[] = {
 	"misc",
 	"reserved",
 	"gpio",
-	"fabric test",
+	"fabric-test",
 	"tied-low",
 	"tied-high",
 	"tristate"
-- 
2.53.0

