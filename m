Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516112;
	b=St2kS44ScfY96VP5t963aJahMe8gUqYIAnGMcONtkTFrlSYmK+yAQFi9sKK3xm794Wdf
	 v6qkkQoZbQbmH9Ntdbu/Mt+N6sSvusUkXV6NxeR+kxxSCgqObDDm5UvK/71vexI+YHvTD
	 41nDldWf8iEkoLOXLbtnmK01t+Sa2sMw2rYXG/lGVZiAUdR9JSymquJhlEId6nNm2q7sT
	 1axO5mmV+gaQc3KO/3KzcEV8D7iPIiuPzzAQ3SOCGTSi92+It7EMwH8PbLR2jy5jJ6v6y
	 9LR8+Tk2oHpQjs4rHj5cnUL2Bd7dT3ivrCW/Wgw+tV3nChmMbQlfM5Re6dMJKwYIn6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=U8IQF8iSed/VZoF89vnm3UsDHpgM5+PvNqpheDB7tTc=;
	b=ALkMuCgNFzSW0mbkGFE2KS72zticDip9PE0BftmgyIm6kJrqZwF0iMMfygTdkAe2bmYd
	 tzn15HJ8CLUgARLjSfxOu2eT+KkHSeR9pxAc0NDdoEuuXpgAtcNkxUHaaFwkBU9XGMnCq
	 GTHxoIsj7XOqv27roTSEFr3G1lXhxwkIQOJSD8y6nHsPzfawPn/nYe79FQIuVH7wtesSq
	 UA4g557P6ZxwWKTvK15L7nfSrE9+X1h0rJ11v8BQ0FnWhal9OqaK1A0g0vlbOcsX+XN10
	 ulJTctBmCb2Qhrgf9LHlvQfcIIdVcCSopLbnP5aM+f8q/FGfrqP/D1ECcn3lUtXVtGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xdpznug1;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D03D606A323
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 14:01:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D03D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xdpznug1
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4cd576f2aso5833317b3.0
        for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 06:01:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797516111; x=1798120911; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U8IQF8iSed/VZoF89vnm3UsDHpgM5+PvNqpheDB7tTc=;
        b=xdpznug1WClKLTx39fJK1zdBcPcOJtTfmQOv+05M9zSE90txL46iH6blCVDkEUXZsL
         os29OVwkinsqh1YPu6ShNUZCLIuHzodxEUR2Hjc9JNLHuoWLFlpLweuJa6+4Q9La2dkR
         wk14+j/VwZsZyvXxg3zt+UbmpWBI1o9Ow5/jzPGmOSYc4TqEAhqdeUFlRqnedPEkGCUl
         bZPUieIcdaPlUibaCn5TIECwLKj3xoPPu+tSqKAMPQBzaPvpDoHRev/j/JPQEpTCK3pb
         djFIT6ck4qEiVWRLfZVvBWkjikNylcZ/9i4MslsjzFEH3wDKxR1qKAxlGFqKXZDU068f
         /nmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797516111; x=1798120911;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U8IQF8iSed/VZoF89vnm3UsDHpgM5+PvNqpheDB7tTc=;
        b=wqL6M5suIltx2Pf1d0eUqgH8iCQsiER6md43r6yR7lPk7qe32jmNCUzKiHtV2wFxgG
         KjWcMH9XxjofqojDNoewmjDV89aKAExxLr3FIrTV4hjvk9EyPeKvKmSMVKzGEUs7SIHL
         aj6dZwKILR/TKYKZVs9XsATLibJ8+ztGHzmPnKCz+rwngAUQ+e42Hih+Ic3sPhHDvmop
         /aD4PI++ahuAGvnQv+EXc/ELf8PbcPDCa3t/jRfnx6zEyoZIP96BdGAbwrAgCa5CBreR
         8RWoPaCfDuCslgJ5QVcftxkCQDAAwQVOLnSuV2l31Y50097NHktloy0QXknFq9/cV+7E
         JEcQ==
X-Gm-Message-State: AB4q+uGtgVpc7tau666vylurgL/uRRwI7/ZvMeeedKAuhcQ2l3hcfCtB
	ax5CvfrRwUHH3YLSq6d55alA7rUUZGK03rAIK7wmCSyDP4BnHY0yTFtQ
X-Gm-Gg: AZFdTZdKKEpL4Ml6j7RV7ll/W7332eg466NkpEIprSlzxJxMXEr3V9G0VDsQYxJexoF
	lpO1xZSTPhOJnhBBmU8MwD5y68uAmR6Qc8gNKaYEKsMrlxmPALUKgKrHIaFbo7my9JKIvTRSiuv
	G5QuQPX9+ceXo3wf3eW2eSIsapNjIIDj6X96dMdomqOobE2cOzDQhzR+Vj0+lYDCX2iv4CwPpQ2
	JsMw+KBDeuen1aE2szKKuD8dbRUIDkcB/r7Tp9dNE9czwD58hx3jF/of2DjUSbY5qzTERYTaPvY
	8R4RodgxgM/gfQvYAA/6dvkeBHDxFJ6C7ayI3bsPuIN5nRbALpqnLRqITxYNwlbzq7QXte35QTk
	cZKpGtpR/+0ljY6zGyLgCDX/qxKcBIHxjeavEYJHn2HzfTRHBQekNeoSE579oIaDdNyo/+Z5Xj5
	9EC/TxeXve5Rz/NqkO4rT5EmxTpgTlTGW7iVa+Rxs8MJvqUMxXRoVYbCZsB3YfOCKqtZQ8BjvmF
	KWmXMG99+42zss/3/RbCVpuT657Epeiz9JqlwEm7ige0Xz1cXyrcN54lAXNxCXPxDWteUr7tWCU
	jh3E5/fLWiSDVF7ddRZSumHu9Dr3uSJAdbYNSWI=
X-Received: by 2002:a05:690e:43cb:b0:680:9ab2:1a87 with SMTP id 956f58d0204a3-680bd5abe19mr433170d50.31.1797516110225;
        Thu, 17 Dec 2026 06:01:50 -0800 (PST)
Received: from illithid ([2600:1702:7cd0:e980::48])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68095361b11sm3233460d50.4.2026.12.17.06.01.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:01:49 -0800 (PST)
Date: Thu, 17 Dec 2026 08:01:48 -0600
From: "G. Branden Robinson" <g.branden.robinson@gmail.com>
To: Alejandro Colomar <alx+linux-man@kernel.org>
Cc: linux-man@vger.kernel.org
Subject: Re: [PATCH 1/2] man/*: Prepare for migration to MR macro (1/2)
Message-ID: <20261217140148.6fzljhcww22e2b55@illithid>
References: <20261217131117.buhyq5b6xm5nbdxx@illithid>
 <20261217131330.xmvgbfnxvqvr5h46@illithid>
 <ayPmMBWJ3oxe_iub@devuan>
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
	protocol="application/pgp-signature"; boundary="vl6o2w3jwi2e3m6p"
Content-Disposition: inline
In-Reply-To: <ayPmMBWJ3oxe_iub@devuan>


--vl6o2w3jwi2e3m6p
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH 1/2] man/*: Prepare for migration to MR macro (1/2)
MIME-Version: 1.0

Hi Alex,

At 2026-12-17T14:41:35+0100, Alejandro Colomar wrote:
> > Date: 2026-12-17 07:13:30-0600
> > From: "G. Branden Robinson" <g.branden.robinson@gmail.com>
> >
> > Drop prefixed hyphenation control escape sequences from man page
> > cross references; the `MR` macro ensures that man page names are not
> > automatically hyphenated.
> >=20
> > Signed-off-by: G. Branden Robinson <g.branden.robinson@gmail.com>
>=20
> How about removing the \% after the migration to MR?  Or does MR not
> work well if \% is used?  Doing it afterwards would make sure that the
> pages read well at any point in history.

According to the test I just ran, deferring `\%` removal causes no
rendering breakage at any stage in the 6-step series of sed(1) migration
scripts, so I reckon that's okay.  I can resubmit pactch 1/2 afterwards.

Over on the groff list there was some teeth-gnashing some years ago
about the reflexive prefixing of `\%` to macro arguments, which works
badly when the argument already starts with `\%` (and string operations
like partial matching or partial replacement are a PITA in *roff[1]).
But when designing `MR`, I anticipated this problem, and temporarily
disable hyphenation differently.

Regards,
Branden

[1] https://savannah.gnu.org/bugs/?62264

--vl6o2w3jwi2e3m6p
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCAAdFiEEh3PWHWjjDgcrENwa0Z6cfXEmbc4FAmsj60UACgkQ0Z6cfXEm
bc5SEg//XAK9G8VeiQNnZiREjIs0CEaYz8fgZvHQ7C3CKtGmLU7KyyOGtlzrN+es
jJfqU6Gdzw+BDtJspBYM8rc/i7G2JZ64yINRSq4JFihqPcE0mMKWUxqF7Cnl/kWO
xjswKaSXS2qTuUXqe2yRM589KQsgSt/FgALeLpz1QzqnQ5OArwXLoyl8MPQXyEn1
YR78ILej95mC6sztBmYrbua5B9Fk/WP9Vu/yw40SpBnVprN2vfsMvqLbX7CEBPxo
LaxUfhTttPQs/6Qky0J74JrwEuelzjAWgy1fjK6flpEGCUPtFbanGV9TXp67XRmM
BUIdwMk1Bc5GfhH3fUDXgQEb9qq3tV7umk7PwqI5hsErelb5Db5Mjzauz5MZiFpp
fMR+S6Bf2eYQisO9iPthokq6nRNEcvolvyZfoSHc/Udrstx1JAS2hhavdrXqtKy0
1sFRhuS6Enm09G01i9k2Jl/2dGwUWJjCECj9I6Q+iHsjVshQC1bu+3j5efs5mEqV
Rh+s2LTeDlQUd8Msrcpeyb34bOvOtawYRQMG7pTpujTZfbxUUx5zU9L+1FaJRwL3
YlckA03+MmyUF4YLCkFBmB2Gz0drmlrjmrlxu6fD45tuweG96nyggfKS1xtu0ACD
OQJQE91qYaPHB7PuvApWO+Yh1gW4IsgMDtqAfn5iYsuz0wFvbrA=
=7Apm
-----END PGP SIGNATURE-----

--vl6o2w3jwi2e3m6p--
