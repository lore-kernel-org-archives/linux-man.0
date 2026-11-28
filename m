Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875456;
	b=VaG8CLSqEpSpRzk618lwq2ttlhI1d+eJRqwWbk2HGvrX8aQoSjZ9pkh5P92+MztO5sum
	 2Sc2e6mbpZvj2ZETZbV6XiPi7w7tzPkRB44YIhsC4hGGLYGxxTx2gI1fp87/NQArsE5iT
	 JSmAt8ncIRBYNk25KyKqfxCFBx5wceLaNmOXizoZ/tQvrguQTvXoFpZiSQx5wven1ZZDG
	 1b2me6UDmjSZtQAv0lURLwehLagaZyUGEh54TY9yFZXcxBGXrznvRyDLmfIMgkBUvUtXJ
	 GxmFLBi76vVRS41y2IXNxmjHE5QVpTcfzs3d2xuaoxMl92gdJ5QXvO7GAH0wagLkqRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875456;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=Hdlt58LVN5sMoDLqOlQGFHLhwwyCz3HRvTo6mEuVwqA=;
	b=R+8UogKIWKK5OMTMFmc+YIcJ1C7a3+u/uAjfYobZ5mLVd48navdTIWe6TQeVPGW/1qUO
	 zSRys/k8cL2cGMTKwI8wIi+cqHlxUGcndhGyW+EcUK7jy7+flf3dPwCtQJx94NXOm0Trg
	 G906JPVkbDw9SeoyKmZ0McPBLtuciCAjxNS1ZoOYHG1eCsgZX/awHQiCEujL44Yv+anXC
	 hqp33bx9gWIIODYvZREwZJVbgXO1REZfaffzftuw3nBAY7TXobIxjltNYGb5a+oJkOo0x
	 6DkZHuRBm1PM6Ws3bjjZ8ZMUkjI1rCcAgaZXUOMiK1/JkFEecxJp5Rz3VhTq5dvqwdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b="VidD/kkY";
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3318A606A326
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3318A606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=VidD/kkY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875444;
	bh=Hdlt58LVN5sMoDLqOlQGFHLhwwyCz3HRvTo6mEuVwqA=;
	h=Date:From:To:Cc:Subject;
	b=VidD/kkY9EG/HnoHAwrpcduC9bTVIkxpmBW1P6yzTYiU3gRr5NrlO4uy2Q1NywGJ1
	 nm9KbTal/63OOiiTl6Y3wiYHFG8bHxpaSv7HPbh9Hm2+HU9f2qW2le1bNnJ65InQKo
	 UGUEQpvja5wkfDvvosGwXJw2DjxZA7pfrNaM7gMYHIR5EheaQZgXPKnYFN5e7/Cn5Y
	 qrokQhZ2LPXfKSvPPEeOqS3DYaxD8wWQC69H9uUlG9RnSK/CIqbMeqS2rOIqa7qvfF
	 vmxu40pA3+JbtN/X9GvlCTejHUXIUjg8MC6TOjrsjt9CSqZE7iLxRf88HyrVi0Ra/w
	 pTTkYNOauMdSg==
Original-Subject: Issue in man page proc_sys_net_ipv4.5
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 00000000000215ED.000000006B0AE274.00232A58; Sat, 28 Nov 2026 14:17:24 +0000
Date: Sat, 28 Nov 2026 14:17:24 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page proc_sys_net_ipv4.5
Message-ID: <awridIjrNlNSTp74@meinfjell.helgefjelltest.de>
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

Issue:    was → is ?

"B<connect>(2)  was called on a socket that was not previously bound;"
