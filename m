Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835283;
	b=o/c7GEeX9WExooAjJsbx9qbd7edxqxuApAJzlsmYaDNfFiPEy9v+MJWsimISBY5A4iHt
	 oZlDg+3eoN/T1dVdUrRqfljszP9bLEcT//7zjkKAN5uhrIetrHDDkvX44krGXEDJPjGVk
	 OHnvd7cpEjflxlxZ9oHCnmfK/eIAG7dO0FidvnES2bFNucmOTtN3bEuPcKnHFRk8PgPkn
	 2YYOpqy0UlHSCqTxeIFYMhsJ6gacxCGaoKUHVwFkal3vgPx8TQvP/kdjhDGLwc5Cw64CP
	 byZBijAoCMNxILVISLD4eJ1hXZ2GTZ4e2kXAqRcwplhFGfPXXqSI9dGNawBY/kKyhaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835283;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=AKhi6R6wd+hNxZqExMDj2/uhdAogq1IuLj5zqwz9YNs=;
	b=hKzsdZCOduBF7ESRrUZmyGgX3rh8iVdnfGcmHyoEJWq5BYZJ/Tq1vkJDG1CNsjL5r1YN
	 YxeNKFserswLAaet7VqeWo05hIosD496MJnWcSqAu3ZAgWoV0SbYjZPdp6hMAu0u5Lg4Q
	 giOMP9pAQoX0mJS1HxaUgjx2C0bD8fjqKxmfY0HV4CPYjt4qa/no4X2fpe5oMQN3u6QUQ
	 0Icxga95CF9Ewf6bzWDEu/hLMp3zGaCkbxgQEzfG6rO/tUjISqt6SGR/ofw0EhcqUJ+wZ
	 plHCK9cYqoQ9/7mQn909CDZtlycpJD9trvrrXO8bYt+WnEHHAZdH0Ki15xaXBxti7uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R1J8aCkH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2ABA606A682;
	Wed,  9 Dec 2026 16:54:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R1J8aCkH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 797681F00A04;
	Wed,  9 Dec 2026 16:54:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835283;
	bh=AKhi6R6wd+hNxZqExMDj2/uhdAogq1IuLj5zqwz9YNs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R1J8aCkHvn0MMD1//gH8n5QXnSPNJxGq7yQT8hml5+VgQOn33iCRjQTMIQiKxF/pT
	 Z+dTtTdmrd1WQbm9EHv9gh9PdUhRzIVnhgJPqZNflcS+2+wv/2cO437DBOHgOHBVI9
	 vVPnjmWRQxX/8djNsWRM7BUBWpRNkYd39zNx8m4ijmBrUE/a8ACrokQzJncQn4Ox7p
	 WZzElHw8ql37Suuv8dm52FUJ9oTBlJzB02RBCPRJt34rKR/OMecg48DsfVIuSp21tL
	 v2g3pGnKnWqS1obT6fRWPNy5QiQAGnIL0FPUNVybguzDM4dFvY9o/RlexPcrqe/Zmc
	 0spcMBMLTyTiA==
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
Subject: [PATCH v1 1/3] pinctrl: mpfs-mssio: fix bank voltage array size
Date: Wed,  9 Dec 2026 16:53:57 +0000
Message-ID: <20261209165355.3775544-7-conor@kernel.org>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1037; i=conor.dooley@microchip.com; h=from:subject; bh=fAcNLRnwFglz/8+tHpQi0MJq5ExqvpcDvrXKO5VufUY=; b=owGbwMvMwCVWscWwfUFT0iXG02pJDNmS7Qe/eGw6OHlr3OupsrxSxa+e8He55VhU3guXmrdT6 MjCYDnVjlIWBjEuBlkxRZbE230tUuv/uOxw7nkLM4eVCWQIAxenAExEbxcjw4K+C/bTdspxhodl vZn90yD51f+pIfuOi96bmyp81DbqhwYjw6+7LEWPmc4rZOdckbUUf1z+P9h113G1YM3bcueUeQ6 q8gIA
X-Developer-Key: i=conor.dooley@microchip.com; a=openpgp; fpr=F9ECA03CF54F12CD01F1655722E2C55B37CF380C
Content-Transfer-Encoding: 8bit

From: Conor Dooley <conor.dooley@microchip.com>

The bank voltage array only has 6 entries, the size of 8 is a copy-paste
mistake from the driver strength array.

Fixes: 488d704ed7b7 ("pinctrl: add polarfire soc mssio pinctrl driver")
Signed-off-by: Conor Dooley <conor.dooley@microchip.com>
---
 drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c b/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c
index 8da0c5312ce3..c6849b5fc621 100644
--- a/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c
+++ b/drivers/pinctrl/microchip/pinctrl-mpfs-mssio.c
@@ -80,7 +80,7 @@ static struct mpfs_pinctrl_drive_strength mpfs_pinctrl_drive_strengths[8] = {
 	{ .ma = 16, .val = 10 },
 	{ .ma = 20, .val = 12 },
 };
-static struct mpfs_pinctrl_bank_voltage mpfs_pinctrl_bank_voltages[8] = {
+static struct mpfs_pinctrl_bank_voltage mpfs_pinctrl_bank_voltages[6] = {
 	{ .uv = 1200000, .val = 0 },
 	{ .uv = 1500000, .val = 2 },
 	{ .uv = 1800000, .val = 4 },
-- 
2.53.0

