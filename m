Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829569;
	b=uauzuPde4wFPVEDzCTBpcZOAUy0/EHN7xfckye1UEtBqWE8wi7SOnDr763BiHveptvfX
	 nAoD2oM4AJAlpHCy1gYV3IEzU9LS6FoLw2TINoI8R8fPWxcMoDCSgLlgrI4RyCg8VcQq5
	 tf1F35IDXyJ/vFISWt/fRgilThm4+0f01N04YG87ijUcghM6psbzYwfRbOJPwIPuGxc8Q
	 hrwkZVIHO2S/gzP+jYVkUjkqvciBcC4CP2FupudzBa0SeTgAQNxb2D2upPQiQHZt9jPah
	 4S2VhaBqKYYKZnyiYfFKXuE3At4QoXKOGtphdM2yuwDmjA6qlBq3FISWa8a0uzvvAzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829569;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+bSOvvJ4FMi5QP3xydakDyXjBfbhA+IXGAV+Mtpl9zM=;
	b=qtPFnbCO9oYDJyAAZzOpXQtKepItrb7Vtp5CnXn05xY+fPOWAX/gwUtCbwZ2BoNAgAwz
	 vh4vpLZDXC4/y416bDG7JvObeXugGknXMMZQMODoGzxY+gNkBQDBwUr+2aAlyweMlR8EZ
	 7AwYMojO3LnKyeFqLEBNl+Z3YQnNZlByUrUmuDQt/q8SEVQUvZ99d0Gj1gb6x6xis5nDH
	 kGBluMQH8mFEvPHtwyJp0HucXGQibBMjtj8u3DwRcVh5raDgnt+j2gBXkyrHjALsvNHMV
	 pu23qNbrncah7+eMy4wshFXGrBwHayYmHPzgjaSTjElce2P+lHch4eghHjHqVf6OTNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PVKCT2Hs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=avUnKZ6R;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40440606A336
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 15:19:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40440606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PVKCT2Hs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=avUnKZ6R
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9BEpwx1063623
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 15:19:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+bSOvvJ4FMi5QP3xydakDyXjBfbhA+IXGAV+Mtpl9zM=; b=PVKCT2Hsx3gHwGJC
	y8KICqOdeiSoGaTr2L6AiyU2E/54mhF3AknSl+ot9mYiM1SphZBLjfMuLd56fUjb
	yEU8KHcTn84FWHnZ1e6ING5+y/u+aVCFLSPvslaMmkP1Xk9AHmrDPgqjjX38glS5
	CXfE9FBu+DXMQbYDG+psa2ffa4QmxbFRmmyxHyvTV3L7CiNpYtnKuDEVRbDC9s2H
	OcJ2Gp0xmEpNOEvjboE4HiTQfscoWjCWRY6uv+8ma3Y5elfainMKBoDv19okyjYR
	M7qCTbexp13TvkM6+cHnZM3LJpQhloEFvImkuG8LYpbgXNR5VnfiYtF8HJ8y5k5B
	HeJ/Dw==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqs436-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 15:19:28 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f02305c383so221311e0c.2
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 07:19:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796829568; x=1797434368; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+bSOvvJ4FMi5QP3xydakDyXjBfbhA+IXGAV+Mtpl9zM=;
        b=avUnKZ6R12mgzyKR5HxvVpM3Uwo6yCvQeqkPBUjqTMoYtToo0zuFl6OFazn3y+HLSq
         ypcVM+E/UQWaNePbxxS/6u48YJExZFofnWYri3ZyRUCkA5ztC/MgTBhDxmCEb8bngCWX
         edPsj2vXHhbBVMceSke7nCRpT7dFhj7M+7RkJiHqGu30V1IzGBf/SqfY8qlp7X2+h+Kc
         GBVnhjWX4EiDkEiphYQQZEW3nXnWTcBH5VqwLLcU4q2C6L6l4ErtYrC3P47GHfBYFLYv
         Y3g+4HNslVB5189+rarkXH5wU7cMR/dOZKU8oF1az6DPsl987lC4x2SeHanBbdCSbEr5
         ovnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829568; x=1797434368;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+bSOvvJ4FMi5QP3xydakDyXjBfbhA+IXGAV+Mtpl9zM=;
        b=HmfqtCHZqtONnUdwmet21yWeoOp73RY1RElNG3qtItVlbjHoSq8FGcx3fWZVCDl1h3
         C9X9pp9p0v6jYRO+2sNuptGtH4zVCtwCb4V6cX10t5DJ0t4ThDtkzKJmc2Qg31OBj9jv
         odeiDD5QUFjvDUGiP1ldx7s9CIP1SykIGUXAGxu5CBdAulqboPncbmZmeXmd8Mq7rle7
         1Fiwqwt2GnADdI3GaVvQ4K1DVrfEtgzcm8asHLFxT/C8NnBLeK5hNcyR2oNG2xF/c0b9
         EDzv7oEFgkau7sxb+OndKvo/mH1oB7E9r2sFJJIwD54uYXbRIGnRO7vWbjdJceU2yVuu
         4O5g==
X-Gm-Message-State: AB4q+uGUS3vVxucwWrsq2hSh/PYBj8vx+OBLO3aFr3UAtX0EWVmH2t8y
	T9H1Mu249Y8UBvOGh/fwbYSlI3XmDBTv2sOQ6V/DZU81KWySGDx4z1/3YFKS2TK68gPZYo9G3ML
	cSfpVS0oLpX8I3o5pKVdeUXMKR1rvK4mdeXjIeqIudl8VxUjYo48Oq4DjRKrFmmky
X-Gm-Gg: AZFdTZdVr5V2zkfiR/xWyLgzfqFCvN9AyXnRZKtbquNoZpnAZKsoT5j/mXukbCO4ySZ
	NXK6/eNsYcDZzToKe+quBmRNMg9Qi8ZvYA5ex3VUoBGcLk2DvUZV/O128S9mgWh8juSUdowJTdJ
	NtDQVRzpNJCJyP0BgNE5bmlwNEhXAEiS+AdhFKwdqlPx0eHRB3CQjTAQ+AZnsbP9ehuzvVxqqhF
	Z6ZYJ7eEcrybM3IfhhDJtz+LO8NGLcIV2sVwX8yo834BTQcmpMRMSfnjUYQwkBcpgG6ZwVOeAn9
	1AX1oUdFabYb0k6uQK/9A5URfMj5aUa4QSXLG09QJWn4vrFr3fiinKcTCIiI6WW4Y6G1WYnKph3
	Ga/m6uIYbfmSq7kU0ukx/qb5QWNuLQjKww+ukeuMO5kUz5nTOqEmRNwyUHhooKTokyzGU6oE/N4
	rJPDA3ONmgzJID3drHSalgOF6+z8shD9zNK9J7LGGKFImcv+UqFwgCdZVV8YnlY+U=
X-Received: by 2002:a05:6122:1b10:b0:5ec:d751:a18e with SMTP id 71dfb90a1353d-5f053353b2bmr979030e0c.19.1796829567579;
        Wed, 09 Dec 2026 07:19:27 -0800 (PST)
X-Received: by 2002:a05:6122:1b10:b0:5ec:d751:a18e with SMTP id 71dfb90a1353d-5f053353b2bmr978962e0c.19.1796829567115;
        Wed, 09 Dec 2026 07:19:27 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a6188edsm6906328f8f.59.2026.12.09.07.19.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:19:26 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:18:45 +0100
Subject: [PATCH libgpiod 35/38] tools: drop the comma before 'and' in
 banners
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
Message-Id: <20261209-gpio-tools-fixes-v1-35-e2ffe46c3fc3@oss.qualcomm.com>
References: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
In-Reply-To: <20261209-gpio-tools-fixes-v1-0-e2ffe46c3fc3@oss.qualcomm.com>
To: Linus Walleij <linus.walleij@linaro.org>,
        Kent Gibson <warthog618@gmail.com>, Vincent Fazio <vfazio@xes-inc.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: linux-gpio@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3061;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=6zAAH2taqx5Rc1ehS2Y6/AUhM2IdpIXr7Cxh5+OfRSs=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGXE/qNqgc5bVQqXFA0BAWlJHb2RBsbUX6X4wA
 o/prCEfNHOJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlxPwAKCRAFnS7L/zaE
 wwV+EACAFR2ky4bgpRhUvm4TmMq5VFwOonTEYNvfYc1rUeVLdLKtNN06I57Rapr+x2hqjjpJciS
 bIROXW6qS37Kl6KNY5CGiaF5BWcCxDLd0OYO8TuvMIhhHS3/x92mfuP2P6Yq26M6evdawvC6pFr
 Kn1fEyfq2RLjEWlABi0ng6t8jevEWk7N07QlS92Nlm7nIxvZckk8fsOHDNRzuedCcdTwB4qsANE
 RhRcj4PLO4pzMbWNZkJFgEdEdC61WumfxKayiIlQtwjBANoBPVLs70sM1NqY8TlarZLxErSkjoA
 SZISj0JBOfPkFWn4+xxqcmsGYo7jLbslw+8MihJT/8Rwt1cplYdmlUGbe9RFDfSKcHuJnnYzCW3
 iM4vqm9ThOmtj7B61yoQlw60kkWZB0bmLjeVTuRdOYR/xvPT63ow1bF5UNGoKdGybwxJAtPyyoR
 WkJzQp2GjiCX+5Z9pR1oAGRPlRAAE+vu44DGM+PMa8en9u4mFxZFXBlxvF9FEL0B/eAcZCr6vHF
 Owu3NHmNhrQ0Wv3GLxkWRtGTVPtpRP7pVV/0V9TYy4gmudPjuT0EHgj7D9mLo9B55beAXGactwI
 N17as7nvMwEL1hv8BkNoMkaHB8lEM7OFslVxhBPhNAFR4KjN94kHOFDPkRAQMNCu4W0BroBTeCN
 2quDVV6w6Urk/AA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b197180 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=OXEX5yX0Ci14es9JfPAA:9 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX6o13YJbH7am2
 E3JPtnNjQIdxCrHpTtTJcxM5hSyD5VEcPaqhD66ANcNIq0O6yaEaGXR8S8gnvaB4mGjHI/vg0pI
 WJpDiBfTUGBrxNJNtA9dwWPrbxjCXdE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX8XWyz1bwr9Xs
 UtB8sf6p22yDTkVHXO8TGjfS3kACyOKCtDrC8muL6GIBrfrpVI9zI5HTv7gqDkF6qxv73mQJOlk
 NdA7ybWzJfMvbIHUE0/Qj+CQK4up3cv73ZFDDBTAIfsEXDDAjkQwy3dChH4uyfc8j2gH1QJNht/
 hlCe4rmfyuKpdeoJ+lObdFwDd1+1ayGuJj2CfBkwVhCURIKc2PRI5BHrf3QVCcKsJf/VTRqLctW
 igWp/Ja+d+w0EqVwtzFIxn63FDwqYdVpLVofV3oahu7eGlJamnif2uYwlnJZjMuqEc0OzRnzoYo
 j3nP9MqpKxpFhrvylky8mj7tB4U59CSRQjb5puqpfANiQebG2+DiN08kP2Ixhan7myFdnC+Y1Xg
 oj9juE1xsCb3q6SE+AZqCfne3if+fiKdjxs/ZwMuOYAFAU5TPkiLsIjwr6LoMv5g8T4LFbT7Lqm
 Lv5T9KdXGLCZEKmZekg==
X-Proofpoint-ORIG-GUID: 7C6FtKuyCOvX1BOIKI5LOAcKZctlXBiA
X-Proofpoint-GUID: 7C6FtKuyCOvX1BOIKI5LOAcKZctlXBiA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090057

With --banner, gpioset, gpiomon and gpionotify list the lines they
operate on, but put a comma after every line but the last one, so the
comma ends up before 'and' too. With two lines this reads oddly:

  Setting lines 'foo', and 'bar'...

Only separate the lines before the last one with commas:

  Setting lines 'foo' and 'bar'...
  Setting lines 'foo', 'bar' and 'baz'...

Update the banner expected by the gpioset chip removal test case
accordingly.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 tools/gpio-tools-test.bash | 2 +-
 tools/gpiomon.c            | 4 ++--
 tools/gpionotify.c         | 4 ++--
 tools/gpioset.c            | 4 ++--
 4 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/tools/gpio-tools-test.bash b/tools/gpio-tools-test.bash
index d41a9d6ae8f624d955ec92be669fec3f11466834..df488bf2d416e1e98b149c56052152244faa122c 100755
--- a/tools/gpio-tools-test.bash
+++ b/tools/gpio-tools-test.bash
@@ -1654,7 +1654,7 @@ test_gpioset_chip_removed() {
 
 	# removing any of the chips, not only the first one, must be noticed
 	dut_run gpioset --banner foo=1 bar=1
-	dut_regex_match "Setting lines 'foo', and 'bar'..."
+	dut_regex_match "Setting lines 'foo' and 'bar'..."
 
 	gpiosim_check_value sim0 1 1
 	gpiosim_check_value sim1 3 1
diff --git a/tools/gpiomon.c b/tools/gpiomon.c
index e523d92a51a72f5d15f5a5ae983b9a31bbf29f5d..d66852cab0a551817143bfdd6cb854c8e972aa24 100644
--- a/tools/gpiomon.c
+++ b/tools/gpiomon.c
@@ -239,9 +239,9 @@ static void print_banner(int num_lines, char **lines)
 		printf("Monitoring lines ");
 
 		for (i = 0; i < num_lines - 1; i++)
-			printf("'%s', ", lines[i]);
+			printf(i ? ", '%s'" : "'%s'", lines[i]);
 
-		printf("and '%s'...\n", lines[i]);
+		printf(" and '%s'...\n", lines[i]);
 	} else {
 		printf("Monitoring line '%s'...\n", lines[0]);
 	}
diff --git a/tools/gpionotify.c b/tools/gpionotify.c
index 351e8238fba904534ddebfe38e48cb910fe50575..3b1424a69f80bdbd06e2aa4f457b94b7e08f66bb 100644
--- a/tools/gpionotify.c
+++ b/tools/gpionotify.c
@@ -174,9 +174,9 @@ static void print_banner(int num_lines, char **lines)
 		printf("Watching lines ");
 
 		for (i = 0; i < num_lines - 1; i++)
-			printf("'%s', ", lines[i]);
+			printf(i ? ", '%s'" : "'%s'", lines[i]);
 
-		printf("and '%s'...\n", lines[i]);
+		printf(" and '%s'...\n", lines[i]);
 	} else {
 		printf("Watching line '%s'...\n", lines[0]);
 	}
diff --git a/tools/gpioset.c b/tools/gpioset.c
index b9dd17a4964964e44ea24e792d7c1834fc5495f9..8c7d127da950503260144802c920678984c7ffa6 100644
--- a/tools/gpioset.c
+++ b/tools/gpioset.c
@@ -240,9 +240,9 @@ static void print_banner(int num_lines, char **lines)
 		printf("Setting lines ");
 
 		for (i = 0; i < num_lines - 1; i++)
-			printf("'%s', ", lines[i]);
+			printf(i ? ", '%s'" : "'%s'", lines[i]);
 
-		printf("and '%s'...\n", lines[i]);
+		printf(" and '%s'...\n", lines[i]);
 	} else {
 		printf("Setting line '%s'...\n", lines[0]);
 	}

-- 
2.47.3

