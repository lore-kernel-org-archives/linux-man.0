Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875466;
	b=GHMIhY98LOQSywbUprD+DEseZMC01IWN8Bcndn2dFU8U4y4gm+iWWq21udgyJ+DNj1RW
	 uoE6xMPs52weUuNuoErWzM+kjzE37PUKYDmQ+/h1l6GYEtg3U+KyvfrD9FWiJTQUSBQsN
	 fMhWiw7RzyFPraW6yeT2ELkqD7ieRvCrVegQgVuvAX0nBD+R3XGG0JwHPopduaveRs3QQ
	 oBtRlDBj1V0Qij/a45+rOQh+TppmOlrzZTp1YONSKPR6Tq44L6gE9CXfGl0ljXYUj0r+7
	 uhRlk0vS9widCKiD2Hhm4waPcm8HbDkwJ0v3DY5/Ol1PUDRSnElyAIhs98W5572n6pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875466;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=YR07AAgljlItBOdd+NPipZ6ef3LPuOK6cjO2FV+eBnM=;
	b=Qi5pqhclnLu94ETG7EVEnNFARm6307iQwn3kE8tuTqrMHoodmcku57PCF+16IU9QPbfQ
	 LvkerEtDUb1CHD/FUxtRDbbaIF8bvrh3GLPxDVzde+9qBIS3O03RYRGL6KOaDZ0e9rmN+
	 2NGrycLwcgxU28KYcoNSkeD+zGMJvE6Fzg8K12Dhtgwi5JqWwFFncxJXYpMkf6tv+E78e
	 LEq4HQLghwBAX2dRIQKMpDHT3STuK7z/jncCBXTUWThTH3SNZ1jhDqZN5KIGWwYXHFYVq
	 F+DbvggtODTB0CT/V5Z92jVGieWb9tGpCvyJm1360VEvFUZwadlRvuLNQFFJXH1y4lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=ifnzwrAN;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C731C606A336
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C731C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=ifnzwrAN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875449;
	bh=YR07AAgljlItBOdd+NPipZ6ef3LPuOK6cjO2FV+eBnM=;
	h=Date:From:To:Cc:Subject;
	b=ifnzwrAN4zIWXSoM8SWEd0klqk6qkAcIpsBoyPCoK06/iYXAt9ReHw4kqOUCbAi6z
	 587PwcVtlEHCRs+fGYormrYloq3qm2P6jvAPns546pnK6bLFSat9zvcojoXPojRmeY
	 ttyg+ANG3pF07eEeP0RLNOYP5VwroRkVBPFHoM2mz92rluMMIrakskFC+3E3VxH2cP
	 dPeN/iuckpnagQgqWPy3nWyh2lVgoXAeAvJvV30ilr0iycPM0yrP2MS0/H7QH5TghG
	 abVc7Vs7795ClrGtY3mQbyG6UEpYl/ZTxK54SLUvcM3op2F0sg83JuIFsQm2oN6LQB
	 kyeDxA2spFy2g==
Original-Subject: Issue in man page wmempcpy.3
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 0000000000021854.000000006B0AE279.00232DD1; Sat, 28 Nov 2026 14:17:29 +0000
Date: Sat, 28 Nov 2026 14:17:29 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page wmempcpy.3
Message-ID: <awrieVkx3nCtPyaM@meinfjell.helgefjelltest.de>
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

Issue:    The → The function

"The B<wmempcpy>()  is the wide-character equivalent of B<mempcpy>(3)."
