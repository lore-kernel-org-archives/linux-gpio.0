Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829529;
	b=3uudz3IyYgxfE6YPCQwppQ9r5A+1X4O7LQDTiC5VvwmJxo0RO+II0s3KldFtY4OjPoUb
	 itmhNVmzQm9DfYsXIg5/fwllPMlALlFpxeDiHpWBltKJbu5ohwchEEbkLPmWOSuY1D3g4
	 3/viIHNDcsykyNwiSvmAJgRpve0BKWTWxsakJlTeRNwhmREk08YWXMO0I9ZxE+655Go8x
	 BFdoMxAuafg6w9rH39mY/+3832TBqw9/twfFoA+r9YDnppwp7mctwTSQgIFz6B/hwpbRF
	 tFvt+qLK98/BZAngWQGIVvDBtBYf1cHO9IsxQnDvDSLLdrrU0RdMILuuAaAHkaeosAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829529;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=m0Nf9DuGMLt62aKSajDE/x2RzQ9G9GPlGGf0sW7udz0=;
	b=KHT6kAZyarnqZm9wpzcojwzlrViPgFdyRqDPdwub6/QsvwViwpihVuq/zP2wt3SEmMwV
	 UapPE4QINhzoxN9RqGayMs8LDCY4Bk4Jq0k5bG1a4St58M1I39lAkSaFuscoTwwQFxTQp
	 BLfl/2HovOtv5RVkE7tlYWUCwD0ego5ugMr+XrkAR01pLXe50Xv/g79E9WRSkXmQWpzUu
	 txRViSzWsRB3aHxCxyX9vJpKe1G2JJenaaF/5H0Rtl1Wrt0w6NfiglfzcaO/7Ut1bf6t9
	 qG+mN7icMgKvDh6uG2CPbAC7tGsgwjx7y4MBzjpos5fmLuPt2fS7Wtr21chNzH0wdTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fpqXvkB+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NDfFFW+C;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9781606A334
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:18:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9781606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fpqXvkB+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NDfFFW+C
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EMGjg2019515
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 15:18:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	m0Nf9DuGMLt62aKSajDE/x2RzQ9G9GPlGGf0sW7udz0=; b=fpqXvkB+hSgB6lSa
	LKbfdjjpIRahDp85I6Wa/9qXDoKMfLMgzKL4MCfxpZa80+BIZUXTfdaOq8uMvlqN
	lf04dDQZtuKHTcEG+n3UVP5Xhykm0rwOdLTy4zjJlbvPINLhnSLpZrc5hWkYxU7H
	G9wLBJUKThNrQ3LpQJ22GsCq+lt5VOp2SfmFBDEmyDVh7oDxCiG+fWS/YO9++VJ9
	SYojoonG2xWGmGXjyrRaT7hAKz99FPVK4YqStJoIqtDYzXNl2jX9h7XhVO1x0DXQ
	kNBzscJfSyOhOGXriic4F86vRi1x9YHxgYj88XONj3Ah+7UoTuwu5t877TrI7Gfl
	IlB93g==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pn89nm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 15:18:47 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-990c957f129so1820810241.1
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 07:18:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796829527; x=1797434327; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m0Nf9DuGMLt62aKSajDE/x2RzQ9G9GPlGGf0sW7udz0=;
        b=NDfFFW+C+TtrKM1VHVxK2Ng8nmxbH8nupNnvcPllLuJ9otDWaOYBXd9UzEez8l7zrU
         UO5/ZZOuS53U1pm2v2VPMoBBFOr+T05qmQdUskxfa58H1cC52cF6gr6mqsomHN7SRPpB
         Qs54uQk/+OVlrT+mo5Yq0DOpokqWhZrhZ/zqKQPyJ8KyHvexgJbskZXm6ItnHbdyYJuT
         BvF5F6Ta/ZVD146EVnK2a0AQWc9TcmSbx6knlFht+n/10aFOgyRU7Tl9fWr/YFHjh4mR
         CjbI+Mkp9ScxQHrXN6bt/RxdSr7P9ttVjS3nJt2j9bKXRv25160NT3KJvBHT+Yt+v1tm
         OpxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829527; x=1797434327;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m0Nf9DuGMLt62aKSajDE/x2RzQ9G9GPlGGf0sW7udz0=;
        b=K0uqbH+d4K1pUft8eJxrRS6YZJ4nm4lb9SrUcLUXDQ6nnMtNkSmcJxFwW0dETwmvMo
         cxPa6uc3GTUOMCxXXytfIGKExEEzwwgJk0I5nVjz2WT8tVKj6211l8R5cpJWuSLyfm8C
         f+zXNrLWmCoa8juoVyUE5KIyXprqUuklX84Ctce5I6mR9tlbfnOPLqhKqVIaqWZ/4gAx
         T9Nb1p7elpf+AXwrr1zTCoi3984+CzXx+wsbkE93vnJGQs7EJHYLdSCq/1jP8tYT6KCg
         4DeAchfMh9RIPmSVJUz7BuMmqJpxgKvLrJWdbP2ZbdTsmpfED0/s9ngZYIDVHb0hZ8YA
         SdBg==
X-Gm-Message-State: AB4q+uG0tA/WwhVtiCOZre/lp8qHCtPcI/4j0YkZBEx+cPC2615sNlZQ
	+HvtZifjdRZXHfabtKsHqGHhQ/qjcogqkTVd/Nfc+ZBVqy6vtc+M5C6Tw8G/1t3puuKkf9lzDDC
	ww7x5hhV+9wyDouQdrUHrbQ7Q4YD0wFKz/KdvT0cC/1KXEIXfw4dpaHOSjQ0KEbx1
X-Gm-Gg: AZFdTZe/9Ar9J3CzUE+tODM7zZs4SJau9uxdbniwfWyGnaT+7V9w51bJyKqUF5QVlCO
	aiemRDHW2BJmgopJ7hFplt0EAsrS42sKz3hbr2DblMor3nPFSIk6TmoYJDrme2PhqZMBWskXCow
	o8RMV3LSwJ6e3lo8elytB4/0RUS0TKyRkLfDnDNE5MpkTR2yOTfPcg8MDgcUq0AJgDQXV1k/PcE
	YwIGVJvWEPx0yDPuliR1rvcVUyeo9iZ0loYjyMjdn2RYim53zbW/cUZmWvXXd2j0NMdtNsHOkfL
	ckZRlrxtjxCcxG+V9PneNgTPpVARBuhG9sr6MFEbtGN3jXHRtrs+i5SdvbWHFm9oVUODmIWff29
	QMmmjaSIH9KiV8ZAoOrLYMFO2sesCOfXjWAfGaCD8mHqCVy7ZVUWdPFAXahFnlbOLPz0KC2VzBG
	MU+gx5NbEJbe3sQ0rRFwKtu5/zW5yLoKHZd4n1GcG5GB6s/0mJUp07U+3b7IzFgUg=
X-Received: by 2002:a05:6102:a247:b0:7db:110f:d250 with SMTP id ada2fe7eead31-7db315bbbbamr2654329137.3.1796829526908;
        Wed, 09 Dec 2026 07:18:46 -0800 (PST)
X-Received: by 2002:a05:6102:a247:b0:7db:110f:d250 with SMTP id ada2fe7eead31-7db315bbbbamr2654321137.3.1796829526472;
        Wed, 09 Dec 2026 07:18:46 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm6906328f8f.59.2026.12.09.07.18.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:18:45 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:18:22 +0100
Subject: [PATCH libgpiod 12/38] tools: tests: add a test case for strict
 mode with offset as line name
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
Message-Id: <20261209-gpio-tools-fixes-v1-12-e2ffe46c3fc3@oss.qualcomm.com>
References: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
In-Reply-To: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1270;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=qTkI/RKQ0joHiMIADe9R61J/lKM3mNn9A9o9p2UhtRE=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGXE8drVmLc4sMCCz30r7q/ED+pDwELX1CT6jz
 7bMnH1aBCWJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlxPAAKCRAFnS7L/zaE
 w6uOD/9E3sM5Bp1j2V3Ecf3rtTwt35WFE2Y/t8bcjVhLA1TtYTuj9duKd3c3qAloggyd05ZGAqr
 naJJvZbn7kOJePO+tNpdQzGPZ7xDqG4YytDCACsW56Zqvno5Xkd42woYwjnGaNbIQC86BgT5bCo
 +v0g7i6YzTNbyQ/E8PdMhAcTTz0heu0kelzIKdytwisGVpO79s886+m1hFX4tqjpcsvLNCjK/Vt
 yXNawWNrWpiny1nKRn81LeZKzf3/2kVu67pqADE7ESjSvWfY4oFYMQIxrZvz2lpLodDVry6f4fj
 Zl5A0aOZNYxQTagwCyZljkXzlaGDpokLiNnh9HUejGlvdqmvWk/Y3G25+2inC/rSbToRTTTT/4A
 B4LHz2bC38jtJCEDD9ZEpgoxgK8OnDmzdLDgMFmugsywYJB826RYsxZZRbn7CzLDQJysdEuZCW/
 et0UAiiSPl9wP31ZjOkODgWuxlK3ZssDectFsCVQ2nNgvFKOroe+p0Se8szQPGlo11m83I9i4AJ
 U0S1erhbGrdYIha6QjZcojEx47isvgyd86QvgjNGgIEJEPbSjSxT8oWgGT1bunopBBxep9iDrhF
 2lBhwvHdCfDTx34I9fPjQGGEmW7cOJuds8GN3XaUJr0OdiTBiOIjqy+7K5W4OcB8bNGHRh59vch
 G0V7CxP4qa6k7aA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: C_GjbNZVn9n599OKVpwmMwQdATQnwLiy
X-Proofpoint-ORIG-GUID: C_GjbNZVn9n599OKVpwmMwQdATQnwLiy
X-Authority-Analysis: v=2.4 cv=W+etxhWk c=1 sm=1 tr=0 ts=6b197157 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=9oWGRx-XkZWJHYN_hhQA:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX6AXo4GUaABtU
 BnBnUn9W2tEFX4TF5rR6XIVGmsRbOEaylxqFFpscc6Jj5d8WSLvbDxxKqXX59KOSI862vY7CIK9
 7owKmsZTqt/+V+tjwbbdhQdkA6RT69I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX5N8IugUZyEEz
 zOQvvRjD0aGzCdMPe2wLcYTO83lK4y515tqpLuYoVtW4KJ+Jp1bO5yhtHVvprJvHs6QvEdpT8YO
 43jVbzrjkXdDEGUXt2PHbJo5xrDhv0aSipHMc/JYqrcNGP0futfo1uHro7Pax9o42LJ6/EUSqxI
 pBuhAeGy/ZnDw2hj4+ER2u9m22YE+OqCcuPpDviVFbQAYG+8HQI8ndSXjWN08vkHfDNsIIlAPZm
 f+l95PKnchAdeVMRVx521/HY4KD2dxgn6rCViQwb+cfN9cxEX7bXtAVW0rvvt1umzr+OtMvmjll
 /BaLQj2Z9GQ+bp4+zDm4gYBZyVIscVm6YN4Nsx2jn3DzBKuvZEd/DmVoK3kEuFsizpt5ei4gY45
 MKifavGQgMJe+4x1YR/Y/yZU8MOu6Y/xqXSpHNNReaMhujUYVWuTRFNPD0eYuZ72Wjb6GkBXe/J
 WrilHfzbEHazKch9noQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 adultscore=0 malwarescore=0 lowpriorityscore=0
 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

Check that gpioget --strict accepts an offset identifying a line whose
name is the same as the offset.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tools/gpio-tools-test.bash | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/tools/gpio-tools-test.bash b/tools/gpio-tools-test.bash
index 5aec2ad043cd038aa2fbf7bc3153a35b7514a739..49fb6d5df8560046d2712375e9aabf9c360f3558 100755
--- a/tools/gpio-tools-test.bash
+++ b/tools/gpio-tools-test.bash
@@ -792,6 +792,28 @@ test_gpioget_with_lines_strictly_by_name() {
 	status_is 0
 }
 
+test_gpioget_strict_with_offset_matching_own_name() {
+	gpiosim_chip sim0 num_lines=8 line_name=3:3
+
+	local sim0=${GPIOSIM_CHIP_NAME[sim0]}
+
+	gpiosim_set_pull sim0 3 pull-up
+
+	# offset whose line is named the same is not a duplicate
+	run_prog gpioget --strict --chip "$sim0" 3
+
+	output_is "\"3\"=active"
+	status_is 0
+
+	# but an offset matching the name of another line is
+	gpiosim_chip sim1 num_lines=8 line_name=3:5
+
+	run_prog gpioget --strict --chip "${GPIOSIM_CHIP_NAME[sim1]}" 5
+
+	output_regex_match ".*line '5' is not unique"
+	status_is 1
+}
+
 test_gpioget_with_no_arguments() {
 	run_prog gpioget
 

-- 
2.47.3

