Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.220.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787396;
	b=xBO3ruIqfNn+aMY/1K86nCQvLc7mvF8CzWg25cH1kmrFr3NHgPaVo8JezSPF+H8kFI5N
	 uRJiazn8PxPzMdf0NuaefesW1vTEQxj8KscC9j9hVGBHTOLy/hO5zGGJKjdrjnLnu+qYw
	 zouPZaF9sn/1kMm+cgVmXdSr96zCB4L+Z5lYXPMRQ7mgsOUrXRf0Zwp2Y6d3HF1cq1p08
	 waEuyPs4lwM1IeTqLF1zyWuBJi+OnArufv404LoAotGvJYHl3tL6c58MQcMRd5N7jRj+/
	 xZJE/Oc3SKAQnCT8X4hyuxOf3h6H7n+FRF1UlUBzvvFuTjp4hRBMe0V8t3KNf7gkSHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787396;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Tangy-Occur:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:X-Hostinger-Mail-Ref:
	 X-Hostinger-Mail-Id:Received:DKIM-Signature:X-CM-Envelope:X-AuthUser:
	 X-CM-Analysis:Received:Date:From:To:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Cc;
	bh=0NN6gB8rv1IVok60r3EzC9c70IgY+9wBZ65FJ8lnKs0=;
	b=xC2/CDCPSn2GGDo/taSMfQVDVWRA8Ob++tFc3+EvbtP0QMs7xT7ILWvTeA3QHNvfeDWN
	 9iiqnDaunVLdVYg4wnL8r9An6z3ZUrIWcYcfK7QH5OhZ9qAjpYMWG06ZaSabWXDkQPkTm
	 8GF6oaJGQr8XxXH39Fr1yi9QET1FDjC+OEZgD8JZrq3Lhp5S8W0++ueZnWva/N0FhvR5n
	 DinYbuqveLvuMls3/zMBOlUXNBzqhH9nq+SeCfBww/3SBYb8hcV1FMsoL5geD0FAcnT2D
	 42hj7Dg/AIHB4iiz6XMcSRNTkWgRj2Bp6P/MXimQurVx80AEORN/ZO1gnBU5U1FPEtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=editorialinks.org;
	spf=pass smtp.mailfrom=editorialinks.org;
	dkim=pass header.d=editorialinks.org header.i=@editorialinks.org header.a=rsa-sha256 header.s=hostingermail-a header.b=RiOd4sOs;
	arc=none smtp.remote-ip=23.83.220.46
Received: from cross.yew.relay.mailchannels.net (cross.yew.relay.mailchannels.net [23.83.220.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48009606A335
	for <linux-man@vger.kernel.org>; Sun, 20 Dec 2026 17:23:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48009606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=editorialinks.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=editorialinks.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=editorialinks.org header.i=@editorialinks.org header.a=rsa-sha256 header.s=hostingermail-a header.b=RiOd4sOs
X-Sender-Id: hostingeremail|x-authuser|nova@editorialinks.org
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id D6FAC4C1E60
	for <linux-man@vger.kernel.org>; Sun, 20 Dec 2026 17:23:07 +0000 (UTC)
Received: from fir1.relay.mail.hostinger.com (trex-green-8.trex.outbound.svc.cluster.local [100.100.124.236])
	(Authenticated sender: hostingeremail)
	by relay.mailchannels.net (Postfix) with ESMTPA id 499ED4C26BC
	for <linux-man@vger.kernel.org>; Sun, 20 Dec 2026 17:23:03 +0000 (UTC)
X-Sender-Id: hostingeremail|x-authuser|nova@editorialinks.org
X-MC-Relay: Good
X-MailChannels-SenderId: hostingeremail|x-authuser|nova@editorialinks.org
X-MailChannels-Auth-Id: hostingeremail
X-Tangy-Occur: 6276e6440c6c69ac_1797787387792_1637795691
X-MC-Loop-Signature: 1797787387792:1118975848
X-MC-Ingress-Time: 1797787387792
Received: from fir1.relay.mail.hostinger.com (fir1.relay.mail.hostinger.com
 [148.222.54.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.100.124.236 (trex/8.0.2);
	Sun, 20 Dec 2026 17:23:07 +0000
X-Hostinger-Mail-Ref: eyJfQF8iOiJcXF8vIiwicmVjaXBpZW50IjoibGludXgtbWFuQHZnZXIua2VybmVsLm9yZyIsInR
	lbmFudCI6Im5vdmE9ZWRpdG9yaWFsaW5rcy5vcmciLCJ4X2N1c3RvbWVyIjoibm92YUBlZGl0b3
	JpYWxpbmtzLm9yZyJ9
X-Hostinger-Mail-Id: ff77c2a0fc9911f1969bbc2411341cb3
Received: from smtp.hostinger.com (46.202.197.66)
  by smtp.hostinger.com (KumoMTA 172.65.255.143) 
  with ESMTPSA (TLSv1_3:TLS13_AES_256_GCM_SHA384)  id ff77c2a0fc9911f1969bbc2411341cb3 for <linux-man@vger.kernel.org>;
  Sun, 20 Dec 2026 17:22:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=editorialinks.org;
	s=hostingermail-a; t=1797787377;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=0NN6gB8rv1IVok60r3EzC9c70IgY+9wBZ65FJ8lnKs0=;
	b=RiOd4sOs9xz+jlyr30CsnjhxLn7UMSIkx4AfKtnBfldzP12sIdCbUwaD2/rnaIV2PiFaZ4
	eKnw9YKJnSbhR0W3JxVsDJQ5pTWKVb+xMNOcrgBhYQgAPffTP0cTbsBvGfLT7xbxTANVa4
	TBEBanITOl5bYQ0Fud1zCFKOuwIEnWkWXKbNVAFMnWLBpOZzUeQyorGjbwkJb8FkwPZwqK
	QoLZ+8hAbw889mSP88ursd6hSs8rFtLQs/LYc4/KU2fT+aSkajv7+9MY/7rCumZOFHZlcR
	jVj0RlQGCH9vZ938RQrH8nNmc5kXPjLCz7BuwGtdFF4tU3qSiwnxf0H7sX0puw==
X-CM-Envelope: MS4xfDBvl5/sN3bOLq/xiwvhUuXLGKtT8T2p3vNZWgQIIX5+HM1/RFKjrA30ziccZsabnBWvHKepa4a1SvcgAXg7yomnmjf/BXsZNr//oEgmDqr/fWoZlDUg Jie/9WNRh3e5EqKYHHN9bxNud+c9D3ch0KpLagjEy5JfXCdTeHGOG3GbaDuT8jHEVYiPTeabOEJJhkvBqag8aETVyWn6G67zZMBjb4e3SjzdxJPLuNaQqB0m w+hX1+zqnFYnis0QyBlrWA==
X-AuthUser: nova@editorialinks.org
X-CM-Analysis: v=2.4 cv=LrzAyWdc c=1 sm=1 tr=0 ts=6b280ef1 a=Um5+JYu69DgARmnbYJSeOw==:117 a=Um5+JYu69DgARmnbYJSeOw==:17 a=GcyzOjIWAAAA:8 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=lxD5f7pnv24NV6bUZaoA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10 a=hQL3dl6oAZ8NdCsdz28n:22
Received: from editorialinks.org ([46.202.197.66])
	by smtp.hostinger.com with ESMTPSA
	id iJ3XAvAOKGuOog0ABx3Hxg
	(envelope-from <nova@editorialinks.org>); Sun, 20 Dec 2026 17:22:56 +0000
Date: Sun, 20 Dec 2026 22:22:55 +0500
From: "Nova" <nova@editorialinks.org>
To: <mtk@man7.org>
Subject: Pricing details for man7.org
Message-ID: <7eb51d1243c92bebce45f1f4@editorialinks.org>
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Cc: alx@kernel.org, linux-man@vger.kernel.org

Good day,

Nova. I’m contacting you regarding potential content collaborations on man7.org.

Could you outline your pricing structure for publishing both general niche content and material related to iGaming? We would need 2 dofollow links incorporated, with payment made once links are confirmed live. Are there specific word count requirements for submissions?

Talk soon,
Nova
