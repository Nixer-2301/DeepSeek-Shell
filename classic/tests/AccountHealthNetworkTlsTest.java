package com.local.deepseekshell;

import java.io.IOException;
import java.net.Proxy;
import java.net.URI;
import java.net.URL;
import java.net.URLConnection;
import java.net.URLStreamHandler;

/** Standalone JVM test with a loopback-only TLS peer. Do not run inside the app. */
public final class AccountHealthNetworkTlsTest {
    private static final String CHECK = "/api/v1/network/check";
    private static final String UNAVAILABLE = "Shell 网络检测暂不可用";

    public static void main(String[] args) throws Exception {
        URI base = URI.create(args[0]);
        if (!"https".equals(base.getScheme()) || !"127.0.0.1".equals(base.getHost())
                || base.getPort() < 1 || base.getUserInfo() != null) {
            throw new IllegalArgumentException("The fixture must use an explicit IPv4 loopback TLS port");
        }
        String[] paths = {CHECK, "/__geo", "/__redirect", "/__unavailable", "/__wrong_content",
                "/__invalid_json", "/__oversized"};
        URL[] loopback = new URL[paths.length];
        for (int i = 0; i < paths.length; i++) loopback[i] = base.resolve(paths[i]).toURL();
        int[] step = {0};
        URL.setURLStreamHandlerFactory(protocol -> !"https".equals(protocol) ? null : new URLStreamHandler() {
            @Override protected URLConnection openConnection(URL request) throws IOException {
                if (!("https://shell.nixer.top" + CHECK).equals(request.toExternalForm())) {
                    throw new AssertionError("Unexpected client URL");
                }
                return loopback[step[0]].openConnection(Proxy.NO_PROXY);
            }
        });
        expect("访问 Shell 的出口 · 127.0.0.1");
        step[0]++;
        expect("访问 Shell 的出口 · 2001:db8::1 · SG · AS64512");
        while (++step[0] < paths.length) expect(UNAVAILABLE);
        System.out.println("Account health TLS: real loopback PHP response, optional fields and five failure paths passed");
    }

    private static void expect(String expected) {
        String observed = AccountHealthNetwork.probe();
        if (!expected.equals(observed)) {
            throw new AssertionError("Expected " + expected + "; received " + observed);
        }
    }
}
