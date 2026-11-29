# Automation Sprint – SauceDemo Smoke Test

BDD framework with Ruby, Cucumber, Capybara, Selenium WebDriver and RSpec, using the Page Object Model.

## Requirements

- Ruby 3.2+ and the gems from `Gemfile` (`bundle install`).
- Google Chrome installed. Selenium Manager resolves the matching ChromeDriver automatically (internet connection required the first time).
- Chrome's native password save/change prompts are disabled in `features/support/env.rb` so headed runs do not pause.

## Run

```bash
bundle exec cucumber          # full suite, report: reports/cucumber_report.html
bundle exec cucumber -p smoke # only @smoke scenarios, report: reports/smoke_report.html
HEADLESS=1 bundle exec cucumber -p smoke
```

All seven test cases are tagged `@smoke` (positive and negative). Scenarios that need authentication use `@login_required`; the hook logs in with `standard_user` / `secret_sauce`.

Failed scenarios produce screenshots in `screenshots/` and are embedded in the HTML report.
