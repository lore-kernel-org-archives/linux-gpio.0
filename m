Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826198;
	b=k+7fC1VSqKTHllvOERAPfgrgplJmnZjvyF1VJhJz0lH6WMWl/LHnfWsffb9iN9JuS7Gr
	 niUvPt5ZRTsvMv+3rxTsCL5t5TB5Cu/v0NTT6RVVKZJUxRLEm3+P2ubJ9diIF+0thY6yV
	 RIcV9I/kuTUwQEiLsZDMTsh2sZfYDk8pX/MqtX9nh7U9uy2Z+XLSjTlOKYOPiOAPJH5+7
	 NRbDTe0uvkPrp0rtr/N6DbLtvkt/mLtWAwxUUx2VEZ9lP4/ekahpzu5byjJTrfvyTzq6D
	 EdYEFQhlVuHJvPynPeJSOcxK45hWb3YYGZzfkgqHAGGRR7v79miM+tPVc9tkpdB4/Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826198;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rVEEwELi+7HDqG8CG+jebuAbgCyL+bxYAzGWgbjLvOs=;
	b=LSRI3FyIi7z5SMpSKTeEfBT2J9+AAyNSuSP8faGf/xRzU96l8QJ3I2DnapWXiVR8fx/W
	 k09qPdGDBAWmf0xWTndhn0XTYuyh9Fijk6g0SNu4BQ1E0uPfzNbFXsZQpGUwlWN3FD2fA
	 TfT0ntrY7FFUtgeu2PVM+pHHYU4kMt0D42Flcq57u6wVhoUa5Gw9EygZNRqztxXDReW2X
	 t3wPNPhIZwkoI53soPnVRcQIWQTSZzAE0dIg1gdcsNFCPG3DaWSfG7ubm7eAI9AvvhQK4
	 yVDkpwNM2WnlNr3+8IROHWj32UGakHh0+0eUbVIb6+rkNK5f4/xpoA6k/DDW2RAzQnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EaciUk4w;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cfaGxCrZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BAF9606A31D
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 14:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BAF9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EaciUk4w;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cfaGxCrZ
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASRor3665739
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 14:23:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rVEEwELi+7HDqG8CG+jebuAbgCyL+bxYAzGWgbjLvOs=; b=EaciUk4w/cirRjL8
	pjAftcQmCd0RQINRlO1+LOoR4IJZJEQi0SXwwi0kKrrQ9DQATK8nJM1Njdbv5n2a
	0ja8vFzMCe6MDlXNEYWVHFYLXjPJXmdfaqo1LAKU9iVhYX9rHRr6qPXtTGyuWmpU
	siYuc+WrsRTcMlLiSelZ7UTdmpnFakfkkHO5rQshXk+MSVy3h3S17LA3Q3cVmT0M
	xUonvaCvvrIb/RwG1aH5Us7lmFJl2/K6OvLY+eacgby/mUuG1w/YW65lBGcR3VXX
	zaoeH9OUIgmvirNuaPMqzqv634RXx4qn+hl5RnJE95UU3CRKYIAYERSwr/l3J48w
	2yTIfg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9ab0tt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 14:23:17 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5363b06bcb2so20025161cf.2
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 06:23:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826197; x=1797430997; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rVEEwELi+7HDqG8CG+jebuAbgCyL+bxYAzGWgbjLvOs=;
        b=cfaGxCrZy0xIfpJ+j/atQ3TwfWgtw5r92B4+XnNgJrhQOuor9BRAlBt6Wlnwq3+4s6
         OZ/iH9s9rs0kpu49EvXPnOQTjy9aqRH16B5p7wIFCsSvTUh9jgo1leguwIWYvJ/andTI
         yaqgxdirDhNxdA3TAU1SXhQ6I5TyR7rMgNfCB1+rOJzaB22C81oIVLZawveu3JTu5ESo
         BbOS5nfZPyNdBgErj5V0fjDdWEsZ+p46+XQIcrmjCpWeQlakgsMybh5JIxrohawN3YZw
         HITkXdkBfXTFNApW/Y9i5aYZIE+3PW9aQnV6/wiy3qvsakllTarReQnSxN6g/JeppGMt
         TT1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826197; x=1797430997;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rVEEwELi+7HDqG8CG+jebuAbgCyL+bxYAzGWgbjLvOs=;
        b=1tUD4b5XBaJRpT41oi329s0ih5svYJhf1JgkEbE6XeH4SJ1vfT9NfvqxGs/xvfFd5f
         Tv9XOJN0/RJjUIsKdNbmsCHy4U2YVZu8vajW9LMJpG5BiLEKpM+wCu8S5M0nHMoK9Qyi
         1npvggS9ii/NUXzk4G0dUSzWDdMd6qmZHs2ZT06dPq25itElfi8BVtt0KnJRbE9V843U
         9CtKGs1A7zdYqm/e1Wn5Jprkn9OSIv77nGwQgBW68xfvV+2PKv+SyyEq8Sh27CA23+ED
         U3KD3mZB6oTwKEmwvF/wHLj0Zr60oKz5C8fotZrKBo65yJOgprf+0kESY122nKN/RjZL
         hqgA==
X-Forwarded-Encrypted: i=1; AL+hErFTVu85NnWx0udO/B+VS908hJ3yXzMCeZaTBisaRQSSfSB2q3NZA8SMbCIlRnT2Oh29C7i960lNkwxa@vger.kernel.org
X-Gm-Message-State: AB4q+uGzxOm4TrX7u+hVtzV2GGIrPuLB8PdWd4akZ4A3UzZHvRV2wVZ8
	/t8AqheqBI2avfirsybpnv5lB2KC1/fbnvoZ/XG5e102MqxFKs6pJ/V5RocTE8P37SKtDH8qXb/
	+6Z0Qs5aJDa8Tv0m1og8McUnvk0+EEX3p26yTgw+0FwrNrCvSzHZACHqbmHRJVzcC
X-Gm-Gg: AZFdTZdWYZvWgI0uvxoSCK8X+QdjKe55CRQKIeI6Eeq57mT0ltuvqHZ7H1FjU5WeEiP
	Hy2zBeo1db+B2kG/aHOp1SGIumnKgO24EmvqTzW0/DMv+G+2fwjGX9sSoLvGqHAn1m0xJANGXd2
	JrHfDkYS4FEMPxDLR/aNlIkFvaINutZiE9v2tamgGhR9nValXHsv2vHV1kWNh3Y+BK/huU9glUa
	bowhbOcQb3L3E9PXMzvxYsGuBcJj6criUjRy5wQh0ye89b6NEz3ni371geYcUuTzk91aqLymIVW
	KHhIcZ5Zq6ASw/G3wOcULkBN1ac4yCjEytCpLaI8E1ZyFp74FAwnhP7kLJCalXnChqMKec0f9BH
	mV4BpfzfpGWoiJ+qPuuW6qOc6SbfFRP3z+FmrVOwpc9xEw3PMZOt/N86JSpUCZS/8EbnESK3CZj
	aKP5Pk28TH8dmz13xNxNZLolDE3YQKaRjMfFAoehzC0xnXkimjTseUXEs7RSgajQ==
X-Received: by 2002:a05:622a:e4db:10b0:545:de78:a6f0 with SMTP id d75a77b69052e-55e7da31b14mr28350301cf.41.1796826196626;
        Wed, 09 Dec 2026 06:23:16 -0800 (PST)
X-Received: by 2002:a05:622a:e4db:10b0:545:de78:a6f0 with SMTP id d75a77b69052e-55e7da31b14mr28349861cf.41.1796826196052;
        Wed, 09 Dec 2026 06:23:16 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d10704sm38011635e9.15.2026.12.09.06.23.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:23:15 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Hiroki Nakajima <3na7nanana@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] gpio: cadence: Restore irqsave locking for the generic chip lock
Date: Wed,  9 Dec 2026 15:23:13 +0100
Message-ID: <179682619041.61952.5588772937108892219.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206032608.4004905-1-3na7nanana@gmail.com>
References: <20261206032608.4004905-1-3na7nanana@gmail.com>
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
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b196455 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=S4TM6jS7IteZwYuezM0A:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: Bm5ePcZdrzlhKYk025Mx9a-aPVHOm2nj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfX8VDU5NHicqcV
 IV52y7xuGWbc0b86vIQkYfPM7WGaVCBO22GkWOgHmJFs9zvyL5zlA+iMPflPqosPdWMtPk5fJpp
 TgiEZz7jKGJy3lDh5HsJ/b6rWfQUatJpGdAgqVflGSVOiYeGjhToK9tcKbq0JwuQEew5zA490io
 sMCDiHfNMzmAl8YCVlTgngRpDhX5wz6IViMZCp7DuF701LI89Z12E2u+AviuFcYuqH0o91Jd1Xn
 7+6s9K86rrN38wXk+a4BGgKqRb3CxL9DWgwQ/CZwamAHNht3Izv+oUPEWyoOswRadjK3e3aXdw9
 AZDTOEV48qV+ECBhvu10AYF8azs9xs79XeVkvEedISl6mNi68GYDhhHIIDDGa5Clh2dzant2hfR
 lUhUUkj7LA0XUJDhb5lWO1TDRDT/UDnb2Dse3hO+p/pWEQH7QtE1WKAtIol9fYIiHQm86oLzKfd
 +Lelkbx/tk0GnBqaXGA==
X-Proofpoint-GUID: Bm5ePcZdrzlhKYk025Mx9a-aPVHOm2nj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NCBTYWx0ZWRfXwv05j4nlZ1PZ
 5/ILZMkL473Lc9Hniohhwf1I0VIsdfW12Ju3t6sHO5w1URmxoJyBM1IcLg3qcRNPpI6I0eUeEZy
 C4fyjU78B3OwmTWfWyMPu12RspTD/24=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090054


On Sun, 06 Dec 2026 12:26:08 +0900, Hiroki Nakajima wrote:
> Commit 76045e90400b ("gpio: cadence: use lock guards") replaced
> raw_spin_lock_irqsave() with guard(raw_spinlock), and commit
> 47ecff3839ca ("gpio: cadence: use new generic GPIO chip API") carried
> this over as guard(gpio_generic_lock). The plain guard leaves local
> interrupts unchanged while cdns_gpio_request() and cdns_gpio_free()
> hold the generic GPIO chip lock.
> 
> [...]

Applied, thanks!

[1/1] gpio: cadence: Restore irqsave locking for the generic chip lock
      https://git.kernel.org/brgl/c/e78236a3cada1e34587aa9bc6e31130b91827ef5

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
