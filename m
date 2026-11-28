Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875451;
	b=KLwPIBNFAnuExXfsPu+kQRcZcUJpp8DPSYFZ4IbsOtOucXX8aCzC4WaA4FbhjMNMxizO
	 Lz7K1hyk1JZ60/koH1xR4ZwNRTprekjt0ZCbCWusBSYaYoAgQY8+DuOcdAXJHovtM1lAQ
	 8PPXi0KQQPdTn9+G2cKHj3udoR9nsQWKpgE8kkI8SAdaLzrF1BxHzIk40tHYoE/zWlEJg
	 5HbTTxosa8NJAO6zZYUWknDuXsU4gnyNxgV5d9RZ3IbjYmwJuM8nuFwoi0c5n+zeVvSHf
	 jU2jFSdDGKtdd2l0YUby/4hQn4KUo1E1qwzhjMUc6dqo/H433R7fbuRLbRSmQcT9Hvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875451;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=imjxZuszdqi8eBNvzjMeqylzYRkbXDzj9E0YGAZN130=;
	b=P0qfBYyS1eN2COktESiMOagLQoH417aBfn2bgcbUbCoQxD6puxpDBAy2G99cYsVAetiK
	 29XvxYzIk00KWPrFVgsKyr7CPs3Vr5l9sG6udWqZesQWrOIxC4cOTW8wu3IrcSYpTtkif
	 VfE6f2mbd1UdPyb6GMRgPoZ1684SaVh/B6YvJz4obLqqSZVZw9Gez+KOrlstprcQ7BJ9p
	 rs4LOmfkZSA/CKc5nA0JYH3Tex2yz/kcJyHUYSe5YB+GT/tfABkOS9WaUD4sg1NHuka1z
	 3Wto5ouqWzbl5Bn7rzIECcFArdLrcF4B33jB4etwlsbj3AYQnutrJw32klvbnEcwHwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=f4tODM+y;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD675606A321
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD675606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=f4tODM+y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875442;
	bh=imjxZuszdqi8eBNvzjMeqylzYRkbXDzj9E0YGAZN130=;
	h=Date:From:To:Cc:Subject;
	b=f4tODM+yCUhqcN7n0dyBBKUsjug/84a9k9tqpWfHrf5ndnGRmDDSDlPVLRjq9+5gX
	 vMObbxoclH0HQy2Qh8wbkMyfjJHNJGfEi7dTn4xFe2Ck1JljrpMYLP53aLB1n11A5F
	 t9LUAJkPbQBk/qcu3rsXZzJy3fNO8DUykI62UhXFeXcDYRuyRNjm4zO3y3XfB3v+Tg
	 M4UGSja+zJU5hcWySNQ1KThm5yJQ4g8VLvyWyKzXxvLHUb45sogPvkl6EMXr0p60O+
	 AgAfnt1D7QUqk0tjawsl7aowfxGOHOH0YjW/eJroFbbApM82JTAUFXLAa1NP2BL67Q
	 krVHHSKeWVxuQ==
Original-Subject: Issue in man page grepc_c.1
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 00000000000206B0.000000006B0AE272.00232849; Sat, 28 Nov 2026 14:17:22 +0000
Date: Sat, 28 Nov 2026 14:17:22 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page grepc_c.1
Message-ID: <awricuEJ6EqkQVuj@meinfjell.helgefjelltest.de>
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

Issue:    B<grepc_c>(1) → B<grepc_c> (a man page shouldn't point to itself)

"B<grepc_c>(1)  is a driver for B<grepc>(1).  It prints PCRE patterns that "
"B<grepc>(1)  will use to search for declarations, definitions, and/or uses "
"of I<pattern> in C source code."
