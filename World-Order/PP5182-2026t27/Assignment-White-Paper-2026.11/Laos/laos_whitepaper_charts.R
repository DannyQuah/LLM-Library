# laos_whitepaper_charts.R ===================================================
# Team Laos white paper charts, all in one script (Garamond).
#
# How to run
#   1. Put this script in a folder and set that folder as the R working directory.
#   2. Install packages once:
#        install.packages(c("ggplot2","ggtext","dplyr","tibble","ggalluvial","maps",
#                           "patchwork","ragg","systemfonts"))
#   3. source("laos_whitepaper_charts.R")  -> six PNGs (300 dpi) saved to output/
#
# Sections
#   0  Shared theme (font, colours, title bar, save helper)
#   1  04a Five gates map (map only)  |  04b One screening pipeline (Sankey)
#   2  07  Figure A: The Link (case map)
#   3  08  Figure B: How the freight link works (flowchart)
#   4  09  Figure C: Who does what (stakeholders)
#   5  10  Figure D: An ambitious capital stack
#
# Each section can also be run on its own once section 0 has been run.

library(ggplot2)
library(ggtext)
library(dplyr)
library(ggalluvial)
library(maps)
library(patchwork)

##############################################################################
# SECTION 0  SHARED THEME
##############################################################################
# Shared look for all Team Laos white-paper charts:
# navy header bar with a white title, grey subtitle,
# navy / red / grey palette, source caption at the bottom.

# Font: Garamond (ships with Windows / Microsoft Office). Falls back to the
# free EB Garamond if installed, then to a generic serif.
laos_font <- local({
  fams <- systemfonts::system_fonts()$family
  if ("Garamond" %in% fams) "Garamond" else if ("EB Garamond" %in% fams) "EB Garamond" else "serif"
})

# Colours (same as the slides)
navy  <- "#002060"
red   <- "#C00000"
grey  <- "#8C8C8C"
light <- "#D9D9D9"
ink   <- "#404040"

laos_colours <- c(navy, red, grey, "#2E75B6", "#7F6000")

# Title in the slide style: "A  WHERE THE LINK SITS", or just "THE LINK" when number = NULL
chart_title <- function(number = NULL, text) {
  prefix <- if (is.null(number)) "" else paste0(number, "&nbsp;&nbsp;")
  paste0("**", prefix, toupper(text), "**")
}

# Garamond runs smaller than Arial at the same point size, so the base size is 12
theme_laos <- function(base_size = 12) {
  theme_minimal(base_size = base_size, base_family = laos_font) +
    theme(
      plot.title = element_textbox_simple(
        colour = "white", fill = navy, size = base_size + 3,
        padding = margin(6, 8, 6, 8), margin = margin(0, 0, 8, 0)
      ),
      plot.title.position   = "plot",
      plot.subtitle         = element_textbox_simple(colour = ink, margin = margin(0, 0, 10, 0)),
      plot.caption          = element_textbox_simple(colour = ink, size = base_size - 1,
                                                    margin = margin(10, 0, 0, 0)),
      plot.caption.position = "plot",
      plot.background       = element_rect(fill = "white", colour = navy, linewidth = 1.2),
      plot.margin           = margin(0, 12, 8, 12),
      panel.grid.minor      = element_blank(),
      panel.grid.major.x    = element_blank(),
      panel.grid.major.y    = element_line(colour = light, linewidth = 0.3),
      axis.title            = element_blank(),
      axis.text             = element_text(colour = ink),
      legend.position       = "none"
    )
}

# Save a chart to output/ at slide-friendly size
save_chart <- function(plot, file, width = 6, height = 4) {
  dir.create("output", showWarnings = FALSE)
  # ragg finds system fonts such as Garamond by name
  device <- if (requireNamespace("ragg", quietly = TRUE)) ragg::agg_png else "png"
  ggsave(file.path("output", file), plot, width = width, height = height, dpi = 300, bg = "white", device = device)
  message("Saved output/", file)
}


##############################################################################
# SECTION 1  04a FIVE GATES MAP  |  04b SCREENING PIPELINE SANKEY
##############################################################################
# Steps 4 and 6: Laos' five gates and the screening pipeline.
#   Five gates map             -> output/04a_corridor_map.png
#   Bottleneck-triage Sankey   -> output/04b_triage_sankey.png
#
# No data file needed. Gate coordinates are approximate.

# ---- Five gates map ------------------------------------------------------------
# Map only (no title, subtitle or caption) so it can be dropped in as an illustration.
# One main border crossing per neighbour = Laos' five gates.
gates <- tibble::tribble(
  ~gate,                          ~lon,   ~lat,  ~hjust, ~nudge_x, ~nudge_y,
  "Boten - Mohan\n(China)",       101.68, 21.19,  0,      0.30,     0.00,
  "Xieng Kok - Kenglap\n(Myanmar)", 100.63, 20.86, 0.5,   -0.45,    -0.65,
  "Friendship Bridge I\n(Thailand)", 102.70, 17.92, 1,    -0.30,    -0.15,
  "Lao Bao\n(Viet Nam)",          106.60, 16.62,  0,      0.30,     0.00,
  "Nong Nok Khiene\n(Cambodia)",  105.95, 13.95,  0,      0.30,     0.00
)

countries <- tibble::tribble(
  ~label,      ~lon,   ~lat,
  "LAO PDR",   103.20, 19.60,
  "CHINA",     103.80, 23.00,
  "MYANMAR",   99.20,  22.20,
  "THAILAND",  101.30, 15.60,
  "CAMBODIA",  103.70, 13.10,
  "VIET NAM",  105.30, 21.40
)

basemap <- map_data("world", region = c("Laos", "Thailand", "Vietnam", "Cambodia", "Myanmar", "China"))

p_map <- ggplot() +
  geom_polygon(data = basemap, aes(long, lat, group = group),
               fill = ifelse(basemap$region == "Laos", "#E8ECF4", "#F5F5F5"), colour = "white", linewidth = 0.3) +
  geom_text(data = countries, aes(lon, lat, label = label), fontface = "bold", size = 4.2, family = laos_font,
            colour = ifelse(countries$label == "LAO PDR", navy, grey)) +
  geom_point(data = gates, aes(lon, lat), shape = 21, fill = red, colour = "white", size = 5, stroke = 1) +
  geom_text(data = gates, aes(lon + nudge_x, lat + nudge_y, label = gate, hjust = hjust),
            size = 3.6, lineheight = 0.9, colour = red, fontface = "bold", family = laos_font) +
  coord_quickmap(xlim = c(98.2, 108.8), ylim = c(12.6, 23.6), expand = FALSE) +
  theme_void(base_family = laos_font) +
  theme(plot.background = element_rect(fill = "white", colour = NA),
        plot.margin = margin(4, 4, 4, 4))

save_chart(p_map, "04a_corridor_map.png", width = 6.5, height = 6.6)

# ---- Bottleneck-triage Sankey ----------------------------------------------------
# Conceptual: how the Desk sorts bottlenecks and where they link to partners' initiatives.
# Each row is one illustrative bottleneck; widths are equal, not measured.

triage <- tibble::tribble(
  ~bottleneck,                ~handler,                 ~partner,
  "Regulatory coordination",  "Connectivity Desk",      "Thailand: PRIME",
  "Regulatory coordination",  "Connectivity Desk",      "Viet Nam: A4C",
  "Maintenance",              "National budgets / donors", "Thailand: PRIME",
  "Better services",          "Connectivity Desk",      "Viet Nam: A4C",
  "Capital investment",       "Investment Initiative",  "Viet Nam: A4C",
  "Capital investment",       "Investment Initiative",  "Thailand: PRIME"
) |>
  count(bottleneck, handler, partner)

p_sankey <- ggplot(triage, aes(axis1 = bottleneck, axis2 = handler, axis3 = partner, y = n)) +
  geom_alluvium(aes(fill = handler), alpha = 0.75, width = 0.35) +
  geom_stratum(width = 0.35, fill = "white", colour = navy) +
  geom_text(stat = "stratum", size = 3.3, family = laos_font, colour = ink,
            aes(label = after_stat(sapply(as.character(stratum), \(s) paste(strwrap(s, 18), collapse = "\n"))))) +
  scale_fill_manual(values = c("Connectivity Desk" = navy, "Investment Initiative" = red,
                               "National budgets / donors" = grey)) +
  scale_x_discrete(limits = c("Bottleneck", "Handled by", "Partner initiative"), expand = c(0.08, 0.08)) +
  labs(
    title    = chart_title(text = "One screening pipeline"),
    subtitle = "How the Desk sorts bottlenecks and links them to partners' initiatives (illustrative)",
    caption  = "Conceptual flows, equal widths. Thailand's PRIME and Viet Nam's A4C are announced initiatives, pending approval."
  ) +
  theme_laos() +
  theme(axis.text.y = element_blank(), panel.grid.major.y = element_blank(),
        axis.text.x = element_text(face = "bold", colour = navy, size = 13))

save_chart(p_sankey, "04b_triage_sankey.png", width = 8, height = 4.5)


##############################################################################
# SECTION 2  07 FIGURE A: THE LINK
##############################################################################
# Case study, Figure A: where the illustrative freight link sits.
#   Left:  the wider region, showing Laos' existing gates and the proposed route
#   Right: close-up of the Thakhek - Mu Gia - Vung Ang route
#   -> output/07_case_map.png
#
# ILLUSTRATIVE: approximate town coordinates; straight lines between towns,
# not surveyed alignments.

towns <- tibble::tribble(
  ~town,          ~lon,   ~lat,
  "Kunming",      102.71, 25.04,
  "Boten",        101.68, 21.19,
  "Vientiane",    102.63, 17.97,
  "Nong Khai",    102.74, 17.88,
  "Bangkok",      100.50, 13.75,
  "Thakhek",      104.80, 17.40,
  "Mu Gia",       105.78, 17.68,
  "Vung Ang",     106.38, 18.10,
  "Savannakhet",  104.75, 16.56,
  "Da Nang",      108.20, 16.05,
  "Pakse",        105.80, 15.12,
  "Phnom Penh",   104.92, 11.56,
  "Hanoi",        105.85, 21.03
)

# Turn "A,B,C" into a path of coordinates
path_of <- function(name, status, stops) {
  tibble::tibble(route = name, status = status, town = strsplit(stops, ",")[[1]]) |>
    left_join(towns, by = "town")
}

routes <- bind_rows(
  path_of("Laos-China railway",          "Existing gate",  "Kunming,Boten,Vientiane"),
  path_of("Nong Khai-Bangkok rail",      "Existing gate",  "Vientiane,Nong Khai,Bangkok"),
  path_of("East-West Economic Corridor", "Existing gate",  "Savannakhet,Da Nang"),
  path_of("National Road 13 South",      "Existing gate",  "Vientiane,Thakhek,Savannakhet,Pakse,Phnom Penh"),
  path_of("Vientiane-Thakhek feeder",    "Feeder",         "Vientiane,Thakhek"),
  path_of("Case study link",             "Case study",     "Thakhek,Mu Gia,Vung Ang")
)

route_colours    <- c("Existing gate" = grey, "Feeder" = navy, "Case study" = red)
route_linetypes  <- c("Existing gate" = "solid", "Feeder" = "22", "Case study" = "solid")
route_widths     <- c("Existing gate" = 0.6, "Feeder" = 0.8, "Case study" = 1.6)

region   <- map_data("world", region = c("Laos", "Thailand", "Vietnam", "Cambodia", "Myanmar", "China"))
laos_bg  <- ifelse(region$region == "Laos", "#E8ECF4", "#F5F5F5")
zoom_box <- c(xmin = 104.4, xmax = 106.8, ymin = 16.9, ymax = 18.6)

# Laos and the five countries it borders, labelled in the same style
country_labels <- tibble::tribble(
  ~label,      ~lon,   ~lat,
  "LAO PDR",   103.20, 19.60,
  "CHINA",     104.20, 23.60,
  "MYANMAR",   100.25, 22.40,
  "THAILAND",  101.40, 15.70,
  "CAMBODIA",  103.60, 13.20,
  "VIET NAM",  107.85, 14.20
)

base_layers <- function() {
  list(
    geom_polygon(data = region, aes(long, lat, group = group), fill = laos_bg, colour = "white", linewidth = 0.3),
    geom_path(data = routes, aes(lon, lat, group = route, colour = status, linetype = status, linewidth = status)),
    scale_colour_manual(values = route_colours),
    scale_linetype_manual(values = route_linetypes),
    scale_linewidth_manual(values = route_widths)
  )
}

# ---- Left: the wider region --------------------------------------------------
p_region <- ggplot() +
  base_layers() +
  annotate("rect", xmin = zoom_box["xmin"], xmax = zoom_box["xmax"], ymin = zoom_box["ymin"], ymax = zoom_box["ymax"],
           fill = NA, colour = red, linewidth = 0.9) +
  geom_point(data = filter(towns, town %in% c("Vientiane", "Kunming", "Bangkok", "Hanoi", "Da Nang", "Phnom Penh")),
             aes(lon, lat), colour = ink, size = 1.2) +
  geom_text(data = filter(towns, town %in% c("Vientiane", "Kunming", "Bangkok", "Hanoi", "Da Nang", "Phnom Penh")),
            aes(lon, lat, label = town), size = 3.2, colour = ink, vjust = -0.8, family = laos_font) +
  geom_text(data = country_labels, aes(lon, lat, label = label), fontface = "bold", size = 3.7, family = laos_font,
            colour = ifelse(country_labels$label == "LAO PDR", navy, grey)) +
  coord_quickmap(xlim = c(99.5, 109.2), ylim = c(11, 25.5)) +
  theme_laos() +
  theme(plot.background = element_blank(), axis.text = element_blank(), panel.grid.major.y = element_blank())

# ---- Right: close-up of the route ------------------------------------------------
zoom_towns <- filter(towns, town %in% c("Thakhek", "Mu Gia", "Vung Ang", "Savannakhet"))

p_zoom <- ggplot() +
  base_layers() +
  geom_point(data = zoom_towns, aes(lon, lat), colour = navy, size = 3) +
  geom_point(data = filter(towns, town == "Vung Ang"), aes(lon, lat), shape = 22, fill = red, colour = "white", size = 6) +
  geom_text(data = zoom_towns, aes(lon, lat, label = town), size = 4, colour = navy, fontface = "bold",
            vjust = -1.2, family = laos_font) +
  annotate("label", x = 105.3, y = 17.35, label = "Tier 2 SPV:\nfreight link", size = 3.4, colour = red,
           fill = "white", family = laos_font) +
  annotate("text", x = 106.45, y = 17.95, label = "Port\n(Viet Nam)", size = 3.3, colour = red, hjust = 0, family = laos_font) +
  annotate("text", x = 104.55, y = 18.45, label = "LAO PDR", size = 3.9, colour = navy, fontface = "bold", hjust = 0, family = laos_font) +
  annotate("text", x = 106.55, y = 18.45, label = "VIET NAM", size = 3.9, colour = grey, fontface = "bold", hjust = 1, family = laos_font) +
  coord_quickmap(xlim = zoom_box[c("xmin", "xmax")], ylim = zoom_box[c("ymin", "ymax")]) +
  theme_laos() +
  theme(plot.background = element_rect(fill = "white", colour = red, linewidth = 1),
        plot.margin = margin(10, 10, 10, 10),
        axis.text = element_blank(), panel.grid.major.y = element_blank())

# ---- Combine -------------------------------------------------------------------
p_map <- (p_region | p_zoom) +
  plot_layout(widths = c(1, 1.15)) +
  plot_annotation(
    title = chart_title("A", "The Link"),
    caption = "Source: Natural Earth, via the R maps package.",
    theme   = theme_laos()
  )

save_chart(p_map, "07_case_map.png", width = 10, height = 6.5)


##############################################################################
# SECTION 3  08 FIGURE B: HOW THE FREIGHT LINK WORKS
##############################################################################
# Case study, Figure B: how the project works, and where Tier 1 and Tier 2 sit.
#   Navy arrows = freight; red arrows = money; grey = agreements.
#   -> output/08_case_flowchart.png
#
# ILLUSTRATIVE: a hypothetical structure, not a real project.
# Layout is drawn on a simple 100 x 66 grid so each box is easy to move.
# The two side boxes on the left mirror the two on the right around the SPV
# (same size, same heights, same distance from the centre).

side_w <- 24; side_h <- 14          # all four side boxes share one size
left_x <- 14; right_x <- 100 - left_x
top_y  <- 40; bottom_y <- 23       # mirror rows, symmetric around the SPV centre
spv_y  <- (top_y + bottom_y) / 2

# Boxes: centre (x, y), width (w), height (h), fill, outline, title, body text
boxes <- tibble::tribble(
  ~id,          ~x,       ~y,        ~w,     ~h,     ~fill,      ~line, ~title,                                       ~body,
  "tier1",      50,       59,        96,     11,     "#E8ECF4",  navy,  "TIER 1  |  PREPARATION PLATFORM",
    "ADB (GMS) lead, with AIIB, World Bank Group and ASEAN Infrastructure Fund\nFeasibility | demand study | ESIA | structuring | financing talks",
  "govts",      left_x,   top_y,     side_w, side_h, "white",    red,   "LAO PDR + VIET NAM",
    "Intergovernmental agreement\nConcession, land, permits\n(in kind, no debt guarantee)",
  "exporters",  left_x,   bottom_y,  side_w, side_h, "white",    navy,  "LAO EXPORTERS",
    "Potash and minerals,\nKhammouane; central-Laos\nmanufacturers",
  "spv",        50,       spv_y,     32,     27,     navy,       navy,  "TIER 2  |  FREIGHT LINK SPV",
    "Thakhek - Mu Gia - Vung Ang\nConcession (e.g. 30 years)\nDesign, build, finance, operate\nOpen access for other shippers",
  "finance",    right_x,  top_y,     side_w, side_h, "white",    red,   "LENDERS AND INVESTORS",
    "MDB, DFI, blended and\ncommercial capital",
  "port",       right_x,  bottom_y,  side_w, side_h, "white",    navy,  "VUNG ANG PORT",
    "Viet Nam's sea gate for\ncentral Laos; onward to\nglobal markets"
)

benefits <- tibble::tribble(
  ~x,     ~title,                 ~body,
  12.5,   "LAO PDR",              "A new gate to the sea\nNo new sovereign debt\nConcession income",
  37.5,   "LAO EXPORTERS",        "Shorter, more reliable\nroute to port\nA second option on price",
  62.5,   "VIET NAM",             "Port volumes at Vung Ang\nRole as logistics gateway\nPower and trade links",
  87.5,   "LENDERS",              "Long-term dollar revenue\nAnchor take-or-pay cargo\nMDB umbrella on risk"
)

# Arrow end points sit just outside the box edges; left and right are mirror images
l_edge <- left_x + side_w / 2 + 0.8      # right edge of left boxes
r_edge <- right_x - side_w / 2 - 0.8     # left edge of right boxes
s_left <- 50 - 16 - 0.8; s_right <- 50 + 16 + 0.8
gap_mid_l <- (l_edge + s_left) / 2; gap_mid_r <- (r_edge + s_right) / 2

arrows <- tibble::tribble(
  ~x,       ~y,       ~xend,    ~yend,    ~type,     ~lx,        ~ly,       ~label,
  50,       53.3,     50,       45.3,     "Money",   51.5,       49.3,      "Bankable project\n-> financial close",
  l_edge,   top_y,    s_left,   37,       "Deal",    gap_mid_l,  41.6,      "Concession",
  r_edge,   top_y,    s_right,  37,       "Money",   gap_mid_r,  41.6,      "Capital",
  l_edge,   27,       s_left,   29,       "Money",   gap_mid_l,  31.0,      "Tariffs\n(US$)",
  l_edge,   bottom_y, s_left,   26,       "Freight", gap_mid_l,  21.2,      "Cargo",
  s_right,  26,       r_edge,   bottom_y, "Freight", gap_mid_r,  21.2,      "Cargo"
)

type_colours <- c("Freight" = navy, "Money" = red, "Deal" = grey)

p_flow <- ggplot() +
  # main boxes
  geom_rect(data = boxes, aes(xmin = x - w / 2, xmax = x + w / 2, ymin = y - h / 2, ymax = y + h / 2),
            fill = boxes$fill, colour = boxes$line, linewidth = 0.8) +
  geom_text(data = boxes, aes(x, y + h / 2 - 2.3, label = title), fontface = "bold", size = 3.9,
            colour = ifelse(boxes$id == "spv", "white", ifelse(boxes$line == red, red, navy)), family = laos_font) +
  geom_text(data = boxes, aes(x, y - 1.6, label = body), size = ifelse(boxes$id %in% c("spv", "tier1"), 4.1, 3.7),
            lineheight = 0.95, colour = ifelse(boxes$id == "spv", "white", ink), family = laos_font) +
  # arrows and their labels
  geom_segment(data = arrows, aes(x, y, xend = xend, yend = yend, colour = type),
               arrow = arrow(length = unit(2.2, "mm"), type = "closed"), linewidth = 0.9) +
  geom_text(data = arrows, aes(lx, ly, label = label, colour = type), size = 3.3, fontface = "bold",
            lineheight = 0.9, family = laos_font, hjust = ifelse(arrows$label == "Bankable project\n-> financial close", 0, 0.5)) +
  # benefits row
  annotate("text", x = 2, y = 14.2, label = "WHO GAINS", hjust = 0, fontface = "bold", size = 3.9, colour = navy, family = laos_font) +
  geom_rect(data = benefits, aes(xmin = x - 11.5, xmax = x + 11.5, ymin = 0.5, ymax = 12),
            fill = "#F5F5F5", colour = light) +
  geom_text(data = benefits, aes(x, 10.2, label = title), fontface = "bold", size = 3.6, colour = navy, family = laos_font) +
  geom_text(data = benefits, aes(x, 5, label = body), size = 3.4, lineheight = 0.95, colour = ink, family = laos_font) +
  scale_colour_manual(values = type_colours, name = NULL) +
  scale_x_continuous(limits = c(0, 100), expand = c(0, 0)) +
  scale_y_continuous(limits = c(0, 65.5), expand = c(0, 0)) +
  labs(
    title   = chart_title("B", "How the freight link works"),
    caption = "Modelled on the format of World Bank PPP case studies."
  ) +
  theme_laos() +
  theme(axis.text = element_blank(), panel.grid.major.y = element_blank(), legend.position = "none")

save_chart(p_flow, "08_case_flowchart.png", width = 10, height = 6.8)


##############################################################################
# SECTION 4  09 FIGURE C: WHO DOES WHAT
##############################################################################
# Case study, Figure C: who does what, in four tiers.
#   1 Sovereign partnership (Laos leads, with its own network of state bodies)
#   2 MDBs that structure the deal (the Tier 1 platform)
#   3 Additional partners (grants, guarantees, technical assistance)
#   4 The project vehicle (the Tier 2 SPV and its contracts)
#   -> output/09_case_stakeholders.png
#
# ILLUSTRATIVE: a hypothetical line-up. Agency names to confirm before use.

# One row per box: tier (1 = top), column position, width, title, body, highlight
cards <- tibble::tribble(
  ~tier, ~x,   ~w,   ~title,                          ~body,                                                         ~lead,
  1,     33,   28,   "LAO PDR (LEAD)",                "Ministries of Public Works and Transport,\nFinance, and Industry and Commerce\nLao state railway enterprise\nDesk focal point", TRUE,
  1,     73,   28,   "VIET NAM",                      "Ministry of Construction\nVietnam Railways | Viet Nam Development Bank\nHa Tinh province / Vung Ang port",                    FALSE,
  2,     27,   16,   "ADB",                           "Lead arranger; GMS\npreparation; A/B loan;\npartial risk guarantee",                FALSE,
  2,     44,   16,   "AIIB",                          "Co-lender;\nproject-preparation\nsupport",                                          FALSE,
  2,     61,   16,   "WORLD BANK GROUP",              "IFC loans; MIGA cover;\nPPP fiscal-risk\nscreening",                                FALSE,
  2,     78,   16,   "ASEAN INFRA. FUND",             "Co-finances public\n(sovereign-side)\ncomponents",                                  FALSE,
  3,     27,   16,   "EU GLOBAL GATEWAY",             "Grants and\nguarantees",                                                            FALSE,
  3,     44,   16,   "BII",                           "DFI debt and\nequity",                                                              FALSE,
  3,     61,   16,   "FCDO",                          "Technical assistance;\nguarantee facilities",                                       FALSE,
  3,     78,   16,   "GIZ",                           "Trade-facilitation\ntechnical assistance",                                          FALSE,
  4,     27,   16,   "SPV / CONCESSIONAIRE",          "Private operator +\nVietnamese logistics SOE\n+ Lao state enterprise",             TRUE,
  4,     44,   16,   "EPC AND O&M",                   "Fixed-price build;\nlong-term operation\ncontract",                                 FALSE,
  4,     61,   16,   "ANCHOR SHIPPERS",               "Potash exporters on\ntake-or-pay contracts",                                         FALSE,
  4,     78,   16,   "COMMERCIAL BANKS",              "B-loan syndicate\nunder MDB umbrella",                                              FALSE
)

tiers <- tibble::tribble(
  ~tier, ~label,                                        ~fill,
  1,     "1  SOVEREIGN\nPARTNERSHIP",                    red,
  2,     "2  STRUCTURING\nMDBs (TIER 1)",                navy,
  3,     "3  ADDITIONAL\nPARTNERS",                      "#2E75B6",
  4,     "4  PROJECT\nVEHICLE (TIER 2)",                 grey
)

row_y  <- c(`1` = 84, `2` = 60, `3` = 37, `4` = 13)   # centre of each tier
card_h <- 17

cards <- cards |> mutate(y = row_y[as.character(tier)])
tiers <- tiers |> mutate(y = row_y[as.character(tier)])

# Arrows in the right-hand gutter: each tier feeds the project vehicle
links <- tibble::tribble(
  ~x,   ~y,  ~colour,
  89.5, 84,  red,        # concession and intergovernmental agreement
  93,   60,  navy,       # structuring, loans, guarantees
  96.5, 37,  "#2E75B6"   # grants, first-loss, technical assistance
)

p_stake <- ggplot() +
  # tier bands and labels
  geom_rect(data = tiers, aes(xmin = 0, xmax = 100, ymin = y - 11, ymax = y + 11), fill = "#FAFAFA", colour = light) +
  geom_rect(data = tiers, aes(xmin = 0, xmax = 17, ymin = y - 11, ymax = y + 11), fill = tiers$fill) +
  geom_text(data = tiers, aes(8.5, y, label = label), colour = "white", fontface = "bold", size = 3.7,
            lineheight = 0.95, family = laos_font) +
  # cards
  geom_rect(data = cards, aes(xmin = x - w / 2, xmax = x + w / 2, ymin = y - card_h / 2, ymax = y + card_h / 2),
            fill = "white", colour = ifelse(cards$lead, red, navy), linewidth = ifelse(cards$lead, 1.3, 0.6)) +
  geom_text(data = cards, aes(x, y + card_h / 2 - 2.6, label = title), fontface = "bold", size = 3.0,
            colour = ifelse(cards$lead, red, navy), family = laos_font) +
  geom_text(data = cards, aes(x, y - 1.5, label = body), size = 3.3, lineheight = 0.95, colour = ink, family = laos_font) +
  # link between the two governments
  annotate("segment", x = 47.5, xend = 58.5, y = 84, yend = 84, colour = red, linewidth = 0.8,
           arrow = arrow(ends = "both", length = unit(2, "mm"), type = "closed")) +
  annotate("text", x = 53, y = 89.5, label = "Intergovernmental\nagreement + CLMV\nConnectivity Desk",
           size = 3.1, colour = red, fontface = "bold", lineheight = 0.9, family = laos_font) +
  # arrows down to the SPV tier
  geom_segment(data = links, aes(x = x, xend = x, y = y, yend = 22), colour = links$colour, linewidth = 0.9,
               arrow = arrow(length = unit(2.2, "mm"), type = "closed")) +
  geom_point(data = links, aes(x, y), colour = links$colour, size = 2) +
  scale_x_continuous(limits = c(0, 100), expand = c(0, 0)) +
  scale_y_continuous(limits = c(0, 97), expand = c(0, 0)) +
  labs(title = chart_title("C", "Who does what")) +
  theme_laos() +
  theme(axis.text = element_blank(), panel.grid.major.y = element_blank())

save_chart(p_stake, "09_case_stakeholders.png", width = 10, height = 7.2)


##############################################################################
# SECTION 5  10 FIGURE D: AN AMBITIOUS CAPITAL STACK
##############################################################################
# Case study, Figure D: an ambitious ("best case") capital stack.
#   -> output/10_case_capital_stack.png
#
# ILLUSTRATIVE: what an ideal blended structure could look like.
# Shares are hypothetical and sum to 100%.

# Listed bottom to top (Tier 1 grants come in first, so they sit at the base)
stack <- tibble::tribble(
  ~layer,                                   ~share, ~who,                                                       ~bearer,
  "Tier 1 grants and TA",                      2,   "ADB TA, GIZ, EU (before financial close)",                "Grant and concessional",
  "Sponsor equity",                           20,   "Private operator, Vietnamese logistics SOE, Lao state enterprise (in kind)", "Private and state sponsors",
  "Concessional first-loss",                   8,   "EU Global Gateway, FCDO, BII (junior tranche)",           "Grant and concessional",
  "DFI and development-bank debt",            20,   "AIIB, BII, Viet Nam Development Bank",                    "Multilateral and DFI",
  "MDB senior A-loan",                        30,   "ADB, IFC",                                                "Multilateral and DFI",
  "Commercial B-loan",                        20,   "Regional banks under the ADB/IFC umbrella; MIGA cover",   "Private and state sponsors"
) |>
  mutate(top = cumsum(share), bottom = top - share, middle = (top + bottom) / 2)

bearer_colours <- c("Multilateral and DFI" = navy, "Private and state sponsors" = grey, "Grant and concessional" = "#2E75B6")

p_stack <- ggplot(stack) +
  geom_rect(aes(xmin = 0, xmax = 1, ymin = bottom, ymax = top, fill = bearer), colour = "white", linewidth = 0.8) +
  geom_text(data = \(d) filter(d, share >= 5), aes(x = 0.5, y = middle, label = paste0(share, "%")), colour = "white", fontface = "bold",
            size = 5, family = laos_font) +
  geom_text(aes(x = 1.08, y = middle + 1.8, label = paste0(layer, " (", share, "%)")), hjust = 0, colour = navy, fontface = "bold",
            size = 4.4, family = laos_font) +
  geom_text(aes(x = 1.08, y = middle - 2.3, label = who), hjust = 0, colour = ink, size = 3.7, family = laos_font) +
  # tier brackets on the left
  annotate("segment", x = -0.08, xend = -0.08, y = 0.2, yend = 1.8, colour = "#2E75B6", linewidth = 1.2) +
  annotate("text", x = -0.14, y = 1, label = "TIER 1", colour = "#2E75B6", hjust = 1,
           fontface = "bold", size = 3.5, family = laos_font) +
  annotate("segment", x = -0.08, xend = -0.08, y = 2.5, yend = 99.5, colour = navy, linewidth = 1) +
  annotate("text", x = -0.15, y = 51, label = "TIER 2  |  project SPV", angle = 90, colour = navy,
           fontface = "bold", size = 4, family = laos_font) +
  # notes on top
  annotate("text", x = 0, y = 106.5, hjust = 0, size = 4, colour = red, fontface = "bold", family = laos_font,
           label = "Lao sovereign: contingent only (no debt guarantee, no availability payments)") +
  annotate("text", x = 0, y = 102.6, hjust = 0, size = 3.6, colour = ink, family = laos_font,
           label = "After construction: refinance senior debt with a sustainability-linked bond") +
  scale_fill_manual(values = bearer_colours, name = NULL) +
  scale_x_continuous(limits = c(-0.32, 3.2)) +
  scale_y_continuous(limits = c(-5, 109)) +
  labs(
    title    = chart_title("D", "An ambitious capital stack"),
    subtitle = "Best-case blended structure for the freight link: share of total project cost"
  ) +
  theme_laos() +
  theme(axis.text = element_blank(), panel.grid.major.y = element_blank(), legend.position = "bottom",
        legend.text = element_text(size = 12))

save_chart(p_stack, "10_case_capital_stack.png", width = 9, height = 6.5)
