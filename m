Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875451;
	b=hQYnS5HzdlquDE5lFE/9aa7omCgfNM6yFwDKPvqlkVGgXcTeL0+hsudJYcvbq7WU6EkQ
	 MlIA2FIZ1KaK72RPBCgqT81c0InEM0Oxc7ku8imkLA8j3d9OyMpAvPrtDFGK2tyZhknhm
	 lG0HMrNqr/QXVkkBJ3/eRUkJtJF/D7mLcwud9wIfrYTqE7gXVWEZBcjVT2SI+yLxTkRy6
	 WJuBx7UqxNz4CjtPy5k/grnIL/gu2OmKHQej/DwUBvkI5M3z/Gz/sFF8hFPX94bLC5etn
	 +wDh3LcxSa41pN3KurqGpqOZV3EGF/kiLFWzxtfia3BBg5Tbq8xT3ulDdA/WP7R3IZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875451;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=dpVybkhBMV3r92Y7YXKR/mn7/ihRkYnD10xNoQysCNA=;
	b=NzqH/N4vg8E3DfELSqzOwWloGUXKt5Cnt6h/brhGvP2WIYBVn+aFd2UXrKpClpk/Zn0y
	 CXbfUFQAhRJ4qeAFl4QhezLIXe8166OUmsSgB9pEhMonf1QuDlxRi/yiTCvKrc+NAtM4m
	 K/XD0KSj5A+XrdPBZKmjiFWgfQ6KjFFEaLA/RKuddTH3RgHDnbWEaWkmU5QjqKOwqHj+d
	 mjFsxHMHrLYlsqwzbyET57SMHkJGf3YQwtf1m02N6T6Sdz1kYmPHW5V3b09KaMjgrT9J0
	 q5FD1YCoP0g83wm45lXn9CpR4WFWwFZa3TYSMS5QJKTxZ5LAvXRp3RYYOdn4I88eh6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=q9dgP9og;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD274606A31C
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD274606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=q9dgP9og
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875441;
	bh=dpVybkhBMV3r92Y7YXKR/mn7/ihRkYnD10xNoQysCNA=;
	h=Date:From:To:Cc:Subject;
	b=q9dgP9og5XM7aQ2V6F5qFmwYZXSU8qSkZKcg23jw5wp/gvTwEJnmIK30U2qZ1WuZv
	 318xBGOLIF6d8ufhiNCpMFe03uZaSo2aCsaHRYEGN/0mYLcHELM+cr23SB2tscnbtX
	 YhM0aCoChTRlGC7tGzPYVIy/0Ir2c0YW6Lk6eqC2eNezhw8a035g/nstBxD+BmwzeO
	 TgPDu94Jctbvhx/2OJwD71g5J+CxDwON0nCy5CgCrMYa49sOwVuoe28Nma2+bhCiHV
	 qhhMtlqABsZTlq9oSXUr5FXJyCbC1+njOds++h0psHZndY7cQEXUPRogCCBpy7JHDs
	 ZwRE3p9RSb4qA==
Original-Subject: Issue in man page fmod.3
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 000000000002063A.000000006B0AE271.00232830; Sat, 28 Nov 2026 14:17:21 +0000
Date: Sat, 28 Nov 2026 14:17:21 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page fmod.3
Message-ID: <awricdBNlfG3QpgX@meinfjell.helgefjelltest.de>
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

Issue:    372/360=1.xxxx => n=1 and thus as result 372-1*360=12 Why is this 348? Running this in a minimalistic c programm confirms the result to be 12

"The call I<fmod(372, 360)> returns 348."

msgstr "Der Aufruf I<fmod(372, 360)> liefert 348 zurück."
