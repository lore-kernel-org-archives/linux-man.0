Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875459;
	b=XPrFjltN+NJr+foRBFa5JrrwBtTUNV8VWkBcksLLoP2Hh5/zXtM4IvbABbtx0BiI3+1Y
	 fiZVJswx4JPH3omsdwWNFgF8cX5jRMAR8F+xF1XZ0RN+L5jbC/7BUtv9RSIEG2qMppGRZ
	 K2sixter6G3iLMN/Rd7FkeRm7QMT7uIr2ztgzXXnBgwXBT3ILY5LTcO52iRE/lvecGldF
	 oAPF+Y52/619trblTM6JMN2wh/2A6qLlin8RuWVvTDkG79BRulUIq8Qzhf9svtWCm5rwU
	 32RhhVCB2o8NLYH4H0OQ3Zn7zJ1GpuWS2XNZ/sIOUkzVo1kjRlg+YuZ6OZXaZRbhlRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875459;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=ihxo+1oUHQWyV/1kWVBq5Bs2zM4zKtetq5eU08uZ0A0=;
	b=SaZtcxVZLqOCOZILLyMxjjRCTZbZ8EWAInJFQrADwBYrKRM4MxdreMd9AiS+p0oxBFvE
	 4yieqmz0bsOyWIKceKYw1mC8OJYdRXoekDtkeX1NM5/cMvn+iBOl1WYJ4z6lmGEv03+SN
	 vJxg1fNkxVXBTnvgUN1OMO0ZMs7E5OfMDjDyxxJeWOU+hSSptUF2K7fjTN35x+Ogc/e7f
	 +XT/+mm3SufESijc1Qat4HDeAqWrWA0MPQwFKagnneVdVaK3+AItiFoYlHo76B1O3SJdi
	 s8BdySIfayOGdwYqKfC46nO0+tGvdp4G4+3HD4GmYjIHOMq6wbrbL13SE3+E2epBNIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=nZFDciKf;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 631D6606A33A
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 631D6606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=nZFDciKf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875445;
	bh=ihxo+1oUHQWyV/1kWVBq5Bs2zM4zKtetq5eU08uZ0A0=;
	h=Date:From:To:Cc:Subject;
	b=nZFDciKfgTtqUOqklw5JBIllNBLlwiK4Nz98UteD3U8SV4qHnXVopWaoYQgZkZXWZ
	 iufO73/36cdAKllbkVNyxTd1wU5BdqLipDkz81vtbUokeNGN/XwUe4iekfLG0eScya
	 lhIKaf67+W7d4RqtUBzOWe899ZKXRIdAWQFQrYUCxx7oo59iwzgHJTaV2wtF4FFhGn
	 9bXtXTw9S4QMSSbJpxb3aa8L3W/ZRR+JA2nGIaHQFnK7efdqPmKtxX7QM8r2SQAgwb
	 40MJ1h4SBOzcCJEGNTgwQevdbiXttJifNy60sAoVbq8/eKYnrzB/1aH3xtVew3QoIm
	 JScjrAI1bP6Mw==
Original-Subject: Issue in man page PR_SET_SPECULATION_CTRL.2const
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 0000000000021695.000000006B0AE275.00232B52; Sat, 28 Nov 2026 14:17:25 +0000
Date: Sat, 28 Nov 2026 14:17:25 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page PR_SET_SPECULATION_CTRL.2const
Message-ID: <awridbV4gNa9iMVz@meinfjell.helgefjelltest.de>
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

Issue:    kernel source file → kernel documentation file

"The speculation feature can also be controlled by the "
"B<spec_store_bypass_disable> boot parameter.  This parameter may enforce a "
"read-only policy which will result in the B<prctl>()  call failing with the "
"error B<ENXIO>.  For further details, see the kernel source file "
"I<Documentation/\\:admin-guide/\\:kernel-parameters.rst>."
