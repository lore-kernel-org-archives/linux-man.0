Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875450;
	b=E2+vCktM3pZMljOiILGRcn9xkHRnxZaCKQHmzlK0Kz3F2JFsrEn0dVTZeemPmptCw5S0
	 3yekCKFd8+2U7trgXmPogGUYIZLVZZYjRmRK+8XGpqUn8uYxK13JaSh66JHmD/ZcUcWc2
	 pYPirgg0IuO+Qb7W6JdI5IOg5ZL7kYw6VEwfMgJP1GykFG6o5ed5mPzS/Kuid/VwT4nnV
	 4DjHte/vCJfpP1BxVkMEbnDhObf68IUqKGEn5VAlfuk+/T7Avxuc4gzzeEgG4ZnvurxRd
	 ujcrzOTf9e61H6w9HmbYzg4o7ObIhL5FeqicXboN5XIvCnVO3mvMNyz3F/Em7qgrIdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875450;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=rVGcPAviEBxiv/SfODYEyR12pY7PFU5yNwoBt3oGcow=;
	b=BLamytrLvaMnf9oG5K3KIOR/8wj+O0um+uaz2yJltP4adGklhmqPbVpFYi1EW7KNfuAy
	 qBp16LMwiXqPaMUeNVcek7sWxn1CreyhAkMu8roZir7Qb1hnE7OSKjS+C5upFbNqtYLQi
	 UHvwAq33kVyo0jpTV4ze9bv3erlCkFqv7cpBkIoetv7pyD/K0ZFI3V1wb/aV+cvGP6WCE
	 /R4W2IXMqVsgWp66T3Nd54PkofpKT0lp3Xwgw6RFV50ZQihV2GhsV7oiL60nrsNX+OW1k
	 lXgrfHXLxhT1M9xsmZvK102EUlK8oEQU5TgIkP2VDqMi3yGldsDHweNv3aRIkaCeUjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=DUDKnFOL;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 385BF606A323
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 385BF606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=DUDKnFOL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875441;
	bh=rVGcPAviEBxiv/SfODYEyR12pY7PFU5yNwoBt3oGcow=;
	h=Date:From:To:Cc:Subject;
	b=DUDKnFOLEdYCGJMiUx+z2GacYbPhK89qyQaemQs3DesWpXeAcSHI3+iwkgZKIq0qi
	 5ZojhSem32D3J8YXOlps2Hxc5jWK8Y490QpfCvhZGdm6V+2vjtTwNH0NUOdi6YpTzs
	 Dt1c4FrOm8nt9jY4ojEutH9kbZhN5MXrxVkz/wVY6aAt6P6vIMYAobN8y7nqDOMNLR
	 Gs44O2yVC6Fi1sMMbhBRATbOOSY4UkDZwzxKrDceUkvc+kGVH2Ro7nj7WLdm/cq64f
	 OZV2chixuE2ckYMgfawnPOa1salgo0Pu+LkfpYAK+bJ40gzi3AUERjLfK3ssaHOhDw
	 b20X6ydxUCPQw==
Original-Subject: Issue in man page feature_test_macros.7
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 0000000000020455.000000006B0AE271.002327F2; Sat, 28 Nov 2026 14:17:21 +0000
Date: Sat, 28 Nov 2026 14:17:21 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page feature_test_macros.7
Message-ID: <awricW5uPDBgQKUU@meinfjell.helgefjelltest.de>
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

Issue:    I<-D_POSIX_C_SOURCE=1> → B<-D_POSIX_C_SOURCE=1>

"Equivalent to I<-D_POSIX_C_SOURCE=1>."
