Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875452;
	b=AC43B6tIibyEu8cMO3Bd8eI/hX+owGNyoqW3Mk4uk8em1dSWKcBlMQfIDPz0o1YOlIR9
	 2UMiN4vodmqd+2n4xw65UztSqphpGglIA9u1od6m7QP3CZsw5eaVSnGqb8XpDk2xT1Jke
	 b4VAyFt0lxaeg96fFwXroflDE3g7Noh7o7xv+G76bX35XwGmsGxbjBphkrex4M7U4L26p
	 3CfQETzCttJU1iZGod8/GtrPWqngp8BncarAc4jrlDopyk4anJRQu58jZ3eK3BigOMzJY
	 r6UIclxBWXADSDnPJzPbQivc04QzRU6fYLvmfkI0PNzzgNJKjfGKgbJlB0mhhcWwxOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875452;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=Eq+jeDJqhWGRyBkndaGsiS9Zo7xUsBpbviHVFWDSbo8=;
	b=Q7ZisBdKnn1mDzW5OFllqmA79ChaJN+oe0/QdDNhNWb34H+2aHYatPAuBN1vjHqNi0/v
	 mWZpQXAfyab20t8C6J3mZc3qNl9BAEzKMsJunETzk+08f/XkdyanOT99wpD6tcLD/gGUm
	 Mzip55mnam1kmz6c3Q18Bf0TaSDk9Ms1RZMspia/FqaDiVpVaFywNiJLwAyBxbDFRt7A/
	 hrQAWa98y/W2uycy1nVBgjirlTaOvY3eTVtyEf3zG83p6Lbg1F+jrXC1T84uS9hOQ88jg
	 i59q+gWzTsxafCeArhdZWv1Fhqjz13iEqcE2qOh3rA3sy1bqd74HEdS4c3XgC0Fg7BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=EgemitEF;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC8B8606A334
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC8B8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=EgemitEF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875442;
	bh=Eq+jeDJqhWGRyBkndaGsiS9Zo7xUsBpbviHVFWDSbo8=;
	h=Date:From:To:Cc:Subject;
	b=EgemitEFkarKmkmWJ3ggvIiKxz8GRxN0vcdDnbcMbsGsPjHeno+iR9G65Iiwwf/ZN
	 nboA7Ts0dcomaYnrojociXLsd6jsS0eOML8p9hRSH/9mLWlCy8FsS3ONH8dQj3PWcw
	 9sW8NRMFmnnViQR20XW+G1pbNjI+C8YFgOBMFn8gNUt/y1V5DuUZFoBc3wkFKJO+gD
	 MQ2VXJo7Lp7azcCoCGtitzwJLZ5uPQHYI8usDDxfY/0XWvrlqUId7faIzHcGkpRWLW
	 9j467gdaY2Tbgzy/MxcznAkKW0Po3WArYu1L2NcFkQj/S5IrFp4ChSUcHHe2d+b6zm
	 uJPsUH//f6HKQ==
Original-Subject: Issue in man page io_destroy.2
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 00000000000208F2.000000006B0AE272.002328C7; Sat, 28 Nov 2026 14:17:22 +0000
Date: Sat, 28 Nov 2026 14:17:22 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page io_destroy.2
Message-ID: <awricoQ0CNARgIaP@meinfjell.helgefjelltest.de>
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

Issue:    In the synopsis the parameter is "ctx_idp", here the “p“ got missing.

"The B<io_destroy>()  system call will attempt to cancel all outstanding "
"asynchronous I/O operations against I<ctx_id>, will block on the completion "
"of all operations that could not be canceled, and will destroy the I<ctx_id>."
