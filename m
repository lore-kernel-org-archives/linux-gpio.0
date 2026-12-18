Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595443;
	b=S5+ec5LBK7LrFuDxr740fc/gHadql0AH9OxmOdblqSQYOypdraWnwsU2GRyFs4CPv8wP
	 fGAaz2gdmwCjesXCbD8JFRcqtqyrMKyjhFEr4BkQbtvmM0eX2rjWhAycq8FPR4Q1gBpCr
	 cN44TBENLGfa8bArf6IUxJAfmcqZoYlx3wxaq+syJ+RbP0gIV0AimP5IiTG6p0pL6d5fj
	 qJj9Mnmo7JNOHReN2e0IU+Or5oWmwmkZpZ7aPsalbmnVYebM8fowVSpeSfsQ6ADmtGVQH
	 KU2nq0zNY9PqazkBXGyp6+5Ctu3H6NdmOwa/q/3uxtdYRIw5cRoufCZMZkCJv+DE8Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595443;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JeU9p7esfB9u5yNJ4LQMFzBNVOvVLzwNtKoyBHzOj24=;
	b=wfifrT1GSbGQidinPopZ2/dErTxhR1B+Tt7c0FTupkuX6bNLKIyT/qHCtrX0lGfK4A1R
	 YKanbe8zy+88BXAuA+VnrXWy6KOlIJMP+wIj+COSc/GR8ZtUaNpMjljXLVuBfVIRRpfxo
	 O8QeWZgH9qxcTZ+563A31g2OyvGBjx2d7l7goOEima2TvpPo9pU4FruOEFehKdjyrqwFX
	 2VhCKgQUiwT+Wf8jAmqoWFRXdurdysOfrtbgfJO9d3A6PBWPt9pC25/SgcJaCw9b1RcLa
	 BHhrgCUOE0qiNxYhSO7xqH+NxpRYyjX5CM8YxXD9jQRDncJsDUqgCwBmWAvlpPqm7ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ngvznobm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XnOo18Ab;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0EC6606A32E
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 12:04:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0EC6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ngvznobm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XnOo18Ab
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg6dP173565
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 12:04:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JeU9p7esfB9u5yNJ4LQMFzBNVOvVLzwNtKoyBHzOj24=; b=ngvznobmQPMV7XNe
	0rouBtN3VyPVYGIgePZVS0ZGwwBJJ8yNoMTYZ8ltNbJupIQtydlSEzpJx8Ss5pkW
	UpPyK9O/WhcvYc7GCMUe81A5Op+6SdRQNE3Frx2JoqJMeR/3V2kwWCsEAI+oX3pB
	2s610+miGI33Sc+N5sz+itQ/8yGtenCSrwqhiHLow7Da/QvXytCUxPfIs61cefgr
	CfyJ70fSIIoiVD0K3GDAK0Umr6MYCQMvxPSKmqToiOTZKPkrPiTHYOzKvEyiKDll
	161CHINEuGHf0cHhZpE7sgHMqS9QbG9yrnhGqhUgXuhSKaMZs7K8ZzFGd9DdxvdX
	PI+0zQ==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90vnxe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 12:04:01 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f1c573ca4fso95028e0c.2
        for <linux-gpio@vger.kernel.org>; Fri, 18 Dec 2026 04:04:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797595440; x=1798200240; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JeU9p7esfB9u5yNJ4LQMFzBNVOvVLzwNtKoyBHzOj24=;
        b=XnOo18Aby+bOT2nDgqDV4Gi4j6kXiEQglFP492rBa5QkTRU02YglchiPkzIzt+swxG
         PeL97+wxwS9pDPO82f4ZlbI0MrQijJsKRM1ls51AYYmo6hRAb+GdK2gICS/aaG7zB93U
         xhit3wIwSuBP0Lpd+DwsZ3twI+dcnbMIm67uE4xqdBjhCT3+FzbaTFez+VpSRnQGMc+Y
         Gb3W+xA2Sr+rceVwjwk7faFvFhg6BbQ54eWJZIsa3uaUwMJ2W93I7OCypneIlrw2S7DR
         qw3zg0UajOYxEyX/75UBz1mE04eV7kTQyGFUpSd5MXgwr7uZArpIhcHD5939QktGNuIP
         6aKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595440; x=1798200240;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JeU9p7esfB9u5yNJ4LQMFzBNVOvVLzwNtKoyBHzOj24=;
        b=Ut67ZMVf1GEUUSqQgeim7meGZMqomZgCKtNnVSwBccBItGOW3swC5okydsKXMp+xtd
         QOK06k1h4g0iZ2PnyAQuAUE3fqM3j71dqn5Dfp7WftVXAHX/O3s6XEfMvl4RYXDaNTD2
         CiJWZ+FbAG79gaKoUpDT5V4CvghnKz9m7aLoubXzWkn8XnXPOPJHcsUm10VlJlpzkity
         HLN7KvF6Gw0bH3vJIbC0MyG2eKn/E1kyNiaz3CQhPkxx0UovbGrE5C72sE3HKrw5RN7j
         7wi1AtIvDm5DmGwPmPg99wuBlx98L+VfxUQ4dHNgZT/jk0oyupBOW3PQAvcM1RmX3W8r
         vCCg==
X-Forwarded-Encrypted: i=1; AL+hErFJhGS7OKB/5XFz19Vd3cYd8yRGuhuX66C8bnET7sVzuxwhQtbTNTUsqDJqRnl7HbHsHECAarHJ4jgd@vger.kernel.org
X-Gm-Message-State: AB4q+uEgxKJJmLH5IR5aHlpv37fH3wPQcGaVXy1NpIVNdzYxfv+v1QAu
	6lywrGGWUr2io65/wgbTrQKzNioptwWqM4CeFnjzUau3NNknuyEnCeDWGSi1fq3c7RdkIk6yJzT
	F+Fgg4iWlwwqdF0GDu3osfAuaDRP+SWrplwxvm3pHTsBRYREAF99GgNBLKNno0l9q
X-Gm-Gg: AZFdTZfZQTUIhlr3UVtIao69JKz1bq5XnQ2XqCv8PSl+KGXF1ikiNGQJr/M9bvnVEz8
	S9HpaYUS85lZG94YxyUI35G2NhJF3/UW0fVksS/81WdJD2WNAJBPOFbWnALVH0pu2J4hesMMCgX
	Ba6h8xQZJ2z2+zqc6Shk/aJGO92+EmmhLUMX2JCN6WipqBrYfhm0Vhr0hOwZtGC55HnL3LLv6y1
	PX01kIadG2M7nF5f09pe355T6bpyWhk969qGLssUB9KDXONp4BLlbH4puLqYjIATumuk7HS4lLV
	p70Fi4ix8q4m4CHWbRr++lDatVbTilylScUEKU1ChKqeuBWoqArWyA3vVjy8rBP0Gj6bITDgYZz
	MsRDPlhk38Yw04MHuvwCnWF5kgBqYfl9OSMMM33AKoorQ6d8N1LyawEdQWKaRgTLFxWJM2y9RSo
	Wfmz69yw==
X-Received: by 2002:a05:6122:6857:20b0:5f0:4838:564b with SMTP id 71dfb90a1353d-5f1bf8fd0acmr2803584e0c.0.1797595440007;
        Fri, 18 Dec 2026 04:04:00 -0800 (PST)
X-Received: by 2002:a05:6122:6857:20b0:5f0:4838:564b with SMTP id 71dfb90a1353d-5f1bf8fd0acmr2803560e0c.0.1797595439613;
        Fri, 18 Dec 2026 04:03:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed0da1sm259688566b.61.2026.12.18.04.03.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:03:58 -0800 (PST)
Message-ID: <ebb2d90e-b6c8-4641-95d7-d0a141500861@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:03:57 +0100
X-Mailing-List: linux-gpio@vger.kernel.org
List-Id: <linux-gpio.vger.kernel.org>
List-Post: <mailto:linux-gpio@vger.kernel.org>
List-Help: <mailto:linux-gpio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-gpio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-gpio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-gpio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] pinctrl: qcom-spmi-gpio: bound the bias lookup of the
 debug output
To: Guo Zihao <guozh23@xiaopeng.com>, Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261218022408.137034-1-guozh23@xiaopeng.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218022408.137034-1-guozh23@xiaopeng.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: uRdXjRjCGrPD0TpApEBysZ4hUlqfjUod
X-Proofpoint-GUID: uRdXjRjCGrPD0TpApEBysZ4hUlqfjUod
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX8Oxc1BJgz3bW
 mzEIgYCM1K4b/epE++3Btbl2xsqcrg4FVyrArsC9q3pqn3kyn3ghEQVrKRIvIlqzUs6GrkcaNpV
 WxgwV+nx7Z+g6ZFUMjC5ULA9D7MEH73HKV6W+1RXiJvhFFztfcSodYjJj8mNngkGa7xpnNJe68l
 gojnlJAvANEBXCBDmmckbDx7cXVXaT1Np5Fin9CWI66ZLiCf7s/8UTTHfzY61SeZ58VHuSCapeq
 EFTzLDSDRO3NxX3l9Yv4I5+NPBTf1OOQJlhuDDeNjeRkaULchz/dsIvzNUIjUP4G3Bd0CzxEnWH
 Xfc/XBydmaSQgMdTy9VnMZatpQ7zR+7yqh0b/ClPsTY3NMd7RAoqT2yhsF2m7oIAqIg9hrInMUb
 /n+xk5k8CXdXrNmlEXs1LS7ZKTwPgOum5oVuhMT0LrKSVfChnjZbWRfYCamLjxgdW8u2dQ1b4XH
 zjsVkjhMtsZ4VXMjW8g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX4pRgxFEJjLHe
 OAeDO2unOe3ONbvmaqJWShIgLzTY1sMRfj/5EpCk7u/9USzFjUUFoeJgpn5sq7vd9tUIe5751sm
 VBynx235+LQp7NRoDu0hS07k8CydQi0=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b252131 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EgahoUkMAAAA:8 a=EUspDBNiAAAA:8 a=vyYoapnDgiOq7PsAugEA:9
 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22 a=D2SkTF70-_n5gOfERQdM:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180047

On 12/18/26 3:24 AM, Guo Zihao wrote:
> pmic_gpio_config_dbg_show() prints the bias of a pad from a table:
> 
>     pad->pullup = val >> PMIC_GPIO_REG_PULL_SHIFT;
>     ...
>     seq_printf(s, " %-27s", biases[pad->pullup]);
> 
> The pull field of the register is three bits wide, so the value read back
> from the PMIC can describe a bias the driver does not program, while the
> table only covers the values it can program. The value is used as an index
> without a check.
> 
> Print a placeholder for a value that has no name.
> 
> A userspace copy of the debug output with a pullup value of 7, the largest
> the three bit field can hold, indexes past the six entry table and is
> reported by UBSan:
> 
>   runtime error: index 7 out of bounds for type 'char *[6]'
> 
> Fixes: eadff3024472 ("pinctrl: Qualcomm SPMI PMIC GPIO pin controller driver")
> Cc: stable@vger.kernel.org
> Reviewed-by: Liu Chao <liuc63@xiaopeng.com>
> Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>
> ---

values of 6 and 7 are reserved indeed

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
