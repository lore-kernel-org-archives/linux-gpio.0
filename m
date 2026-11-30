Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796033781;
	b=YSGxMAQxP9XKhP8cGJiF/U6zTZqeMB7aLEBXc4bfJmsoF7z+t4OOmVXksKf75K0lUFM9
	 S9Fb35HwXGE9CvzedeMHTOuQ2s9od868jqX6wvJSjdfHqshE6+hQrW5CUXr8twl80ch7W
	 V39+jPEDSt70mrletX9mPor4fZMIGR11S5D17QQniI3iGw9uql3Oi0ua0oAbrfENyMCo1
	 Ith7o5+fX6gPCILUqA55/fvdmTAVX8W1IU6zlRxoalY7aw5E5hYqymJtJHgKTTkWl5qXo
	 jxzpF/KZ4uI0+/01E71L0yKkp4Wc8rPDoCLLu9N+TdKovXT7fvUakGxprfIQjHK+AeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796033781;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9W5ERQs/Yb3KgO/4PDhX/wMZVw2Q37eu67U9iMUNYzc=;
	b=SxlR0UT8Fr2A1FUz7+NzXRGNlES67/UZrDJ0+kpnvs9zXVG7LjJiIezUG1eg/SRY0SQf
	 oq7yVmIYdOvizQvkE4aVb2+oK1pQD3aEqUiP+q7ilMpbz9ZhJDHu7H1svO6qfbIqQ+i6a
	 mWzSlDJgWu43j6xgCO4ZzCfXoCjB/udt+nS9HDHZfBE8VTZTKKcBPzJf9oFWjtoHaLQEZ
	 yaovrMC09zBVjcJ+R10iVvGF6g6Y163e4VIUuuolocge6SB2FLUQsHe1WBrGFHDF5KDbT
	 7YEmC0AUQtl9fqzyM7pXDfnk2vSZ2USNhG8yeRT9m6XPNWgM53iiLK+7zMIw8PIxcXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NVnJ+ht6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a2+M1VTq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF832606A325
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 10:16:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF832606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NVnJ+ht6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a2+M1VTq
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9VBm01866310
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 10:16:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9W5ERQs/Yb3KgO/4PDhX/wMZVw2Q37eu67U9iMUNYzc=; b=NVnJ+ht64oxuWj8o
	kN4eLgW4VrYazfQu9/k1ow1rWswBXgd6ItVAPMWjeqjO7FcNgjEPPwbH//+gVMq6
	3kEjc2h4E7S0J4r07a3NCBN4V+HSfe3NkuxMGGm+jMNC6A1r4dIs1G5OQy9mfL9G
	0vTNXOg9QwxjTLWWAJfXaHcooH8u1lR+2SNzQ1TIsuwvPpORzCN/HCEsfABjopCp
	6T62Tsywh9Dx5yBniykR4GhoOP9jU5CUREC2RgQjZeC4DnZ4rzI9igVwW72AvYrP
	HJDC+C6EMpSrX55KMEaszdOQtl/5m6OgNhBAvok8+jFSL2ss++5O3ytZ84flEXx8
	k6VOvg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qb7dtvf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 10:16:19 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94967c6d4f4so1160869085a.2
        for <linux-gpio@vger.kernel.org>; Mon, 30 Nov 2026 02:16:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796033779; x=1796638579; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9W5ERQs/Yb3KgO/4PDhX/wMZVw2Q37eu67U9iMUNYzc=;
        b=a2+M1VTq5npn90jO8+d6lmhLKIbEqoRzEjeeuU0ipLYJpqjwFUQxoXT+CWfkSwRm1L
         jk5kOUmAN/NF7nCw6MiSHZJTfTT1Jb2j+G9YZm9rJ35eb5KaGkOXrQa3DdA5UaGKpcpN
         fSqUSr7WeqfNJBocpB7hsdta6SplYnObF2IRcKvim7iIDR+xQ612dH02mZ3aoNLluFox
         hTABGd7do+oT8OMJTCfyXJdz/08gksUpp9AdIIGcZkke/Wl7C6KGg+6c2akxnsYk3ew2
         VcjsAIa0DznBjkG5p/OmhKAs4EG223G/VQcHGcl/CAnVotVuJgutOSLx0BJQLVPk/MTL
         Yecg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033779; x=1796638579;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9W5ERQs/Yb3KgO/4PDhX/wMZVw2Q37eu67U9iMUNYzc=;
        b=BFX9qEQsLCOaG69NYd5tXemX2T0wNUaI/RgqL8aEZXrAfn3jDrWc41ddB0HTYulM2/
         0FprzMjEyphkNK0LEQwxvwA44ntVp1giiyPSQWdC/ithA/lhMhwifHn5LM71+aMZMq1b
         yBkGVlEw0/urgTadAlwuRoTbS6s+YMgfH98yerP0Zopiff0MFE5U0Hlpsda3PR6S8b8Q
         Ud5gS0Pi9eKjq4syqAXpZ8m0OSBKg9m+sI1BAe3zk5k8rp/sme7iI/gw55noZqzuANO7
         cGOEFblLgzTONKZyUBrIZwoje1bLUSF6NLCVIwhDK+t4MPpi9lTszBiqneYscK+AzKbO
         bZew==
X-Forwarded-Encrypted: i=1; AL+hErFFYBkiFnPtMC7plJKs6RQ8RB+ykcMJYodmF6bGQDRIKssifKvlkRSXAzBdsF7pzZVN8gdlB/mFhxGI@vger.kernel.org
X-Gm-Message-State: APuU4Z87P17OpgSbiRZ4nhXUYdEz/Kr6xe9l/A5mgb7oG0+eFwuwbZy8
	2JTuN4vHUeQj+Yh8BOsrI6Tp21JDaDZpFBtB7Nw5/VXdEA5O2HXZafucdDqZ9L/ru+ICw0ZCakJ
	1jR+sz0sU+do1teWkKejTaDkDr6WRjMIaGJARooz8CDPdZa+DJkCFkKE3PaseaBrO
X-Gm-Gg: AZFdTZdvmRGOexBYmB85esTA5+9tr9S8DrBZL+EG95Sgzf/AvDzEE73DZ1Qlrti2w2x
	rLDBm6n4td8Mfpc5guoOxmP+9ynSJacXXf4rKYnAPs+65BzPW21m8HPya/H5EW1p4RY1haY+prT
	lc0JWmDpu92Q8qgQlN1CThvPZ77Y8iWRjd2FEUeFJAryzq1SV7/JQUr7qcV5zS+YC+J1hrzk49J
	ikpbiwZu/WahzcqsOZFCLT1soagGoMt9LZpTlRJ2eag1MVQQcfrAimbEYfUapnRvNgcFOl7HtSa
	0OymW5O3xX/I7mvtle9sedWNM2OndXVcZnuI37+BBUmiCb5ZDjWYoMlt+Jbm3XOROkJuIkZzOHd
	f3r/TMP7OlFheZyAz1tXpWrOEKPltAGw6eK8kbzSn+B8pi0W+Yyd2YBvYGqD+AHvOMO56c6ehA8
	aXJ28lREGW3wr/ViP1I4wdhJPCdV+q2ebUlI6YKvowEKQ895Rm+RuxjfUMSVbVDg==
X-Received: by 2002:a05:620a:6491:b0:93f:565f:e46 with SMTP id af79cd13be357-949bab32659mr4983338685a.52.1796033778901;
        Mon, 30 Nov 2026 02:16:18 -0800 (PST)
X-Received: by 2002:a05:620a:6491:b0:93f:565f:e46 with SMTP id af79cd13be357-949bab32659mr4983335785a.52.1796033778427;
        Mon, 30 Nov 2026 02:16:18 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fec7sm60976386f8f.26.2026.11.30.02.16.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:16:17 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stanislav Aleksandrov <lightofmysoul@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH 0/2] pinctrl: qcom: halliday: Add the gp_mn and gp_pdm functions
Date: Mon, 30 Nov 2026 11:16:15 +0100
Message-ID: <179603377333.18262.11337619133029970073.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126-halliday-tlmm-gp-functions-v1-0-b8543d6a83eb@gmail.com>
References: <20261126-halliday-tlmm-gp-functions-v1-0-b8543d6a83eb@gmail.com>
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
X-Proofpoint-ORIG-GUID: Ju9jTJKXTT5p4UdrI3Hwn0hWY9TwJJbV
X-Proofpoint-GUID: Ju9jTJKXTT5p4UdrI3Hwn0hWY9TwJJbV
X-Authority-Analysis: v=2.4 cv=VaBir1p9 c=1 sm=1 tr=0 ts=6b0d4cf3 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=XrskGSP87xW83rHnwWQA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MCBTYWx0ZWRfX4SbAznZAofHG
 uqetZuD3AS6IFq6eGGooC6pljvoVRZAUEC4DDbLEC5Klzn6hX9Mt3XfxOMXrHM1dJmMY6xVFpCe
 HtBpZ/m8UV4TxU+p/lC7HWIt6wXgRp4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MCBTYWx0ZWRfX3w2hRbK2GW3b
 PHsPmJq4tIcBEWaZ8g+D0ctaTTMOO5WZCw2iy5BIeYykgqEMXtsFrO7gMeagdsDTYn3eMM2Tlfr
 gmE/am1+Tut+NSlS4IHc6xs4UBND5umg3RHubahfStmKo4iXEigFQmQGMKL+A3KPeXqvvaAaosN
 cTfLWIL+4yTVX2+mpKbSNo/N1joH+Zo+n5wBd8HGc9IoTKZRhxINrL6URcKEz4eIFw7Tvo2Td8F
 UkBT+8RSTNBmidjFmIiHfBQ5Gc8FKP/G+6j+hQKqKKTvO1zPaFSIEIC2tHan8FaicznBg1x2KNv
 bWpSroeIAQC20FGOzZKJ68bNjbVJHdMML16FZSPpHaUUce8O6gl+sdzHxUp9CvBmoDJS+z+ISTS
 s31vnPQEXP6jgw9Msgq5o9EL6cNi+p2FzFZpqT22S7vqhajnrnJ6P475ci0atj6ikCaV0eiGIba
 EXqobTgoupDK4nkzO5Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 bulkscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300040


On Thu, 26 Nov 2026 15:22:31 +0000, Stanislav Aleksandrov wrote:
> Konrad Dybcio pointed out three pin functions that are missing in the
> Halliday TLMM driver [1]: gp_mn, gp_pdm_mira and gp_pdm_mirb. This
> follow-up to the applied series adds them to the binding and to the
> driver.
> 
> Qualcomm's downstream driver does not have these functions and the
> Galaxy XR does not use them, so they are only build-tested.
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: pinctrl: qcom: halliday: add gp_mn and gp_pdm functions
      https://git.kernel.org/brgl/c/54054c33e52ac186659fee0167e79010b2540aca
[2/2] pinctrl: qcom: halliday: Add gp_mn and gp_pdm mux functions
      https://git.kernel.org/brgl/c/8646b65fadc110a6b7ed7d07de5f2df76ffa2c2d

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
