Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797465840;
	b=kCsLQNsAJE5rLQ5HNyf/vU6w0fEpkxbak8QQVyyVl7Bzxj7bCbAbViEy0I+DdKt+KFhh
	 sFsxDvTaIwcmDTx4F+/G30nN55Yyz1xrQW/gVNGUL/R9mIF7UKb3UerVktS4DAqPeNzQW
	 BOZdBhYZUFxImEQBP42jSFledSP+9l5uro3Isp9dmU6xb9UjLKJa3lp16HukmORWLFLYm
	 +BTJfCjOIGVhQ+G5hcCS2QnjHrhTd+e5pRfA6j7dYpJ8KbE9CQo4P/4C3eHOMfMiSrs3L
	 VKCYXyEPup6jB70iEAUAdMuYsOTEk9+9zsGupJ+H/+SSx8um48E7HrHtOwmhbGtunjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465840;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=X/+vAM5HV9nrTzNILCCGAkdKj90bj01U2TH7lhDt5to=;
	b=W9f8iH6XOGCTU6pdSLTZtPlaRELxR1Qx3s1BMe37dBAfXwEnfBTZxi3olZ3elLiQHTD2
	 ++jGOuZTLjtxvD0KC9jNlmqsXPCwxXZjarqbmOnco4tIXEMYQm8hTjcBDoF3br0J1iKpu
	 8NdHEHjmTGwgDlcCEMcfH8+7wW1efXA5PuTEE7iwl5LvYp5H1NyTKPpxuf1wKw3eteuWE
	 I8SUcLQ71MTxEZl/zslBfUyLA3w1biniWZStIm9Fh8y1MmmrSD6cLUUEWqsUOckNt2ynN
	 DqEk5JHmfwgL0zh2TJbaus2RZBBeSlT4ZfNB2iKfHRdZ1ZPnSIb91vD6RsYwUZnVFDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UZZKRksZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F2CE606A31D
	for <linux-man@vger.kernel.org>; Thu, 17 Dec 2026 00:04:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UZZKRksZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 497EC1F00936;
	Thu, 17 Dec 2026 00:03:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797465840;
	bh=X/+vAM5HV9nrTzNILCCGAkdKj90bj01U2TH7lhDt5to=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UZZKRksZqrSyc6RTx1lTeL09RcXnuqARSjMdV8Jb62XGZsP597pbi5c47P1GXM3KO
	 pFNyrhHGdXwcgcXhVNa4FayB/fZ7Al5qFACAlwDcnWQIdkCt/+7s5NtROfom7y9nQk
	 uSf2fBlwq7d+7lZAhZ+GMOazjo9FAODuqiByz20tK4+5/Pt+Bb0HNGMI5RwI6NGVGj
	 L0Tsxpf/eEbA1g1wK47COg0jzW8HWHMm7f4b84M2Ha9SYJYbQm9WbH0vhpLNpLKWyy
	 t/Rg8elOHa5cimj0UuOoKDNlkhpL501nc8md/b99+Hj8iypm9cX7Wx7i+ORIRIVh7C
	 hvWWxgYzDpjjg==
Date: Thu, 17 Dec 2026 01:03:55 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: =?utf-8?Q?G=C3=BCnther?= Noack <gnoack3000@gmail.com>
Cc: linux-man@vger.kernel.org, Kuniyuki Iwashima <kuniyu@google.com>
Subject: Re: [PATCH v3 1/1] man/man7/unix.7: ERRORS: Document EACCES, EAGAIN,
 EMSGSIZE, ENOSPC, and EPERM
Message-ID: <ayMm1f-mHbnIIDRe@devuan>
References: <20261120132535.20557-1-gnoack3000@gmail.com>
 <20261120132535.20557-2-gnoack3000@gmail.com>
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
	protocol="application/pgp-signature"; boundary="q5fpp46u3s23qtzw"
Content-Disposition: inline
In-Reply-To: <20261120132535.20557-2-gnoack3000@gmail.com>


--q5fpp46u3s23qtzw
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: =?utf-8?Q?G=C3=BCnther?= Noack <gnoack3000@gmail.com>
Cc: linux-man@vger.kernel.org, Kuniyuki Iwashima <kuniyu@google.com>
Subject: Re: [PATCH v3 1/1] man/man7/unix.7: ERRORS: Document EACCES, EAGAIN,
 EMSGSIZE, ENOSPC, and EPERM
Message-ID: <ayMm1f-mHbnIIDRe@devuan>
References: <20261120132535.20557-1-gnoack3000@gmail.com>
 <20261120132535.20557-2-gnoack3000@gmail.com>
MIME-Version: 1.0
In-Reply-To: <20261120132535.20557-2-gnoack3000@gmail.com>

Hi G=C3=BCnther,

> Date: 2026-11-20 14:25:35+0100
> From: G=C3=BCnther Noack <gnoack3000@gmail.com>
>
> These are all returned directly from linux.git net/unix/af_unix.c:
>=20
> EACCES
> 	unix_find_bsd() checks path_permission(&path, MAY_WRITE) on the
> 	socket file of the remote address.  The rule was already described
> 	in prose, but the error was not listed.
>=20
> EAGAIN
> 	unix_stream_connect() returns -EAGAIN when the listener's backlog
> 	is full and the socket is nonblocking (there is no EINPROGRESS for
> 	AF_UNIX).  unix_dgram_sendmsg() returns -EAGAIN when the receiver's
> 	queue is full and the send would block.
>=20
> EMSGSIZE
> 	unix_dgram_sendmsg() fails if 'len > sk->sk_sndbuf - 32'.  This is
> 	the limit described in "Sockets API".
>=20
> ENOSPC
> 	unix_autobind() fails when all 2^20 autobind names are taken.
>=20
> EPERM
> 	unix_dgram_connect() and unix_dgram_sendmsg() fail if
> 	!unix_may_send(), that is, if the target datagram socket is
> 	connected to a socket other than the caller's.
>=20
> 	This is not something that the remote end normally does,
> 	but it's a possible corner case.
>=20
> For EADDRINUSE, simplify and shorten the wording.

I've split this into two commits, and applied them.


Have a lovely night!
Alex

>=20
> Cc: Kuniyuki Iwashima <kuniyu@google.com>
> Assisted-by: LLM
> Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
> Signed-off-by: G=C3=BCnther Noack <gnoack3000@gmail.com>
> ---
>  man/man7/unix.7 | 36 ++++++++++++++++++++++++++++++++++--
>  1 file changed, 34 insertions(+), 2 deletions(-)
>=20
> diff --git a/man/man7/unix.7 b/man/man7/unix.7
> index b7b14793c794..61f06a74359b 100644
> --- a/man/man7/unix.7
> +++ b/man/man7/unix.7
> @@ -676,9 +676,24 @@ .SS Ioctls
>  .\" and it may well change, probably best not to document this now.
>  .SH ERRORS
>  .TP
> +.B EACCES
> +Write permission is denied on the socket file
> +specified as the remote address to
> +.BR connect (2)
> +or
> +.BR sendto (2)
> +(see "Pathname socket ownership and permissions", above).
> +.TP
>  .B EADDRINUSE
> -The specified local address is already in use or the filesystem socket
> -object already exists.
> +The specified local address is already in use
> +or the file already exists.
> +.TP
> +.B EAGAIN
> +The socket is nonblocking, and either
> +.BR connect (2)
> +was called on a stream or sequenced-packet socket
> +and the backlog of the listening socket is full,
> +or a datagram was sent to a socket whose receive queue is full.
>  .TP
>  .B EBADF
>  This error can occur for
> @@ -715,6 +730,11 @@ .SH ERRORS
>  called on an already connected socket or a target address was
>  specified on a connected socket.
>  .TP
> +.B EMSGSIZE
> +The datagram to be sent is larger than the limit imposed by the
> +.B SO_SNDBUF
> +socket option (see "Sockets API", above).
> +.TP
>  .B ENFILE
>  The system-wide limit on the total number of open files has been reached.
>  .TP
> @@ -726,6 +746,11 @@ .SH ERRORS
>  .B ENOMEM
>  Out of memory.
>  .TP
> +.B ENOSPC
> +The socket was to be autobound,
> +but all autobind addresses are in use
> +(see "Autobind feature", above).
> +.TP
>  .B ENOTCONN
>  Socket operation needs a target address, but the socket is not connected.
>  .TP
> @@ -737,6 +762,13 @@ .SH ERRORS
>  The sender passed invalid credentials in the
>  .IR "struct ucred" .
>  .TP
> +.B EPERM
> +.BR connect (2)
> +or
> +.BR sendto (2)
> +specified a datagram socket as the remote address,
> +but that socket is connected to a different socket.
> +.TP
>  .B EPIPE
>  Remote socket was closed on a stream socket.
>  If enabled, a
> --=20
> 2.56.1
>=20

--=20
<https://www.alejandro-colomar.es>

--q5fpp46u3s23qtzw
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsjJuoACgkQ64mZXMKQ
wqnL5RAAu+Yei1c4rA+2Z3EgB5xZCJpIopp/Uie3ESKlYWhtAylgpuYBXKLcGCVP
1ojQsG6eDqCmRIpJwwAJdaujxMxlDHvI7bZ+DZhu9TwkdIrIh4djWQpSdBDCGPfs
VlSeRXCkq2oBhhDKP/W/8VvEVNTegwj6TX5IJxnP+3kMYBwP0qVvz+ZFBlcCRqK4
MnpYqo1BVwWIaz5Mm6HOhWNMhdxqCMAwNtShZ+t521DHLfn9W2UAM1PYlibTFdWS
B7wLWRhLvVB4+059YSmEe9TP8oGSheucU/C6+6NkmmwELt9s4zkKDtz70WnuRmYq
+VSu8dpGtwdes4zTblrTv5doIF4XVF92XVaFYCMYOFs95/yXKpKdQjQSZuTD4dOi
kpstxbY39ZGJe9Pzf9pHIfXKwwfZK4dGtDu/oZyj7psXRQ1Q/D/oVzaKRDRe8LYS
0c5hFP6FeyW8Q7xTFbIlOaSfA9qERqJCJVSShdgQMOHzkfanf3zlTe9T4GRY0iVS
A35miIFmFcNM5XgfEDsj/6/hJlitS/c32yMVNZmAtUsuznpf5vdkIYHjIwfIAV0g
6hTt7DRoZJscKpORNRNewUeIPwz0o1w+qbJ5O2lmnQ161ORhylfATdA/lyefWTaR
QcEnMwD7YSeSa90CWgAxkp8VkB1+5zrp/Qpt+T0cQLCJVDslGRU=
=aaPG
-----END PGP SIGNATURE-----

--q5fpp46u3s23qtzw--
