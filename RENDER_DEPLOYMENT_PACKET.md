# Render deployment packet

## Identity
- task_id: indian-american-gifting-site-deploy-2026-04-14
- repo_path: /home/abd/ai-agent-company/workspaces/indian-american-gifting-site
- objective: Publish the fictional RangiBox static landing page to a real public Render URL and verify it before email send.
- deployment_authorization: approved

## Hosting policy
- standard_hosting_path: GitHub -> Render
- alternate_hosting_allowed: no
- fallback_policy_if_standard_path_fails: blocked_on_tooling_with_exact_evidence

## GitHub source requirements
- github_owner: xoaxza
- github_repo_name: rangibox-demo
- github_repo_visibility: public
- git_branch: main
- repo_url: https://github.com/xoaxza/rangibox-demo
- origin_remote_expected: https://github.com/xoaxza/rangibox-demo.git
- gh_auth_verified_in_current_runtime: yes
- gh_auth_evidence: gh auth status shows logged in to github.com account xoaxza with repo scope in /home/abd/.config/gh/hosts.yml.
- repo_push_completed: no
- repo_push_evidence:

## Render target requirements
- deployment_provider: render
- owner_id: tea-d1upcpruibrs738nckqg
- workspace_name: Michael's workspace
- service_type: static_site
- service_name: rangibox-demo
- region: oregon
- auto_deploy_mode: no

## Render build/runtime settings
For static sites:
- build_command: ./build.sh
- publish_path: dist

## Verification plan
- local_verification_commands:
  - cd /home/abd/ai-agent-company/workspaces/indian-american-gifting-site && ./build.sh
  - python3 -m http.server 8134 --directory dist and curl -sSf http://127.0.0.1:8134/
- live_verification_urls:
  - expected Render URL to verify after create-static-site returns
- success_criteria:
  - live Render URL loads successfully
  - expected RangiBox page content is present
  - URL is safe to share in outbound email

## Handoff rules
- marketing_may_use_live_url_only_after_verification: yes
- email_recipient_list:
  - team@scottyshelpers.org
- email_should_be_blocked_if_live_url_missing: yes

## Failure handling
- if_gh_auth_fails_once: re-check in the current runtime
- if_render_check_fails_once: re-check in the current runtime
- if_repo_push_or_render_deploy_still_fails: stop and return blocked_on_tooling with exact command output
