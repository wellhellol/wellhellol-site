# wellhellol-site

The source for [wellhellol.com](https://wellhellol.com), built with [Bridgetown](https://www.bridgetownrb.com) and deployed to GitHub Pages on every push to `main`.

## Run locally

```sh
bundle install && npm install
bin/bridgetown start
```

Then open [localhost:4000](http://localhost:4000).

## Tests

```sh
bin/bridgetown test
```

This cleans the output folder, builds the frontend and the site, and then runs every file in `test/` against the built pages. The tests run locally only; the deploy workflow doesn't run them.

## Screenshots

The Purple Pockets screenshots on the projects page live in `src/images/`. To retake them, run Purple Pockets locally on port 3000, sign out, and capture its home page and an item page (currently `/items/amaranth`) with headless Firefox at 1200 px wide, using a fresh profile. Save them as JPEGs under 200 KB, and update the sizes in `src/_data/projects.yml` if they change.
