import { createFileRoute, redirect } from "@tanstack/react-router";

// The site is a static multi-page HTML build living in /public.
// "/" simply forwards to the static homepage.
export const Route = createFileRoute("/")({
  beforeLoad: () => {
    throw redirect({ href: "/index.html", reloadDocument: true });
  },
  component: () => null,
});
