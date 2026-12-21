Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.83.208.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797817353;
	b=THaNnbSapyhOOLEVC0uMO8uXns5iXp7HLVNlv22t1Gs6FA/H3yQS34w1ULCZLEjnX3yj
	 HCij5WRrri9dw1qrWT7i/hJDt/4orZ8JMmDej5bZOEbhT0TG4VcW4O/1w5HSLVWV5HpgR
	 UePezkz0Yry+m/nHWZmPgd6ueRtkYbxpZi1SpatoOw9n6hOejgWe47Z6S+ZlnYVvqRBgB
	 4NGESGthl8JGne5BhUr2KBDSLEIsp6v6LRGtFSRGd4syfWSgOVmyubo7xRVl5CFEl1LLE
	 0wam+FHy+71w4C/TO4EYJlIHebh4TRKgwE/3p0xttrhOYBKDct38tSqNQ2rmxAmkWEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797817353;
	h=DMARC-Filter:X-Sender-Id:Received:Received:X-Sender-Id:X-MC-Relay:
	 X-MailChannels-SenderId:X-MailChannels-Auth-Id:X-Tangy-Cellar:
	 X-MC-Loop-Signature:X-MC-Ingress-Time:Received:X-Hostinger-Mail-Ref:
	 X-Hostinger-Mail-Id:Received:DKIM-Signature:X-AuthUser:X-CM-Envelope:
	 X-CM-Analysis:Received:Date:From:To:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Cc;
	bh=Fgem5h4oYTntzPSGGm+WjiDZqfP+lAM7l4ksPRezSu4=;
	b=NglyKbdJgi4o3Z05eo50LrUyT8XMueFcHYxm5RjgDYeeyD9Z+dQ17Z5b13+DvW5nIiA5
	 DbDC+1BTTAiWCBmcpP+8ijcWFPlH8Nj5ED7dbMhe0P9WdA9MxsTl/nJLX2xfwjiS1LWfw
	 EJxoxfhCG2rkDcKx8lOD91++AdxCnhz5M0R8PWCzVkoMhRqb61iHGOXPbVV1VYBdMdqV9
	 ggHab1vcaJ2Qh9+jjdQUt4YEZLAYzmmK9gWdXDwhhaxxDU/I2kZ+eNWYFxOFFInKTeUhH
	 Xc6x/NnhfDnqeE8mIGgjTc5n1/KONMG/ympu0JCNwaJpKiNpD83qaasjFivzzNnyyyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=editorialinks.org;
	spf=pass smtp.mailfrom=editorialinks.org;
	dkim=pass header.d=editorialinks.org header.i=@editorialinks.org header.a=rsa-sha256 header.s=hostingermail-a header.b="pp/G8TeG";
	arc=none smtp.remote-ip=23.83.208.66
Received: from gecko.apple.relay.mailchannels.net (gecko.apple.relay.mailchannels.net [23.83.208.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A610606A332
	for <linux-man@vger.kernel.org>; Mon, 21 Dec 2026 01:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A610606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=editorialinks.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=editorialinks.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=editorialinks.org header.i=@editorialinks.org header.a=rsa-sha256 header.s=hostingermail-a header.b=pp/G8TeG
X-Sender-Id: hostingeremail|x-authuser|olivia@editorialinks.org
Received: from relay.mailchannels.net (localhost [127.0.0.1])
	by relay.mailchannels.net (Postfix) with ESMTP id 38A6D801D70
	for <linux-man@vger.kernel.org>; Mon, 21 Dec 2026 01:42:25 +0000 (UTC)
Received: from fir1.relay.mail.hostinger.com (100-100-247-33.trex-nlb.outbound.svc.cluster.local [100.100.247.33])
	(Authenticated sender: hostingeremail)
	by relay.mailchannels.net (Postfix) with ESMTPA id 8FD8D801C1B
	for <linux-man@vger.kernel.org>; Mon, 21 Dec 2026 01:42:24 +0000 (UTC)
X-Sender-Id: hostingeremail|x-authuser|olivia@editorialinks.org
X-MC-Relay: Good
X-MailChannels-SenderId: hostingeremail|x-authuser|olivia@editorialinks.org
X-MailChannels-Auth-Id: hostingeremail
X-Tangy-Cellar: 55ec80817232a6aa_1797817345142_3294509624
X-MC-Loop-Signature: 1797817345141:3611464682
X-MC-Ingress-Time: 1797817345141
Received: from fir1.relay.mail.hostinger.com (fir1.relay.mail.hostinger.com
 [148.222.54.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384)
	by 100.100.247.33 (trex/8.0.2);
	Mon, 21 Dec 2026 01:42:25 +0000
X-Hostinger-Mail-Ref: eyJfQF8iOiJcXF8vIiwicmVjaXBpZW50IjoibGludXgtbWFuQHZnZXIua2VybmVsLm9yZyIsInR
	lbmFudCI6Im9saXZpYT1lZGl0b3JpYWxpbmtzLm9yZyIsInhfY3VzdG9tZXIiOiJvbGl2aWFAZW
	RpdG9yaWFsaW5rcy5vcmcifQ==
X-Hostinger-Mail-Id: c3d2ebddfcdf11f1be9cbc2411761c95
Received: from smtp.hostinger.com (2a02:4780:b:2000:0:1885:bb1d:1)
  by smtp.hostinger.com (KumoMTA 2606:4700:90:0:f225:a1af:129b:4ba1) 
  with ESMTPSA (TLSv1_3:TLS13_AES_256_GCM_SHA384)  id c3d2ebddfcdf11f1be9cbc2411761c95 for <linux-man@vger.kernel.org>;
  Mon, 21 Dec 2026 01:42:21 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=editorialinks.org;
	s=hostingermail-a; t=1797817341;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=Fgem5h4oYTntzPSGGm+WjiDZqfP+lAM7l4ksPRezSu4=;
	b=pp/G8TeG8NSUHfP5NF2ZndPxGpYSYBw/6VekAhsgzcWQcWltwXMcQ/fOZSy58SzeVn2kpr
	DLxHNwk8ZG+zeTJ5ZQKy6UIicjN02BYs+V1ZLtmBqos5aT+rN23dFu7xu0xyQT9x5TJbbM
	hqRg8nm1hnhXPrS3A/B/c6FKOgbiJ/+QKh5RDPAsNYbhcjl7nQGJPGghBl2hHnXWJeue6K
	/53PQpcUV9aNZr+/1E4DUL4o6DDrftRhroKn4a3ynykvAIIYgQUHe/DaDdfeQNefTgfSzC
	Z4h2aHvI2dlWLJ0DlRPDEZNiOGwPCK04KsldLpRVXZesiPcBOP2363GrbWVngA==
X-AuthUser: olivia@editorialinks.org
X-CM-Envelope: MS4xfEymK1K5XQC1CYaCuBnPD0xHogNZ9SI41SRq8oS9SLwW8jKbKcAFrCIeAIVsUjiw0SqCWwSKf12IA31Mn5Tv/rbjEBGpGHb0y+Fpymx21KowhNC9F9Wq vrS4Ec/OZqhvm0C9/54WpknsId8LGipXUWJdceJo/KF8mL9Jt6FBAaprwjvKLZuAu1wvDF+s+xLiHz7fXbBA+z0Cgkh0lruXF3TJdSiNjlcygjPUJBRWJtcH jpZaj9fJ6GLHAzQa9YItKuF6rEG3CNmO25CwZTFmf8tE9KlMjrcNHLfALtqvRdSB
X-CM-Analysis: v=2.4 cv=ZJmFmm7b c=1 sm=1 tr=0 ts=6b2883fd a=HTs4S8pAQzLTO6vAEp9Z8w==:617 a=GcyzOjIWAAAA:8 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=zdhYZlImjVNJvQC9rmgA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10 a=hQL3dl6oAZ8NdCsdz28n:22 a=RADZSm3owst0GkL05-i7:22
Received: from editorialinks.org ([2a02:4780:b:2000:0:1885:bb1d:1])
	by smtp.hostinger.com with ESMTPSA
	id WGOBJ/yDKGsuBxoAxlLz3w
	(envelope-from <olivia@editorialinks.org>); Mon, 21 Dec 2026 01:42:20 +0000
Date: Mon, 21 Dec 2026 06:42:19 +0500
From: "Olivia" <olivia@editorialinks.org>
To: <mtk@man7.org>
Subject: Publishing options on your site (man7.org)
Message-ID: <2e74463267483fb8777878fb@editorialinks.org>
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

Hello man7.org team,

Olivia here. I've reviewed man7.org and am interested in understanding your publishing options.

Could you send details on pricing for general niche articles versus iGaming-specific content? Both permanent placements and 12-month durations are of interest, with 2 dofollow links required. Please also specify the article length expected for these publications. Our standard practice is to remit payment once placements are confirmed live.

Talk soon,
Olivia
