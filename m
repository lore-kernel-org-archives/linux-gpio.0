Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269161;
	b=ydMjx8xGLodN5amXn850ayIPkMAQixBKq08UeRYxWB0ocbTHYKmN4niHMTKjXQnYL0Gb
	 Mc97v680jR/JKETwo1JNNsJssCKvIcVu1CV38MmhGFmwp4Kdp7wBPmJU5btk2HoC7OP+0
	 yoogETJwC7ocP7jkNtYNwVC3/lDDGZiHpCZzPtwAXQnAs6BpZbCLdYjyQ7nf8xCfwaG9u
	 jiGkaq6DTDAgpYQhyukxqWM7NtWst5yakJTMskYw7m0tOzPXKv4W2/sbUGYRKMTzzOVzu
	 iRvDVkhQLz/8ikXu61m+a7YJ+gZoD6zQVssuDWFLh+rhbAtwWrss6pFOb2Yj+5d13EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269161;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=VKIiVZ/ZynDuDF5+DdBeXC4RApJ/Z9H8coKWvLFUPcQ=;
	b=m8sSpssmKe+VvxHun32T+GW9K98fFrdgCj2vOrRZi7GrzI4aN9XOt4TkmB0TrahmU844
	 QWXuALyNtvVDHSGTZb2PdWkDXegHkKpNKBHzm+2fXTWd7TBP93gj/cascIiiw8lsPmN7O
	 rz25qiEO5NvooOpxqCnsRjqW1hwvxPuXJkHKbDdzgu3ei5UxT3Bj76E1CPq1RB6OXjJWO
	 jZJ1QuE18MT/Kq5ZaS/8yjRP8ddx2AQa8mrfUAigFUrnno+Fh/HiPGrKxJv9Uq0wDGf6h
	 XeLGYoaeN56aNHm+ikV+vOMKQxsGZnAkMdhvzgk22QaomBTVW6MMYQtMgCbrp366BFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="h/BnpCE9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB039606A32E;
	Mon, 14 Dec 2026 17:26:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h/BnpCE9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 474B91F00936;
	Mon, 14 Dec 2026 17:25:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797269160;
	bh=VKIiVZ/ZynDuDF5+DdBeXC4RApJ/Z9H8coKWvLFUPcQ=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=h/BnpCE9KCDlp3xEw2M4YDXyLLhbipQhGFJnWoSDAo6Xjs6S1AyQf4o0OBDxQ8B7N
	 JJ/gVZVWqJRR7NwuoTvGPkF5MHe6dl3y8nycbzoZ9QAnPOv/2GaaM8T7vi//l9MG8v
	 A8Z6kSjt1T8uZl9Nlc9LOrbn4bD3aApI6XOd3JQ6iLccnKNaSdlUo73jMy/DlqtT43
	 Amu7F5M775+F6bTyPuZG7tSpMITXYXqnJCXO8gdzdZQtFutojzLAy9AM1yHfG6Zt8P
	 ub8sgaJim9t65X1zRbML4WFY2UhuAz4DE3gXFgOZ+fyZDIzTL4xDreB/mkqAxrm9ZZ
	 Pk1JjmM8rOPNA==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>, 
 Charles Keepax <ckeepax@opensource.cirrus.com>, 
 Sebastian Krzyszkowiak <sebastian.krzyszkowiak@puri.sm>, elena.popa@nxp.com, 
 cosmin.stoica@nxp.com, Laurentiu Mihalcea <laurentiumihalcea111@gmail.com>
Cc: patches@opensource.cirrus.com, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-gpio@vger.kernel.org
In-Reply-To: <20261210135627.1031-1-laurentiumihalcea111@gmail.com>
References: <20261210135627.1031-1-laurentiumihalcea111@gmail.com>
Subject: Re: [PATCH v2 0/2] ASoC: wm8962: make GPIO-based HP detection work
Message-Id: <179725839915.34690.2123342902603769518.b4-ty@b4>
Date: Mon, 14 Dec 2026 14:26:39 +0000
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1562; i=broonie@kernel.org;
 h=from:subject:message-id; bh=9DjVFrp13RxZvtGlOms26ZKF/Z4vZOsRVVgxn4pUReY=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIV1JYELDdpVttzRerDVzGZbv0trutW5ec5hKyJ15QKf
 V98Pv59RykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACZSUMPI0FUh/aSAx0xX3a26
 RFh1xiuXqPdLeBvjky6mpFQflGTWYPjvZpsjYlw3XXrG0u36fhrPnBx1W8zOMWrbPAsPusYx9yg
 rAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

On Thu, 10 Dec 2026 15:56:25 +0200, Laurentiu Mihalcea wrote:
> ASoC: wm8962: make GPIO-based HP detection work
> 
> From: Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>
> 
> Hello everyone,
> 
> This series contains a little bit of a mix of patches (2 features and 1
> bug fix) that are needed to (partially) make the headphone detection
> using the GPIO2 and GPIO5 pins work on NXP's MR-NAVQ95 board.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/2] ASoC: wm8962: implement GPIO .get/.direction_input callbacks
      https://git.kernel.org/broonie/sound/c/0babe97eeecc
[2/2] ASoC: wm8962: add GPIO interrupt controller support
      https://git.kernel.org/broonie/sound/c/21ff78f5e5b1

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark

