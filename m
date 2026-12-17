Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466960;
	b=Z4ZqP/qDRjQJXMfp3g514PO2Aasd/tY41iCkGMWnrEgU1lJcCpcwfYoEj6hhPeB1nYu6
	 PILmv94AxxX6/avV3T+P27l+ca4LR+6Qn1Bcck/7PLWOnPjOiYXco7YcZpMrts64cUpZ3
	 /R1nINpycbjU963IzNN3CaPvykxoJfQWMWqUJberTbTp0dFhfWPP/p7muJIfIVkTVgwcp
	 vRs2JDEVdOArQ67OW4kH2oiBIn8AJz7BsuQfyrDnGcXLBF2hpn4NHF8d/IOK5XptNKeyx
	 CWAbrzO5db2Y76tW549hAp7DJwrnoe7DD8SZIhZQYUWqZT8+9GoZuRmHdUs50AaP0Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466960;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RJTSVPcHLQKBPbAFP0Ujsi/Ex5PZGyZglDkTLnTVRfE=;
	b=POs3WNIUf6xJkP+VjIqbetgu7rr4+xG5QE19rgG/jykYQVdLPaTWd4qH2U46pgYIZyV2
	 tzLO5du/wA8ftbt6TdRg8oHpYTyd+1RCk3iKz3tdZ+UbnfwNhN476IqzewL6saOybzP+h
	 0D7P+HLM7n7s73jTezfdfdT5vbe/Q6nlh9ku7JIiNNQpHWefY/PObyFaYOpRfAp6TzbTF
	 owcHRqVy/r/g7yOOY270T3uUigx57+6cDgPZSyg53rpFl8sK9IKk8iqWZvQyMLb5O6Smn
	 Yk5m/EG1MLPmgzzaHRu3pmVCp70cgbSm3i9yG/Ts/nHMM5LUnqb3I1+39Zugf7N1SgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7iWr3KU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6660606A31D
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 00:22:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I7iWr3KU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B79E41F01564;
	Thu, 17 Dec 2026 00:22:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797466960;
	bh=RJTSVPcHLQKBPbAFP0Ujsi/Ex5PZGyZglDkTLnTVRfE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=I7iWr3KUZtVfEV7mKvsLqEF4VzcstQgl48eg1kCofJLnQtPPJ9Pxc3/XURYkVRVHl
	 L7oajn3966YIsbI+cnMB54Yg5upZstUO28NHrv9iPqtKWuEVTv9nMsGHWR9KGMFvtb
	 8/zYNFG8GgPrxhYk5ZW+In6ZdoA+IyPIkxtbwLrFnJY0w09vnEMOUjHZy7WnJknmUx
	 RNMc3VGD4zbF8H8Yj2gX36RPH+U2zV7DVyGjy+2NuL7d7DRtQrTW49Sr6onFVTEecK
	 B4x1yGvKtnSofneU6DygoLqRZcONonUKr+8XDoN5zYsXe++yr3oW/nopDOuMDpP2Mt
	 BrvpZkEk5g9VA==
Date: Thu, 17 Dec 2026 01:22:37 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Wesley Hershberger <wesley.hershberger@canonical.com>
Cc: linux-man@vger.kernel.org
Subject: Re: [PATCH] man/man2/timerfd_create.2: Clarify bounds for
 timerfd_settime
Message-ID: <ayMrABI6Bnyantpf@devuan>
References: <20261209-fix-timerfd-create-v1-1-e6fa1632f31b@canonical.com>
X-Mailing-List: linux-man@vger.kernel.org
List-Id: <linux-man.vger.kernel.org>
List-Post: <mailto:linux-man@vger.kernel.org>
List-Help: <mailto:linux-man+help@vger.kernel.org>
List-Subscribe: <mailto:linux-man+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-man+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-man+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="54fn6rahuf6mvdxj"
Content-Disposition: inline
In-Reply-To: <20261209-fix-timerfd-create-v1-1-e6fa1632f31b@canonical.com>


--54fn6rahuf6mvdxj
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Wesley Hershberger <wesley.hershberger@canonical.com>
Cc: linux-man@vger.kernel.org
Subject: Re: [PATCH] man/man2/timerfd_create.2: Clarify bounds for
 timerfd_settime
Message-ID: <ayMrABI6Bnyantpf@devuan>
References: <20261209-fix-timerfd-create-v1-1-e6fa1632f31b@canonical.com>
MIME-Version: 1.0
In-Reply-To: <20261209-fix-timerfd-create-v1-1-e6fa1632f31b@canonical.com>

Hi Wesley,

> Date: 2026-12-09 17:17:33-0600
> From: Wesley Hershberger <wesley.hershberger@canonical.com>
>
> See do_timerfd_settime, itimerspec64_valid, and timespec64_valid
>=20
> Signed-off-by: Wesley Hershberger <wesley.hershberger@canonical.com>
> ---

Thanks!  I've applied the patch.

> This behavior seems marginally undocumented; I suspect that the
> undocumented case (sec < 0) is relevant for a nasty little race
> condition I'm working on in gnome-online-accounts.
>=20
> I attempted to run the link/check make targets but they fail on the
> futex_waitv.2. Happy to make adjustments as needed.

Yeah, I need to get that page fixed eventually.

Your changes pass fine.


Have a lovely night!
Alex

> ---
>  man/man2/timerfd_create.2 | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
>=20
> diff --git a/man/man2/timerfd_create.2 b/man/man2/timerfd_create.2
> index 38a419e60..fc0f30bb4 100644
> --- a/man/man2/timerfd_create.2
> +++ b/man/man2/timerfd_create.2
> @@ -465,9 +465,11 @@ See NOTES.
>  .TP
>  .B EINVAL
>  .I new_value
> -is not properly initialized (one of the
> -.I tv_nsec
> -falls outside the range zero to 999,999,999).
> +is not properly initialized
> +.RI ( tv_nsec
> +> 999,999,999 or
> +.I tv_sec
> +< 0).
>  .TP
>  .B EINVAL
>  .\" This case only checked since Linux 2.6.29, and Linux 2.2.2[78].some-=
stable-version.
>=20
> ---
> base-commit: a8e1820619eb596a849f6ab858be446f9b2968d2
> change-id: 20261209-fix-timerfd-create-91838ee81650
>=20
> Best regards,
> --=20
> Wesley Hershberger <wesley.hershberger@canonical.com>
>=20
>=20

--=20
<https://www.alejandro-colomar.es>

--54fn6rahuf6mvdxj
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsjK00ACgkQ64mZXMKQ
wqkWuhAAly9ZH1r/M0kvmlwNXSu9BODhK2RLjya+Ex23Q+Usk/CkeTcQqCV2+Gw8
zF0T9A9fzW6/54SVcBARtl/bmAsAeohyh4ZK3qsUS9sR6Vymj+tNWsB9lQQeTdD+
kM6k10qLbyoJpr0BzFLhyCWrwCYuODhSW2nrf0+8eFGypUYGOd/qSNSz9dFy4IVE
BZ5AFiJHR41zCOgb1UA1kUctNEfC6/lLTIsiwIq9GEX7KksHVTrWqDPZyPDA+bHu
mjV0qUQZwbrHPlo4ZUfUraG4ZHJkXlyf9C8lEGN9TSOFC/Rlo1ne5UWtI7M+pa/W
tW8qb5wal2y/LCGxhZtw09kfiAWpKORYjEsVE8OlEX9vSDzHx6Jizp9OEbrqPkEF
7IWkyCkAL4mFUgOAv8UouYT21FN0y9xPj9XsfcRCSklJuA/LBQZ7OQ25IaKgVnrR
NKyQAcMMa6HGBW2I6RHkFqxkVfgIzmnH9KP7WyXX8S2MfascfsqTxmVAjsKOXloX
7rTDrwvGh/K2lZ4usGfb/zcb4CWKTEEjRpW3uSpW35iQxNwzZ7J/xDXrL0Yy/CgS
iw74VDjRNZYxcrODCf+sGjJ/xGxS+mn2nZA874GfICbGR0QIoyHeltuO82jvBCTq
GrnBP5UjIEVolMCns9uLgkcqBKVswyTOybZlXGetrcRtQYe/gqI=
=7YUw
-----END PGP SIGNATURE-----

--54fn6rahuf6mvdxj--
