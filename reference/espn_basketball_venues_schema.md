# Shared column schema: espn basketball venues schema

Columns shared verbatim across: espn_wbb_venues, espn_wnba_venues.

## Details

|  |  |  |
|----|----|----|
| col_name | types | description |
| venue_id | character | Unique venue identifier. |
| name | character | Name of the venue, the short one where ESPN has one. |
| full_name | character | Full name of the venue. |
| address_city | character | City of the venue. |
| address_state | character | State of the venue; `NA` for most venues abroad. |
| capacity | integer | Seats in the venue; `NA`, because ESPN no longer sends it. |
| indoor | logical | Whether the venue is indoors. |
| grass | logical | Whether the playing surface is grass. |
| images_url | character | Address of the first image of the venue; `NA` for most venues. |
