// Block Style Letter Template
// Based on Gregg Reference Manual specifications
// All elements begin at the left margin - the defining characteristic of Block Style

// === Helper Functions ===
// These reduce code repetition and improve maintainability

/// Format a phone number with clickable tel: link
#let format-phone(phone) = {
  if phone != none {
    link("tel:" + phone.replace(" ", "").replace("-", "").replace("(", "").replace(")", ""))[#phone]
  }
}

/// Format date consistently (used in multiple places)
#let format-date(date) = {
  if date != none {
    date
  } else {
    datetime.today().display("[month repr:long] [day], [year]")
  }
}

/// Format city, state, zip line (used in multiple addresses)
#let format-city-state-zip(city, state, zip) = {
  if city != none and state != none and zip != none {
    [#city, #state #zip]
  }
}

/// Render content with line break, or nothing if content is none
#let line-if(content) = {
  if content != none {
    content
    linebreak()
  }
}

// === Main Template Function ===

/// Creates a block-style business letter following Gregg Reference Manual specifications.
///
/// Block style is characterized by all elements beginning at the left margin with no indentation.
/// This template handles proper spacing, continuation page headers, and all standard letter components.
///
/// Example:
/// ```typst
/// #show: block-letter.with(
///   sender: (
///     street: "123 Main St",
///     city: "Springfield",
///     state: "IL",
///     zip: "62701",
///     phone: "(555) 123-4567"
///   ),
///   recipient: (
///     name: "Jane Smith",
///     company: "Acme Corporation",
///     street: "456 Oak Ave",
///     city: "Chicago",
///     state: "IL",
///     zip: "60601"
///   ),
///   salutation: "Dear Ms. Smith:",
///   closing: "Sincerely,"
/// )
///
/// Your letter content goes here...
/// ```
///
/// - sender (dictionary): Sender information (street, city, state, zip, phone)
/// - recipient (dictionary): Recipient information (attention, name, title, company, street, city, state, zip)
/// - date (content, none): Custom date (default: today's date)
/// - salutation (content): Letter greeting (default: "Dear Sir or Madam:")
/// - subject (content, none): Optional subject line
/// - closing (content): Complimentary closing (default: "Sincerely,")
/// - signature-name (content, none): Typed name in signature block
/// - signature-title (content, none): Title in signature block
/// - delivery (content, none): Delivery notation (e.g., "By FedEx")
/// - font (string): Font family (default: "Libertinus Serif")
/// - font-size (length): Font size (default: 11pt)
/// - body (content): The letter body content
/// -> content
#let block-letter(
  sender: (
    name: none,
    title: none,
    company: none,
    street: none,
    city: none,
    state: none,
    zip: none,
    phone: none,
  ),

  recipient: (
    attention: none,  // Gregg: appears first in inside address
    name: none,
    title: none,
    company: none,
    street: none,
    city: none,
    state: none,
    zip: none,
  ),

  date: none,
  salutation: "Dear Sir or Madam:",
  subject: none,
  closing: "Sincerely,",
  signature-name: none,
  signature-title: none,
  delivery: none,

  font: "Libertinus Serif",
  font-size: 11pt,

  body
) = {
  // Continuation pages (Gregg ¶1366): 1" top margin with header
  set page(
    paper: "us-letter",
    margin: (
      top: 1in,
      bottom: 1in,
      left: 1.25in,
      right: 1.25in,
    ),
    header-ascent: 0%,
    header: context {
      let page-num = counter(page).get().first()
      if page-num > 1 {
        // Gregg ¶1366: header shows subject/recipient, page number, date
        set align(left)
        let header-text = if subject != none {
          subject
        } else if recipient.at("name", default: none) != none {
          recipient.at("name", default: none)
        } else if recipient.at("attention", default: none) != none {
          recipient.at("attention", default: none)
        } else if recipient.at("company", default: none) != none {
          recipient.at("company", default: none)
        } else {
          "Page " + str(page-num)
        }

        block(
          inset: (bottom: 2em),
          [#header-text #h(1fr) #page-num #h(1fr) #format-date(date)]
        )
      }
    }
  )

  set text(
    font: font,
    size: font-size,
  )

  set par(
    justify: false,
    first-line-indent: 0pt,
    spacing: 1.5em,
  )

  set align(left)

  // First page: 2" top margin (1" page margin + 1" spacing)
  v(1in)

  // Return address (Gregg ¶1313)
  let s-street = sender.at("street", default: none)
  let s-city = sender.at("city", default: none)
  let s-state = sender.at("state", default: none)
  let s-zip = sender.at("zip", default: none)
  let s-phone = sender.at("phone", default: none)

  if s-street != none or s-city != none {
    line-if(s-street)
    line-if(format-city-state-zip(s-city, s-state, s-zip))
    line-if(format-phone(s-phone))
    format-date(date)
  } else {
    format-date(date)
  }

  v(3em)

  // Inside address
  let r-attention = recipient.at("attention", default: none)
  let r-name = recipient.at("name", default: none)
  let r-title = recipient.at("title", default: none)
  let r-company = recipient.at("company", default: none)
  let r-street = recipient.at("street", default: none)
  let r-city = recipient.at("city", default: none)
  let r-state = recipient.at("state", default: none)
  let r-zip = recipient.at("zip", default: none)

  line-if(r-attention)

  if r-name != none {
    r-name
    if r-title != none {
      linebreak()
      r-title
    }
    linebreak()
  }

  line-if(r-company)
  line-if(r-street)
  format-city-state-zip(r-city, r-state, r-zip)

  v(1em)

  [#salutation]

  v(1em)

  if subject != none {
    [Subject: #subject]
    v(1em)
  }

  body

  v(1em)

  [#closing]

  if signature-name != none {
    linebreak()
    signature-name
    if signature-title != none {
      linebreak()
      signature-title
    }
  }

  if delivery != none {
    v(1em)
    [#delivery]
  }
}
