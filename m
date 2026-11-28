Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875455;
	b=vJii1bogPvJG3s7Q6as5+Xw81lpJo/AeN9J5V2hguoYimahmmgGoMc3H7RtwdfBZkmw0
	 XYH9W1gHsc6Tl2wavdMmux5Yqc/t6pPNaDHh++mYtjkng52ynDwisbtH3Y+VH7EJJJ8t0
	 Kmo0CMCCw6E08UexwdS1EDVQd8I+um0waMWnyR62SSYXLj+w0hWRneGx22sJ967IVV+P3
	 JWlgI5FbkWEUijPwvHYogIJD27AKtOPb8Bfn+TIdrN3L53BiURcyeCrVQpWyNzZSrda6T
	 yIGMrFtLpxgtz18J8BiCFrw/xCuSfOl08CjHLdjwnU+AuRnCtoWk/9U9948jN99WJxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875455;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=6ZoFsIOZ7CPPB9Y7xJy/DWwDza2uAMWu/g35huvst+Q=;
	b=5UW0qNA545aSdZ5IIbt+eGqFRBd12hGyiBlkbwZYisfRnd4RLAPY4Q6gFoRKN9gJS3K2
	 IADLVDwp+AS5Q9vDVkdcJ3Nk2hDE7LVCT3cn+lSRg5zRPRqP8oyj9V7QwuX3M4So/Kr6R
	 f3eotN5Sx2QILmNkDC6NlLGTflVXExgVVi2YtwG3Ft+bj7pJdHxFm9hzKhtw4dQGbUpg7
	 le0xsRZWXmk8Zo/88NGryscEHizL6hctT12cR9bCSy9aS7iOWykRTnfqlZzlZfrUoE81d
	 +sONekbaZ+dZygV45YJ9SfU31gxqJMrY/rSEWkSuFMPyBQZzU4PXUj4ZwF43H+28ZEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=njk2TmEu;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1260A606A33A
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1260A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=njk2TmEu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875444;
	bh=6ZoFsIOZ7CPPB9Y7xJy/DWwDza2uAMWu/g35huvst+Q=;
	h=Date:From:To:Cc:Subject;
	b=njk2TmEuPqbOkdfWEMKxi4FDTph+WolVpQ4fhaOyhzfdC2Q5z+29c5A1ZzXXXoE8B
	 kpqe9fr4pW8wks/6wOTJnKtcaxw0oSN6EtEBz8mwoXTCD5Wl2iDPXwJy4pQiwnE5g3
	 9Q8nOjGDMu4XLJt0dYpIG2Fep5I2a52OuwVUT+QpRkvh2zBbYCbPzHyPPZwf3He/b9
	 lw8h+LksNbpQ7E2zL0yMep1VsQDihKEN4+V9v3SETPpmYfkGMxsRWJLaGcpoCW34rk
	 dF3szEtlKkM92dt4QVz5u4qMnosywwLgOwn5jPUG/9+gRYxLkAjvvWQvPCkTq6B+4m
	 SWV1SjUQPEyJQ==
Original-Subject: Issue in man page printf.3
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 00000000000214D4.000000006B0AE274.002329DB; Sat, 28 Nov 2026 14:17:24 +0000
Date: Sat, 28 Nov 2026 14:17:24 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page printf.3
Message-ID: <awridIEDwo65yATB@meinfjell.helgefjelltest.de>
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

Issue:    vdprintf, → vdprintf

"printf, fprintf, dprintf, vprintf, vfprintf, vdprintf, - formatted output "
"conversion"
