# Finding and Fetching Sources

## Contents

- Local Search
- Online Search
- Obtaining Full Texts
- Checking DOIs and Metadata
- Dead or Changed Pages
- Sites That Block Automated Access
- Books

## Local Search

Search the whole library and every further source folder the user named before calling a source
unavailable, not only the folders where it would be filed: copies often sit in project, talk or
instrument folders under names the naming scheme does not use.

1. **File names,** case-insensitive, with every identifier the source has: the method number in
   all its spellings (`Beer-10`, `beer-10`, `Beer 10`, `beer10`; `9.6`, `9_6`; `B-400.03.110`,
   `400.03.110`, `400-03-110`), DOI fragment, title words, first author. Use the file-search tool,
   or `find -iname` (Linux, macOS) or `Get-ChildItem -Recurse -Filter` (Windows PowerShell).
2. **Full text:** extract text from PDFs and search it, e.g. with `pdftotext` (Poppler; preinstalled on
   many Linux systems, installable on macOS and Windows) or a PDF library in Python. Searching thousands of PDFs: extract once
   into a temporary folder, then search the text files.
3. **E-books** (EPUB): an EPUB is a ZIP of HTML files; unzip to a temporary folder and search.
4. **Poor scans** without a text layer, and all formulas and tables: render the page as an image
   (e.g. `pdftoppm -r 150 -f <page> -l <page>`) and read the image.
5. **Page numbers:** take the printed page number from the page itself, never the PDF index.

A source is reported as "not in the library" only after steps 1 and 2 found nothing; say which
terms were searched. A local copy in an older edition is used and cited as that edition.

## Online Search

Search by the question, not only by the topic:

- **Crossref** (`https://api.crossref.org/works?query=<words>&rows=20`) and **OpenAlex**
  (`https://api.openalex.org/works?search=<words>`) for journal papers and their DOIs. Filter by
  journal where it helps (OpenAlex: `filter=primary_location.source.display_name.search:<name>`).
- **Journal sites** from [sources.md](sources.md), e.g. BrewingScience and Kvasný průmysl, which
  are open and may be weakly indexed.
- **Google Scholar** in the browser for citations of a known work.
- **Theses:** mediaTUM (TU München, Weihenstephan), Lirias (KU Leuven), and national repositories.
- **Web search** for trade magazines, institutes, manufacturer datasheets and home-brewing sources.

Follow references backwards (the sources' own reference lists) and forwards (works citing them in
OpenAlex: `filter=cites:<OpenAlex ID>`).

## Obtaining Full Texts

Try in this order and stop at the first legitimate copy:

1. Local library.
2. DOI landing page (`https://doi.org/<DOI>`).
3. Publisher open access (the journal site).
4. OpenAlex: `https://api.openalex.org/works/doi:<DOI>`, fields `open_access.oa_url` and
   `locations[].pdf_url`.
5. CORE (`https://core.ac.uk/search?q=doi:"<DOI>"`).
6. Semantic Scholar (`https://api.semanticscholar.org/graph/v1/paper/DOI:<DOI>?fields=openAccessPdf`).
7. Preprint servers (bioRxiv, ChemRxiv, arXiv).
8. PubMed Central and Europe PMC.
9. Institutional repositories (mediaTUM, Lirias, university repositories of the authors).
10. Author copies (personal or institute pages), and theses of the authors: papers often
    build on a master's or doctoral thesis that is open in the university repository and covers
    the same data. Name the thesis as a related source; it does not replace the paper in a
    citation.
11. Internet Archive (`https://archive.org`, including its scholar search).

Open access means download and file: a legitimate open copy is fetched without asking the
user. When a link refuses the request (HTTP 403, bot check, HTML page instead of a PDF):

1. Repeat it with a browser User-Agent and the landing page as Referer
   (`curl -L -A "Mozilla/5.0" -e <landing page> -o <file> <URL>`).
2. Try every other location from OpenAlex (`locations[].pdf_url`), CORE, Europe PMC and
   repositories: one work usually has several open copies.
3. Open the landing page in the browser and download from there. A PDF that the browser shows
   but that cannot be saved is asked of the user: name the work, the link, and the target
   folder, and read it from there once it is saved.
4. Check the file: `file <file>` reports a PDF, and `pdftotext` returns the expected title.

The user is asked only after all routes failed, naming the work, its link or DOI and the routes
tried.

Save each fetched PDF into the library ([library.md](library.md)) and record in the bib entry
where and when it was obtained.

## Checking DOIs and Metadata

- Never guess a DOI. Look it up in Crossref (`https://api.crossref.org/works/<DOI>`) and check
  that title, authors, year and journal match the cited work.
- A DOI found in a reference list is checked the same way before use.
- A DOI that is not in Crossref or resolves to another work is not used; cite the URL instead and
  note the problem in `evidence.md`.
- Year: the year of the issue (version of record); for online-first papers not yet in an issue,
  the online year.
- Metadata for books: publisher page, DNB (`https://portal.dnb.de`) or WorldCat.

## Dead or Changed Pages

- Look the URL up in the Wayback Machine: `https://web.archive.org/web/*/<URL>` lists snapshots;
  `https://archive.org/wayback/available?url=<URL>` returns the closest one.
- Use the snapshot closest to the date the information was valid; cite the archive URL and the
  snapshot date.
- Save the text of every cited web page or forum post into `sources/` next to the article when
  it is read, so a later change or removal does not matter.

## Sites That Block Automated Access

Some sites refuse automated requests (HTTP 403 or 429, "Just a moment", bot checks): e.g.
Zymurgy, Brew Your Own, HomebrewTalk, Wiley Online Library, Taylor & Francis, university
repositories. Work through the whole order for every source and write each route tried, with
its outcome, into the process notes or `evidence.md`:

1. Local library.
2. A Wayback copy of the page and of the PDF address (`https://web.archive.org/web/2/<URL>`).
3. Other open locations of the same work: search by title and author in OpenAlex, CORE, BASE,
   Google Scholar and Europe PMC; for a thesis also the author's institute and the other
   repositories of the university.
4. The browser (built-in browser or Claude in Chrome), where the user may already be signed in:
   wait for a verification page to clear, reload once, then download from the landing page.
5. A verification or sign-in page that does not clear is handed to the user to complete.
6. Ask the user for the specific article or page, giving its reference, link or DOI and the
   routes tried.

## Books

Books are rarely open. To locate a passage or check whether a book covers a point: Google Books
preview, publisher samples, tables of contents at DNB or the publisher. To read it: the local
library; the Internet Archive's lending library; public or university libraries and interlibrary
loan (suggest to the user). Photos of the needed pages of a printed copy are enough.
