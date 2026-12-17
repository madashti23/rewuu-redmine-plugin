# Rewuu Feedback Forms for Redmine

A Redmine plugin that adds a **Rewuu Feedback Forms** tab to the project menu and a **Rewuu Feedback Forms** link to the issue sidebar.

[Rewuu](https://rewuu.com) is AI customer feedback software. Every Rewuu form has one link, for example `https://rewuu.com/f/delivery`.

## Features

- **Project menu tab** — "Rewuu Feedback Forms" opens <https://rewuu.com>.
- **Issue sidebar link** — a "Rewuu Feedback Forms" block on every issue, linking to the feedback page set in the plugin settings.
- **Configurable feedback link** — Administration → Plugins → Rewuu Feedback Forms → Configure (default <https://rewuu.com>).
- No database migrations, no gems, no external HTTP calls.

## Requirements

- Redmine 5.0 or later (5.0.x, 5.1.x, 6.0.x, 6.1.x, 7.0.x, 7.1.x)
- Ruby as required by your Redmine version

## Installation

1. Copy or clone this repository into your Redmine `plugins` directory as `rewuu_feedback_forms`:

   ```bash
   cd /path/to/redmine/plugins
   git clone https://github.com/madashti23/rewuu-redmine-plugin.git rewuu_feedback_forms
   ```

2. Restart Redmine. No migrations or extra gems are needed.
3. Optional: in **Administration → Plugins → Rewuu Feedback Forms**, click **Configure** to set the feedback link used in the issue sidebar.

## Configuration

| Setting | Default | Used by |
|---|---|---|
| Feedback link | `https://rewuu.com` | Issue sidebar link |

The project menu tab always opens <https://rewuu.com>.

## How it works

- `init.rb` registers the plugin, the setting and the project menu tab, and hooks the issue sidebar partial (`view_issues_sidebar_queries_bottom`).
- `app/views/rewuu_feedback_forms/_issue_link.html.erb` renders the sidebar block.
- `config/locales/en.yml` contains the English labels.

## Development

Syntax-check the Ruby files:

```bash
ruby -c init.rb
ruby -c config/routes.rb
```

## License

MIT — see [LICENSE](LICENSE).
