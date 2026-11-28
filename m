Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.132.201.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795875458;
	b=fwfwdxbz+mwy6bjgrQ7CtzxbbSu2ccz/JpW8wB7PfLla3Doz9xZKuZtP1feYaic9p1xK
	 FqC+0aNgSppYbvHxU9wy+0adRFKQxv/UwUojcq17LJukW/W03pMvfC1dI3oLWYm20f4zZ
	 +kacYZMEkCQwR8ejPUhh8GRG9icv4NOAeyaCdLrf0QcwDXkCoxJxupdfdHE+Ltj5J9VZ/
	 xq/KAPW1fdKX6Rw6fvxkx5x19blMMrwWU6fEcqers0TOAn2ygPYnrDqkrNdyt0NqdeIzM
	 R1r5YLFufOM/miHiGomJlxz0M+EpmosOGBkO6uHxHC7dFcUG9m4EJX7fFswbeHNM4Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795875458;
	h=DMARC-Filter:DKIM-Signature:Original-Subject:Author:Original-Cc:
	 Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:X-Public-Key-URL:
	 X-homepage;
	bh=7Q+0133eUt82MwnL6ZdVirpIC7ZSfUD65YE5HQlxtLU=;
	b=N8Aa68epT2yY/mv1jmWuH1KSRmBphm/ar4UoRITyQE3/+aeyXFIBxgt76jkKCLvOQiNn
	 NxUQjTYe7HmSmkheIi45MWaaSCMMF6qPjiff3cuOO3yGev2u/o4rkiPFHrlGHlqmBR+mw
	 VTBrw24RdaY8zipfXT5M63p/WT3HMmpafPsUlZZXw/oxnEigessAOUYyrpF0UDS5NuSRy
	 FiW3VG3x1cwMnGGy1wvRLSZz5vt2lYdPI+Ft58tZjBllBdrGT+N7vWh+wPAErDqTQ/bSW
	 tSEIiP7FAE2XIEh++/uLL5+Uic5v7lbyKPGDDEMqxq0waVuBFaAmz2uhRGkAf8lWf3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=helgefjell.de;
	spf=pass smtp.mailfrom=helgefjell.de;
	dkim=pass header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=VZJb3qnq;
	arc=none smtp.remote-ip=142.132.201.35
Received: from mail.helgefjell.de (mail.helgefjell.de [142.132.201.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53D06606A31F
	for <linux-man@vger.kernel.org>; Sat, 28 Nov 2026 14:17:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53D06606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=helgefjell.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=helgefjell.de header.i=@helgefjell.de header.a=rsa-sha256 header.s=selector.helgefjell header.b=VZJb3qnq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=helgefjell.de;
	s=selector.helgefjell; t=1795875445;
	bh=7Q+0133eUt82MwnL6ZdVirpIC7ZSfUD65YE5HQlxtLU=;
	h=Date:From:To:Cc:Subject;
	b=VZJb3qnqWLy1Tgf0r15SDbJKoKj7dn83en3/XO7PEY2J7DrCHbssul8bEDJ9f9lbo
	 Bfok+N5++29c5J5IUflSmhQYBHkb4G6mWcBQlChpBiQJomJ3cZugyhv5KGPCvk5mwG
	 CqTpV7/rzF/N6k5XxS6T7r958RRlxyCl896tEyFh/G542l93cZSDE+0/HGAozUKsQr
	 2X6JdaPfmp2gUO50bdWfVTOTETZDs1T9MMVvk8exxw2VKKk4erHpDCRzdSMwY7SagL
	 DyKEzmOoJoPjnlomcmVtiLr3mCoMd14jBb1l966ccFb3UK3ULq2HfRunMrNgpjfiM3
	 AnPwtr980GugQ==
Original-Subject: Issue in man page PR_RISCV_SET_ICACHE_FLUSH_CTX.2const
Author: Helge Kreutzmann <debian@helgefjell.de>
Original-Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Received: from localhost (localhost [127.0.0.1])
  (uid 1002)
  by mail.helgefjell.de with local
  id 0000000000021667.000000006B0AE275.00232AEE; Sat, 28 Nov 2026 14:17:25 +0000
Date: Sat, 28 Nov 2026 14:17:25 +0000
From: Helge Kreutzmann <debian@helgefjell.de>
To: alx@kernel.org
Cc: mario.blaettermann@gmail.com, linux-man@vger.kernel.org
Subject: Issue in man page PR_RISCV_SET_ICACHE_FLUSH_CTX.2const
Message-ID: <awridZ_exh9q55Tr@meinfjell.helgefjelltest.de>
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

Issue:    cmodx.S → I<cmodx.S>

"Program source: cmodx.S"
