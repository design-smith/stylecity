# StyleCity Figma — Design Token Structure Summary

**Source:** [StyleCity Figma file](https://www.figma.com/design/ZQbFhcznZk9xmwSCuL7ntC/StyleCity?m=dev)  
**Data:** Resolved variable definitions (from Figma MCP `get_variable_defs`). Collection names (Brand / Alias / Mapped) and variable-to-variable bindings are **not** exposed by the API; those must be checked in Figma’s Variables panel.

---

## Token taxonomy (by path prefix)

Tokens are grouped by path prefix. Resolved values below.

---

### Primary (brand green)

| Token       | Resolved value |
|------------|----------------|
| Primary/100 | `#F7FFEF`      |
| Primary/200 | `#F6FFEC`     |
| Primary/300 | `#D6E4C6`     |
| Primary/400 | `#BCCBAC`     |
| Primary/500 | `#7BAA9D`      |
| Primary/600 | `#52786D`      |
| Primary/700 | `#485D1A`      |

---

### Text (semantic text colors + typography)

**Colors (scale 100–900):**

| Token    | Resolved value |
|----------|----------------|
| Text/100 | `#DFDEE4`      |
| Text/200 | `#C6C5CD`      |
| Text/300 | `#ABAAB1`      |
| Text/400 | `#89888E`      |
| Text/500 | `#5E5D65`      |
| Text/600 | `#454354`      |
| Text/700 | `#302E43`      |
| Text/900 | `#191632`      |

**Typography (Poppins):**

| Token           | Spec |
|-----------------|------|
| Text/T1 - Regular  | 15px, 400, lineHeight 100% |
| Text/T1 - SemiBold | 15px, 600 |
| Text/T2 - Regular  | 14px, 400 |
| Text/T2 - SemiBold | 14px, 600 |
| Text/T2 - Medium   | 14px, 500 |
| Text/T3 - Regular  | 13px, 400 |
| Text/T3 - SemiBold | 13px, 600 |
| Text/T3 - Medium   | 13px, 500 |
| Text/T3 - Bold     | 13px, 700 |
| Text/T4 - Regular  | 12px, 400 |
| Text/T4 - Medium   | 12px, 500 |
| Text/T5 - Regular  | 11px, 400 |
| Text/T5 - SemiBold | 12px, 600 |

---

### Light (neutral light scale)

| Token     | Resolved value |
|-----------|----------------|
| Light/300 | `#F8F8F8`      |
| Light/400 | `#F6F6F6`      |
| Light/500 | `#F4F4F4`      |
| Light/600 | `#F2F2F2`      |
| Light/700 | `#EFEFEF`      |
| Light/800 | `#EDEDED`      |
| Light/900 | `#EBEBEB`      |

---

### Dark (neutral dark scale)

| Token    | Resolved value |
|----------|----------------|
| Dark/100 | `#A2A6B1`      |
| Dark/400 | `#626673`      |
| Dark/900 | `#242731`      |

---

### Semantic colors

**Red:**

| Token    | Resolved value |
|----------|----------------|
| Red/300  | `#FD9782`      |
| Red/500  | `#FB3030`      |
| Red/600  | `#D72332`      |
| Red/900  | `#78092F`      |

**Green:**

| Token     | Resolved value |
|-----------|----------------|
| Green/200 | `#D6FCAA`      |
| Green/500 | `#6BE42B`      |
| Green/600 | `#4DC41F`      |

**Yellow:**

| Token     | Resolved value |
|-----------|----------------|
| Yellow/500 | `#FFAB36`     |
| Yellow/600 | `#DB8827`     |

**Black:**

| Token | Resolved value |
|-------|----------------|
| Black | `#000000`      |

---

### Typography — Headings (Poppins)

| Token            | Spec |
|------------------|------|
| Heading/H1 - Bold   | 34px, 700 |
| Heading/H2 - Bold   | 30px, 700 |
| Heading/H2 - SemiBold | 30px, 600 |
| Heading/H3 - Bold   | 24px, 700 |
| Heading/H3 - SemiBold | 24px, 600 |
| Heading/H4 - Bold   | 20px, 600 |
| Heading/H4 - SemiBold | 20px, 600 |
| Heading/H5 - Bold   | 17px, 700 |
| Heading/H5 - SemiBold | 17px, 600 |
| Heading/H6 - SemiBold | 16px, 600 |

---

### Typography — Paragraphs

| Token                 | Spec |
|-----------------------|------|
| Paragraphs/P1 - Regular | 14px, 400, lineHeight 23 |
| Paragraphs/P2 - Regular | 13px, 400, lineHeight 21 |

---

### Typography — Link

| Token                        | Spec |
|-----------------------------|------|
| Link/T1 - Regular-Underline | 14px, 400 (underline) |

---

### Social / brand palettes

**Google:** Google - 1 `#34A853`, Google - 2 `#4285F4`, Google - 3 `#EA4335`, Google - 4 `#FBBC04`  
**Facebook:** Facebook - 1 `#1877F2`, Facebook - 2 `#FFFFFF`  
**Pinterest:** Pinterest - 1 `#E60019`, Pinterest - 2 `#FFFFFF`  
**Twitter:** `#1DA1F2`

---

### Effects

| Token                     | Spec |
|---------------------------|------|
| Soft Drop Shadow          | DROP_SHADOW, color `#1916320D`, offset (0, 15), radius 30, spread 0 |
| Rebecca Purple Drop Shadow | DROP_SHADOW, color `#6155A608`, offset (0, 0), radius 50, spread 0 |

---

## Collection connection (Brand → Alias → Mapped)

The Figma MCP returns **resolved** token values only. It does **not** expose:

- Collection names (e.g. “Brand”, “Alias”, “Mapped”)
- Which variables are primitives vs aliases
- Bindings (e.g. Mapped token → Alias token → Brand token)

To document the exact connection between Brand, Alias, and Mapped collections, open the file in Figma and use **Design → Variables** (or the Variables panel) to inspect:

1. Which collection holds the raw primitives (e.g. Primary/500 = `#7BAA9D`).
2. Which collection holds aliases that reference the first.
3. Which collection holds the “mapped” tokens used by components and how they map to the alias (or brand) collection.

This summary reflects only the **design token structure and resolved values** available from the file via the API.
