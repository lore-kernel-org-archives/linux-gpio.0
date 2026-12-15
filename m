Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350767;
	b=qC59/WTzsdTgV/QiwvnSFMKvwQP3hGp/h9901r5qSFnrGsxXifbsDqVEsXNii8WvsUU2
	 Vyo0Ep5IiFwjB70Xa1RWtolJ6c8hjnllpZWAbpuK02NDpo/8EH3Ex4l39WdSccQx9QgUT
	 IEv8mIQe0XHH5ZQVAFz32ijeNy2rdTn9m9zqZqFODqEPZ14ACEVgxJUdZpY+iL5pgjOkf
	 3MkYX+8fXk6qf9fKJ2B4tSVerM3TsbscKXtu0vFYGqP6yZ1jQhgydMN1osgxHbW/So9Lz
	 W9g01iXsZP9yjH237KpcWEHyqt8xkrBtCLqSzGneGHVPtRNz9PIFje4/Btn80sXqepA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350767;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=rU9n2VP2HrsvUtSdJ/fFl6UKl0m+h2nhsy5BVrAV/Ps=;
	b=2Wh2VENFMH3xjroakgtR/zRFnCpOmfH+QBaYpl9EEwV7Lyo1GKXujACfSMt9Zy90GUKV
	 qVKTys+BTy6ZHJ660wMxBgT0i1jOaCFoYj58539vB86Gq+mOPoM7h+FJL38V3/+wTothd
	 ydlYfYGd4JI9ak0Fqw3zD68N71cRBJwB5EQi9S2KgXafGxhmOwS3XWZJ/+22Kn54pihMr
	 wkSTlYyx0Woh6c+HBp5/LtzpFu//PP4y7u4mtg3A+onoOyGpqogGUsWDvt+lW5ySb13rl
	 0h8qY7E0pRXUI+DjVk0fDMnrfimfFZk5Nx2CHKTGto/5PkFIKPGlHUo93VRJiMeUxaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xd8WRusd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B2CD606A339;
	Tue, 15 Dec 2026 16:06:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xd8WRusd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AC9E1F00936;
	Tue, 15 Dec 2026 16:06:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797350767;
	bh=rU9n2VP2HrsvUtSdJ/fFl6UKl0m+h2nhsy5BVrAV/Ps=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xd8WRusde9hQH+KRgLiVsegKhYgdaBMmSyzKF40edK4FWwJkc+ZHCviNqbuRnUzbW
	 Q/CSbYPKQqybsWViq8mTm4XfVisKrdt2ENSkeD3rYKMOBPYw6E2Q6qQB6mk/Q27AIK
	 Lvr690n8f0SnrXghMibO9C+Fd/0VsAfwxPSltzyldOnqIfz8W5vZe/+ZOkyKUiIYk0
	 YNUWhUnIdmZfeAGZl7EllWrd7PIdw0ezm1mUgvTYPjIhuyFF91KFriEhd42K2Bi5n+
	 yUBC6SmX+MwJjwpaUQoNke8mqmafd4IzM2OekjBpuPBVmUZiybZOYh5rnoOA/tSRQh
	 hXCk4sqiaNfiA==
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
Subject: [PATCH v1 1/2] pinctrl: mpfs-mssio: check return from mpfs_pinctrl_set_pin_func()
Date: Tue, 15 Dec 2026 16:05:04 +0000
Message-ID: <20261215160505.2816313-6-conor@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215160505.2816313-5-conor@kernel.org>
References: <20261215160505.2816313-5-conor@kernel.org>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1288; i=conor.dooley@microchip.com; h=from:subject; bh=2rV8sbZHnUeLUuDQlM89JZNrtKdfQynghkrsnmR7zHk=; b=owGbwMvMwCVWscWwfUFT0iXG02pJDNmKqTE6qwwNraa6nduxc0+zw0J5noAXfsfc6s7vaQ3xe n7peDFPRykLgxgXg6yYIkvi7b4WqfV/XHY497yFmcPKBDKEgYtTACZybQcjw+z2c759Zt/1uvd7 XGFiXFTbd3XJg38vbSck6KxVCHjDKs7IsCNqiVXV1j9VF9hrm85n289wPFJ5teCxTYNk9BMn74l f+QE=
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

