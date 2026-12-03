# Bridgetown Website README

Welcome to your new Bridgetown website! You can update this README file to provide additional context and setup information for yourself or other contributors.

## Table of Contents

- [Bridgetown Website README](#bridgetown-website-readme)
  - [Table of Contents](#table-of-contents)
  - [Prerequisites](#prerequisites)
  - [Install](#install)
  - [Development](#development)
    - [Commands](#commands)
  - [Deployment](#deployment)
  - [Contributing](#contributing)

## Prerequisites

- [Ruby](https://www.ruby-lang.org/en/downloads/)
  - `>= 3.3`
- [Bridgetown gem](https://gems.bridgetownrb.com/)
  - `gem install bridgetown -N`
- [Node](https://nodejs.org)
  - `>= 22`

## Install

```sh
cd bridgetown-site-folder
bundle install && npm install
```
> Learn more: [Bridgetown Getting Started Documentation](https://www.bridgetownrb.com/docs/).

## Development

To start your site in development mode, run `bin/bridgetown start` and navigate to [localhost:4000](https://localhost:4000/)!

Check out [plugins](https://www.bridgetownrb.com/plugins/) if you're looking to add functionality or a theme to your site.

### Commands

```sh
# running locally
bin/bridgetown start

# build & deploy to production
bin/bridgetown deploy

# load the site up within a Ruby console (IRB)
bin/bridgetown console
```

> Learn more: [Bridgetown CLI Documentation](https://www.bridgetownrb.com/docs/command-line-usage)

## Deployment

You can deploy Bridgetown sites on hosts like statichost.eu and Render as well as traditional web servers by simply building and copying the output folder to your HTML root.

> Read the [Bridgetown Deployment Documentation](https://www.bridgetownrb.com/docs/deployment) for more information.

## Contributing

If repo is on GitHub:

1. Fork it
2. Clone the fork using `git clone` to your local development machine.
3. Create your feature branch (`git checkout -b my-new-feature`)
4. Commit your changes (`git commit -am 'Add some feature'`)
5. Push to the branch (`git push origin my-new-feature`)
6. Create a new Pull Request

## Tests

```sh
bin/bridgetown test
```

This cleans the output folder, builds the frontend and the site, and then runs every file in `test/` against the built pages. The tests run locally only; the deploy workflow doesn't run them.

## Screenshots

The Purple Pockets screenshots on the projects page live in `src/images/`. To retake them, run Purple Pockets locally on port 3000, sign out, and capture its home page and an item page (currently `/items/amaranth`) with headless Firefox at 1200 px wide, using a fresh profile. Crop both to 1200 by 740, save them as JPEGs under 200 KB, and update the sizes in `src/_data/projects.yml` if they change.
