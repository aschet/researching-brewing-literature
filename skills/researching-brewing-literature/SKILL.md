---
name: researching-brewing-literature
description: Finds, ranks and obtains brewing literature from local folders and online, preferring EBC/MEBAK standards, then academic publications and technical books, then home-brewing sources. Use when the user wants literature, sources or a reading list on a brewing topic, a paper or full text found, a reference or DOI checked, or sources prepared for an article.
---

# Researching Brewing Literature

## Workflow

1. **Narrow the question** to what the sources must support ("the Tinseth model's utilisation
   factor and the conditions it was fitted for", not "hop bitterness").
2. **Library:** take its location from the conversation, otherwise ask once; default
   `literature/` in the project folder. Ask in the same question for further folders with
   sources (magazine archives, books, earlier downloads); all of them are searched, and
   new files are filed only in the library. An existing `<name>.bib` and `evidence.md` next to
   the article are read and extended.
3. **Search locally, then online:** [references/fetching.md](references/fetching.md). Locally
   that means file names and the full text of the library's books and standard works, which
   often answer the question more directly than papers. What to look for:
   [references/sources.md](references/sources.md).
4. **Rank** (below) and obtain full texts of the sources that will be used. An open-access
   copy is downloaded and filed without asking; the user is asked only for what every route in
   fetching.md failed to deliver.
5. **Output:** a reading list in the chat, or the article source files.

Recommend a source for a claim only after reading it. An abstract is not the full text: say so
and narrow the claim. An unread source may appear in a reading list marked "not read", with where
its details come from.

## Ranking

1. **Fit** to the narrowed question.
2. **Tier:** (1) analytical standards, EBC and MEBAK, ASBC alongside with a conversion;
   (2) academic publications and technical books; (3) home-brewing sources. Style guidelines and
   legal texts are separate tracks, used when styles or law are the subject.
3. **Directness** within tier 2: primary study or thesis for a finding, reference book for
   established knowledge, trade magazine for practice.
4. **Open full text** before paywalled; then **recency** where the field has moved on.

A calculation method, formula or constant is cited at the publication where it originates:
documentation of calculators and brewing software, forum posts, books, blogs and
transcriptions that use it serve to find that publication. The original may be a blog post, a
magazine article or a thesis: search the originator's own site and the name together with the
method, and read the original there. Only when the original cannot be obtained is the secondary
source cited, marked as such, and the original recorded under "Not Obtained".
The original of a method is read in full, every part of a series and every equation; a part
not read is named in the reading list as "not read".

Home-brewing sources cover what nothing higher covers, or are the subject themselves (origin of
a rule of thumb, a calculator); they are never evidence for measurements. Contradictions with a
higher tier are named. Historical sources are cited as the origin of a formula or unit; current
values come from the current MEBAK or EBC method. Ingredient data come from the manufacturer's
datasheet, water data from the utility's analysis.

## Reading List

In the chat, in the user's language, ranked:

```
1. <APA 7 reference> https://doi.org/<DOI or URL>
   <What it covers of the question>; tier <n>. <local: path | open access: link | not obtainable: route>
```

A local path is the file that was read and contains the work. MEBAK, EBC and ASBC methods keep
method number and revision in the title; DOIs are checked
([references/bib-entries.md](references/bib-entries.md)). End with sources worth adding to the
library, and, for a highly relevant source that cannot be obtained, a direct question whether the
user can get it (work, passage, route).

## Article Source Files

Next to the article (`<name>` = article file name):

- **`<name>.bib`** per [references/bib-entries.md](references/bib-entries.md).
- **`evidence.md`:** library path at the top; per source the bib key, local path, printed pages
  read, how they were checked, and key values paraphrased with page numbers. A final section
  "Not Obtained" lists relevant sources not obtained, with reference, link and route.
- **`sources/`:** saved copies of web pages, forum posts, page photos, Wayback copies.

```markdown
# Evidence

Library: /path/to/literature

## Narziss2017
- File: Fachliteratur/Würzebereitung/Abriss der Bierbrauerei - Narziß et al. (2017).pdf
- Pages read: 360–364 (page images; printed page numbers)
- p. 362: bitterness units express the content of bitter substances, not the perceived bitterness.
```

## Filing

Fetched PDFs go into the library following [references/library.md](references/library.md).
Existing library files stay where and as they are; report any that look misfiled.
