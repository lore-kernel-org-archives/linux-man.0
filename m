Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875463;
	b=l1I56I0rTIdzBV3CvxPlMMIK0QTQsoOHlIKjdghkckBHcTxZxRgX8A07rRfAGJ/mRlDh
	 bqTACWpk8GhWL6Hu1nCdp3dmEufX9g3uhD5fTxuXJwVZcNNHTKf7lJAE/x9vDt1ZeR4lL
	 L32ZvQziv0rRVf3gwS0R3FlrqISmVf70UanSUu2iRvuoZPdR1CqHu5Ju7V8OsjQAokJjY
	 UbGEcbVYkwaO2+QdDDoRFoaqasM6jLIkSQeHSG6+6Dp8SfbE8aD+Hw8LqTkKg9ITGY0o1
	 oM52y0pUYf0AqdhKIJEPIB73xkpksXJlpc1e04Jj0aOFoqkH3YA9f/ONNgs0aEAH9PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875463;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=mR6qzZaBsKaXhnasosQYMuYQMzM0HBIujFhQ6AzyAmI=;
	b=TCQtgOB9QCJWrHgrB3+TTTFbSJag4/QBtpVOlZppfvxZGfbiKScDod3orwhwn17JXx6c
	 k1z7uMTX0mzP6A+qCjiDP4AI6sNhcaDx8w65Ine29ymiLdDNdCi7qXakbj9+ZvL+v0INC
	 LEPTM38woaCgbNF2wg5YdIHdskUlVTf2saTiy1munbMJyhmpoQlIbmhY1J/0nBjYipCxk
	 APGOfAcWNMXVjItE/CblMwBSY8BZQo05vIb6cGlZXB4Tri5LGiPjFLA1wVrNdR4tBwsFs
	 HImB7U4avlKITEKBmmFN+Kr4zqG13VduRxXQymbtIXRhBDjgFQFcgYYniwcPCn38Diw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=YOIPDV0Y;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C02D606A334
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C02D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=YOIPDV0Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875447;
	bh=mR6qzZaBsKaXhnasosQYMuYQMzM0HBIujFhQ6AzyAmI=;
	h=Date:From:To:Cc:Subject;
	b=YOIPDV0YMDk6mS47TthCE16UysAGx0E1UQaMrp0wlVA0WtVcAItmtlD9CNQPHiV0W
	 YVtXHy0e/kXDVh7EqJIurCnZWziQtCbqvbTLd4DZJXnHV1W3Ju9d8lNSnMpHPHPCeN
	 gsVT45z8I5bI2ibvgwv6VFygzon21F6qI3c8tYv6ybsVNSj46sYPrVp6aH4CJQaaMH
	 H9M2eiPtda3ZtjhljFMu0y5giCCs+8524wIHzzVAhQ1IWmb/ERnsv7SgvMvmTktCNI
	 qqU1LxAvz3l3o7BU+neUW42GqEYqbGuvzruTCVSz7klC6A8WWBhHjQ4jEVgiLdqASS
	 2t+qWFLEopYkw==
Original-Subject: Issue in man page standards.7
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 00000000000217E1.000000006B0AE277.00232C65; Sat, 28 Nov 2026 14:17:27 +0000
Date: Sat, 28 Nov 2026 14:17:27 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page standards.7
Message-ID: <awrid1A4skbR8c2D@meinfjell.helgefjelltest.de>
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

Issue:    http → https

"System V Interface Definition version 4, issued in 1995.  Available online "
"at E<.UR http:\\://www.sco.com\\:/developers\\:/devspecs/> E<.UE .>"

"Further information can be found on the Austin Group web site, E<.UR http:"
"\\://www.opengroup.org\\:/austin/> E<.UE .>"

"Further information can be found on the E<.UR http:\\://www.opengroup.org/"
"\\:austin/> Austin Group web site E<.UE .>"
