Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875451;
	b=EEphcRilEERiq5T4qTMsWGLFn5a66eI+tXjjCaa6mkKo7/+5jqCbTEjgEMsua8WH8hA9
	 fW1B30J4GxwrKhCcLqUUd2JBbNOS7l20vyktjpoVGLiM1zTYWoHICF/N3TjHqNu5ZtdXM
	 kb2GvvM8Pio8sbM8kBt2OEDSAA0mQG40AFf0DFWXrxltL4re8MemdMgKHqojRYlRe7nX+
	 nlhICDBhCdl8VMnLrXRVVa7eMJW9nZLJ7x5lLJ1PpMxVNEvyXcvOHCCt0mxZCY0uBZZwg
	 gNkp14qbG3jBq0+e6gcbg6oq4DmO2SX/Ej1gW/+owHu2j+UpC+IFE0liXS66J1Z7vQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875451;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=e/23eOBupKhia6ssyQl/04NAgJFaWHzJUa4IztZ6Ylw=;
	b=D6aZtpIgVMNwsySzN0LHpP+yqxT0VluCwNiFIJy58s02jTDvYSmDl4K3oiEUWAvESDLz
	 CjrLLqUuhjlGCSOHrtGBExlY/gr0WdCmP/DDt4i1uHbgucV7ynmKjw4aItHW+2sSOYb1Z
	 vsa466NsAvEyAPejqoM9O0Z1miG4VTfFq27GuTrLlKYFYD71+tyeiuGBQezBZCBcU8Gm9
	 FQCaayH3Yaks0mUXhNcSbVRw/6qm9uoxIfaFHdOcORPF08YXnEkneZBSvzodZfiKZN+ei
	 TpcQwlCdnkCww0pimZxzuAaxHGC0PMrGrdn9XeXhvThhoHur/O0KD60zOSCWU9i2HAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=uIU7s7NH;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD360606A31F
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD360606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=uIU7s7NH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875442;
	bh=e/23eOBupKhia6ssyQl/04NAgJFaWHzJUa4IztZ6Ylw=;
	h=Date:From:To:Cc:Subject;
	b=uIU7s7NHoT9cEvMeY0VT6oh7dYhHyB8ifd8oOhidJJpKaJRHN19Xs9yf1KOmSblgA
	 EKQSU8UMjgqwodnMWF/rJ9CJCHGuRpW6AXTQtiuEXTy+bFLb+GefNuCHvZgjOjFMb7
	 k02lzjMcfpxXyJBayMTBa+0yaGZnR/iMpezI3gYqymj9tQwO+aPc7is4fqazfAuGY/
	 5fI2iSvd7s9lPi2WVNS6eHT+CtWxUvlAt979TH8egB44dRR0qJ6S4P8Eurcj1Yw2XT
	 MiPPZw/uJiwhU2O50EIkks9NBmvNXQ572ruWtbIPIs9boA3RonGOjECFvPsSF8h/Lw
	 l+u444oTdZVjg==
Original-Subject: Issue in man page hostname.7
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 000000000002071C.000000006B0AE272.00232862; Sat, 28 Nov 2026 14:17:22 +0000
Date: Sat, 28 Nov 2026 14:17:22 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page hostname.7
Message-ID: <awricigiWEUvuqpB@meinfjell.helgefjelltest.de>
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

"E<.UR http:\\://www.ietf.org\\:/rfc\\:/rfc1123.txt> IETF RFC\\ 1123 E<.UE>"

"E<.UR http:\\://www.ietf.org\\:/rfc\\:/rfc1178.txt> IETF RFC\\ 1178 E<.UE>"
