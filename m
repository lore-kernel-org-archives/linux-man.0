Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875460;
	b=YWT8jboTGONzuxRmzgSD2RFaoIqGv0whFj+ROEdUDdc/VFJgL1YTsKOXkkWngy468nZ3
	 RrvIK0D3ixdm4BLU6guPceQd1FZlKT4yWKFGepQCokXRMnk2JNwM7b6WOHV/4gS+5H4d1
	 Eq93wqLlyjKjrfzm7FsXJRH4s+HPeXLSZs+/UZpeeBABQ90e6xDShdexT6hXp0X/Xha0C
	 TjWRNCS5VeNUhmXc+kBjrthod+EW6mluBaJN2212/LSxybjZ1plbfk1GSQe8xZqglO/pb
	 dqCOgXIHF6rhS4YvWGhu1h48rTo5ILveYwSpXXZglWZBKzFoXDTl7HDiBNYqz80Oa7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875460;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=doCGJW6lU2kPCiLpajU+KKEeZqHYlx2yVhfkSV945p8=;
	b=FKRSHQoKEAZKLOiaNabJPPSR1thR8mdlAwWceqFuQd0D2iBRlucN8aoaP1HwFZQtBbtq
	 Y52fYyhXn0e3t8QceT0xqWSlq6+CgRMRNGCy1hm6ik4iQPpgBqg8Kix5hu9qxt6DdTo5D
	 +3ur4cycf1+2bqLPvVBFwBr7ZLk0b0vINu0v33/J3NUkFlB5+dvxVP1oKeBaOGcWguQzf
	 XZd/U+EcleO4M18UEwXNZezAzKbcJpr6z7VsV/FLWlcXHBlRyVE7c0WQGCr6nLyAXafzb
	 J5yb/jAaKEejfKPfpRKSNqlz5cVwKn30t7AWv7qV3MSM6hgut2Sx+9jjGb6de3yLAzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=WraVXkJj;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72116606A324
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72116606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=WraVXkJj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875446;
	bh=doCGJW6lU2kPCiLpajU+KKEeZqHYlx2yVhfkSV945p8=;
	h=Date:From:To:Cc:Subject;
	b=WraVXkJj/KB7NGi1ctUC/T8DGsc5SewDBkJNRh50W/KkPSJNSGerwPT9/s2Jhha33
	 rlRKYt7Dd7Hb9B4XlBNXSUfOLtCGCsmZnkeKcC0hVZPWZMq0iAyzTuPzlI8C5vJ0c6
	 IcyAAPPcIl0z1AHpP/gNw61OyXerSFZfEQgsyWx7q2njF8vLteRo0Eq6CtfMWZEVz8
	 r+05jHmFqoAOyTKkzvBBk6o1dpx80E4RnYS4GeuNcOp0fKvFv9/B+9bvW98xIjPQLh
	 ggAZelTSpUUqVFk7TOgyNclmDwcPCCiIFQWXvnl5GukrwdWV0h3Gv+eyMwfCNxZJ/A
	 8/YKJB4w9KPeQ==
Original-Subject: Issue in man page PR_SVE_GET_VL.2const
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 000000000002172E.000000006B0AE276.00232BCF; Sat, 28 Nov 2026 14:17:26 +0000
Date: Sat, 28 Nov 2026 14:17:26 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page PR_SVE_GET_VL.2const
Message-ID: <awridsd14CaQgByD@meinfjell.helgefjelltest.de>
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
X-Public-Key-URL: http://www.helgefjell.de/data/debian_neu.asc
X-homepage: http://www.helgefjell.de/debian

Without further ado, the following was found:

Issue:    kernel source file → kernel documentation file

"For more information, see the kernel source file I<Documentation/arch/arm64/"
"sve.rst>."
