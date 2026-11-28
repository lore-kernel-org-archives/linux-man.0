Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875455;
	b=RhiF78K1NnSZBgH9t42oVRoro5OjRTokQTmYTmxPi77gSQXKc+K3uKSO9gv44CRKAk5q
	 tTYdiuDpK7Vw6JDqJXp6BGgwrSFYc4L92+8t3xtdUlbveUUv3PgXINCHeavZPDhY9//d1
	 rY3qxnsuHxkVo9hbCoG+kwm9detYU1Jq/eRmYqwc1bB9Vc2t0dx9D35U+PYH4zo9sR2jA
	 Mj6h9xyV/LAjIVcp/TQ8U9DS0Lhytgp01AmFzEBQWS4exbSxDTT4UGBREIiqKXLKRNXkQ
	 TcrmsRhJW2zDpzCdeqDrJpXvbqc2GLHcMeeytT1m8atskh5OFfEb0ve1drCrfNXrt2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875455;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:Mime-Version:Content-Type:
	 Content-Transfer-Encoding:Content-Disposition:X-Public-Key-URL:
	 X-homepage;
	bh=s7nxoPdDN0URgAU1HuIIuQhTFKNvsguf85Wy+hk4OkA=;
	b=a5b3DljCIaviThdCWEqIx9wvlPX1I/L97y/suD0k69DGvWPzcUrdSiWWEZPKM7QmFg/B
	 lauAo0new5EGz7ixxqn1pUP1ojpnxX+RMEREYkGDtRF09agkIFnju/uBfBifPdeXUz82I
	 x1WS7JQ3tdEB29wqN9ryJ0KZ8excKMDx8CQuZBuaHGsLTxgjAvVMeZO5oC3cxL9Nk2Xx3
	 CUCBgbuxRQ4eRTDI0u/Z74DPvTYV83ca6/F/+qODm60dt/C4X+u2FlC2PIYeQrW0xdo3j
	 nixsDPz78lw8bClUmbYEVH4mTb7CmhDaMUnDnQ/BHcL3np1T7HB1rBeCwN1reQPxAFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=RreEka7V;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10FAA606A338
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10FAA606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=RreEka7V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875443;
	bh=s7nxoPdDN0URgAU1HuIIuQhTFKNvsguf85Wy+hk4OkA=;
	h=Date:From:To:Cc:Subject;
	b=RreEka7VKwXawt6eVXRkBqwhxsrYe86E3HBObIW+OfLhtm6QgCqGkosXiqU6jAo1K
	 COA7CQaLDLXnhCPZRNz22pvA7qjTYiHvXIduc0bji3LIljKcZSvhGqa87hIFZeYsiN
	 Ywq5v49zNCSKU5QEVlXc/UqcPQ6qDqbWxs20fJHNEPliR05ZKO1DILW9lNQ38dBAqX
	 INgY7r4gLXKrW7IcQCe2NpszxzhK7efoqFUC4ii31Sb+H1hFsVcjF5EJcO3ew4oMFX
	 IzKxoHUbyN3Z26sDXcRmCDFCDp/9SqiH33FFeTPkqzd+6dNI7Fl5Py7IGKp2seL9vo
	 mpwMYReYrrV9Q==
Original-Subject: Issue in man page __ppc_get_timebase.3
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 00000000000214BA.000000006B0AE273.002329A8; Sat, 28 Nov 2026 14:17:23 +0000
Date: Sat, 28 Nov 2026 14:17:23 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page __ppc_get_timebase.3
Message-ID: <awric_ajspgRR0LQ@meinfjell.helgefjelltest.de>
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-Public-Key-URL: http://www.helgefjell.de/data/debian_neu.asc
X-homepage: http://www.helgefjell.de/debian

Without further ado, the following was found:

Issue:    No full stop in NAME

"__ppc_get_timebase, __ppc_get_timebase_freq - get the current value of the "
"Time Base Register on Power architecture and its frequency."
