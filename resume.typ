#import "@preview/fontawesome:0.6.0": *
#import "contact_info.typ": *
#set page(margin: 0em)
#set text(font: "Univers LT Pro", fill: black)

#fa-use-pro()

#let gutter = 1em
#let brand-color = rgb("#8caaee")
#let linkedin-icon = box(
  fa-icon("linkedin"),
)
#let prose_size = 1.05em
#let prose_inset = 1.75em
#let sidebar_width = 30%

#let job-entry(role, company, dates, content) = {
  block(breakable: false)[
    #grid(
      row-gutter: gutter,
      line(length: 100%, stroke: 1pt + brand-color),
      grid(
        rows: 2,
        row-gutter: 1em,
        grid(
          columns: 2,
          box(width: 100%)[
            #text(weight: "bold")[#role] at #company
          ],
          align(right)[
            #text(weight: "bold")[#dates]
          ],
        ),
        [#content],
      ),
    )
  ]
}

#let project(name, dates, content) = {
  block(breakable: false)[
    #grid(
      row-gutter: gutter,
      line(length: 100%, stroke: 1pt + brand-color),
      grid(
        rows: 2,
        row-gutter: gutter,
        grid(
          columns: 2,
          box(width: 100%)[
            #text(weight: "bold")[#name]
          ],
          align(right)[
            #text(weight: "bold")[#dates]
          ],
        ),
        [#content],
      ),
    )
  ]
}

#let lang(icon, name) = {
  [#name]
}



#let projects() = {
  set text(size: prose_size)
  set block(width: 100%)
  grid(
    row-gutter: gutter,
    text(weight: "bold", size: 1.5em, fill: brand-color)[Projects],
    project("go-rv32ima", "Mar 2025 - Present")[
      Writing a RISC-V (rv32ima) emulator in Go in my spare time so that I can officially say that my code has booted Linux. Nowhere near working.
    ],
    project("AS395388 - Personal ASN", "Nov 2023 - Present")[
      Got fed up with being a customer of an ISP, so I learned how to build one myself. Learned how BGP & friends worked, what ARIN actually does, and announced a IPv4 /24 and a IPv6 /48 to the public internet for the first time. Got a really cool IP whois with my name on it.
    ],
    project("vex-v5-research - Vex V5 Research", "Sept 2023")[
      Deep hardware & software reverse engineering. Reverse engineered most of the Vex V5's software to figure out how to make it run Linux. Learned how to use a Saleae for the first time. Made good use of my work's \$30,000 copy of IDA Pro.
    ],
  )
}

#let professional_skills() = {
  set text(size: prose_size)
  set block(width: 100%)
  grid(
    rows: 4,
    row-gutter: gutter,
    text(weight: "bold", size: 1.5em, fill: brand-color)[
      Professional Skills
    ],
    line(length: 100%, stroke: 1pt + brand-color),
    [
      #text(weight: "bold")[Programming Languages:]
      #lang("rust", "Rust"), #lang("golang", "Go"), #lang("js", "JavaScript"), TypeScript, x86/x64 Assembly, Luau, Bash, #lang("html5", "HTML"), #lang("css3-alt", "CSS")
    ],
    [
      #text(weight: "bold")[Tools:]
      Kubernetes, HashiCorp Nomad/Consul/Vault, Terraform, Pulumi, React, Next.js,
      WebAssembly, ClickHouse, FoundationDB, GitHub Actions, Git, LLVM, Cloudflare Workers, Jujutsu, Bazel, Buck2
    ],
    [
      #text(weight: "bold")[Cloud Providers:] AWS, Azure, DigitalOcean, Equinix Metal, Linode, Hetzner
    ],
  )
}

#let work_experience() = {
  set block(width: 100%)
  set text(size: prose_size)
  grid(
    row-gutter: gutter,
    text(weight: "bold", size: 1.5em, fill: brand-color)[
      Work Experience
    ],
    job-entry("Lead ML Platform Eng.", "tvScientific", "Aug 2025 - Present")[
      Building infrastructure to support a low-latency high-frequency ad bidder written in hand-vectorized Zig. Deployed Nix/NixOS at scale to manage a fleet of EC2 instances supporting said ad bidder.
    ],
    job-entry("Staff Software Eng. (IC6)", "DevZero", "Apr 2024 - Aug 2025")[
      microVMs, WireGuard, and Kubernetes all walked into a bar, and out came Ellie. Built the bones of a private cloud from scratch, with all of the fun bugs that came along the way. Built, deployed, and maintained a globally-distributed Anycast reverse proxy. Led low-level research & development on next-generation data-center networking technology known as DPUs. Wrote my own highly scalable WireGuard mesh network control plane with NATS + Go. Singlehandedly implemented Bazel & remote build {caching, execution} at scale across 10-15 developers. Fell in love with writing Go. Did lots of math regarding "how do we make selling compute profitable?".
    ],
    job-entry("Principal Infra Eng.", "Paradoxum Games", "Jul 2023 - Apr 2024")[
      Acted as the main infrastructure lead for a large Roblox game (100k+ concurrent users) grossing \~\$5 million USD/yr. Implemented Kubernetes successfully, and then hammered it with HTTP requests from thousands of globally distributed servers. Built a feature flagging service to gradually roll out features across all servers. Built and maintained a large-scale real-time analytics platform based on ClickHouse / Victoria Metrics / Cloudflare Workers to provide granular insights on in-game user behavior. Implemented a MDM & inventory management solution to manage an ever-growing fleet of devices. Performed disaster recovery / forensic data recovery for an on-going legal dispute. Played a key role in implementing a HRIS (Rippling) to ease significant payroll / administrative concerns.
    ],

  )
}

#let work_experience_ext() = {
  set block(width: 100%)
  set text(size: prose_size)
  grid(
    row-gutter: gutter,
    text(weight: "bold", size: 1.5em, fill: brand-color)[
      Work Experience (continued)
    ],
    job-entry("Site Reliability Eng.", "Synapse Softworks LLC", "Jun 2022 - Jul 2023")[
      Standard SRE work with a twist of being a part-time IT administrator. Supported a large Windows SaaS program with 70k+ monthly active users, grossing \~\$5 million USD/yr. Mitigated large-scale DDoS attacks via cleverly crafted Cloudflare WAF rules. Reverse engineered Roblox's custom encrypted networking protocol, aiding further reverse engineering of the game. Deployed a company-wide MDM program across 10 developers, overnighting laptops whenever needed. Implemented the ELK stack to aid with taking preventative measures against chargebacks to keep our chargeback rate \<1%.
    ],
    job-entry("Contract Software Eng.", "Symmetry Investments", "Jul 2021 - Jul 2022")[
      Writing parsers from scratch, implementing big number arithmetic (by reading lots of Donald Knuth / Hacker's Delight), the works. Helped ensure compatibility with the upstream Amazon Ion specification via automated test suite. Wrote a zero-allocation Amazon Ion & MessagePack parser by hand. Learned that money is indeed just numbers on a spreadsheet, and that the financial world entirely runs on Microsoft Excel.
    ],
    job-entry("Contract Software Eng.", "Premiere Digital Services", "Nov 2020 - Dec 2021")[
      My first job straight out of high school, where I learned the ins and outs of embedded Linux development. Created a custom distribution of Yocto Linux for the NVIDIA Jetson Nano SBC. Wrote some ugly React code and used AWS Cognito to livestream video data from said Jetson Nano SBC.
    ],
  )
}

#let header() = {
  box(
    height: 100%,
    width: 100%,
    inset: 2em,
    fill: brand-color,
  )[
    #set text(weight: "medium", fill: luma(100%), size: prose_size)
    #grid(
      rows: 2,
      row-gutter: 2em,
      align(center, box()[
        #show image: it => block(
          radius: 999em,
          clip: true,
        )[#it]

        #image("assets/IMG_9619.jpeg", height: 10em, width: 10em)
      ]),
      align(center, box()[
        #text(weight: "bold", size: 2.5em, "Ellie Ford")
      ]),
      box()[
        Staff software engineer with 5+ years of experience. Extensive background in infrastructure and site reliability engineering, as well as reverse engineering.

        On the side I am a home cook, cat mom, part-time DJ, and avid rock climber.
      ],
    )
    #align(bottom)[
      #set text(weight: "semibold", size: 1.15em)
      #contact_info
    ]
  ]
}

#page[
  #grid(
    columns: (sidebar_width, auto),
    inset: (0em, prose_inset),
    column-gutter: 0em,
    header(),
    grid(
      rows: 2,
      row-gutter: 2em,
      professional_skills(),
      work_experience(),
    ),
  )
]

#page[
  #grid(
    columns: (auto, sidebar_width),
    inset: (prose_inset, 0em),
    column-gutter: 0em,
    grid(
      rows: 2,
      row-gutter: 2em,
      work_experience_ext(),
      projects(),
    ),

    header(),
  )
]

