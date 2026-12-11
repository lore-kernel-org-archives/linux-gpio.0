Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979142;
	b=1Ytu+ueihVcy0TALaMf10bj2Uj7gvVG7lYloy80JbyW270Ceqb9GmAiaFGjTjKc9sZcq
	 TFTjlmNqGCqUoNqsXVYPNVRXmh+gt1BtPxI2xjSlPd+pDTvkQk/Xnj2u6Qo0G5S1B/XxK
	 3P+UqUmsfObphGHNBk6vwF2pX5Gy04dMfmLlC+LXMQddKYJD/UBGMF8T8Air6znQHWBj1
	 1h3qp2xOxQH1Dho03KMuIFtSCN8Hocvqpf14fPaVPNmEKwe3PYI+pnidvkL9DFYe8G6az
	 ACJfFbaulW6CSHt/jOBDaGcBnkJl2ja59IV7U67gk9m6pZBpGByalO+VDwNYJMUW9Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979142;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=6yfR/z75LYhQDEPU548VknzwptsjBikZ0T9AP0lRKkE=;
	b=haoKuXfp/QZHOfa0ssSF2PmWiUD+ozSFTNcVfZtQpEjWtqmj5Ey9v09OWy8H9mA5aH1/
	 TzYc1umtoAfiFjaY6ENPMntZyooWPoqTEV0I+EeOek0sWJLhoq7Y0+eU14lKZLaiQPvLr
	 69fmu4fJNIIzazpbUn2nPfYKTITlfzcvNFrn7K7EskETcNhamH/irmu6Nkt+CLIDD67mz
	 RAVQX17Vn/CtIB+d7xTfGS0dplX53/qSjE7aRUwI+bsgADxTjoOvNyO7TKkwP3xkO4Gr1
	 RpGXDSxHFL3EKixIJafgJsncu5UvhKP9FXWmY2As/dv56UKSdrGP5k41FH3OoFrg3Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=DIVavHWS;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b="TYy54/T6";
	arc=none smtp.remote-ip=23.251.234.1
Received: from e234-1.smtp-out.ap-northeast-1.amazonses.com (e234-1.smtp-out.ap-northeast-1.amazonses.com [23.251.234.1])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7844606A696
	for <linux-gpio@vger.kernel.org>; Fri, 11 Dec 2026 08:52:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7844606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=DIVavHWS;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=TYy54/T6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796979140;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=6yfR/z75LYhQDEPU548VknzwptsjBikZ0T9AP0lRKkE=;
	b=DIVavHWSjEnYXNHP0t16YcJ0k0TCH22pHp47NETH/zZH/R4C57+ojqGpm6uPCqet
	clM5gqv/S2URT6IrjpsxL0EzIKHsVwS7VDljBpBLWjyJP4ekFYhF+KvQbX8SpxqTCxL
	GRRgoXxRLyiUDN7cllLol8xSU/O0kAiiHZdtirTid+u9KB82w9BQu3tQsHF2i1cvAm1
	dCbEGjH1XSFKzcG+SIdFojRxsbfxqQLS9rSst93su2SEMne9zN43KvwaI+vbOYHj1U3
	WbvoJJuTioBQa0v7tNiIKm9urcldr6Mg90oRAu8Pz9Ah3nwO6Exl3US/m8O+OVxAUTb
	zlob3dFr1Q==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796979140;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=6yfR/z75LYhQDEPU548VknzwptsjBikZ0T9AP0lRKkE=;
	b=TYy54/T6WMg4/i/VH6QawLVCVAAlU+pl1w6tCrZi4OUWx24EP9so7IIO2LUL0IVS
	VjLbf7RyPMjgVWOtdZ6X+5d7or+YoWSoWZ3+hXsOhouXq1PmW1PYL37NDNl8XErJT+2
	wEb/K50ilaYE4p1CfqVvn0WJX1sqgVIDhx6NAZJ4=
From: Customer Care <care@chinamailservice.com>
To: linux-gpio@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8D=E2=80=8D?=
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010601a2644da785-f571b30a-445d-4bba-be58-8ddaef0d7616-000000@ap-northeast-1.amazonses.com>
Date: Fri, 11 Dec 2026 08:52:20 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.11-23.251.234.1

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-account-notice-4daf.s3.us-east-2.amazonaws.com/account/su=
spension.html
=E2=80=8D=E2=80=8B
