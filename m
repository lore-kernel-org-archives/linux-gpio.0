Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798163245;
	b=4g5yRNiOyE42DshMMvTibwsu6vc2sNn0908nqKpJgW5Z8r+8lIKqH8lua/CLgIQZ1WyA
	 UvkNdNKzuA0NWrP4XHd9IDXQWLO2S6I5IdvpnTjnehs2rDcleh4pxXED4ZJrUEC6NS9mB
	 HNXFSm7gaclwPGNVdeX7U4vMQI7tp8XtXezKfT3oPjgVTMO4U8CE/1tgVJFiZU9thCuQ4
	 fTV1rzZutiLWuLcSEQtsKEUMrxSm5cTX05MQEcw/Pc+OKDEWkiD/4tvUIm7MenoQEK9sC
	 FcDGV6LcGEP5NJDEBpnO3WJjGqbythgfWcL7cgAwPmBLHOdl+Xhr5x4s8Vwn3lA3Qdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798163245;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PM5iZNDibK768R0C/HvEDcDyi2yC3HC7Mikf7+bxOjI=;
	b=DL8jCzMmag0ZX24j3dxRvJIRljupHUp9OL0NNN5x6jyNoEdA4Y4epNatF1WYrYJMJVYO
	 DPu7oty0ZvwIblNt1rbdS+OyQXCOPOHnRyogJVDOT30XefjzX6baNuwuwzd+GNyYv+NEC
	 /lGwr9gw4z0bFU+l/WkivBUzxQw5SfV0eQ6XZdtQ2ouLG4Goys0uvafv5xnop0jGJZHH+
	 gwvpufderKzmrfGhS5zk01b1JKhmpPgComcSDUN1k1C+n+BmOIYijJxZU7PWTBNef2eV9
	 sVHFPkxM2haglHSdyxMPLzqMOjB1o+hwdD8gNCpCH4s6hFpbOiN0AVfHr2pwKSSLk8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=rvQoUA4B;
	arc=none smtp.remote-ip=162.62.57.252
Received: from out162-62-57-252.mail.qq.com (out162-62-57-252.mail.qq.com [162.62.57.252])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03CEC606A31A;
	Fri, 25 Dec 2026 01:47:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03CEC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=rvQoUA4B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798163211; bh=PM5iZNDibK768R0C/HvEDcDyi2yC3HC7Mikf7+bxOjI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rvQoUA4BoKz5TzKi5kK+5Y+C38dHzwN5x0jTIUGzomuDPLAQrsVwFUfNJ4t2lV+hv
	 2VdRF5+tQKnYR6ekd8fptnbdc7k6Jnc3LJZOPs+gxONwclDlAnoA/Kzt6u2eSpNE05
	 Xg+gkTcd25iJI6X2DXJ53NwL0JEa7BFisCmkwYY8=
Received: from DESKTOP-LIN ([240e:3ba:30cf:c1b0:f82e:11f1:afff:47eb])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id BAFADC21; Fri, 25 Dec 2026 09:46:47 +0800
X-QQ-mid: xmsmtpt1798163207t3f1d3zu5
Message-ID: <tencent_CB302ACA992C1D9E27DB133CB6F417DE6E09@qq.com>
X-QQ-XMAILINFO: N2tAbpslmkSCBmiQq1+bGqD/2l2FLSPyATYvdukRkzuCVgMS+zi8MMUHFD0w+1
	 pw9Gn14icXQKkfBAg2X2PqJH8qagHDpIXU9/PX3/IYBEsYw3Ur/NBsEiVFpp19GPVJscyabtQJvj
	 uQBjxjJjcQ/egV+whKEq0rpXgBAa23PJmpgZOO3Rv4Y7GivVpfhNSSsSCdLmJdtkKhpcRTWOaO9h
	 9nHfS2nJanaJZOmzvIgyqaWSBgjgENG7Ci67MmRc60Swvyuj6ZOVlHYQSocFxczwUhTme9Lu9mCz
	 VARE5ur4uJXwi3/XEG2//xJyq7IfJE3trMl3a4+9dpAPIJcJFuYsTVNzfEtgaPGHMkGLVWPLDs5A
	 oeK6k/+ya3HiGBlx1w1q3Xdw+kEcm0UyE5CYet+4HrDfJcJXLrcprCltnw5uR+95ezXMUfFuiYgv
	 k7/QxiLKyZzaDsQlINs+fMXtu8xdSwt4uP99jASpKCe9oVJMj3mXxxUjHzQE2PHmAbwF2UMF2AWE
	 DttDoBJaXVTn6sLYohnaLFDHUgjhbH7NfI3UHzuiwI4rrEkWa3b1CQHkkkGgywYLvO2518y+wKoy
	 EIpev2YHxkqF1vVjp6QXYHUtM9W94V28zMIhjeB8WsxuDaqo9de5k3cieYTy6PagQ0ugRHicIL8u
	 zsO9zNlpxaxuTzSp2OOmowmqwpxh1iCmUBqnkhGaYmHnszrmAQpl7r3F56pGIvoZrOLHUHAPkD02
	 9jhVeDWDaX+bJaqe5i9rk5LcGoy2/GIhq+huxaFZII47PCM/IL9ZidCpld0Ii79mOytD+gIJJpjD
	 7gd+nw8qShgPale8n65dJX1+gThKQdSpODkQmAGA+E4mqYO71VQfD0YRsOqBEdj5M0mcuwhtuKaL
	 4lryeF7V1zaKSVAOhrazbGEW8op8QHLIaYtJc/W3PhZ3oD2BwAr1e/gXDMQkl/WYo7R20OBTnSd4
	 mZL1ntqqN0m+igEbXe3Er778GM5oiIjWAp/40VfoibT9dM/s0dX01/eho8Y1JC1bnIAiwz8KJVDJ
	 57d6xfQhXFY2hhq1VEU8O80oTBFWvmd6kj/TyIR2eE/UuIiC1rJ7sr9tzcV6tJNqk9x29/TMhmOa
	 FIPWES4a0kWlRoCJxGE69RSk1w0rIYLYPkw6qNRF/dl0mzuOFRcvemtdKTajk+zly72ImT2s/dbC
	 Jk3+TrIR9wKtiS8nxnRnabGgkb+gCOT56rg5/wj4tVxHer0KWOmr7VYJ7v
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Zhentao Lin <173039613@qq.com>
To: neil.armstrong@linaro.org,
	jesszhan0024@gmail.com,
	linusw@kernel.org,
	brgl@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch
Cc: dmitry.baryshkov@oss.qualcomm.com,
	895761900@qq.com,
	dave.stevenson@raspberrypi.com,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	173039613@qq.com
Subject: [PATCH v2 1/6] dt-bindings: Add freenove vendor prefix
Date: Fri, 25 Dec 2026 09:46:23 +0800
X-OQ-MSGID: <20261225014629.197-1-173039613@qq.com>
X-Mailer: git-send-email 2.56.1.windows.1
In-Reply-To: <tencent_DE2C9B9ED1DA7F3C68F4DDDFD630CCCAD909@qq.com>
References: <tencent_DE2C9B9ED1DA7F3C68F4DDDFD630CCCAD909@qq.com>
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: SuhaylZhao <895761900@qq.com>

Add the vendor prefix for Freenove (https://www.freenove.com). The
prefix matches the company name and domain. The FNK0118C DSI panel
bindings use this prefix.

Signed-off-by: SuhaylZhao <895761900@qq.com>
Signed-off-by: Zhentao Lin <173039613@qq.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index a7d2f773d..2f0c86129 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -636,6 +636,8 @@ patternProperties:
     description: Freecom Gmbh
   "^freemobile,.*":
     description: Free Mobile
+  "^freenove,.*":
+    description: Freenove
   "^frida,.*":
     description: Shenzhen Frida LCD Co., Ltd.
   "^friendlyarm,.*":
-- 
2.56.1.windows.1

