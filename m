Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.91.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648448;
	b=Iop2thf7cRt4N+HDrVAhVUMIqJHZw3UKNmSdb0H9yp1tcMVmAazv4mD35VTLKQkhx8Jp
	 SeQPMkKutwljQ6vP1BgDPaq72Bx4dj8I+Awl9z0WCm1E4oHovgEeRlX5ZzSxx/auW/+Jp
	 ufJ/7/Sa65IBAUP45mFq99bnGKLpBJqWygpOFMvo9NtwMTA6FaQHPFdfwP7f3epYoK5io
	 WlMLhKaKCGWjXyNtnb+KZFr1yDV2rKf9w3b9DxJbIlQIQf8RWfGp48+hhy9apAERfZgkm
	 aAPrlm9+itrN8v5xbl9IL6YWItjDgor73Q5djPg1dHJ+aqoTQwPYmyYlracAgq3ncBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648448;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:
	 Content-Type:Content-Transfer-Encoding:From:Mime-Version:Date:Subject:
	 Message-Id:Cc:To:X-Mailer:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Info-Out:
	 X-Proofpoint-Spam-Info:X-JNJ;
	bh=eUrlYsqs8twmIWpK3Zll0EPv7aZkWPfkMjV9vyVVvlw=;
	b=qqy32waCFyKoJyykkeSnOb3ZR1iXW2oF6wKxar6275zfUEdDs8ieuPv/gkPt2wUHDYC5
	 PxChrh5tqxMVO8lSei4jSQDMHxQ5qZY8RH+U0GguAHLIpL2h6RUT3Rrvfn9550mmu6nXE
	 NAm9z0qCXSbdV2ES1lF4xWLS8OZRjPtQsPnSIyeB3xQJV7vnDUPiUXUbDCK0637JU8+Vo
	 csIROTzQqTH/wOKUAr0xLdPAwI6X83ZBKaMW0HlYADuUk35Ro/lxMH2SxwULFR543l+N0
	 NtZz6DJ0dlpueXUYPCNsHNLa+7nmBaWx/ZoXx7vDiM8HpbLSkcpYj/4quE3HvYnShBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=vlkNEuSk;
	arc=none smtp.remote-ip=57.103.91.201
Received: from outbound.ci.icloud.com (ci-2003g-snip4-11.eps.apple.com [57.103.91.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98E86606A31D
	for <linux-man@vger.kernel.org>; Mon,  7 Dec 2026 13:00:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98E86606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=vlkNEuSk
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-100-percent-2 (Postfix) with ESMTPS id 8220418005CC;
	Mon, 07 Dec 2026 13:00:45 +0000 (UTC)
X-ICL-RepId: 01a25097-a627-731c-a7b3-e20ace3ce62e
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1796648446; x=1828184446; bh=eUrlYsqs8twmIWpK3Zll0EPv7aZkWPfkMjV9vyVVvlw=; h=Content-Type:From:Mime-Version:Date:Subject:Message-Id:To:x-icloud-hme; b=vlkNEuSkWqnAc5LPAxUPSqGUOlNBRJgu0c7YbqDSplyX1SvPW7AKit9LkrtOPHBbdoK2817h8aDNkPaGfmcYTFP+qUiAehmimUbtmOdYXeLmneXYFrjQ2467f1vTRy/2mlozz4kgDs5t9pdIH5RZ7Yr4svznEywmRfvkHXZoLcYV+7yE+vVWO5Xyj6TIPtr5b1n3ndS3Pva598RQDe8UZPftl36hA5oAZiQPBR/CT0OA3Zwq3Rwz2IZRf0jOYkl0NLmN7B668prOeBiCkQBJm5mfjzZSzBdawsOJseNRA0b40J9B0WxvVLq2CTHIDFj303fdkQH6tA5bPKrHicvZpA==
Received: from smtpclient.apple (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-100-percent-2 (Postfix) with ESMTPSA id D70E018000CC;
	Mon, 07 Dec 2026 13:00:44 +0000 (UTC)
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
From: fiizemanperez02@icloud.com
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Date: Mon, 7 Dec 2026 07:00:33 -0600
Subject: Re: copyright year ranges and "collapse" (was: Two copyright notices missing in 6.20?)
Message-Id: <DB79169A-2B18-40E6-89DE-2F1FD0AC7314@icloud.com>
Cc: Xavier.Leroy@inria.fr, alx@kernel.org, carlos@redhat.com,
 linux-man@vger.kernel.org, mschorm@redhat.com
To: g.branden.robinson@gmail.com
X-Mailer: iPhone Mail (24B156)
X-Proofpoint-ORIG-GUID: r5jqDV3dSV5iA9en_4VmnEZUx501WcQv
X-Proofpoint-GUID: r5jqDV3dSV5iA9en_4VmnEZUx501WcQv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MSBTYWx0ZWRfX8BJe9B/nNJ5a
 XNV3IN5s+KF90i9a3eL4316887AQgroL0Or2NXETkMZHftN8kB9aFUDy2JlLGgf18Tia2solH3X
 pC8bA7w6YqrCh1QeVjbaz61YXqfa8v2s2vmWqPzzNzCiihbIMRDWMX5WDD1i1XWvnDQxiSR0kNg
 ec+n0Ht9NZzdQA3UzaMfq51Frk0gIYUgPbWYhxz2ujVQF50Xw0/U19AMEGsPQHOE4alr3FV+0MW
 pdeXgPyI6jc6F805ApE1IfWn0Yc8jYpGRADRuI6m3ZlC2XLuBl7fSNEF5xMiE0M9DDPsTVOvCx8
 adUUvvxFisN69eB4lSOYYnz6XMpAIFamrGa8NzQewU4TKn1m4sdhCRs3qXsWWQ=
X-Authority-Info-Out: v=2.4 cv=U/UHnuru c=1 sm=1 tr=0 ts=6b16adfd
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10
 a=x7bEGLp0ZPQA:10 a=USEUNg7xlNMA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=kibvr5HLtuNvmma_iept:22 a=umCF9qffkTw3Y9rqVfUS:22 a=K0wo-HmorTc1bM2RBIkA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MSBTYWx0ZWRfXzGxnmxDfLgcS
 UrSpkMaCQKJ2wVxbf8FZLJvbWGKyVty/FndsrYE+uxrmZGQBXkRp/rTjeNKP2xOaqxtNFd/cQ0d
 mJw0Mkz+1l10vOiSeMyI07Y/pX3Eg64=
X-JNJ: AAAAAAAB6cGn67tQ0yDF183Ca3ULvQ5JybSqj1okFucoAKyW231+Pe31ZJ0cpa0CX59ffW
 ZZbHQfigfuQm3sYifz/mkH+8dWGvALyLCPInudVtdH80H2XgibP63v30uDce18npDswutx
 4idH/xnBucplq2EqUNZgwNPeijdXKesUepjnNOEQUg68dagI90RPWtHkEVdNLv4OD4gYuB
 3FzCtKBZQIVHagFzGgK6MzGfmHBvH93+x5A3a11+yJgTBsdZWQly5ebJT6W8ZGE/Yg3jCv
 OtgDSjIaH2gKuSGhWyuXLub6QohUtLOTcqP5Fda52+YNt2AWh3vZHNAGptojEyMHNuAVne
 rXVo5krTTJLSyU/2T+Tq/R1ooPs+GBjLNRFieFi6MWRC5vTcLEplPLwEp97eX7zABtIN4N
 RR6Nlm+xD0X+b6Qm2DD+5oAH4r1zcE9LVqolLVrbWcOg88TPVwAuP4TbMFsUzFFXSg5M8g
 JcR8OAw6maCv0FdpYPOXjeI8rjreOfLerJSFnwDnSdY/ob9Z4v+FXcq0xqhXhrYD+kRkCU
 T6IG4hLGo52LdpiNLKuRoD9TKqXQoT+EsGxYrVjSR54f+2T+i1EhMOdLX/laonPz7MUtlZ
 qqVDJ712t5tfxjdCSWci7BnU7FEMsMGUUdFvtHbDROA5tl/qyrbo0XXBDxHMsB06QhRvpO
 fIChCrNUCk0JOTNYNxc3Fv1mt0uo+/+iYMKQbiKQ65L//4ZIqx1CbV30wxglHiOpCTP2EW
 bjDCKETcSqGduQYBRaQ8M37oBxyvdd/kaHmbXWQ2rH+EhBLzDzWFGLEXj/QKsOLnM/3tqA
 EwbR8cjVkRvY08eFoeCdvVuCRLRW2OEnV8qq3LLaDStiBIM/VqM+2/y489v6j9pfel+ptR
 1Gk5yNd2xqXLESduHgy1Qf9XTu9aHeOt702nF7N73yQM1A9tTba02PDRjOge6dfZqaZFvc
 NzRm4Li5sIsSYkjNBR2u7x8SUWHKjIfskVH/xtiY+X3PddD/UgjhmnhzZOO74+wk4vHod1
 hUL1T/WES4hKS/Tzd2hxcMZTHJNZ8sAATcm73d7ugNCUiL5xhDmCwFxPVrgsk+jzw1rysT
 CKbtRtiGZA720xTQUgqn2aBRQ4I3qCnr59O0W+1aoDdTzxHg40Cw+ACsPt0QP5MUFtuObl
 M9WP+G70Ai/7rzPIiEvPiLYWWYf2jUvdDwqXqPe1wTbIEtaV9P2/jfTZr3ktFwKwnbNwLV
 XoV8Wdu8VZdckM29YrpC/IGGlut1yRS9xmC3UVD7DH9+Ls7QjljplkRSmJ5hPzLnOz1ZJW
 ve89uIUN/zUGgYk7+8gXzqO2o3kYfidg==

AURA gov.puebla.mx
Enviado desde mi iPhone
