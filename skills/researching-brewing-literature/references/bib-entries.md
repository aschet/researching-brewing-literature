# Bib Entries

Entries for biblatex with `style=apa` and `biber`. The article's `.bib` file contains only works
that were actually read.

## Contents

- General Rules
- Journal Article
- Book and Book Chapter
- MEBAK Method
- ASBC Method
- EBC Method
- Standard and Legal Text
- Web Page, Blog and Forum Post
- Works Not Read ("Cited In")

## General Rules

- **Key:** first author's surname (ASCII) and year, e.g. `Narziss2017`; add a lowercase letter
  for several works of the same author and year.
- **Authors** in biblatex form `Surname, Given` joined with `and`; all authors named.
  Organisations in double braces: `{{MEBAK}}`.
- **DOI** in the `doi` field without `https://doi.org/`; verified in Crossref (see
  [fetching.md](fetching.md)). Never guessed.
- **No field is guessed or derived.** Volume, issue, pages, year and names come from Crossref,
  the publisher's page or the document itself, never from a pattern (volume from the year, pages
  from a neighbouring issue). A field that cannot be checked is left out and named in the answer
  as missing.
- **Edition:** the edition actually read, including older local editions (`edition`, `date`).
- **Where the copy came from:**
  - `file`: path of the local copy, relative to the library root given in `evidence.md`.
  - `url`: where it was downloaded or read online.
  - `urldate`: when it was obtained, `YYYY-MM-DD`. Only for web sources without DOI does biblatex
    print it. For a web page the user saved as PDF earlier, use the date it was saved (in the PDF
    metadata), not today's date.
- **Language:** `langid = {german}` or `{english}` so that biblatex hyphenates and capitalises
  correctly.

## Journal Article

```bibtex
@article{Hahn2018,
  author       = {Hahn, Christina D. and Lafontaine, Scott R. and Pereira, Cliff B. and Shellhammer, Thomas H.},
  title        = {Evaluation of Nonvolatile Chemistry Affecting Sensory Bitterness Intensity of Highly Hopped Beers},
  journaltitle = {Journal of Agricultural and Food Chemistry},
  volume       = {66},
  number       = {13},
  pages        = {3505--3513},
  date         = {2018},
  doi          = {10.1021/acs.jafc.7b05784},
  langid       = {english},
}
```

## Book and Book Chapter

```bibtex
@book{Narziss2017,
  author    = {Narziß, Ludwig and Back, Werner and Gastl, Martina and Zarnkow, Martin},
  title     = {Abriss der Bierbrauerei},
  edition   = {8},
  publisher = {Wiley-VCH},
  location  = {Weinheim},
  date      = {2017},
  file      = {Fachliteratur/Würzebereitung/Abriss der Bierbrauerei - Narziß et al. (2017).pdf},
  langid    = {german},
}
```

A chapter in an edited book: `@incollection` with `editor`, `booktitle` and `pages`.

## MEBAK Method

MEBAK's own recommendation: *MEBAK online. Methode X-ZZZ.ZZ.ZZZ. Name der Methode. Rev. JJJJ-MM.
Mitteleuropäische Brautechnische Analysenkommission (MEBAK) e.V., Freising. URL. Abgerufen:
TT.MM.JJJJ.* Each method page offers a BibTeX export; start from it and complete it to:

```bibtex
@online{MEBAK_B-XXX,
  author       = {{MEBAK}},
  title        = {Methode X-ZZZ.ZZ.ZZZ. Name der Methode},
  version      = {Rev. JJJJ-MM},
  organization = {Mitteleuropäische Brautechnische Analysenkommission (MEBAK) e.V., Freising},
  date         = {JJJJ},
  url          = {https://www.mebak.org/...},
  urldate      = {JJJJ-MM-TT},
  langid       = {german},
}
```

Method number and revision are always given. The method's year is the year of the revision.

## ASBC Method

Pattern: *ASBC Technical Committee (year of edition). Method title (method number). In ASBC
Methods of Analysis. DOI if verified, otherwise URL.*

```bibtex
@incollection{ASBC_Beer10,
  author    = {{ASBC Technical Committee}},
  title     = {Spectrophotometric Color Method ({Beer-10})},
  booktitle = {{ASBC Methods of Analysis}},
  publisher = {American Society of Brewing Chemists},
  location  = {St. Paul, MN},
  date      = {YYYY},
  url       = {https://www.asbcnet.org/methods},
  langid    = {english},
}
```

ASBC method DOIs (`10.1094/ASBCMOA-…`) are often missing from Crossref or resolve to another
method; use one only after checking that it leads to the cited method.

## EBC Method

```bibtex
@incollection{EBC_9_6,
  author    = {{European Brewery Convention}},
  title     = {Method 9.6: Colour of Beer: Spectrophotometric Method},
  booktitle = {{Analytica-EBC}},
  publisher = {Fachverlag Hans Carl},
  location  = {Nürnberg},
  date      = {YYYY},
  url       = {https://brewup.eu/ebc-analytica},
  langid    = {english},
}
```

Take the method number, title and date from the method as read.

## Standard and Legal Text

- Standard: `@standard` (or `@misc`) with `organization`, `number` (e.g. `DIN 6650-1`),
  `title`, `date` of the edition.
- Legal text: `@legislation` (or `@misc`) with `title`, `date`, the official URL (EUR-Lex,
  Gesetze im Internet, RIS) and `urldate`; the current consolidated version as read.
- Österreichisches Lebensmittelbuch: `@online` with `author = {{BMSGPK}}`, title of the chapter
  (e.g. `Codexkapitel B 13 Bier`), version, URL of the PDF read and `urldate`.

## Web Page, Blog and Forum Post

```bibtex
@online{HosomYYYY,
  author       = {Hosom, John-Paul},
  title        = {Title of the Post},
  organization = {Alchemy Overlord},
  date         = {YYYY-MM-DD},
  url          = {https://alchemyoverlord.wordpress.com/...},
  urldate      = {YYYY-MM-DD},
  langid       = {english},
}
```

- The author's real name if the page gives it; otherwise the forum user name.
- No suffix such as "(Blog)" in the title.
- Wayback copy: `url` is the archive URL (with its timestamp); add
  `addendum = {Archived copy of <original URL>, snapshot YYYY-MM-DD}`.
- The text of the page is saved in `sources/` next to the article.

## Works Not Read ("Cited In")

A work known only from another work's reference list is not added to the `.bib` file. The text
names it and cites the work actually read: "nach Autor (Jahr), zitiert nach
\textcite[362]{Narziss2017}" or "Author (year, as cited in \cite[362]{Narziss2017})".
