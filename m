Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135231;
	b=x3+JhOWLxrS/nxQE6nO6AZmkIkqZb2TDlO05Io7tN5QCco3VvhJpyY7p1VH24eiuA17A
	 gmhbrcoy8AxUPdEx5Ffit2KpvXeG8+5wia8ZAeowG38e6w36UWJeUvHlNXSencs1DIpDw
	 THnoEEuEEe5sg+lcNgYe1Y1vvg+1sEMR8IL4K72ynU2zIuHk48LjRELPpdu4h3rZVVfsr
	 sGDoBJYUG0N+XQFm0gmlwwH90RoVZRM+C54CXpB3GPAwdmXQDUON4Qht+MNCMEy37y2pt
	 4indcX9GVjwzuAw2PascwUaok4igMztBRYS72hsxGkFmnp+wTDXnc/KbOC0HSoBCFfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IXSHK0IOGtrDMoT3rqF7D9cLMzeVrD72GbNXv/p5tHU=;
	b=ueD1G0wYLK/USA42bFy1K7Nn+kyaJcIqeteimwo1UWSeLIrV7JTLmhMJP3DSTsZR5cZy
	 tg8k9kDtSmwO03oMUQDaGlLmJ5qghX7CYQm9t4mKxIg/3hVePiUw9tN0tKax4XlSUPQry
	 oO3aeA8Q/L3R+79uWKp8F238vNt/eYZRfOaBlH/G+ZOrYHcdYb8Bl6a6D+pt/O6QzDsNR
	 dc0lRBUZjts4Z6lPcl2OKhNyD3+2Y0Jso8hUJpNReim+lBwbmC3ezGreCBBUWaUHNLtc1
	 oq6a9IIP2sMj4ROjnBTHqJKFUCSeB1/fzIzIZUv51VfgfpSUChKa/Ul+YPIsdblG74g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DtZz0pYg;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C616A606A68B
	for <linux-gpio@vger.kernel.org>; Tue,  1 Dec 2026 14:27:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C616A606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DtZz0pYg
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8a06cc097c7so6970249b3a.0
        for <linux-gpio@vger.kernel.org>; Tue, 01 Dec 2026 06:27:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796135230; x=1796740030; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IXSHK0IOGtrDMoT3rqF7D9cLMzeVrD72GbNXv/p5tHU=;
        b=DtZz0pYg4iZ7LKOPirp8zdsfkLIFaxoh+8gF9Tvk/UVDIrlKk93tBYZ3jrzjHFZzwQ
         53OtVAzaL54jCsCN3aarrHWZzZD/cavgVIUKi804YhUPqbaJGXR6v7ryF99mK4sTG/gx
         MJ291yLon2M/IDVvlrSjg8YCF8ez6mcXcLR4RRzIiangA5fHhPtD3mCWgrdVB+8MVDMR
         zadYZHVsBJ2XJM/4PLwFbM0/fAMwUf5V8mIuKfbqEc3Nwxs1FNfUN4fV+g9886SNVuah
         F0ZT29sMVCaLTQog+eBGXTjO61K2sEcHFDde6Ca03dO61LjJ5PeT1vNTB7YzQ0+oYQ8r
         LuKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796135230; x=1796740030;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IXSHK0IOGtrDMoT3rqF7D9cLMzeVrD72GbNXv/p5tHU=;
        b=w1ha1Z0R9yvrCZIbWp0xr58USMgUklnp0PPRZtd8mVq7YBvfwiYDKH1YNWyJTm9+OV
         Sx8jTRbsWnOh6E6P8qf7p3FQps87VRz7vnklctY4Z8cuJX5B8JO0HZXHT7qIBz730AlG
         a68sEO1fNDhlM3ghMWIqaiHY4Pyn/A3XxxJsHlX5uvqyjc91ordgBe9/LkbI5RopeMPk
         JsWAzyDXk3WQLuBSGPsrUpoi/ed1/xoiZIq9MkJEkW9V5CAN2scQLozmpwCoS323FI4g
         n9QhL3LjhwU57Gy1uWnU4hYTamJOoMdxO7atG63bn0Y4h9oAYXxjAzL74co/0nnFZ62b
         iybQ==
X-Forwarded-Encrypted: i=1; AL+hErHC4FXuG8Clj0gNPjLmWglRnzxxObXQzucp2rPNe4286975DfrWo21DxyDATQho+vXvDw2+UBUl2yfO@vger.kernel.org
X-Gm-Message-State: APuU4Z/OKC42rX2EI0AEqx3i3BpjWO7mr6IZ6qmycbQL54ptFRzmlyvU
	7mTUQcwFc2IegomkXUDmG7JW+X09CVokom7cng6bLuUrbyQd2goSPTOp
X-Gm-Gg: AZFdTZeC1dXn+2wts0bmU6HiwxHGkxpfmEJPrTEqMUr/PlsFDSb3Vn2NYDL9IincrWJ
	yvLMhFGn9b+8darARm3rLSqAFzK7ZrZ9/a3L0SBomz2Nk6IHPXQSB15ASSt5OhodB/srJ9oqVtD
	nLoFmnc3/pMqB2sVBajFBRyCKhBJAw8WgHFBoFmO6JW0eW7bsCE5ziwmJBhjMGFmgOXHMBvAlQS
	Tk1FxXJ5zcRM7vOJ/vr59KnQg0hE+PFoE60MAW7Ftr7kWJpb9faW7TTf4oy8svVCT/aO7if4n3k
	39EBu3sUyStbLrTJmzNMuCJU3Gq8a2+mYJOrPn71i1ZkZP6RyA5E/Chp27X86zWUsPEi0Y7T+MY
	F46CRR1ECMiV0hCdFUU7p3LFtDqL5M4W5sAidl3VgFGdvpLAfp7OR4nSSOIa7ZTFXVN04WhhU4b
	99OCPv/+C2UWjwzCqxxjccDj9IBZlfmasObyVRKfqGIkDkqVQKU+2s9YbNeHJMhpv6728DF+8ti
	CMd2Ddd5LFWx/SD1Bj8HEs3zwOO9eYKm/sUbrTv2Gas0i6Zrh+cLfmWAN47Qmp3F3dkk5J2MuvS
	h2D6/R7ocxWeWDzPzqMZbD3xfKjbC1encvb5m7MJnTm5FRJR+pEHvXzQZRs7e+65d/n4DWVvv9N
	HutGAx1w=
X-Received: by 2002:aa7:9312:0:b0:8b1:e8dc:c8a1 with SMTP id d2e1a72fcca58-8c87bcbd110mr39643633b3a.22.1796135229784;
        Tue, 01 Dec 2026 06:27:09 -0800 (PST)
Received: from DESKTOP-TPPBPA1 (36-226-254-86.dynamic-ip.hinet.net. [36.226.254.86])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077944bsm20280798b3a.2.2026.12.01.06.27.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 06:27:09 -0800 (PST)
From: Lin Tzu Yang <rongh7426@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Shuah Khan <shuah@kernel.org>
Cc: Bamvor Jian Zhang <bamv2005@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	linux-gpio@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] Documentation: gpio: virtuser: list the accepted direction values
Date: Tue,  1 Dec 2026 22:27:02 +0800
Message-ID: <20261201142703.900902-2-rongh7426@gmail.com>
X-Mailer: git-send-email 2.51.1.windows.1
In-Reply-To: <20261201142703.900902-1-rongh7426@gmail.com>
References: <20261201142703.900902-1-rongh7426@gmail.com>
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

The direction and direction_atomic debugfs attributes are documented
as accepting "input" and "output". Writing "output" fails with
-EINVAL: the driver accepts "input", "output-high" and "output-low",
and reads the direction back as "input" or "output".

Document the values the driver actually takes.

Fixes: 91581c4b3f29 ("gpio: virtuser: new virtual testing driver for the GPIO API")
Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>
---
 Documentation/admin-guide/gpio/gpio-virtuser.rst | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/Documentation/admin-guide/gpio/gpio-virtuser.rst b/Documentation/admin-guide/gpio/gpio-virtuser.rst
index 7e7c0df516..236e9d5f54 100644
--- a/Documentation/admin-guide/gpio/gpio-virtuser.rst
+++ b/Documentation/admin-guide/gpio/gpio-virtuser.rst
@@ -159,8 +159,9 @@ Allows to set and read the debounce period of the GPIO line.
 **Attribute:** ``/sys/kernel/debug/gpio-virtuser/$dev_name/gpiod:foo:$index/direction_atomic``
 
 These two attributes allow to set the direction of the GPIO line. They accept
-"input" and "output" as values. The atomic variant executes the driver callback
-in interrupt context.
+"input", "output-high" and "output-low" as values, and read back as
+"input" or "output". The atomic variant executes the driver callback in
+interrupt context.
 
 **Attribute:** ``/sys/kernel/debug/gpio-virtuser/$dev_name/gpiod:foo:$index/interrupts``
 
-- 
2.47.3

