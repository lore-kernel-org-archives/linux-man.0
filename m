Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875465;
	b=PXXU5BR3gq6SF6ifTtEPtMHY56Hlj8DhL7Q8rM6HTuG87WXGq/LzX12lR99p6tLBMEdB
	 7O6r+gOMgvAoOY2awgI1QVjMH5YPAQQK1lOC7M7FfjN6+HM/9dx2FPJ2oXzf+Rz0CL2SR
	 rZ7GXzVwBhhSucppvK8I/cXN4DChd9X7gDLLqFa8yvL0vSAd9y5HbA/QM3O/EJEwC2rFi
	 64aieG8PxLKjJEwQ3R627VQo0W2qcRhE+8UfhCEHVDNHmgwigbDR4kHPJCZg4p8iMjqj0
	 CykucdZ3tuBYWyScAFrg+OfBYOVyCvLQQsKt9KXE/nrHHCu+3ZQwyRjLOUsA0uICUVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875465;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=qg29111quu0oPqVoiQshBnbzCUG59mEwlL8HnVUGjKM=;
	b=5lTr16p+Lp/sYt88dY+b1WqxcB7xkceNX/t1nnQk8KuKDci7BjIjqP1dFiUvnhXz/o18
	 NDs5I3JAOtaiVMi5fS0s7K3ZTSep9OLerUqV3b67mS+5WFnlGDbPXcF1ocS3O0rDuZbdH
	 sMMwR7kd6tut7oh2jnvAFh+vihdKFlvM+CzWU/sIPMP4TPFmKjmx+8OmFR8JXkERBO7ID
	 PguJ3R61OBwWGwVbgQa1eMMCfNyRZgzMf8DkeBq3j8xYU68EpMpvy5Umi8o+v99STWKpM
	 lBZHxNYquSAvHXc4o18c+A3GmX8ENJIS/2roA3aLXOHmuRf2Xg+fKLjWdg2yEQ+vpDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=u+fJAJRU;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAA87606A338
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAA87606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=u+fJAJRU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875448;
	bh=qg29111quu0oPqVoiQshBnbzCUG59mEwlL8HnVUGjKM=;
	h=Date:From:To:Cc:Subject;
	b=u+fJAJRUGki13zMTJ9iQCqTm2e8Zz1391dzavQGp+iMNHOWHL1nGTjwXyk1Or6CxC
	 AzrpItXalNUBSkvirvsnri+99H+9ecfx47njmvnGlzO4kIjE+e7m3ZQCv5qcYGQCuF
	 nbAAm575LIknfmznLHceG3UjLsVeqjaa7mIYZLFkHrB/zokyzHLOjsV3ErBS3ATAz2
	 q3HdP1WdFZe5ET8fFffq6tPmHXH3yaOS4Lv6MkkDGqEsT0+yr0wCfmilGyUQUS816x
	 mtQjHEjXwBz4UURgIplnP/LzIa3I6q8MzeKArgR4U+PVN0YQ1AJ0KQUWHhAwe88VH4
	 or6Rjdg+6V6Dg==
Original-Subject: Issue in man page sysfs.5
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 000000000002183C.000000006B0AE278.00232D67; Sat, 28 Nov 2026 14:17:28 +0000
Date: Sat, 28 Nov 2026 14:17:28 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page sysfs.5
Message-ID: <awrieFAr28pBf6HU@meinfjell.helgefjelltest.de>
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

Issue:    if it → if it's developer

"This directory contains subdirectories for some filesystems.  A filesystem "
"will have a subdirectory here only if it chose to explicitly create the "
"subdirectory."
