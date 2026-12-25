# Shared column schema: espn basketball player awards schema

Columns shared verbatim across: espn_wbb_player_awards,
espn_wnba_player_awards.

## Details

|             |           |                                      |
|-------------|-----------|--------------------------------------|
| col_name    | types     | description                          |
| season      | character | Season year of the award (4 digits). |
| award_id    | character | ESPN award identifier.               |
| name        | character | Award name.                          |
| description | character | Award description.                   |
| date        | character | Always `NA`: ESPN gives no date.     |
| type        | character | Always `NA`: ESPN gives no type.     |
| ref_url     | character | Link to the award.                   |
