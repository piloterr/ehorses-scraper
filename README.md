<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=ehorses-scraper"><img src="images/banner.png" alt="ehorses Scraper API by Piloterr – scrape ehorses data as JSON" width="100%"></a>
</p>

# ehorses Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=ehorses-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr ehorses Scraper API** lets you extract public data from ehorses as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **ehorses Ad API** — Read one ehorses horse ad from its URL: price, breed, gender, age, colour, discipline, place, description and photos as JSON.
- **ehorses Search API** — Search horses for sale on ehorses by words or results URL: price, breed, gender, age, height, colour, place and picture.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [ehorses Ad API](#ehorses-ad-api) | `/v2/ehorses/ad` | 200 | Read one ehorses horse ad from its URL |
| [ehorses Search API](#ehorses-search-api) | `/v2/ehorses/search` | 100 | Search horses for sale on ehorses by words or results URL |

## Table of contents

- [How it works](#how-it-works)
- [ehorses Ad API](#ehorses-ad-api)
- [ehorses Search API](#ehorses-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=ehorses-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## ehorses Ad API

Read one ehorses horse ad from its URL: price, breed, gender, age, colour, discipline, place, description and photos as JSON.

`GET | POST https://api.piloterr.com/v2/ehorses/ad` · **200 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Full URL of one horse ad on ehorses.com or ehorses.de, ending with the ad number and .html. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/ehorses/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.ehorses.com/german-sport-horse-mare-9years-17-hh-brown-dressagehorses-moritzburg/5000764.html",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type EhorsesAd = {
  id?: string;
  age?: string;
  url?: string;
  name?: string;
  breed?: string;
  color?: string;
  image?: string;
  price?: number;
  gender?: string;
  height?: unknown;
  images?: string[];
  country?: string;
  currency?: string;
  location?: string;
  discipline?: string;
  horse_type?: string;
  description?: string;
  price_display?: string;
  breeding_association?: string;
};

const params = new URLSearchParams({
  "query": "https://www.ehorses.com/german-sport-horse-mare-9years-17-hh-brown-dressagehorses-moritzburg/5000764.html",
});

const response = await fetch(`https://api.piloterr.com/v2/ehorses/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as EhorsesAd;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/ehorses/ad
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.ehorses.com/german-sport-horse-mare-9years-17-hh-brown-dressagehorses-moritzburg/5000764.html"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "5000764",
  "age": "9 years",
  "url": "https://www.ehorses.com/german-sport-horse-mare-9years-17-hh-brown-dressagehorses-moritzburg/5000764.html",
  "name": "Successful dressage mare with potential",
  "breed": "German Sport Horse",
  "color": "Brown",
  "image": "https://cdn.ehorses.media/image/blur/big/german-sport-horse-mare-9years-17-hh-brown-dressagehorses-moritzburg_29cab897-24d4-41ee-bcdc-99f…",
  "price": 100000,
  "gender": "Mare",
  "height": null,
  "images": [
    "https://cdn.ehorses.media/image/blur/big/german-sport-horse-mare-9years-17-hh-brown-dressagehorses-moritzburg_29cab897-24d4-41ee-bcdc-99f…",
    "https://cdn.ehorses.media/image/blur/big/german-sport-horse-mare-9years-17-hh-brown-dressagehorses-moritzburg_3ea36da0-3bcf-4bb2-9c9c-cff…"
  ],
  "country": "Germany",
  "currency": "EUR",
  "location": "01468 Moritzburg, Sachsen",
  "discipline": "Dressage",
  "horse_type": "Warmblood",
  "description": "This text has been translated automatically.\nDear prospective buyers,\r\n\r\nLa Belle is a 9-year-old mare whom we backed and trained ourselv…",
  "price_display": "from €100,000",
  "breeding_association": "Pferdezuchtverband Sachsen-Thüringen e.V"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Ad number on ehorses. |
| `age` | string | Age as shown. |
| `url` | string | URL of the ad. |
| `name` | string | Title of the ad. |
| `breed` | string | Breed. |
| `color` | string | Coat colour. |
| `image` | string | URL of the first photo. |
| `price` | integer | Asking price, the lower bound of a price range. Null when the price is on request. |
| `gender` | string | Mare, stallion, gelding or other gender shown. |
| `height` | null | Height as listed in the details, or null. |
| `images` | string[] | Photo URLs, up to 12. |
| `country` | string | Country of the horse. |
| `currency` | string | Currency code of the price. |
| `location` | string | Postcode, town and region of the horse. |
| `discipline` | string | Main discipline, which can carry the training and competition levels. |
| `horse_type` | string | Type, such as warmblood or pony. |
| `description` | string | Text of the ad, sometimes translated automatically by ehorses. |
| `price_display` | string | Price as the page words it. |
| `breeding_association` | string | Breeding association named on the ad, or null. |

## ehorses Search API

Search horses for sale on ehorses by words or results URL: price, breed, gender, age, height, colour, place and picture.

`GET | POST https://api.piloterr.com/v2/ehorses/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Words to search, or the URL of an ehorses.com or ehorses.de results page. The URL of a single ad is rejected. |
| `page` | number | — | Results page from 1. It applies to a URL too. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/ehorses/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "friesian",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type EhorsesSearch = {
  results?: {
    id?: string;
    age?: string;
    url?: string;
    name?: string;
    breed?: string;
    color?: string;
    image?: string;
    price?: number;
    gender?: string;
    height?: string;
    country?: string;
    currency?: string;
    location?: string;
    discipline?: string;
    price_display?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "friesian",
});

const response = await fetch(`https://api.piloterr.com/v2/ehorses/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as EhorsesSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/ehorses/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "friesian"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "4312198",
      "age": "8 years",
      "url": "https://www.ehorses.com/gypsy-horse-gelding-8years-15-hh-black-ranch-riding-horses-trailhorses-mount-vernon/4312198.html",
      "name": "Gypsian, Family Safe Ranch or Trail Horse, 1 in a Million!",
      "breed": "Gypsy Horse",
      "color": "Black",
      "image": "https://cdn.ehorses.media/image/blur/eyecatcher/gypsy-horse-gelding-8years-15-hh-black-ranch-riding-horses-trailhorses-mount-vernon_81fdd…",
      "price": 17500,
      "gender": "Gelding",
      "height": "15 hh",
      "country": "US",
      "currency": "USD",
      "location": "Mount Vernon",
      "discipline": "Versatility Ranch Horse · Trail",
      "price_display": "$17,500"
    },
    {
      "id": "5054071",
      "age": "4 years",
      "url": "https://www.ehorses.com/friesian-horses-mare-4years-16-1-hh-black-breedinghorses-leisurehorses-carriagehorses-dressagehorses-vaalermoor/5…",
      "name": "Pretty Friesian mare",
      "breed": "Friesian horses",
      "color": "Black",
      "image": "https://cdn.ehorses.media/image/blur/eyecatcher/friesian-horses-mare-4years-16-1-hh-black-breedinghorses-leisurehorses-carriagehorses-dre…",
      "price": 5000,
      "gender": "Mare",
      "height": "16.1 hh",
      "country": "DE",
      "currency": "EUR",
      "location": "Vaalermoor",
      "discipline": "Breeding · Leisure · Driving · Dressage",
      "price_display": "€5,000 to €10,000"
    }
  ],
  "pagination": {
    "next": "https://www.ehorses.com/search?dum=dum&volltextsuche=friesian&seite=2",
    "page": 1,
    "per_page": 29,
    "total_pages": 16,
    "total_results": 311
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Horses on the page: id, name, url, price, price_display, currency, location, country, breed, gender, age, height, color, discipline and image. |
| `results[].id` | string |  |
| `results[].age` | string |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].breed` | string |  |
| `results[].color` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].gender` | string |  |
| `results[].height` | string |  |
| `results[].country` | string |  |
| `results[].currency` | string |  |
| `results[].location` | string |  |
| `results[].discipline` | string |  |
| `results[].price_display` | string |  |
| `pagination` | object | page, per_page (number of horses returned), total_results, total_pages and next, the address of the following results page or null. |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Ad | Search |
|---|---|---|
| cURL (Bash) | [`ad`](examples/curl/ad.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`ad`](examples/php/ad.php) | [`search`](examples/php/search.php) |
| C# | [`ad`](examples/csharp/Ad.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`ad`](examples/go/ad.go) | [`search`](examples/go/search.go) |
| Java | [`ad`](examples/java/AdExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`ad`](examples/ruby/ad.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`ad`](examples/nodejs/ad.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — ehorses plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=ehorses-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape ehorses?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/ehorses/ad` **200**, `/v2/ehorses/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=ehorses-scraper) for plans.

### What data does the ehorses API return?

Each endpoint returns structured JSON: **ehorses Ad** — `id`, `age`, `url`, `name`, `breed`, `color`; **ehorses Search** — `results[]`, `results[].id`, `results[].age`, `results[].url`, `results[].name`, `results[].breed`.

### How do I paginate ehorses results?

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

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=ehorses-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=ehorses-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=ehorses-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=ehorses-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>ehorses is a trademark of its respective owner. This repository is not affiliated with or endorsed by ehorses. Examples are released under the MIT license.</sub>
