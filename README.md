# The Rosewood Dynasty — Family Book

A small, responsive family-book website. It opens on the Rosewood family tree. Selecting a family portrait opens that person's biography; the **Family Members** tab provides another way to browse the entries.

## Contents

- `index.html` — the complete website, styling, family data, and biography modal.
- Portraits can be stored in an `images/` folder and referenced from the family data.

## Add or edit a family member

Open `index.html` and find the `const family = [ ... ]` section.

Each family entry uses these fields:

- `id`: a unique identifier with no spaces.
- `name`: the name shown on the family tree.
- `role`: a short label such as “Family Matriarch” or “Eldest Child”.
- `generation`: the generation row in which the portrait appears.
- `parentIds`: the `id` values of their parents. These create the connecting lines in the tree.
- `image`: a portrait path or image URL. Leave it as an empty string until you add a portrait.
- `dates`: birth and death dates, or another short date label.
- `story`: the biography shown when the portrait is selected.
- `facts`: short details displayed under the biography.

Example:

```js
{
  id: "new-member",
  name: "Full Name",
  role: "Family Member",
  generation: 3,
  parentIds: ["father-id", "mother-id"],
  image: "images/new-member.jpg",
  dates: "1900 – 1980",
  story: "Write the person's biography here.",
  facts: {
    "House": "Ravenclaw",
    "Occupation": "Auror"
  }
}
```

Upload the image to the repository's `images/` folder and use the matching relative path in `image`. Keep each `id` unique, and make sure each value in `parentIds` matches an existing parent entry.

## Preview

Open `index.html` in a browser to preview the site locally. To publish it as a website, configure GitHub Pages for this repository in **Settings → Pages**, if Pages is available for the repository's visibility and account plan. The site has not been published to a public URL by this commit.
