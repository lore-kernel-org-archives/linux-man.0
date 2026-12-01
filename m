Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=57.103.89.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136046;
	b=MrRqQJrBlEL8yFhSSe6ybkFf+pd9HrPB4vsdHGnuof6UmWLfnA0BFGCKukxq1+nHReQH
	 zDs5ZKYvZ+5G9ZEK9CRCYhb+DgbobB1EGa2OwgQgmPskgznHquyH1JOSqd11jKsTo1ehq
	 jYZzBG1qCBzPj0HGRlFf5gUSUBmYxU6Qw6l0LZB4rkDCMKjhjzduu13RMkdf+QOwPvcw4
	 n1fnqZKuDABjK9R+dee9lMCU+HUtQyTNbvroS3jtciWCskrr2nWtGTA5rUyvtpFe9o5V3
	 6H4Kni4aSywE76Gbp/bGNlKt5gqXgYgPZFqc84Zx6UkBudLjvLkD+8TbOejCaC5dBew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136046;
	h=DMARC-Filter:Received:X-ICL-RepId:Dkim-Signature:Received:
	 Content-Type:Content-Transfer-Encoding:From:Mime-Version:Date:Subject:
	 Message-Id:Cc:To:X-Mailer:X-Authority-Info-Out:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-JNJ;
	bh=8OZMvNpDtp28MFYJ0LLDs8nCAnWzkn2BJqW/6tcGX5Q=;
	b=1hP+HWREVBSKFJdXd3qFLKe1ScgzpHG44Bi3b4U9xjnXMo/Ag+Iq8zEeWOJppWrpM0Fj
	 9KTaOQPlMmcWYpTAzZjCB3tR1+zjwMraApfZiHrV79T7y2F08AEVwx4OT9CvKh9E9gCOr
	 6NTggLyGxBXuRBpW1PF4QY/8z2g9LNG5Rzp1seeR/E0AJGhIvkjGjx3YeYTC4PqeZ4bot
	 N+bfkwOzICJK6TLrzaycdt8rmloJSyUbwRkdeUp6vpRYigrTdx3gcX9E2FDBYBAAt9/jX
	 6cnSDl+NI8hxobJKltGm8gxQ6nmq9ow8BvsTVkX5k6AbxpQoc9SXi4ETe9CxubQLZ3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=icloud.com;
	spf=pass smtp.mailfrom=icloud.com;
	dkim=pass header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=iEVjg52b;
	arc=none smtp.remote-ip=57.103.89.155
Received: from outbound.ci.icloud.com (ci-2005c-snip4-4.eps.apple.com [57.103.89.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18C17606A31A
	for <linux-man@vger.kernel.org>; Tue,  1 Dec 2026 14:40:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18C17606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=icloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=icloud.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=icloud.com header.i=@icloud.com header.a=rsa-sha256 header.s=1a1hai header.b=iEVjg52b
Received: from outbound.ci.icloud.com (unknown [127.0.0.2])
	by p00-icloudmta-asmtp-us-central-1k-100-percent-7 (Postfix) with ESMTPS id A0A5218001B1;
	Tue, 01 Dec 2026 14:40:44 +0000 (UTC)
X-ICL-RepId: 01a2320d-086a-7f44-af5d-0755f529bc9e
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=icloud.com; s=1a1hai; t=1796136045; x=1827672045; bh=8OZMvNpDtp28MFYJ0LLDs8nCAnWzkn2BJqW/6tcGX5Q=; h=Content-Type:From:Mime-Version:Date:Subject:Message-Id:To:x-icloud-hme; b=iEVjg52bW3ccZi5AE4S62rrB/8+B2YooCSy9KP6/dCrbxh5vG9UWRJ64QA7ZZMgq+nB5au1HsMC1jW5KsxiB/JZ/JmaH+Gc8OLoKgFrWlF8tRniV8VmPT/mEix4q0PyA9JMnZg8Qp+tjhp6EcgrE9vCeQ3nytamz9DSunT8kyThX7lNx3R0fykMsazWu6bk34nv9jvM4clxLKgHmJDWSjwTnXM05djN3r/t7kUNwTIFHBKxILr53JkqCq5GhSrdUesnkKaiN7kglP+yx/aGXhH6xht+rxJxHOlv7yOMFUb/dgGkUswVZGTbxbJwpPvzKuDvSqIUMd/bNVyb1AAHP7Q==
Received: from smtpclient.apple (unknown [17.57.156.36])
	by p00-icloudmta-asmtp-us-central-1k-100-percent-7 (Postfix) with ESMTPSA id 4DF4A180084C;
	Tue, 01 Dec 2026 14:40:44 +0000 (UTC)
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
Date: Tue, 1 Dec 2026 08:40:31 -0600
Subject: Re: Status of restoration of copyright statements to the man-pages source files?
Message-Id: <4B5ADE6F-FC20-43A7-B85A-005CFA9D703A@icloud.com>
Cc: aeb@cwi.nl, carlos@redhat.com, linux-man@vger.kernel.org,
 vincent@vinc17.net
To: alx@kernel.org
X-Mailer: iPhone Mail (24B156)
X-Authority-Info-Out: v=2.4 cv=Qt3LTlyd c=1 sm=1 tr=0 ts=6b0edc6c
 cx=c_apl:c_pps:t_out a=2G65uMN5HjSv0sBfM2Yj2w==:117
 a=2G65uMN5HjSv0sBfM2Yj2w==:17 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10
 a=x7bEGLp0ZPQA:10 a=USEUNg7xlNMA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=wbbCu9YnSpm8ZdSLOl1R:22 a=AAKO-It69yxVJjVG_j8g:22 a=efEzIF6mFrS9CXDtgdAA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfXx5dmjWeoZ2Nb
 rHs6j/WMiiprhE6ck1Ykkjm6NgKNfxbKSMqGjRS7p+VxXo8w6G1HRutcGglPb3hNfM2gBvC/tcb
 4n9nOxka417wH93K4RZcuG6R9qlyQ0k=
X-Proofpoint-GUID: z2NFxvd4xyAWOxbnkYidEYGpwRMkAnj8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfXyyFBirla/mVR
 bT8VC/qZou7PSLw8dHvczUlkXT5UQOSwtiK5kzQeRw1VodazTBgz344gaTNm+rlWL9N1pqt8jic
 zgdTOyjcOBijLlKk2wtw9CnsAl0fgFWx0ImgbAkxkLZHg4jRP0IR86TXYBgr2scnBSwrmVKXWG5
 lojDokN1q6qh0B+fMxUsvKEWEc84baB6Bqh0ZZkWmGDBqHDxm9C3xpYAYvXC0yPH5s18P9udjdY
 M8ugoRX8zEQJwRlP2QMmPu/6RtqdzpeLoEyv66bXgQR2IVf2SgIHhKcHH7H/soz8KUOMAMiq/hL
 19lb/Sb6DWhJDmkrdFCI1wR75PBIvqlkjYT/O6JZdyaI8F5jc9Zs5TA3p1aOao=
X-Proofpoint-ORIG-GUID: z2NFxvd4xyAWOxbnkYidEYGpwRMkAnj8
X-JNJ: AAAAAAABEGsRoYI/vE6r8BmbHG7oCAfW0Pb06GM0tebv2BjxXcMKadFGqjqWLmJbdd2yff
 wujpfAvx6Yaozm20qB3w8+2fU1pePIcovN6OCIRs2pXUUMEGchewzampTJpXvYHRp6PZ25
 +pgpt8RRz/yagFvdDFixWiCYvZDDkBRkg1EOGI0LECbS4QfRKvfdMDiLznoqjzj7Qif4NQ
 a1zUQ5EwfvueLVeg+WjG/7lIoFUUzBdWG0ZmnT8YrXuhGD2rqdSefrgeVELqBn591zg1sy
 WizqDfQmVAV25BoQCKl4vOSWHJerHNHzxye1wJ0WlMA9u/DlBWIgJjjGUchjq0nT2pFiyQ
 WCqk/tn0koADEeeHbM5HszR/v3OO/RLjNWqTuB6BDt+L4Q+oh84bxnYhc6B69bwlzD8LHd
 PKBfXwcw3KpxOygZNMlcpDpSxQfsHxj+oYVe7LibpZUjr1icpQwxiZyXRGYgHr5Kh9urOD
 biOMql67JTlWDVO50eAP8UIoJNHuzBk+QgIMc3VKEO9SGShqd+oFwtuU+mi9ehrn3oD+nP
 tbsVIv2cNqJmBt+uixWRYC3SCd/9qtglZ4wg2JjR82B5UcmZEESxPdUSQjFJJ47LqF2+ED
 7LQfz95qVDrUUICC0LIrDlEW8ew0hvEqoSLFf8CDWq7i7NFBLx/MEiFkyDlqEwBdXcfbWE
 OvqlxcniamPzlp/ffXWvmBXJnRq23WhHihkjEAwkzcIjG7EvUXvEI6HnR2Zhg+HLx+1qZq
 JAwRJJKjNDuU7g5nVFUVN/ZdDrZnFQWVDp236H/cHZ7YzjfaDRxQDDCLTyPYFEE0FuC/WD
 4tnGkK6esIOjaR+6OkZWgT3VqnIF+i2usuveOPSz/jUvUq5leJVq1AA1DVpOdNaEWILRvL
 FXOSPOZGH8yha0K9HJs6x0wr63QNVlkJ+TEBjhm8qE30ia183kAl+3QyZfn5KGvmufAvpi
 d5eMbx0fuYQpOv4v5Kv48pnJPrRbYAk30EToklFbTzOraKGRRg0qr1il6BiIkV7eu6zxzg
 8VPZu3zKK9vUS6EVqPcdMAVl1LITVe3TwiQwfwBu4cp1PkO6QNPJJP89cdh0bZQ8L/qKiz
 Y6BcvAl8eEWbybVuBoH0Lt7pCXqGpVXMOkBfOQtipfzD26cJH3QQJ9O3R4/SDq3WW9uFSf
 KBDtjJSDOKMfDDWlrtIuO26A1vXthK/ksYVmH+kc7oBOCdxcmgYvDBoajEsv7d5bbV9RKd
 pCI4+tll478=

AULA gob.mx
Enviado desde mi iPhone
