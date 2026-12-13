Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797146136;
	b=WqkIx005aQ2Yi9CgElgKHEbpP0qrpD+kR/O+sBWQyb36Q/OvQmzFJ4GgoJUKB3Jw93dS
	 8sPim34BbjNHOsVWwxFIWum5ywM2JUCbErA/TBiDdwrxWfnP9hKPJ5nlQJrsU0jUeHa5m
	 ch54ArKl3VAhKq5MYLRZBo4xPZsESa8DC1Mi/hXh5dN70B/HJbx9EJoDNHZXk1y9BdMPX
	 EjCRhNAuo8BJ3FOgq2JHZsJ7Anql0YRBCRMat2hmY+LikBAPcpqVpox63H1lN4NW9KBn1
	 NWff1TOUHC343X4oHHqcXOBurkhsqNwhfnqkW7QPoZaHWzn8NjWW+uRlkRDaebGQvcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797146136;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=C3WqgqwncHRMCtpm3K7D2jrmb2cjNDt5QGIWQnDuS48=;
	b=1I7WOjgYXcMH9DhKrGAdlXbYynbmziAtl4MiL3U1y+70/dbjT9iBe+LvrGKDTlg4Jf/A
	 v3O6o5Eki9steon7Hn1vBOP0dXVzB42ktNYm8iArNYHtSPSduXLWPcFdQQVRlB19B+nJM
	 ItOZWIDJWI1obCAx6lUfKd6FagsZ1KpM5PaQ2skIhWfRASk4xSd/1MClQ7gDkXqhOQB0T
	 YCQe9FvM7QTY7xEa5f1cGYxwSo0rp3r0EmRfHOtJPAf2sP64K5V7DcHfbQTQMttRydQXT
	 KHdw5xFlzQYpCCW6WA4yQsGhy4sS+ZQffwnGlNxl/fjxxnV3cC91kC3/hxEwqJ+9gmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=SGWtKr2Z;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABF71606A327
	for <linux-man@vger.kernel.org>; Sun, 13 Dec 2026 07:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABF71606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=SGWtKr2Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1797146127;
	bh=C3WqgqwncHRMCtpm3K7D2jrmb2cjNDt5QGIWQnDuS48=;
	h=Date:From:To:Cc:Subject;
	b=SGWtKr2Zksq7eoCQ76pWY0DPmezEIHAphBy8den8opQCf5ziu0R0d4JQEQAibRV2W
	 T4WiL/R+l8ly0RICs5fkONzhWSsUE+Q5FI54OzTSAtYT06PU3bp9DMXIZ7omFLD9S0
	 pYrSAJmvQ7O9zX6UHkz5Rls2KMxaYS1YaeYN6ltnOVB+/W0icv+82ywRCPkGqm5oAe
	 E0SgnjYAe4ArHN+W8LZ9PLffSo2ZlcVxY2R/D5LcuxLMnjUun9Q/SDfIBLaqJDwYtz
	 pE3GsLFcmGotLaAkGtMc83fFFsgSofSGiiKOKGZdHlikOVuBudSwc/2ml4+8sJJOPh
	 ZHQ2VgczR9ZXg==
Original-Subject: Issue in man page tcflow.3
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 000000000002062F.000000006B1E460E.0017C9A8; Sun, 13 Dec 2026 07:15:26 +0000
Date: Sun, 13 Dec 2026 07:15:26 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page tcflow.3
Message-ID: <ax5GDvzIzDv95cZO@meinfjell.helgefjelltest.de>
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

Man page: tcflow.3
Issue:    suspect → suspend

tcflow - suspect transmission or reception of data
