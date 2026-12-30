<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=yahoofinance-scraper"><img src="images/banner.png" alt="Yahoo Finance Scraper API by Piloterr – scrape Yahoo Finance data as JSON" width="100%"></a>
</p>

# Yahoo Finance Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=yahoofinance-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Yahoo Finance Scraper API** lets you extract public data from Yahoo Finance as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Yahoo Finance Article API** — Get the headline, byline, dates, section, image and text of a Yahoo Finance story from its URL, for market news monitoring.
- **Yahoo Finance Search API** — List story titles and links from the Yahoo Finance news page or a section URL, or filter the news page by keyword.

Use it for media monitoring, news aggregation, sentiment analysis, market intelligence or grounding LLM answers with fresh articles.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Yahoo Finance Article API](#yahoo-finance-article-api) | `/v2/yahoofinance/article` | 100 | Get the headline, byline, dates, section, image and text of a Yahoo Finance story from its URL, for market news monitoring. |
| [Yahoo Finance Search API](#yahoo-finance-search-api) | `/v2/yahoofinance/search` | 100 | List story titles and links from the Yahoo Finance news page or a section URL, or filter the news page by keyword. |

## Table of contents

- [How it works](#how-it-works)
- [Yahoo Finance Article API](#yahoo-finance-article-api)
- [Yahoo Finance Search API](#yahoo-finance-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=yahoofinance-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Yahoo Finance Article API

Get the headline, byline, dates, section, image and text of a Yahoo Finance story from its URL, for market news monitoring.

`GET | POST https://api.piloterr.com/v2/yahoofinance/article` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Full URL of a story on finance.yahoo.com, such as a url returned by Yahoo Finance Search. A path starting with a slash is also accepted. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/yahoofinance/article",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://finance.yahoo.com/markets/stocks/articles/2005-indiana-rv-maker-went-100328744.html",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type YahooFinanceArticle = {
  url?: string;
  title?: string;
  authors?: string[];
  section?: string;
  image_url?: string;
  paragraphs?: string[];
  description?: string;
  published_at?: string;
  updated_at?: string;
};

const params = new URLSearchParams({
  "query": "https://finance.yahoo.com/markets/stocks/articles/2005-indiana-rv-maker-went-100328744.html",
});

const response = await fetch(`https://api.piloterr.com/v2/yahoofinance/article?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as YahooFinanceArticle;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/yahoofinance/article
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://finance.yahoo.com/markets/stocks/articles/2005-indiana-rv-maker-went-100328744.html"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "url": "https://finance.yahoo.com/technology/article/cyberattacks-and-outages-here-are-all-of-the-major-national-disruptions-in-november-18114301…",
  "title": "Cyberattacks and outages: Here are all of the major national disruptions in November",
  "authors": [
    "example"
  ],
  "section": "Technology",
  "image_url": "https://s.yimg.com/lo/mysterio/api/40d757e8bd76498c7839bd7941f07e2e01c8a8c2331cba7357253eccdb63a2b3/lightyear_networkapi/resizefill_w1200…",
  "paragraphs": [
    "A new era of disruptive cyber outages is making the nonstop data breaches of just a few years ago seem quaint.",
    "You don't have to subscribe to TikTok conspiracy theories to acknowledge that something feels different this time around. A host of mains…"
  ],
  "description": "The past week has been almost nonstop with major tech systems breaking — and inconveniencing millions of travelers, customers, and more.",
  "published_at": "2026-11-17T18:11:43+00:00"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `url` | string | URL of the story. |
| `title` | string | Headline of the story. |
| `authors` | string[] | Names in the byline of the story. |
| `section` | string | Section of Yahoo Finance the story belongs to. |
| `image_url` | string | URL of the lead image. |
| `paragraphs` | string[] | Body text in reading order, one string per paragraph. |
| `description` | string | Short summary published with the story. |
| `published_at` | string | Publication date and time, ISO 8601. |
| `updated_at` | string | Date and time of the last update, ISO 8601, when available. |

## Yahoo Finance Search API

List story titles and links from the Yahoo Finance news page or a section URL, or filter the news page by keyword.

`GET | POST https://api.piloterr.com/v2/yahoofinance/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | — | A keyword that filters the news page titles, or a finance.yahoo.com page URL. Leave empty for the news page. |
| `page` | number | — | Page number, starting at 1. Each page holds 20 cards. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/yahoofinance/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://finance.yahoo.com/topic/stock-market-news/",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type YahooFinanceSearch = {
  results?: {
    url?: string;
    title?: string;
    image_url?: string;
  }[];
  pagination?: {
    next?: unknown;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "https://finance.yahoo.com/topic/stock-market-news/",
});

const response = await fetch(`https://api.piloterr.com/v2/yahoofinance/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as YahooFinanceSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/yahoofinance/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://finance.yahoo.com/topic/stock-market-news/"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "url": "https://finance.yahoo.com/technology/article/cyberattacks-and-outages-here-are-all-of-the-major-national-disruptions-in-november-18114301…",
      "title": "Cyberattacks and outages: Here are all of the major national disruptions in November",
      "image_url": "https://s.yimg.com/lo/mysterio/api/40d757e8bd76498c7839bd7941f07e2e01c8a8c2331cba7357253eccdb63a2b3/lightyear_networkapi/resizefill_w1200…"
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 20,
    "total_pages": 2,
    "total_results": 27
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Story cards, each with title, url and, when the card has one, image_url. |
| `results[].url` | string |  |
| `results[].title` | string |  |
| `results[].image_url` | string |  |
| `pagination` | object | page, per_page (cards returned), total_results, total_pages and next, which is null here. |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Article | Search |
|---|---|---|
| cURL (Bash) | [`article`](examples/curl/article.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`article`](examples/php/article.php) | [`search`](examples/php/search.php) |
| C# | [`article`](examples/csharp/Article.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`article`](examples/go/article.go) | [`search`](examples/go/search.go) |
| Java | [`article`](examples/java/ArticleExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`article`](examples/ruby/article.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`article`](examples/nodejs/article.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Media monitoring** — Track mentions of your brand, competitors or topics as soon as stories are published.
- **News aggregation** — Build feeds and digests from front pages, sections and keyword searches.
- **NLP & sentiment analysis** — Run classification, entity extraction or sentiment models on clean article text.
- **Market intelligence** — Follow sector news for research, alerts and reports.
- **LLM grounding** — Feed AI agents and RAG pipelines with fresh, structured articles.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Yahoo Finance plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=yahoofinance-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Yahoo Finance?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice. Article text is usually protected by copyright: monitoring headlines and links is common, but republishing full articles generally requires the publisher's permission.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/yahoofinance/article` **100**, `/v2/yahoofinance/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=yahoofinance-scraper) for plans.

### What data does the Yahoo Finance API return?

Each endpoint returns structured JSON: **Yahoo Finance Article** — `url`, `title`, `authors`, `section`, `image_url`, `paragraphs`; **Yahoo Finance Search** — `results[]`, `results[].url`, `results[].title`, `results[].image_url`, `pagination`, `pagination.next`.

### How do I paginate Yahoo Finance results?

Use the `page` parameter and keep requesting while the response indicates more results.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [20 Minutes Scraper API](https://github.com/piloterr/20minutes-scraper)
- [ABC News Australia Scraper API](https://github.com/piloterr/abcnetau-scraper)
- [Actu-Environnement Scraper API](https://github.com/piloterr/actuenvironnement-scraper)
- [Al Jazeera Scraper API](https://github.com/piloterr/aljazeera-scraper)
- [Al-Monitor Scraper API](https://github.com/piloterr/almonitor-scraper)
- [Ars Technica Scraper API](https://github.com/piloterr/arstechnica-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=yahoofinance-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=yahoofinance-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=yahoofinance-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=yahoofinance-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Yahoo Finance is a trademark of its respective owner. This repository is not affiliated with or endorsed by Yahoo Finance. Examples are released under the MIT license.</sub>
