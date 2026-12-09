Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826470;
	b=EnGWz3yUv93b96XhFMpx/dPAfHcp0edBpXsMfZXnV1ygU4qEXoG8ZRs9KeFYh8xTXQjf
	 gMvQasEP8hsUb95ney8wAKKU34BC8ZM/Ojmq1Vehs278OXp56vdblwT3oMewbpsNEHVUB
	 qqnLt8WPFOPGCj0rzYcD6ZG0Qm7DBJyuoLbe27J48Ypr4qnisB1+3JHzeO/Bf55wXwO6i
	 CUgDWr3M8C6gdUEws47/xnZHWRsTuHWab4i/zx8K1eAXWzuMLMBx/BgIT0i02Uk5IbZHN
	 qJ2F2RX4kilWNoFtReudhqeMHoyEYvrkdV1rRPYdcRKmj5/Fi6R/cb/W1guOU8f02gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826470;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JY1lmevNYwXi2I8NTtXjtvtjvlxBjRB+rvsFSoMv0Qs=;
	b=rWcPn9fPEIcZuEgV+08xpiUTAGqNhn8XAgTDme3n3iwLkEwxZnqlWIX5ZbI/0JZ70qGb
	 kUyIQ2s1gnkxTszmc8ieZnaQzorRmvqweDny4QJkg2cdijTEfiy0hFhgHz2phnlaltxvD
	 4PFa3QqpOVuxyXguS0FZNVqAHzSJ10NFP9h0w76OC6hdqkkXrL/kucN3DKsp8T+t345ql
	 1BWbLf2sVW2IwzaQTqnRFz7Fh8Du8USg2+/GMFsO+Tkz8RXXj7byi2sbnNFYrBSgOJnBo
	 BJmSjBNXX2Znyh7oXabVPgWiig8FK16XBXUXViXkJa79/ZT3cw4L1ySioQHHdcVQUrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=loOwJ3vf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QICZzDTP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 366F6606A32F
	for <linux-gpio@vger.kernel.org>; Wed,  9 Dec 2026 14:27:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 366F6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=loOwJ3vf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QICZzDTP
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EIQYX1918815
	for <linux-gpio@vger.kernel.org>; Wed, 9 Dec 2026 14:27:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JY1lmevNYwXi2I8NTtXjtvtjvlxBjRB+rvsFSoMv0Qs=; b=loOwJ3vfRzQvUnJz
	v/rlsid2/DtPt8wPDrC+7CKTeHoJ23k/9SKdASDRRJCS/X5vS7U+z8gwYIS67yMI
	B2Y8kGJmO2mRgGF59vn/3RmkluePxqHr5jf4pHSll5TMRCRa55EjHHmAcg5DsDj+
	tsL6xi8WHOy9L07SqZJTpCPV1xltzUIZGWvoOn/nUFWiVsg+QG7dojmVGYQ+eWn9
	P6rKCDvfMPfxLE7NHU09LMFbXYza6rVRlaUdHII99XQjNy7lo8Fft0R9QXlUA8RC
	rR+xIV5hqIi8y0Q+EcKjBuQzMKtRqAAkmUSZnPCGqvfwKFodBdtbJFhPGPOGTsJH
	2n4vZw==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8mug19y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 14:27:49 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-97e8be2221eso65719241.2
        for <linux-gpio@vger.kernel.org>; Wed, 09 Dec 2026 06:27:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796826468; x=1797431268; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JY1lmevNYwXi2I8NTtXjtvtjvlxBjRB+rvsFSoMv0Qs=;
        b=QICZzDTPJNhxCUaKJS5GwWuD9C2JpW7tsXT6zaefwjM3RHtYNIbpD6KZhK6cpiZ5p+
         ApzBxpJLrx0cqow2LhaDqWAeTpVVbs5ciIN0Zy/Uvbic54yHi7tveUWLmdqGdQAiTfXv
         Ft2XC2vqco9aBsMVEAssYgsrEE3PgKyuRIrI1292SStY5Px0EsIIWEw6ZBAADWrB03e1
         svSuXkxSAFRjaX6IkMQlBEU60LKfOCqELTsPbWRIFMJlBMvYK/b2LU3UTwEUzad4sN7R
         7m80C/YiXCEonpD7ueGwqKCRix7Eg/MnLWgaz/S+1AhbYcXtQ0/yoZ4QBXcden85BL4g
         Nx+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826468; x=1797431268;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JY1lmevNYwXi2I8NTtXjtvtjvlxBjRB+rvsFSoMv0Qs=;
        b=pfsEoEbqt6YwrnjnYFv5iKFEko0J6Bx/lqg2ZYSyTrSxub0DfxshdIlJ2NbnMnV5IR
         Oj6dNpxR//EjbRFoufGF5oaQdnA3KdF+GshNYdWLtjHWU5aBCEyuUPjr/VSz7SpqhJvH
         KEszo0B9XZy8z5hAEQ1cedpCdbyVvWkmKaXw046+Nu02YvWYtlXmT/KdySkavV5uXgds
         u35rJOwVDiHdm00NZ3wJTupnJNYVRrU76ONfMRXQc+1pSlKWrTZeMn4oNnqbEt2gvEtK
         8FxwHxpfVC7R49GCb1pBHffB28WOKdUYsi7P1zT/HMeGRr1PDCCz+uYqdSfKHv0d0XK3
         S8jw==
X-Gm-Message-State: AB4q+uEc/8wVpYemCCSIzt9mIGy25ElUSyV6ITO3Ws8OyiPysVjJ6DdJ
	qiIJATT6d9sTqpl2H3JtWAv1DXpTrraQW7qz2pR/l47DldpO5Y8ipLRSxknrHZyxLIsre+tPsyv
	X69aO7/j5voDW2HgY7wmUeJoD2ddFIfih4nGPu+e0PeZicikfIf3c+nFeC8Jj0gQz82HhE8b1
X-Gm-Gg: AZFdTZf3hL25CWR0FP4J+CQLb9n36ykNV6QIFw7IkrzeGKUcZ8RhbGyfmiDh/eu6JQ3
	UM7CoRWS/24tc7c9cjJp2EjUsRbT0bJpcZbrdL3fOn6tiRXNci05rz2Q+lk5uAPYeyPhxj5+bYY
	iUTn/yUk0Q8yw/zS/eo0Bg9/U3P2vAi5/clnKLdG6AR0nZs6a25lCqy26HBebYM9YbmI2GhvTG3
	emKfBip1YxInHcwa1IXreoOI5EiW5zehXRvQIkR+ITOSV+iNT3U2XHEHjTSAs43qHfDpB8g7Ff+
	fUZpVjCxBruFsz0kClxM44Q5AnVs+qUnONKlmd3+4e2SOr9RgIl9tmZ+Xxr4P3B+10hZKp3rPU3
	OERWMrgqa5QrdKMOBlnGcUAMkUVmIMCV2i1I8lUmyPWVx5lBBt+yQpdN4Kz+jzhNE2m6LSzijeK
	Q9kj9Z/oBCW8WFTO5enDSCcC8jGHXBOWNoDtTr/1hqsSPVoVPkpy2y7IHhmw46ZQ==
X-Received: by 2002:a05:6102:a247:b0:7db:2cf2:cf09 with SMTP id ada2fe7eead31-7db48e9830dmr828844137.6.1796826468325;
        Wed, 09 Dec 2026 06:27:48 -0800 (PST)
X-Received: by 2002:a05:6102:a247:b0:7db:2cf2:cf09 with SMTP id ada2fe7eead31-7db48e9830dmr828840137.6.1796826467756;
        Wed, 09 Dec 2026 06:27:47 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5af2sm5263076f8f.18.2026.12.09.06.27.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:27:46 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: linux-gpio@vger.kernel.org,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Linus Walleij <linusw@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH v2 1/1] gpio: shared: Don't define variable in the middle of the code
Date: Wed,  9 Dec 2026 15:27:45 +0100
Message-ID: <179682644188.62314.4998671131699544387.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208171828.403210-1-andriy.shevchenko@linux.intel.com>
References: <20261208171828.403210-1-andriy.shevchenko@linux.intel.com>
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
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b196565 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=bd1Yv5s-Whjvz_XX:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=LrPPbbfl5yCxfJx9f8QA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: mxlCCWQ5AFqPhTkqQyUmnSCNYjREAsoK
X-Proofpoint-ORIG-GUID: mxlCCWQ5AFqPhTkqQyUmnSCNYjREAsoK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfXzAd949FVkOfx
 rsFb+eI1rVYXMSw9BV5qQWEH2iJqEjkCXEE56Cs5dXG+KULxxhjvwwNbEbL1Zjlycd4IYZTGIJB
 81PYSoUPLC1kG/L36SNjYcXayaBlPHE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfX+k3p2kmBt1r+
 Pu8+4Wwjax4ytk2rQIg9SBBHny1GzVF2Srydv5pAhjTchwjcAj+UsmjMBnXg1flDOXOpCDfuQHJ
 ePZFL5CTM9pJa5WvikQ6LwMYlElvl7z+o09lg6DJpDcJOo+kALwrcNmRO835esb/ZykSf36v9/k
 6b6Lf1Oa+fhJrwMWy033LUvghr6X7Cjhaf9phJDjCSE9XOOSBwMqV6HR+XM4iZIBVkfkd1Z7UFi
 tNsP85dBPGBBzE6sB77+tAzWF2X+OOOa9zdmLRNt8EGaLYHr79aOQXF0u82V07A5U/qe+4eOkrz
 a3Usei2+0d4tUJVIrARJ8/fnD8WIXpEM+OI05UFbm6QcGelFuOKlSzHp8sP77igRAK185fb13ID
 H74IoRMjQle11GW03Krjhj/2kftrPDvliSv9KkA/qW4SDk1YOzjgSY9ZQncymBiR28B690h8po0
 inc72rPaL1UDJdFtcIw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 phishscore=0 malwarescore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090053


On Tue, 08 Dec 2026 18:17:56 +0100, Andy Shevchenko wrote:
> While the C11 allows us to define variables in the code, we do not
> do this style (see more at [1]). Move the declaration to the top of
> the function.
> 
> 

This would have been fixed in my fwnode-centric conversion of this module
but whatever...

[1/1] gpio: shared: Don't define variable in the middle of the code
      https://git.kernel.org/brgl/c/7da9712c2b3ccf28eb0775bb21370fd9cee6d243

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
