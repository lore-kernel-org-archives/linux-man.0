Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543142;
	b=c8FN6SCvi80RIOHgKalbexidilhJ0U+wcVTjxf9uwhZZQjgt1HQNsWnolxean60MWtZy
	 ZRyXISyFZaosnT3lYSo5F02LdnBSvcjMNaaqQDj9E1w6ljCq54x76ZWt0IVgWYXj8pHD7
	 lHJkwGTmierftXRyEb49QMK9bdcTvwvjQUUNnNJ8JNpnU+tE+ToArZhF7Bd/U8fpJUyKj
	 1/D1T+MnjgGfaw0PdtyVCeygyIR0IiMhxCRszZBY4SSD00H7LgQ/Ct3hfSZwgphIh42xS
	 FAheeKwsefOXWcJvjkFcxhI0RRs69gp/FC5qvzYXdqbRN66W5I8mvcic/Hg3ZRtyj6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543142;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GLEHqGUZ55cjmKvix4V0ahGb9jtUfpOyhgj33y1xVjQ=;
	b=gVO8yhnQrsx9BkEWpbJKYJ/JPSTBVsCmTaqZBpsCDM2AWvsuzdvtyZOMU5aoiDlNk9Hj
	 8xq/ZctQo+dKP2hX/+h1+8Ilq+Y1/+GxJ6vTNyDmIZSJzc1A0c4D5tfY5AME0MYxmT3U7
	 rQ8Fd5AHrAfl4YwdG9o1y5p8nLvPIQAwgH02byCKI5FVOyEpvCIdEeMZcmBWrWytKlk0l
	 qCr3YvYKX6SOfpVcQbXSHimZKKywAdd3Xo0CXgZ4UJAHvcsEyUiVqns31aJTtD5fl6qC6
	 UXm0KnhZv4cj6akolnPtQHM9Ou/RoCqMvVjtGIm4WJzdvsx5bb9vheU6yqUznzrNCcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l1qKUAAh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED32C606A31D
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 21:32:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l1qKUAAh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C4A61F000D9;
	Thu, 17 Dec 2026 21:32:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797543141;
	bh=GLEHqGUZ55cjmKvix4V0ahGb9jtUfpOyhgj33y1xVjQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=l1qKUAAhhQG3wNc8DGvVBmK3B8IdEPkNzVh6mnlg65zXdfrmwL8NIqH52Y3ubZfPJ
	 YanoXoTKuxc0OPs4b37gydLyQkVkZGhNmkCtwMTQMackcWXXjw6jSx6HpG/byt4wXV
	 IN5jZzg2412iPl7fKcSzvhKfda26NTbjRUA2hhhqgS2mlRoJ/Mtz68OEyiduKrmJ/2
	 wvKWjKxbSR+taZrWl/aV3BbHJKvLXE5rQXVDOCYBTTaHRgJr/+G4igHx2mJDx/Hle6
	 78F8KLJFpYECUy5IzcxNj+tEHyJ8tPPPuRuPYKgcxtfHwdNp6kDDNgFuL06QcIBX7g
	 JiuXIVmSIS0hQ==
Date: Thu, 17 Dec 2026 22:32:18 +0100
From: Alejandro Colomar <alx@kernel.org>
To: Matthieu Buffet <matthieu@buffet.re>
Cc: "G . Branden Robinson" <g.branden.robinson@gmail.com>, 
	=?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, =?utf-8?Q?G=C3=BCnther?= Noack <gnoack3000@gmail.com>, 
	linux-man@vger.kernel.org
Subject: Re: [PATCH v4] man/man?/landlock*.?: Document UDP support
Message-ID: <ayRUtD6n-yXRUcqk@devuan>
References: <77089dd4-e776-4f56-8aad-508dcba53955@buffet.re>
 <20261118204737.18079-1-matthieu@buffet.re>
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
	protocol="application/pgp-signature"; boundary="g2pdjlkop2vjfyz6"
Content-Disposition: inline
In-Reply-To: <20261118204737.18079-1-matthieu@buffet.re>


--g2pdjlkop2vjfyz6
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx@kernel.org>
To: Matthieu Buffet <matthieu@buffet.re>
Cc: "G . Branden Robinson" <g.branden.robinson@gmail.com>, 
	=?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, =?utf-8?Q?G=C3=BCnther?= Noack <gnoack3000@gmail.com>, 
	linux-man@vger.kernel.org
Subject: Re: [PATCH v4] man/man?/landlock*.?: Document UDP support
Message-ID: <ayRUtD6n-yXRUcqk@devuan>
References: <77089dd4-e776-4f56-8aad-508dcba53955@buffet.re>
 <20261118204737.18079-1-matthieu@buffet.re>
MIME-Version: 1.0
In-Reply-To: <20261118204737.18079-1-matthieu@buffet.re>

Hi Matthieu,

> Date: 2026-11-18 21:47:37+0100
> From: Matthieu Buffet <matthieu@buffet.re>
>
> Landlock support for UDP-specific policy was merged in 7.2 in
> linux.git 9a8ed15ce224 ("landlock: Add UDP bind() access control")
> and
> linux.git e61247a2e694 ("landlock: Add UDP send+connect access control")
>=20
> Add documentation for new access rights, taken from the UAPI header with
> minor improvements to be backported into it:
> - clarify the most non-trivial behavior (auto-bind denials when sending
>   if BIND_UDP is handled) without restricting to the case where
>   CONNECT_SEND_UDP is handled
> - improve description of how AF_UNSPEC destination addresses behave:
>   connect() is always allowed, sending is always denied (instead of just
>   "not supported") on IPv6 UDP sockets
> - minor wording improvements, nothing else semantically different
>=20
> Link: <https://github.com/landlock-lsm/linux/issues/66>
> Signed-off-by: Matthieu Buffet <matthieu@buffet.re>

Thanks!  I've applied the patch.


Have a lovely night!
Alex

> ---
>  man/man2/landlock_add_rule.2 | 14 +++++--
>  man/man7/landlock.7          | 75 +++++++++++++++++++++++++++++++++++-
>  2 files changed, 83 insertions(+), 6 deletions(-)
>=20
> diff --git a/man/man2/landlock_add_rule.2 b/man/man2/landlock_add_rule.2
> index 253498bfa2cf..d48a27292987 100644
> --- a/man/man2/landlock_add_rule.2
> +++ b/man/man2/landlock_add_rule.2
> @@ -82,7 +82,7 @@ just a file.
>  .TP
>  .BR LANDLOCK_RULE_NET_PORT "  (since Landlock ABI version 4)"
>  For these rules,
> -the object is a TCP port,
> +the object is a TCP or UDP port,
>  and the related actions are defined with
>  .IR "network access rights" .
>  .IP
> @@ -120,8 +120,13 @@ with
>  A Landlock rule with port 0
>  and the
>  .B LANDLOCK_ACCESS_NET_BIND_TCP
> -right means that requesting to bind on port 0 is allowed
> -and it will automatically translate to binding on the related port range.
> +or
> +.B LANDLOCK_ACCESS_NET_BIND_UDP
> +right means that a port 0 binding request is allowed,
> +automatically translating
> +to a binding on a kernel-assigned ephemeral port.
> +Such binding can be done explicitly or implicitly
> +(sending a datagram on an unbound UDP socket is one implicit means).
>  .P
>  .I flags
>  is a bit mask of the following optional flags:
> @@ -181,7 +186,8 @@ can fail for the following reasons:
>  .I rule_type
>  is
>  .BR LANDLOCK_RULE_NET_PORT ,
> -but TCP is not supported by the running kernel.
> +but the kernel was built without
> +.BR CONFIG_INET .
>  .TP
>  .B EBADF
>  .I ruleset_fd
> diff --git a/man/man7/landlock.7 b/man/man7/landlock.7
> index 006482c94e34..6621676c5ca7 100644
> --- a/man/man7/landlock.7
> +++ b/man/man7/landlock.7
> @@ -53,8 +53,8 @@ For these rules, the object is a file hierarchy,
>  and the related filesystem actions are defined with
>  .IR "filesystem access rights" .
>  .TP
> -.BR "Network rules" " (since ABI v4)"
> -For these rules, the object is a TCP port,
> +.BR "Network rules" " (since ABI v4 for TCP, v10 for UDP)"
> +For these rules, the object is a TCP or UDP port,
>  and the related actions are defined with
>  .IR "network access rights" .
>  .\"
> @@ -279,6 +279,75 @@ Bind a TCP socket to a local port.
>  .TP
>  .BR LANDLOCK_ACCESS_NET_CONNECT_TCP "  (since Landlock ABI version 4)"
>  Connect an active TCP socket to a remote port.
> +.P
> +And similarly for UDP port numbers:
> +.TP
> +.BR LANDLOCK_ACCESS_NET_BIND_UDP "  (since Landlock ABI version 10)"
> +Bind UDP sockets to the given local port.
> +.TP
> +.BR LANDLOCK_ACCESS_NET_CONNECT_SEND_UDP "  (since Landlock ABI version =
10)"
> +Set the remote port of UDP sockets to the given port,
> +or send datagrams to the given remote port
> +ignoring any destination pre-set on a socket.
> +.P
> +Note on auto-binding:
> +Setting a remote address
> +or sending a first datagram
> +auto-binds
> +UDP sockets
> +to an ephemeral local source port
> +if not already bound.
> +To allow this if
> +.B LANDLOCK_ACCESS_NET_BIND_UDP
> +is handled
> +(even if
> +.B LANDLOCK_ACCESS_NET_CONNECT_SEND_UDP
> +is not),
> +either:
> +.IP (a) 4
> +use a socket already bound to a port
> +before the ruleset started being enforced;
> +.IP (b) 4
> +grant
> +.B LANDLOCK_ACCESS_NET_BIND_UDP
> +on port 0, meaning
> +\[lq]any port in the ephemeral port range\[rq];
> +.IP (c) 4
> +grant
> +.B LANDLOCK_ACCESS_NET_BIND_UDP
> +on a specific port,
> +and call
> +.BR bind (2)
> +on that port before trying to
> +.BR connect (2)
> +or send datagrams.
> +.P
> +Note on
> +.BR AF_UNSPEC :
> +Calling
> +.BR connect (2)
> +on a TCP or UDP socket
> +with an address of the
> +.B AF_UNSPEC
> +family
> +can only dissolve existing associations,
> +and as such is always allowed.
> +If
> +.B LANDLOCK_ACCESS_NET_CONNECT_SEND_UDP
> +is handled,
> +sending datagrams to explicit addresses of the
> +.B AF_UNSPEC
> +family on IPv6 UDP sockets
> +is not supported
> +and always results in a denial,
> +as if the policy rejected it:
> +use a
> +.I NULL
> +address instead to get the same semantics
> +inside and outside a Landlock domain.
> +Other uses of the
> +.B AF_UNSPEC
> +family have unchanged semantics.
>  .\"
>  .SS Scope flags
>  These flags enable isolating a sandboxed process from a set of IPC actio=
ns.
> @@ -534,6 +603,8 @@ _	_	_
>  9	7.1	LANDLOCK_ACCESS_FS_RESOLVE_UNIX
>  _	_	_
>  10	7.2	LANDLOCK_ADD_RULE_QUIET
> +\^	\^	LANDLOCK_ACCESS_NET_BIND_UDP
> +\^	\^	LANDLOCK_ACCESS_NET_CONNECT_SEND_UDP
>  .TE
>  .P
>  Users should use the Landlock ABI version rather than the kernel version
>=20
> base-commit: 7b4329e4945b1506f75c67c18730ad0191e09fb0
> --=20
> 2.47.3
>=20

--=20
<https://www.alejandro-colomar.es>

--g2pdjlkop2vjfyz6
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmskVOEACgkQ64mZXMKQ
wql1JBAAg/nObk2F+XhApgO/YK181XrUhyW4SgGGMddcUQWSCuIWvGW7jvlE+9Pc
dShpSGgKJLZTK9NsqrCO0AUWmtemsLrGgQzMTK6mJfAS//mLaWGKVIkdX16E5cZn
dCfmtMgEd/uDyTqj7iH2kTJp6ZCfnNr6XiIovf8QcXMC6Qgy9v9TOhNHvR+EK87H
lHplvIPrzcnUZ9GpEE9YhAe2MUppPvEuLsVOfT/7GiZ0duOgJMgb831HSVUPLmQq
Vt9m/kln6eV/m4GrQN6wz8G7fAAnCSlPDVP9YUCI+ijD61wm6XIR+J8Ec2H5ey+1
Iu63qT0vwxwfCwx33E3UAqGba1tglttG9rBaSJr6erEUdpUdeNo5hGUP8UTCCSCW
Pd5fZWns5iVR/789T2ybaY+9lCaKkOxIUySeKe4QbM26gLzwhgvheFXKlu/86lCg
aUCPNXx8YbNj7/GrqTlwfH3EcWQeqrFju2b2pKcosO9c4STinmmPK1HCInsoo5io
r3ydGd3/s7O9B7wZ2Bc8PM7Xur3VnT/hMe8cQFYibFNvQI0damzXGXxxgCFszfAl
0FWEpNePTiNRgV9jRwZyGwSB01IAO3JGDgCFz2ZtX+DTOQ4A1W7KTB4HKr+INaHV
JLZEroHOCCzgEd9/kYZm+9cI8MRu9nilAYk2q2HdZV83UMdXWno=
=1CaC
-----END PGP SIGNATURE-----

--g2pdjlkop2vjfyz6--
