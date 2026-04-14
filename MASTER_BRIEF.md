# Master Brief

- task_id: indian-american-gifting-site-2026-04-14
- user_goal: Do quick market research on the Indian American market in the U.S., create a simple website for a made-up product targeted to that audience, publish the site to a real URL, and email the live link to team@scottyshelpers.org.
- desired_outcome: A live, simple landing page with credible market-informed positioning and a successfully sent email containing the verified URL.
- in_scope:
  - quick research on audience traits and buying/product themes
  - invented example product and lightweight positioning
  - simple single-page website
  - local verification
  - GitHub repo creation/push
  - Render deployment and live URL verification
  - outbound email to team@scottyshelpers.org
- out_of_scope:
  - deep custom branding system
  - multi-page app, checkout, auth, backend, analytics
  - claims requiring primary market data
- constraints:
  - keep simple and fast
  - website should be based on lightweight, plausible market insights
  - public hosting path must be GitHub -> Render unless tooling blocks it
  - outbound email only after verified live URL exists
- dependencies:
  - web research access
  - Codex CLI for source changes
  - GitHub auth in current runtime
  - Render helper/API access
  - Postmark helper/API access
- definition_of_done:
  - research summary captured
  - website files created and locally verified
  - repo pushed to GitHub
  - Render static site created or updated and verified live
  - email sent to requested recipient with real live URL
- output_format: concise user-facing summary with product concept, live URL, and send confirmation
- priority_or_deadline: immediate, ideally under 5 minutes total

# Ordered Tasks

1. Research Agent: gather 3-5 grounded audience insights and product positioning angles.
2. Conductor: choose a simple fictional product concept and translate insights into a build brief.
3. Coding Agent: use Codex CLI to create a single-page static site, then locally verify it.
4. Conductor: review build output and prepare deployment packet.
5. Coding Agent: verify GitHub auth in runtime, create/push repo, deploy to Render, verify live URL.
6. Conductor: review live site.
7. Marketing Agent or Conductor-approved send path: send email with verified link via Postmark.

# Acceptance Criteria

- Research includes sourced, current-enough evidence or reputable references.
- Product concept is plausible for Indian American consumers and clearly labeled as example/fictional.
- Site is lightweight, visually coherent, and contains a headline, supporting copy, product explanation, and CTA.
- Local verification confirms build output is present and the page renders.
- GitHub push and Render URL are verified with evidence.
- Email uses the verified live URL and is actually sent to team@scottyshelpers.org.
