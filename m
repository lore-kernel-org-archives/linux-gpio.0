Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352407;
	b=5V1X/fsyFVay/VlE+9SEaqtXUdnqVkIjvdZU2tvKIg2eEOh0e/28GQQVNycQBqPn3tmV
	 Iq07X+koxlGDIOUHIYMHnnFs2n3iGXh5OwKCEZAUEAlqCeCymQXGQv7srHK2OkzAXjtId
	 6Ootuq0ynFQiYP5qnNirRqGPb6S4gwyi3G2j0dsEpvW1dgA4AMWMJLsPmOItnrsE213dN
	 e9dA4r7MYHr1mfCqbHB93PtCTXhUlnXtdXEW+/emwuMf+I4ULEfALOHysas3KQjLohfEE
	 k6VeMQaAQ9aLEjdxaGtecurplIX6uYjErr25k2OtTdJR6Hrhqcly4myQFtiKkPSnlzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352407;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=rU9n2VP2HrsvUtSdJ/fFl6UKl0m+h2nhsy5BVrAV/Ps=;
	b=A9fOc2r3JreyixdHudafMhG/IGYtXtAkfeDJS7CFjqY7TkCuCLkNoYzkIB0AINvZpWd5
	 3yAhbyuxBacgJOYTzmxLkZNAdMRM6JJwLeyrDf7BIZ7mGKkDCRdJJ/A6A4VwcD+VBy93g
	 1mXf7o1d2q4t5eQnleawI5JFa1AVS/l41ak2+C+/sdqTrpyu8gRnqnEiQ1X4XIXqe8/TB
	 MX4CRh6NxNdXyceGZAVOusqGcHtA3NZ0qH0DnzJoLbVlEaiAZoLpxjyD/IAtvXfK2/rD4
	 xhb9vgM4mERt8m8H+HRzJUsvz9UCZMz95dvb8TBIpbyBz0SsKjXTY43RV/e72jHTzzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KHt8ivRY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9F69606A329;
	Tue, 15 Dec 2026 16:33:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KHt8ivRY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 576411F01564;
	Tue, 15 Dec 2026 16:33:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797352407;
	bh=rU9n2VP2HrsvUtSdJ/fFl6UKl0m+h2nhsy5BVrAV/Ps=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KHt8ivRYjqnpSi0aEOsUKmQu5W9LxSmD/CfmX9o18eh/BVUHmIU3exKjR87PSiR8k
	 hV0Sxpx+UkRCg4QFZJlxR//+9nsw1qPJyOI9UfQeMEhUOCVdLbqrCqAYFKMzDK2IIi
	 KnaH/2AmCZfMssZFryiA77YosH3GCZVjHtzpAI1iMvtZ0TDlQNH4bNZqvix2JBdnTy
	 dJWF5SReW67OP0SYAm5pFmCrwE02vooULt+KiFZ92xS9zTwe4qRWsVS0cnkKGsuR9V
	 g/XtMwLvvTvjKVXYB2YaR+KqjAJXAIZGsLjeowEnIj63zOTQzVYM2Ct7KKSo4U9PFb
	 kYWdrS5x4FL3A==
From: Conor Dooley <conor@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: conor@kernel.org,
	Conor Dooley <conor.dooley@microchip.com>,
	Jamie.Gibbons@microchip.com,
	Valentina Fernandez <valentina.fernandezalanis@microchip.com>,
	Daire McNamara <daire.mcnamara@microchip.com>,
	linux-riscv@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	sashiko-bot@kernel.org
Subject: [PATCH v2 1/2] pinctrl: mpfs-mssio: check return from mpfs_pinctrl_set_pin_func()
Date: Tue, 15 Dec 2026 16:33:16 +0000
Message-ID: <20261215163318.2861664-5-conor@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215163318.2861664-4-conor@kernel.org>
References: <20261215163318.2861664-4-conor@kernel.org>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1288; i=conor.dooley@microchip.com; h=from:subject; bh=2rV8sbZHnUeLUuDQlM89JZNrtKdfQynghkrsnmR7zHk=; b=owGbwMvMwCVWscWwfUFT0iXG02pJDNmK2ed0VhkaWk11O7dj555mh4XyPAEv/I651Z3f0xri9 fzS8WKejlIWBjEuBlkxRZbE230tUuv/uOxw7nkLM4eVCWQIAxenAExkUQrDP+UfkxiuBPxjFkqZ XSoRGjZPlTWDWXP5l/PXH2dUzAzTzmb4H/rbTCZ6y64zfqeKu3bJhN64df/hl5VrWRsl1734/ma mFBMA
X-Developer-Key: i=conor.dooley@microchip.com; a=openpgp; fpr=F9ECA03CF54F12CD01F1655722E2C55B37CF380C
Content-Transfer-Encoding: 8bit

From: Conor Dooley <conor.dooley@microchip.com>

mpfs_pinctrl_set_pin_func() can return errors, but the caller doesn't
actually check it. Do so.

Reported-by: sashiko-bot@kernel.org
Fixes: 488d704ed7b7 ("pinctrl: add polarfire soc mssio pinctrl driver")
Signed-off-by: Conor Dooley <conor.dooley@microchip.com>
---
 drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c b/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c
index 665a388c0c87..52bc4fe003c1 100644
--- a/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c
+++ b/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c
@@ -355,7 +355,7 @@ static int mpfs_pinctrl_set_mux(struct pinctrl_dev *pctrl_dev, unsigned int fsel
 	functions = group->data;
 
 	for (int i = 0; i < group->grp.npins; i++) {
-		int function;
+		int function, ret;
 
 		function = mpfs_pinctrl_function_map(functions[i]);
 		if (function < 0) {
@@ -363,7 +363,9 @@ static int mpfs_pinctrl_set_mux(struct pinctrl_dev *pctrl_dev, unsigned int fsel
 			return function;
 		}
 
-		mpfs_pinctrl_set_pin_func(pctrl, group->grp.pins[i], function);
+		ret = mpfs_pinctrl_set_pin_func(pctrl, group->grp.pins[i], function);
+		if (ret)
+			return ret;
 	}
 
 	return 0;
-- 
2.53.0

