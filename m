Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796408675;
	b=mQbny+/IK7sdgHfCCsXZmRpnh1HxtLCp1jxgEuara2YEAPrKxDF3iJ3rsY4xXJTN5yVp
	 g39MFi8QDyvj1aAu5e6886+xNBzl8Pqm7Vu8yoAu+IeB5Z+WkG/PlmtnS4l+89gZ/3/fP
	 qHXAjLasn+xN5v/s/ZZAg2VEVxN0K5j7Gr468rlbmcv0/1QgeiYCeLFpa9FerlMNYS/ZN
	 aaAmwofRc2PcIHNjlEE4KN8nyjnbIly6yZBGsa2q+hCuB/G1c9swHhg4gt/X6sLlI+dMf
	 sZqVS3SjWaotU0Vxschisf6p7cbbfda8YRjixK6KTOlm88rIIWxvvfWwKBK3cX8rEgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=QjG15UZK63Uv5572r77XBAxq2Ehv1wnrn0yj5GHfxvc=;
	b=30UgCs69EV4nDvUH6VtGVjGd/dVm64GJxa/fpDDmzKLOH/nVMBu4HwEOtZBdDTpVaxS4
	 NywRpA6SzjOmfK0M2hxXZTg7f6cEbakjQ3Hl/KLmyK1t007saDMdZrZdWOBPl0O/D/5IZ
	 q2FJD5Ze9glra5g1/XbSsE6b3ep0pSY6uxByRWWdekUC6cN5e2kMcp/Rx9EY2JE38rBrD
	 tnc4LKLPH6N3I6BYt0vCMRniDxU3u8w0u6ibh8FoAHjEc5SS0Ie4l3faMnlJj17vEIpHh
	 rGT+7xnnG5rFJtFrGTlDnJREPKiNNsMZvqYNXRtA/u247rYbAIHv71AkyhHA+MzY42g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IpqjRgW2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A018606A32F
	for <linux-man@vger.kernel.org>; Fri,  4 Dec 2026 18:24:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A018606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IpqjRgW2
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3ae1fd4252fso13235821fa.0
        for <linux-man@vger.kernel.org>; Fri, 04 Dec 2026 10:24:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796408673; cv=none;
        d=google.com; s=arc-20260327;
        b=V3WFB6c4CQpkzQSYot+9uUF1eG1S5xPzL1XJPtBymBjm6dWE7fSnYyySNln79OC4UB
         RDNHT2azxDVNSeK8yIuuC2hVI8h23IM4+6yZDuXrJNKOIl5/yII8LfhbRWiDqM2ShAnt
         +koV0Jkia/xQ0kSF1q/0wYmlLEOBWZ8UKNl0QuFK4S0UqUEUt2xz35G7TUeuH9V3KCmE
         okFbM5uvAVblKPPNf6D8CQc4mCqrSpgd3eJaQp4R2e6I8TqOLLNym/EIx2fRzHe0wMGK
         OyyJLN1kfn+vPDY6Hknf1hVfLKkgnjn2RNSu6F6MIO3XC1bmUxbSgqgi+/fOTfzX8O5H
         9AXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=QjG15UZK63Uv5572r77XBAxq2Ehv1wnrn0yj5GHfxvc=;
        fh=HQrAeJGtoj0mrk18UcVkFyZbpURbuUn9DSibLkpCvQs=;
        b=SJJlm8UEH/b4jUyLnXYF7cY0fExU6WIvw9jDBjYVNWOJNVxThs23b4hZUeEY4Wlc2c
         KiUiNlrIJ/ARbeyGkb+9Eg3EYFuydPCBbxHaxoKNZmdi7Tvy8DRAFI6TERGij8m/sPJ/
         4AgsB2Vsan44hFNsw/yoXnOWHpxNlqOUUK/h7xdZC0aDJhYdvIqRft5aBdk440PP6A23
         aI0kuGcx28ZljuHR6toD/cw9n3U7Pnajsn1W0FTcUQO7vztjEMlDObTdPmVpmgFc0sUV
         9y37H8JSFdOPDVQUMVbbitTHNiiNLotWzHJrlcvnRMvTfqh8o4pZvhxo62xaSsIs/PJg
         YL0g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796408673; x=1797013473; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QjG15UZK63Uv5572r77XBAxq2Ehv1wnrn0yj5GHfxvc=;
        b=IpqjRgW2njwxd2xZbJKf+AJLJrIbO6ZEvrlcuCsAS08UolpD9nKnlWm16AhMQLMyHY
         SgdpSmqF0dtVSy+iNfxybCMkKxO/Ut4Mfx8x0u3up2mguV/g7YkBEugThPNUSqtFLG3l
         tQXeLJx/UylyuyXyM6rOIYJtx3Yfx/9T8MEY/XbqbAmAR9PgefxqnV0dN1IMqA3NkW7D
         xQzy5OVFaiqabs+dOVg605NZ/0T4WvAuSqIdyscN9rWtMbZkdk13b/qSn2lXH+ip2Cnr
         NlNXgCIzLx5xSPHi/eLIpr7yGvUwfs+r7KihTs5JXu5RMtVFgRfffFZMc29qiquwcPnB
         vsHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796408673; x=1797013473;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QjG15UZK63Uv5572r77XBAxq2Ehv1wnrn0yj5GHfxvc=;
        b=bDRt6XPgxAG9ULDimiLl85PNyl5IMuUSTPmlwRIbf/YGzW/jqTZOEHoiXMNQssFZ4U
         ByUnqw9BSzvNHWjmqldnTYsdDqXgosjy0lAgiurQ8KoQ506L8qL0FizPE9EydIls3mDP
         KlLvwXo21hYwXpMVSIPCkAQ3LlPwCLyLoaUpSRof7FDNisLzCBY0p3CReg0edCBYKjok
         6qyPnglsK454ZeSoPrN5eGKXqsAWfPO1oI1y9P63UlFgb4tCy6F1kjjE+Kf9fSo0uNNl
         mlmHh9HBiHQdUXQn1KCq5tIQLWjpCSMYeHovZfHBRvwIFFHZLy2g5OI1oiFJYXFRg8Fh
         ukMw==
X-Gm-Message-State: APuU4Z9zZHyIbPIaITVURrBxiZNmcwEpYIZH86oBwgwHtAIEt6i3NAAk
	0Wg7N3erKIPpLzX6HyI+IGPzGRR6UPZ02sLWcSZIcn+dsznaurk6ciw72MI33Giptbx85uQGdsH
	Vzdpop4jdh4WbTOcJE2VPs+NAsnvz4UP01MZy
X-Gm-Gg: AZFdTZef4km8Zos3CGzlhPTnr5ljQvZ6jdY/UUxj2IBye8GD6iNPNSst5lmcFy7lIE2
	kjfErHJamqCRH0K7wBwtQ2Pp/HmeG/ORxWe+TtyBKtePF4ORQtxN2kkr2PnF14yF2WJ+lDralSn
	mQoxuGx27Mn5B0QbDF36UyJIr3IokzFsiqEaQUMzP+KYbMSmuGEgeCwvPNMlgF0Re/AQqRu0hYX
	iNc9c9pSchqHlozgAdqR0T2CLjTuyAS3PDPkDMpTCWfuAxyU+5EIL0BRITh5vKXWG/zZlQsGvk0
	8mWNXaa00AvN4KLmMSMdqP3+2rFFxVW0PI0ZjFLGPoWUblX8KUfmePFCyrCLeV4jESXo3TQJFFi
	cKGHl7UKZPvEPxJdnrFdbTAFdoDstxoz1uUs7
X-Received: by 2002:a05:651c:c016:20b0:3b0:841:8ca9 with SMTP id
 38308e7fff4ca-3b008418df7mr4108931fa.4.1796408673221; Fri, 04 Dec 2026
 10:24:33 -0800 (PST)
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: ALIREZA MD <alirezamasih1383@gmail.com>
Date: Fri, 4 Dec 2026 21:54:21 +0330
X-Gm-Features: Aa3M54p53eNmdvLFdQjJlKduq0msDCxIRjMyLGnvTo4tvtF6g7ZD3V1KD5ON_A4
Message-ID: <CAEVcp+Q=5FhqAu+3NoRDAgW-D=JhJ4KzPMsVuma+cGHzvsBHPg@mail.gmail.com>
Subject: [RFC] namespaces.7: clarify ambiguous wording about visibility of
 changes Hi Alejandro,
To: alx@kernel.org
Cc: linux-man@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alejandro,

While reviewing namespaces(7), I noticed a potential ambiguity in the
description:

    "Changes to the global resource are visible to other processes
     that are members of the namespace, but are invisible to other
     processes."

The phrase "the global resource" here is ambiguous: it could be read
as the underlying global system resource (which is not what processes
actually modify) or the isolated instance they share within the
namespace.

A clearer phrasing would be:

    "Changes made by processes within the same namespace are visible
     to other processes in that namespace, but are invisible to
     processes outside it."

This avoids the apparent tension with the preceding sentence about
"isolated instance" and makes the scope of visibility explicit.

I'm happy to submit this as a formal patch if the wording is
acceptable. Please let me know.

Best regards,
Alireza Masih
