# Block Style Letter Template for Typst

A professional Block Style business letter template for Typst, following the specifications from the Gregg Reference Manual.

## Quick Start

```typst
#import "@preview/block-letter:0.1.0": block-letter

#show: block-letter.with(
  sender: (
    street: "123 Main St",
    city: "Springfield",
    state: "IL",
    zip: "62701",
    phone: "(555) 123-4567",
  ),
  recipient: (
    name: "Jane Smith",
    company: "Acme Corp",
    street: "456 Oak Ave",
    city: "Chicago",
    state: "IL",
    zip: "60601",
  ),
  salutation: "Dear Ms. Smith:",
)

Your letter content goes here. Paragraphs are automatically formatted with proper spacing.

Add more paragraphs as needed. The template handles everything automatically!
```

## Features

- **Full Block Style formatting** - All elements begin at the left margin
- **Professional layout** - 2" top margin, 1.25" side margins, proper spacing throughout
- **Clickable links** - Phone numbers and emails automatically become clickable
- **Smart continuation pages** - Multi-page letters handled automatically
- **Comprehensive options** - Support for all standard letter elements
- **Easy to use** - Simple function-based template with sensible defaults

## Block Style Characteristics

Block Style (also called "full-block style") is characterized by:
- All lines begin at the left margin
- No paragraph indentation
- Clean, modern appearance
- Efficient to type and format

## Complete Usage

```typst
#import "@preview/block-letter:0.1.0": block-letter

#show: block-letter.with(
  // Sender information (structured dictionary)
  sender: (
    name: "Your Name",
    title: "Your Title",
    company: "Your Organization",
    street: "123 Street Address",
    city: "City",
    state: "ST",
    zip: "12345",
  ),

  // Recipient information (structured dictionary)
  recipient: (
    attention: "Department Name",  // Optional: appears first in address
    name: "Recipient Name",
    title: "Recipient Title",
    company: "Organization Name",
    street: "456 Street Address",
    city: "City",
    state: "ST",
    zip: "12345",
  ),

  // Letter metadata
  date: "January 15, 2025",  // Or omit for automatic current date
  salutation: "Dear Recipient:",
  subject: "Optional Subject Line",
  closing: "Sincerely,",

  // Signature block
  signature-name: "Your Name",
  signature-title: "Your Title",

  // Optional delivery notation
  delivery: "By e-mail",
)

// Your letter body goes here
First paragraph text...

Second paragraph text...
```

## Parameters

### Required/Recommended
- **body** - The main content of your letter (positional parameter)

### Sender Information (structured dictionary)
- **sender** - Dictionary containing:
  - **name** - Sender's full name
  - **title** - Sender's job title
  - **company** - Organization/company name
  - **street** - Street address
  - **city** - City name
  - **state** - State/province abbreviation
  - **zip** - ZIP/postal code

### Recipient Information (structured dictionary)
- **recipient** - Dictionary containing:
  - **attention** - Attention line (optional; appears as first line of inside address per Gregg guidelines)
  - **name** - Recipient's full name
  - **title** - Recipient's job title
  - **company** - Organization/company name
  - **street** - Street address
  - **city** - City name
  - **state** - State/province abbreviation
  - **zip** - ZIP/postal code

### Letter Components
- **date** - Date string (defaults to current date if omitted)
- **salutation** - Greeting line (default: "Dear Sir or Madam:")
- **subject** - Optional subject line
- **closing** - Complimentary closing (default: "Sincerely,")
- **signature-name** - Name in signature block
- **signature-title** - Title in signature block
- **delivery** - Optional delivery notation (e.g., "By FedEx", "By e-mail", "By fax (203.555.4687)")

### Customization
- **font** - Font family (default: "Libertinus Serif")
- **font-size** - Font size (default: 11pt)

## How Do I...?

### Add a phone number or email to the return address?
Just include `phone` in the sender dictionary. Phone numbers automatically become clickable tel: links:
```typst
sender: (
  street: "123 Main St",
  city: "Springfield",
  state: "IL",
  zip: "62701",
  phone: "(555) 123-4567",  // Becomes clickable!
)
```

### Add a subject line?
Include the `subject` parameter:
```typst
#show: block-letter.with(
  subject: "Request for Proposal - Project Alpha",
  // ... other parameters
)
```

### Use automatic date formatting?
Simply omit the `date` parameter, and today's date will be used automatically:
```typst
#show: block-letter.with(
  // date: "January 15, 2025",  // <-- Comment out or remove
  // ... other parameters
)
```

### Add an attention line?
Include `attention` in the recipient dictionary. It appears as the first line of the address per Gregg guidelines:
```typst
recipient: (
  attention: "Human Resources Department",
  company: "Acme Corporation",
  street: "456 Oak Ave",
  // ...
)
```

### Specify a delivery method?
Use the `delivery` parameter for delivery notations:
```typst
#show: block-letter.with(
  delivery: "By FedEx",  // Or "By e-mail", "By fax (555-1234)", etc.
  // ... other parameters
)
```

### Omit optional fields?
Just don't include them! All fields except `body` are optional. The template intelligently handles missing fields:
```typst
sender: (
  street: "123 Main St",
  city: "Springfield",
  state: "IL",
  zip: "62701",
  // No phone? No problem! It simply won't appear.
)
```

## Example

To start from a complete working letter, initialize the template:

```bash
typst init @preview/block-letter:0.1.0
```

This creates a `main.typ` containing a full example letter that you can edit in
place.

## Continuation Pages

When your letter extends beyond one page, continuation pages are automatically formatted according to Gregg ¶1366:

- **Top margin**: 1 inch (vs. 2 inches on first page)
- **Header format**: One line showing: [subject/recipient name] [page number] [date]
- **Spacing**: 1 blank line after header before text resumes
- **Stationery**: Use plain paper (no letterhead) for continuation pages

The template automatically handles multi-page layout—no additional configuration needed.

## Specifications

This template implements Block Style formatting according to the Gregg Reference Manual:

- **Top margin**: 2 inches (first page), 1 inch (continuation pages)
- **Side margins**: 1.25 inches
- **Bottom margin**: 1 inch minimum
- **All elements left-aligned**: No indentation or centering (defining characteristic)
- **Paragraph spacing**: Single-spaced with 1 blank line between
- **Date to inside address**: 3 blank lines
- **Font**: Libertinus Serif, 11pt (customizable)

## License

Feel free to use and modify for your needs.
