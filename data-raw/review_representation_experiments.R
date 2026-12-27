# Betwixt representation experiments
# ==================================

devtools::load_all()

# Minimal candidate dataset ------------------------------------------------

# Experiment: parallel mereological extension -----------------------------

entities <- tibble::tribble(
  ~subject, ~label, ~instance_of,
  "urn:delini:photo:P7101565", "Farmhouse photograph", "photograph",
  "urn:delini:detail:door", "Photographic door detail", "image region",
  "fuds:Q7328", "Dēliņi farmhouse", "farmhouse",
  "urn:delini:house:door", "Farmhouse door", "door"
)

relationships <- tibble::tribble(
  ~subject, ~predicate, ~value,
  "urn:delini:photo:P7101565", "depicts", "fuds:Q7328",
  "urn:delini:photo:P7101565", "has_detail", "urn:delini:detail:door",
  "fuds:Q7328", "has_part", "urn:delini:house:door",
  "urn:delini:detail:door", "depicts", "urn:delini:house:door"
)

song_entities <- tibble::tribble(
  ~subject, ~label, ~instance_of,
  "urn:tilipi:recording", "Tilipi, talipa recording", "sound recording",
  "urn:tilipi:segment:1", "First verse audio segment", "audio segment",
  "urn:tilipi:song", "Tilipi, talipa", "folk song",
  "urn:tilipi:verse:1", "First verse", "verse"
)

song_relationships <- tibble::tribble(
  ~subject, ~predicate, ~value,
  "urn:tilipi:recording", "records_performance_of", "urn:tilipi:song",
  "urn:tilipi:recording", "has_segment", "urn:tilipi:segment:1",
  "urn:tilipi:song", "has_part", "urn:tilipi:verse:1",
  "urn:tilipi:segment:1", "records_performance_of", "urn:tilipi:verse:1"
)

candidate_extended <- tibble::tibble(
  row_id = 1L,
  input_subject = entities$subject[1],
  input_label = entities$label[1],
  input_predicate = "depicts",
  subject = entities$subject[3],
  label = entities$label[3],
  instance_of = entities$instance_of[3],
  instance_of_range = "farmhouse | barn | residential building",
  context_collection = "Dēliņi"
)

classify_betwixt_columns(
  candidate_extended,
  subject_columns = c("input_subject", "subject")
)

classify_betwixt_columns <- function(
    x,
    subject_columns = "subject",
    positions = NULL
) {
  columns <- names(x)

  role <- rep("assertion", length(columns))

  role[grepl("^input_", columns)] <- "input"
  role[grepl("^context_", columns)] <- "context"
  role[columns %in% subject_columns] <- "subject"

  role[columns %in% c(
    "project_id", "table_id", "table_state",
    "row_id", "statement_id", "assertion_id"
  )] <- "coordinate"

  role[columns %in% c(
    "plane", "finalised", "outcome",
    "comment", "row_comment", "review_comment",
    "review_status", "review_decision"
  )] <- "review"

  metadata <- grepl("_(range|definition)$", columns)
  qualification <- grepl("_qualification$", columns)

  role[metadata] <- "metadata"
  role[qualification] <- "review"

  # Identify fields described by metadata and qualifications.

  base <- sub(
    "_(range|definition|qualification)$",
    "",
    columns
  )

  describes <- ifelse(
    metadata | qualification,
    base,
    NA_character_
  )

  # Determine structural position.

  position <- rep("focal", length(columns))
  position[grepl("^input_", base)] <- "upstream"

  position[
    role %in% c("coordinate", "context", "review") &
      !qualification
  ] <- NA_character_

  # Explicitly associate fields with other structural positions.

  mapped <- match(base, names(positions))
  position[!is.na(mapped)] <- unname(
    positions[mapped[!is.na(mapped)]]
  )

  data.frame(
    column = columns,
    role = role,
    position = position,
    describes = describes,
    stringsAsFactors = FALSE
  )
}


classify_betwixt_columns(candidate_extended)

farmhouse_extended <- candidate_extended

# Upstream extension: photographic detail

farmhouse_extended$input_detail_predicate <- "has_detail"
farmhouse_extended$photo_detail <- entities$subject[2]
farmhouse_extended$photo_detail_label <- entities$label[2]
farmhouse_extended$photo_detail_predicate <- "depicts"

# Downstream extension: building component

farmhouse_extended$door_predicate <- "has_part"
farmhouse_extended$door <- entities$subject[4]
farmhouse_extended$door_label <- entities$label[4]
farmhouse_extended$door_material <- NA_character_
farmhouse_extended$door_material_range <-
  "wood | metal | <unknown> | <other>"

classify_betwixt_columns(
  farmhouse_extended,
  subject_columns = c("subject", "door"),
  positions = c(
    door = "downstream",
    door_material = "downstream"
  )
)

column_roles <- classify_betwixt_columns(
  farmhouse_extended,
  subject_columns = c(
    "input_subject",
    "subject",
    "photo_detail",
    "door"
  ),
  positions = c(
    photo_detail = "upstream",
    photo_detail_label = "upstream",
    photo_detail_predicate = "upstream",
    door = "downstream",
    door_label = "downstream",
    door_material = "downstream"
  )
)

print(column_roles)



subject_map <- c(
  input_subject = "input_subject",
  input_label = "input_subject",
  input_predicate = "input_subject",
  input_detail_predicate = "input_subject",

  subject = "subject",
  label = "subject",
  instance_of = "subject",
  door_predicate = "subject",

  photo_detail = "photo_detail",
  photo_detail_label = "photo_detail",
  photo_detail_predicate = "photo_detail",

  door = "door",
  door_label = "door",
  door_material = "door"
)

# Metadata inherits the subject association of the field it describes.

base_column <- ifelse(
  is.na(column_roles$describes),
  column_roles$column,
  column_roles$describes
)

column_roles$subject_column <- unname(
  subject_map[base_column]
)


object_map <- c(
  input_predicate = "subject",
  input_detail_predicate = "photo_detail",
  photo_detail_predicate = "door",
  door_predicate = "door"
)

column_roles$object_column <- unname(
  object_map[column_roles$column]
)

column_roles$role[
  !is.na(column_roles$object_column)
] <- "link_predicate"

print(column_roles)

predicate_map <- c(
  input_label = "label",
  label = "label",
  instance_of = "instance_of",
  photo_detail_label = "label",
  door_label = "label",
  door_material = "material"
)

column_roles$predicate <- unname(
  predicate_map[column_roles$column]
)

# In this experiment, we are reviewing the photograph's label too.

column_roles$role[
  column_roles$column == "input_label"
] <- "assertion"

link_columns <- column_roles[
  column_roles$role == "link_predicate",
]

projected_links <- dplyr::bind_rows(
  lapply(seq_len(nrow(farmhouse_extended)), function(i) {
    dplyr::bind_rows(
      lapply(seq_len(nrow(link_columns)), function(j) {
        field <- link_columns[j, ]

        tibble::tibble(
          row_id = farmhouse_extended$row_id[i],
          subject = farmhouse_extended[[field$subject_column]][i],
          predicate = farmhouse_extended[[field$column]][i],
          value = farmhouse_extended[[field$object_column]][i]
        )
      })
    )
  })
)

print(projected_links)

cube_extended <- tibble::tibble(
  row_id = seq_len(nrow(w3c_life_expectancy)),
  dataset = "eg:dataset-le3",
  dataset_predicate = "qb:slice",
  subject = "eg:slice1",
  sex = w3c_life_expectancy$sex,
  period = w3c_life_expectancy$period,
  slice_predicate = "qb:observation",
  observation = w3c_life_expectancy$observation,
  area = w3c_life_expectancy$area,
  life_expectancy = w3c_life_expectancy$life_expectancy,
  observation_dataset_predicate = "qb:dataSet"
)

heritage_extended <- tibble::tibble(
  row_id = 1L,
  floorplan = "urn:delini:archive:floorplan",
  floorplan_predicate = "documents",
  book = "urn:delini:library:book",
  book_predicate = "describes",
  subject = "fuds:Q7328",
  label = "Dēliņi farmhouse",
  roof_predicate = "formerly_had_part",
  roof_fragment = "urn:delini:museum:roof-fragment",
  roof_fragment_label = "Original roof fragment"
)
