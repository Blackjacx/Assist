# Changelog

## [Unreleased]

- [#22](https://github.com/Blackjacx/Assist/issues/22): Add app IDs option to beta-testers add command.

## [0.11.1] - 2026-07-21Z
- [#106](https://github.com/Blackjacx/Assist/pull/106): Print keys subcommands as JSON - [@blackjacx](https://github.com/blackjacx).

## [0.11.0] - 2026-07-21Z

- Adopt social media rating questions via https://github.com/Blackjacx/ASCKit/pull/28 - [@blackjacx](https://github.com/blackjacx).
- [#100](https://github.com/Blackjacx/Assist/pull/100): refactor(snap): remove redundant CodingKeys raw values in Runtime - [@blackjacx](https://github.com/blackjacx).
- [#98](https://github.com/Blackjacx/Assist/pull/98): refactor(core): remove redundant delegate: nil parameter from URLSession data call - [@blackjacx](https://github.com/blackjacx).
- [#96](https://github.com/Blackjacx/Assist/pull/96): refactor(asc): simplify Filter argument parsing by removing redundant guards - [@blackjacx](https://github.com/blackjacx).
- [#95](https://github.com/Blackjacx/Assist/pull/95): fix(core): remove force unwrap when constructing FCM token URL - [@blackjacx](https://github.com/blackjacx).
- [#94](https://github.com/Blackjacx/Assist/pull/94): fix(snap): restore working directory via defer to guarantee cleanup on error - [@blackjacx](https://github.com/blackjacx).
- [#93](https://github.com/Blackjacx/Assist/pull/93): fix(asc): validate key file path exists before registering - [@blackjacx](https://github.com/blackjacx).
- [#92](https://github.com/Blackjacx/Assist/pull/92): fix(asc): prevent registering a key with a duplicate ID - [@blackjacx](https://github.com/blackjacx).
- [#91](https://github.com/Blackjacx/Assist/pull/91): feat(core): replace custom Logger with OSLog.Logger - [@blackjacx](https://github.com/blackjacx).
- [#90](https://github.com/Blackjacx/Assist/pull/90): Add AGENTS.md and CLAUDE.md files - [@blackjacx](https://github.com/blackjacx).
- [#89](https://github.com/Blackjacx/Assist/pull/89): Fix Snap shell completion - [@blackjacx](https://github.com/blackjacx).
- [#88](https://github.com/Blackjacx/Assist/pull/88): Generate shell completions - [@blackjacx](https://github.com/blackjacx).

## [0.10.0] - 2025-12-15Z

- [#83](https://github.com/Blackjacx/Assist/pull/83): Support request output types - [@blackjacx](https://github.com/blackjacx).
- [#84](https://github.com/Blackjacx/Assist/pull/84): Support Age Ratings - [@blackjacx](https://github.com/blackjacx).

## [0.9.0] - 2025-10-23Z

- [#82](https://github.com/Blackjacx/Assist/pull/82): Add support for Accessibility Declaration management - [@blackjacx](https://github.com/blackjacx).

## [0.8.1] - 2025-09-15Z

- [#75](https://github.com/Blackjacx/Assist/pull/75): Bump Engine v0.2.0 - [@blackjacx](https://github.com/blackjacx).

## [0.8.0] - 2025-03-25Z

- [#71](https://github.com/Blackjacx/Assist/pull/71): Fix XCTestRun File Detection - [@blackjacx](https://github.com/blackjacx).

## [0.7.0] - 2025-03-19Z

- [#70](https://github.com/Blackjacx/Assist/pull/70): Implement output parameter for sub command app-store-versions - [@blackjacx](https://github.com/blackjacx).

## [0.6.0] - 2025-02-17Z

- [#68](https://github.com/blackjacx/assist/pull/68): Implement Zero-Dependency JWT Generation - [@Blackjacx](https://github.com/blackjacx).

## [0.5.2] - 2025-02-16Z

- [#67](https://github.com/blackjacx/assist/pull/67): Using TabularData for AppStoreVersions - [@Blackjacx](https://github.com/blackjacx).

## [0.5.1] - 2024-03-08Z

- Fix simctl issue with processing `12:00` as default statusbar time in simulator - [@Blackjacx](https://github.com/blackjacx).

## [0.5.0] - 2023-08-28Z

- [#64](https://github.com/blackjacx/assist/pull/64): Support specifying specific test plan configs - [@Blackjacx](https://github.com/blackjacx).

## [0.4.2] - 2023-08-28Z

- [#63](https://github.com/blackjacx/assist/pull/63): Add token subcommand to keys - [@Blackjacx](https://github.com/blackjacx).
- [#61](https://github.com/blackjacx/assist/pull/61): Switch to Swift 5.9 - [@Blackjacx](https://github.com/blackjacx).

## [0.4.1] - 2023-08-24Z

- Add log to show which tester is processed - [@Blackjacx](https://github.com/blackjacx).

## [0.4.0] - 2023-08-24Z

- [#60](https://github.com/blackjacx/assist/pull/60): Fix beta tester deletion - [@Blackjacx](https://github.com/blackjacx).
- [#58](https://github.com/blackjacx/assist/pull/58): Fix `xcTestRunFile` Name Generation - [@Blackjacx](https://github.com/blackjacx).
- [#57](https://github.com/blackjacx/assist/pull/57): Fix screenshot generation because of broken TestPlan parameter - [@Blackjacx](https://github.com/blackjacx).
- [#55](https://github.com/blackjacx/assist/pull/55): Remove platforms enum - [@Blackjacx](https://github.com/blackjacx).
- [#53](https://github.com/blackjacx/assist/pull/53): Handle "Shutting Down" simctl status - [@Blackjacx](https://github.com/blackjacx).
- [#52](https://github.com/blackjacx/assist/pull/52): Switch to String types when specifying devices - [@Blackjacx](https://github.com/blackjacx).

## [0.3.0] - 2022-09-02Z

- Upgrade to Swift 5.6 - [@Blackjacx](https://github.com/blackjacx).
- Adding iPhone 13 models (https://github.com/Blackjacx/Assist/commit/d3bb98bd703ef54c7849586cbe72ba5f829940af) - [@Blackjacx](https://github.com/blackjacx)

## [0.2.0] - 2022-03-14Z

- [#43](https://github.com/blackjacx/assist/pull/43): Async Await Support - [@Blackjacx](https://github.com/blackjacx).

## [0.1.1] - 2022-02-16Z

- [#42](https://github.com/blackjacx/assist/pull/42): Adding TestPlan Parameter - [@Blackjacx](https://github.com/blackjacx).

## [0.1.0] - 2021-11-25Z

- [#39](https://github.com/blackjacx/assist/pull/39): Establishing Homebrew Support - [@Blackjacx](https://github.com/blackjacx).

## [0.0.11] - 2021-10-19Z

- [#34](https://github.com/blackjacx/assist/pull/34): Replace mode by dedicated parameters for appearance and devices - [@blackjacx](https://github.com/blackjacx).

## [0.0.10] - 2021-10-05Z

- [#33](https://github.com/blackjacx/assist/pull/33): Properly wait while Simulator boots - [@blackjacx](https://github.com/blackjacx).

## [0.0.9] - 2021-08-31Z

- Add more log statements - [@blackjacx](https://github.com/blackjacx).

## [0.0.8] - 2021-08-30Z

- Specify zipFileName for Snap (https://github.com/Blackjacx/Assist/commit/a10d0f9f561de2d62d1aceace20a09a4a13a503a) - [@blackjacx](https://github.com/blackjacx).

## [0.0.4] - 2021-01-29

- [#25](https://github.com/blackjacx/assist/pull/25): Use group name parameter instead of group id's - [@blackjacx](https://github.com/blackjacx).
- [#21](https://github.com/blackjacx/assist/pull/21): Implement command pattern for asc api-keys - [@blackjacx](https://github.com/blackjacx).

## [0.0.3] - 2020-11-19

- [#20](https://github.com/blackjacx/assist/pull/20): Support for Multiple Teams - [@blackjacx](https://github.com/blackjacx).

## [0.0.2] - 2020-09-25

- [#17](https://github.com/blackjacx/assist/pull/17): Implementing Screenshot Tool - [@blackjacx](https://github.com/blackjacx).

## [0.0.1] - 2020-09-16

- [#8](https://github.com/blackjacx/assist/pull/8): Switch to JWTKit - [@blackjacx](https://github.com/blackjacx).
