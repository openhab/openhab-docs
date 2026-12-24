# openHAB Documentation Project

## Introduction

This repository contains the documentation for openHAB.x.

The result is available at [https://openhab.org/docs/](https://www.openhab.org/docs/) and [https://openhab.org/addons/](https://www.openhab.org/addons/).

## How it works

In this repo you can find and improve all _general_ documentation contents.
In fact, that is all you can see in the `main` branch.
There are other _read-only_ branches, which hold external content like the _add-ons_ and _concepts_ documentation, which is explained in more details below.

### So I cannot improve an add-on article here?

Correct, this is done in the original repository of the add-on.
You may want to know how to find the right file in all of those repos?
This is fairly easy:
on most of the documentation pages on <https://openhab.org/>,
you will find the following link at the bottom, which will point you directly to the file you want to improve.

![Contribution link to a specific page](./images/contribution_link.png)

When your improvement has been made and merged, we will get the updated article automatically through our build mechanism.
This happens mostly once a day. Afterwards your change is included in the next build of the openHAB website.

## Contributing to the Documentation

The documentation is a community effort, so everyone is welcome to suggest changes, add new sections, and fix bugs.
This is done exactly the same way as for the code repositories, simply through pull requests against this repo.
When editing a page through the _"Edit this page on GitHub"_ link on the website, you will be given the opportunity to create a pull request directly from GitHub.
Please read our [contribution guidelines](.github/CONTRIBUTING.md) and try to follow them as best as you can before submitting a change for review —
but don't worry if you don't understand all of them, we will help you to get it right.

### A few words on animated GIFs

Animated GIFs are a great way to show how something works, but they can also be quite large in file size.
To keep the documentation website fast and responsive, we have a few recommendations regarding animated GIFs:

- **Keep them short**: Try to limit the duration of the GIF to a few seconds. If you need to show a longer process, consider breaking it into multiple shorter GIFs.
- **Optimize the file size**: Use tools like [Licecap](https://www.cockos.com/licecap/) to capture animated GIFs on Windows, or [Gifsicle](https://www.lcdf.org/gifsicle/) to optimize existing GIFs.
  Usually, you can reduce file size significantly by reducing the number of colors to a palette of 256 colours: `gifsicle -O3 --colors 256 -i input.gif -o output.gif`
- **Use them sparingly**: Only use animated GIFs when they add significant value to the documentation. If a static image can convey the same information, prefer the image.

### Inline images

Regular markdown images work well for things like screenshots, but when documenting e.g. UIs, and you want to focus on a particular component on the screen, this might not be ideal.
You have to explain for example "the button to the far right, second from the top", and this might not even be true on all devices and layouts.
In situations like this, it can be better to make a small image of just the component, a button for example, and then use that inline in the text.

To achieve this, a small Vue component called `InlineImage` has been created.
Using it is outside "regular Markdown syntax", which is why it is explained here.
Here is an example of the syntax:

```vue
<InlineImage alt="Select button" height="1.2em" src="./images/select-button.png" />
```

This component will transform into a regular HTML `<img>` element, so any valid `<img>` attributes can be used here too.
`alt` should be defined to have something to show if the image doesn't load for some reason.
`:src` must be specified using `require('./<relative path to image')`, and it must have the leading `:` to make sure that it's processed as code, not text.
Files are shuffled around when the documentation is built, and this is a way to make sure that the source link remains valid after the documentation has been build.
The component has two "custom" attributes/properties: `height` and `vertical-align`.
These can take any valid CSS values, and default to `1.5em` and `text-bottom` respectively, meaning that if not specified, the image will be scaled to 1.5 time the height of the text with the bottom of the image aligned to the bottom of the text.
Adjust as required.

Use of the component can be found in `tutorials/getting_started/rules_basic.md`, if you find it easier to refer to an example.

### Inline Framework7 Icons

When documenting Main UI, it might prove useful to show how specific buttons look like.
As Main UI is based on [Framework7](https://framework7.io/), it is mostly relying on Framework7 icons.

To make it easier to use these icons in the documentation, a Vue component called `F7Icon` has been created.
Using it is outside "regular Markdown syntax", which is why it is explained here.
Here is an example of the syntax:

```vue
<f7-icon f7="square_list" />
```

### How to preview the documentation locally

The documentation is published as part of the [openHAB website](https://github.com/openhab/openhab-website).
To see your local changes (including uncommitted ones) exactly like they will be rendered on the website, you can build them with the website's build stack.
This requires [NodeJS >= 24](https://nodejs.org/en), [Ruby >= 3.3.11](https://www.ruby-lang.org/en/) and Git:

```shell script
npm run preview        # Start a development server that updates while you edit the docs
npm run preview:build  # Build the static website and serve it
```

On the first run, the website is cloned into `.website` and its dependencies are installed; later runs update the clone.
The preview is available under <http://localhost:5173/docs/> (development server) or <http://localhost:4173/docs/> (static build).

Add-on documentation is only included if you have run `npm run fetch-external-content` before.

The following environment variables are supported:

- `OH_WEBSITE_DIR`: use an existing checkout of the website (e.g. `../openhab-website`) instead of the `.website` clone, e.g. when working on both repositories
- `OH_WEBSITE_REPO` and `OH_WEBSITE_REF`: clone the website from another repository and/or branch (defaults: `https://github.com/openhab/openhab-website` and `main`)

Use `--no-update` to skip updating the `.website` clone, e.g. `npm run preview -- --no-update`.

The deploy previews of pull requests are built the same way (see [netlify.toml](netlify.toml)).

## So what are the other branches for?

We use them to bring together all relevant articles or to archive versioned content.
Mostly, those branches will get updated automatically through our continuous integration builds.
You can read a bit more below about our external resources and how we get them.

### Automatically Generated Parts

Those parts include **all** add-on documentation files, no matter if they are from the [openhab-core](https://github.com/openhab/openhab-core) repo, the [openhab-addons](https://github.com/openhab/openhab-addons) repo,
any special binding repos like [org.openhab.binding.zwave](https://github.com/openhab/org.openhab.binding.zwave) or other repos like [openhab-android](https://github.com/openhab/openhab-android).

We are keeping all those files at their original location, because it simply doesn't make sense to keep them here.
Imagine you want to do an improvement of the Z-Wave binding and have to update the readme file in a completely different place.
That's twice the effort, and also we would have to coordinate two Pull Requests.
So we are saving time for everyone by keeping those files at their original location along with the code.

### How the documentation build works

#### Snapshot Documentation: [next.openhab.org](https://next.openhab.org/docs/)

We use a GitHub Actions workflow and a Ruby-based pipeline to automatically gather external content and prepare the documentation for deployment:

- **External Content Gathering**:
  The script [fetch-external-content.rb](scripts/fetch-external-content.rb) pulls and clones external repositories (like openhab-distro, openhab-addons, openhab-webui, openhabian, mobile apps, etc.), fetches add-on descriptions and features XML, processes the markdown documentation, and populates the `addons` and `docs` folders.

- **Documentation Preparation**:
  The script [prepare-docs.rb](scripts/prepare-docs.rb) processes the documentation directory, copies pages from `src` to `docs`, and handles placeholder pages.

These scripts are integrated into the [Update Final Branch Docs](.github/workflows/update_final_branch_docs.yml) GitHub Actions workflow.
This workflow:

1. Runs automatically on pushes to the `main` branch, or on a nightly cron schedule.
1. Clones both the `main` and `final` branches.
1. Runs the Ruby pipeline (`ruby scripts/fetch-external-content.rb` and `ruby scripts/prepare-docs.rb --no-placeholders`).
1. Losslessly compresses all PNG images using [oxipng](https://github.com/oxipng/oxipng).
1. Commits the updated documentation and assets to the `final` branch.

Commits pushed to the `final` branch automatically trigger our website hosting service to redeploy the preview/next documentation.

#### Stable Documentation: [www.openhab.org](https://www.openhab.org/docs/)

Our stable documentation is built from the _final-stable_ branch of this repository.
It normally does not need to be updated, as there are no changes made to openHAB after a release that would require a change in the documentation.
But as you might have already noticed, the _final-stable_ branch does also include documentation for software from the openHAB ecosystem with its independent release cycles, e.g. openHABian or our mobile apps.

When a new release of such software is made, the _final-stable_ documentation branch needs to be updated to reflect the changes.
This is done through the `fetch_external_docs` GitHub action workflows residing in the [`.github/workflows`](.github/workflows) folder of the _main_ branch.
The `fetch_external_docs` workflows are triggered by a new release of the software in question, and it will then create a PR to the _final-stable_ branch with the latest documentation from the respective repository.

When one of these PRs is merged, the change to the _final-stable_ branch will trigger a new build of the website, which will then be deployed to [www.openhab.org](https://www.openhab.org/docs/).

## Documentation Versioning

Just as openHAB is released in versions, the documentation website provides fixed versions of the documentation articles, e.g., [https://www.openhab.org/v2.2/installation/linux.html](https://www.openhab.org/v2.2/installation/linux.html)

Please see [this issue](https://github.com/openhab/openhab-docs/issues/520#issuecomment-339741820) for all details regarding the tagging and branching approach.
In short, the following has to be considered:

- Versions like "2.1.0" are marked by git tags.
- Based on tags branches like "2.1-patch" are created, to include later discovered changes (like fixed links).

When a version is tagged (or updated), a static version of the website has to be generated and copied into the correct sub-folder, this is currently a manual operation described succinctly here: <https://github.com/openhab/website/issues/72>
