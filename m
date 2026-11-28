Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875467;
	b=qI10I0QPDGnntWBEfTkTHNyaadtvxIiyMUZk3oFYdVUz1MMVJUa+w3I5hJBqK3ynWEyd
	 3h+o02gRrdvb2IQ9+odZf3rpo4IZjR44pUmm/VvGo0KKudhDZI76l2Z6bZ03IDK5QGfo9
	 5ZyNXD9tV89pM3xw5QkB6jMWYAFcHG7qAfoZWYJl2BP5jHD3WL74iOnsOajSDIKJZa/fx
	 jgROwe6z0DY/uNTuAvcsArhijDEQytKOZcHI7DfSREsVFSDJ15qHvX5oec7vF4u3K5Fmg
	 kgvKg6QK4vaph9oDcm8Irr7HWHANH+AC9wcd0AXi53dEscAldRsWT5KKjPN2a678svQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875467;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=cuefkgMavM7Cy1zDZ3RGAEI8PXX4KvLTj04FJe6FwUA=;
	b=3TC1RQUbB31mA5R7fE6sLjtHPZ3YR4YHEfW9x84Sw9MSFQLIYBvRLZzDdHOuluWouZFb
	 VC/A7VBlwG/HVenVm6+935f1+/rfTmps1OEwlnA1tJ4SuFMGoDMgNzg5/je9t3qHT5u3G
	 aPIewfo3jQo6saNnbubx1Xxo7NOKyf+1mNRKjsqESkfNAd1DnQVlmE++/3kA/CiXAaATA
	 kBOPgJurIKA93+bxnoCk5SJzy/nAOfR6wOWjrWtoabEKplGHmsd4Pe7vab1IBCfq6iNRs
	 cT0Rj8sgRUqtxRx52iR/wLuHtvpjdktdnDYgzevCDNn0bB6WGqHEmVpWOcRLVi5NJ8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=A9ffPPXw;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4E58606A32A
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4E58606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=A9ffPPXw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875449;
	bh=cuefkgMavM7Cy1zDZ3RGAEI8PXX4KvLTj04FJe6FwUA=;
	h=Date:From:To:Cc:Subject;
	b=A9ffPPXw5sFnOpdGpzYXnLcrxkCbv2i6geulIqfWiMSn7QXGHd3f20vZYiStRDsxH
	 we2SyvIgiZUHL+GChXECzCwLHkrDH6N1IIwvhnii4VBEnvqTatoweO1uCcp81b5vmj
	 hcE7xSh7tbcx2zGBWbBEagqGE2/oDHLVAab3KcEsZen6dJwqudYZ0sB3OtpHLIkUsR
	 /sPehlIXvCzssUJ3kI+Wbz5ThTv/+oHet3mopCmqo7GsIO8tdoOX0ucOZkRcj3yM1L
	 GlZEO73URx03rjzwr3i8XGWPoWRNx19leUdawH4++zyhlxFwO54oxeDiGcFjsWBkcR
	 1H7XZ+OtXX5bA==
Original-Subject: Issue in man page console_codes.4
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 0000000000021860.000000006B0AE279.00232E1E; Sat, 28 Nov 2026 14:17:29 +0000
Date: Sat, 28 Nov 2026 14:17:29 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page console_codes.4
Message-ID: <awriedmGUDnezqv3@meinfjell.helgefjelltest.de>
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

Issue:    I<vttest> → B<vttest>(1)

"The I<vttest> program"
