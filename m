Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329421;
	b=gpQOGNbqfrPyw4SrbdlAMSGXKlLai4/K4Eb4Q5DUagWaY/LrHNe7ugVWI4RAVDPYx/ur
	 QDzagsya4qsntFgL2BDduZ9UVqrIG7SvfkxKE6prv5cwFJcS+GbjIQx48nY+34BfCh2Uy
	 IC+6bo+NkYXRzr4BX3vpP3mnSNgr2cN67rLzfHn4cjKWFxEKMuHYvvK3pV3ZXhEEImigF
	 ygtwEIe50NfRL79RSSKfMAVaWyTN/h4Ueiff8CkoiGL/seRL71Wd2jMcku6IJLfMFpEjd
	 ncW0qHsv+qtoayktCQExVM+Z8TcMNu3LhZQc4CWkHK/Aybbi3OjlUfEnuc/lcaf+Uug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329421;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1SrLz91EH0j7j7fRL/avOFe64maTUYXQFmLxERCDGok=;
	b=Pc6hkagUGWfEeeBVpOhTQ6UqqMaoOvRAlKzFL5mykecVACp/YmJnSEKOWM4gCI2nqsZF
	 H60yqz6zIcGBJKP0QwbxASJjWHm7QZbYnnls+aLVJzyDMQCsjIuLlpo+uxA8ZnVFQs0Rp
	 xggQDjcnED/9HQUY8urvrAA4XUdVeK/cSNI+S4g4ZV5LO1dE5w9wakK2UAFbX3zUIL+B7
	 kfOHQJJdsZVZ572JIZNKwRQGE50peMFrIOA71nVwf2gTfxDxcGEyCRh+z7HvNx0t1Lr9s
	 fca4JTd/fMiM3EACAsAb09se3GO3+WLaeOmgwFoMqq6G9mq5sB+fbhR/R3iIqTbUHKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GzTyqrVF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dMCuvxPw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FAF4606A31D
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 10:10:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FAF4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GzTyqrVF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dMCuvxPw
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9KfNj2763084
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 10:10:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1SrLz91EH0j7j7fRL/avOFe64maTUYXQFmLxERCDGok=; b=GzTyqrVFf8dJzZHF
	GnHC5vTozJTjO+SJI0us1cnrHTxsvl14bqgLgdwISbq4QslmzkKR14B5fmZiPKaa
	2Aak8xS2WG9cTzGfw/OXEAfvyXA/esrWjAy2ZYqbQdBoVI1m22VfpPyK4Xp51/f3
	8l/mo+scdgKm4HbT3xen2qz4T0ffVMp4ble1qAitkg9n/053E44Kp/csHw/W6nhG
	UEm5/iESK4wL3fklWVUwWyZ00o4//Kg/IChmSjyhauph8oDd+218AQwDbjeM+gXi
	PZtE6LdrORJ1q5LmDjKNmyypnnfXv1INU3gLU4Iiy4b/xxOuquauVg8BbFwEMMA9
	e3Fqmg==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5saqq8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 10:10:20 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921db6a9009so8683666d6.3
        for <linux-gpio@vger.kernel.org>; Tue, 15 Dec 2026 02:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797329419; x=1797934219; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1SrLz91EH0j7j7fRL/avOFe64maTUYXQFmLxERCDGok=;
        b=dMCuvxPwR6ngU2IJsVwSUvjxgVxqGMs7iMbz0deHCvRDn131INMPOlOjDsXGVkfko4
         rus48/Sz68jCqtF4mTXNQaTOjeYKFEqUnCitLTdugTpJZkfjZ8vc92hDNQRFP6a0mMR5
         rXdEyJjpI5SPWkQHMWSSSPi9Cuu7gZtYuGRyF9n/3p1IQpPZnSmFsZGhfXW7PuXDu8vU
         A0BRY3CJjpOlf7QbPAPK3P+DlDwrzCtPB/k92S/pFgDqWLQgBhYO0PDRdOy8lGhAZRya
         prTnI1rRH6zml0nWI3trNoSrZP6qNz1+f3qFPLblaoJG6ZeVuTlzqX/rv3yUGBuImfYS
         KAKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329419; x=1797934219;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1SrLz91EH0j7j7fRL/avOFe64maTUYXQFmLxERCDGok=;
        b=wmcAEc8jWWcp2tKMBEPKVR5GdpklHC24Z3xXiBS0eEWAddbyYf9Yv7zYaZBVDAmVSr
         Lk7kL/PR1ENrl1NtIiQcbjSc36ArOreCMki6FSg6ZHLqKBmTXR3J6ko4KOgQLKDBgsU+
         nTrKilKiTk/FKBGtw+6/5v+ebbt9C/M0iGN4yb91fw1hcMh1b/ULkf4ldJ2YtiAr+9E5
         P1YydHsN8xLHcTLrq6q+KssQZsm0X82T0b5yRrM2JuaHrssYpu8+crDAUcUnQlY22mBA
         gyIZ9Gx+6nuoICjBU1LffOfl9mFvPDNve8Mu2op+5dD2K5CLtr6Q3LWsH94sUG1zb1C3
         gcxQ==
X-Forwarded-Encrypted: i=1; AL+hErFIGZu4StyQ5RPTB2eOdhefqljT6tLnOtmoV0QFSRIFx2YtX3DboItfoc+jDej863+mDYb9J6Bk06mz@vger.kernel.org
X-Gm-Message-State: APuU4Z+IC0IlfhBc5wKY1q93jhvQjaUSmRyuQVkINbU+AD/os4QiJ/LF
	gajc+e0DFvobRxLDYo0A0VB3UxQ4ZsTXfpvyXzviSnYzGiJ8HGIhJhdd0TGLzlCGU58St1vCDxy
	3TT9x8vGUTckzdnqERb/2xYh9z814/puxidDTbJV1CAJRZRJOg7Gw858+ZFLh44l2
X-Gm-Gg: AZFdTZdU56ZCv99G0iFVBixLP/j1rY9TqcGcdLzcxYUcbFC09zYPYi8G3+CunS1HurH
	8HgJI2Y6VJ2hl1ypcLjQDHUwkcjWqF5JfM62QcP5MeLaBmqTG8oAQpCWIKiR+/UCkNS+YXMRulh
	0k14Ns/oPEKDVUaJlM+WmZv+plADIItxLJ5X+7ImzodsdGYWv64QhP7B8hVhKlZ8/AJN6cD4PvN
	SXMqxaLb/8Q8gGQCfJK5rPS6LxCNmn2eOMOYN/R6fFAlAvN/dfaxTiJpZpZgFujYI87Hvm2Tz79
	TK4j75dUxewxogR5d1CKcZs4PAWpcHEG4HKCoCA/UE2e2CB0t2oVRJ64bzO0ZKfFdWB6zso+lM+
	XUXVKg8P27LVDbSyzzir6CROlCBt+/I3maKHJ+QtrqkuZtju2dIAqp0ZM6y2/JSNHNrLBp2cXQl
	S+nJEJExQs2WFGiAVNA5Mz5jsThqjGB4ODCuJKw1dG+FjptUwP+rdYAYgBCAMMv5yP2noenSvv
X-Received: by 2002:a05:622a:551:b0:55f:47c7:67d4 with SMTP id d75a77b69052e-5602fbe74a0mr38099871cf.11.1797329419473;
        Tue, 15 Dec 2026 02:10:19 -0800 (PST)
X-Received: by 2002:a05:622a:551:b0:55f:47c7:67d4 with SMTP id d75a77b69052e-5602fbe74a0mr38099481cf.11.1797329418945;
        Tue, 15 Dec 2026 02:10:18 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edc687bsm2367138f8f.33.2026.12.15.02.10.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:10:18 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: linusw@kernel.org, brgl@kernel.org, gregd72002@gmail.com,
        linux-gpio@vger.kernel.org, Aleksander Jan Bajkowski <olek2@wp.pl>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: Re: [PATCH] gpio: stp-xway: replace unsigned with unsigned int
Date: Tue, 15 Dec 2026 11:10:16 +0100
Message-ID: <179732941429.29149.6699570614368137440.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213223709.2025129-1-olek2@wp.pl>
References: <20261213223709.2025129-1-olek2@wp.pl>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfXyxobqEhbBXk7
 nuLDyRazOZRoOks1oaSND5ax4nkLnUsug8MVw+047ZHudh67WdASY7K2HSzIIX2OKv3sS2Ca80o
 3Hf6kFAH+TuWQUlpLU2DWiBAKqlcT70=
X-Proofpoint-GUID: 1DLpqI-BxzA4fbnq8eCMWQVVxKilxc1V
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b21120c cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=6PXl_tdMh2J-uZoDwiQA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: 1DLpqI-BxzA4fbnq8eCMWQVVxKilxc1V
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MCBTYWx0ZWRfX2XepbKkgckeC
 JtN/ST5NkkXGkE/vtFHjsgoo+jSxCckc/WdGf/RI5yJuwv+6QAI7/JwVx7Hh+Ptr4EvCJuW6/P+
 Sn1Y+UbioIK2QHfHsy5rQ3SvH+/Z4rboon/QV15917f5yDsd9/IXBcv2I4fnPHac2q19lyFs+eo
 uywe0bNqjbp+PkHyQ0WiOgDVa8OJ+EAIKhS6sq+SaCTZcY9pSw+rAQkEDFCQbhin0GsKRaR0GXl
 Os2fapG8OaTXgfY//qN7tq7l7ZnVuOVH6j1Ndu2SVbew5jF/6BrvQorWva2x83DQJ6ovSSNE1Yy
 oqyBWpcGlM8oqdHh2Cca63VQ8UphvEUop6izzSfQC8c7TV0uh3oKyBhBtPArPG+RyreSgDLo40C
 X7xn8Eil7qTgOCc8B5WlzqUVAbtefstb8973a/P3+F6QK0isFA9FjYCdZdpkSAzXISZ4aa/VpDl
 ZrThMxc++9xArmnu0XQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150040


On Sun, 13 Dec 2026 23:37:00 +0100, Aleksander Jan Bajkowski wrote:
> Fixes following checkpatch warnings:
> WARNING: Prefer 'unsigned int' to bare use of 'unsigned'
> +static int xway_stp_dir_out(struct gpio_chip *gc, unsigned gpio, int val)
> 
> WARNING: Prefer 'unsigned int' to bare use of 'unsigned'
> +static int xway_stp_request(struct gpio_chip *gc, unsigned gpio)
> 
> [...]

Applied, thanks!

[1/1] gpio: stp-xway: replace unsigned with unsigned int
      https://git.kernel.org/brgl/c/21b4c11ad5e5146016f66fd63bebad7f20080509

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
