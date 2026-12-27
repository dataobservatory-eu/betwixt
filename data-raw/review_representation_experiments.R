# Betwixt representation experiments
# ==================================

devtools::load_all()

# Experimental column classification -------------------------------------

classify_betwixt_columns <- function(
    x,
    subject_positions,
    fields
) {
  columns <- names(x)

  role <- rep("assertion", length(columns))

  role[grepl("^input_", columns)] <- "input"
  role[grepl("^context_", columns)] <- "context"

  role[columns %in% c(
    "project_id", "table_id", "table_state",
    "row_id", "statement_id", "assertion_id"
  )] <- "coordinate"

  role[columns %in% c(
    "plane", "finalised", "outcome",
    "comment", "row_comment", "review_comment",
    "review_status", "review_decision"
  )] <- "review"

  role[columns %in% names(subject_positions)] <- "subject"

  # Explicitly described assertion and relationship fields.

  field_index <- match(columns, fields$column)
  mapped <- !is.na(field_index)

  role[mapped] <- ifelse(
    is.na(fields$object_column[field_index[mapped]]),
    "assertion",
    "link_predicate"
  )

  # Identify metadata and qualifications.

  metadata <- grepl("_(range|definition)$", columns)
  qualification <- grepl("_qualification$", columns)

  role[metadata] <- "metadata"
  role[qualification] <- "review"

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

  # Associate each field with its subject.

  subject_column <- fields$subject_column[
    match(base, fields$column)
  ]

  is_subject <- columns %in% names(subject_positions)

  subject_column[is_subject] <- columns[is_subject]

  # Structural position follows subject association.

  position <- unname(subject_positions[subject_column])

  # Connecting predicates specify a destination subject.

  object_column <- fields$object_column[field_index]

  # Ordinary assertions have a fixed semantic predicate.

  predicate <- fields$predicate[field_index]

  data.frame(
    column = columns,
    role = role,
    position = position,
    describes = describes,
    subject_column = subject_column,
    object_column = object_column,
    predicate = predicate,
    stringsAsFactors = FALSE
  )
}


# Experimental projection of connecting relationships ---------------------

project_links <- function(x, column_roles) {
  links <- column_roles[
    column_roles$role == "link_predicate",
  ]

  dplyr::bind_rows(
    lapply(seq_len(nrow(x)), function(i) {
      dplyr::bind_rows(
        lapply(seq_len(nrow(links)), function(j) {
          field <- links[j, ]

          tibble::tibble(
            row_id = x$row_id[i],
            subject = x[[field$subject_column]][i],
            predicate = x[[field$column]][i],
            value = x[[field$object_column]][i]
          )
        })
      )
    })
  )
}


# Examine a representation ------------------------------------------------

inspect_representation <- function(x, subject_positions, fields) {
  roles <- classify_betwixt_columns(
    x,
    subject_positions,
    fields
  )

  list(
    data = x,
    column_roles = roles,
    relationships = project_links(x, roles)
  )
}


# Experiment 1: Photographic and architectural decomposition ---------------
#
# A photograph depicts a farmhouse.
# A detail of the photograph depicts a component of the farmhouse.

farmhouse_extended <- tibble::tibble(
  row_id = 1L,
  input_subject = "urn:delini:photo:P7101565",
  input_label = "Farmhouse photograph",
  input_predicate = "depicts",
  subject = "fuds:Q7328",
  label = "Dēliņi farmhouse",
  instance_of = "farmhouse",
  instance_of_range = "farmhouse | barn | residential building",
  context_collection = "Dēliņi",
  input_detail_predicate = "has_detail",
  photo_detail = "urn:delini:detail:door",
  photo_detail_label = "Photographic door detail",
  photo_detail_predicate = "depicts",
  door_predicate = "has_part",
  door = "urn:delini:house:door",
  door_label = "Farmhouse door",
  door_material = NA_character_,
  door_material_range = "wood | metal | <unknown> | <other>"
)

farmhouse_positions <- c(
  input_subject = "upstream",
  photo_detail = "upstream",
  subject = "focal",
  door = "downstream"
)

farmhouse_fields <- tibble::tribble(
  ~column,                  ~subject_column, ~predicate,    ~object_column,
  "input_label",            "input_subject", "label",       NA_character_,
  "input_predicate",        "input_subject", NA_character_, "subject",
  "input_detail_predicate", "input_subject", NA_character_, "photo_detail",
  "label",                  "subject",       "label",       NA_character_,
  "instance_of",            "subject",       "instance_of", NA_character_,
  "door_predicate",         "subject",       NA_character_, "door",
  "photo_detail_label",     "photo_detail",  "label",       NA_character_,
  "photo_detail_predicate", "photo_detail",  NA_character_, "door",
  "door_label",             "door",          "label",       NA_character_,
  "door_material",          "door",          "material",    NA_character_
)

farmhouse_review <- inspect_representation(
  farmhouse_extended,
  farmhouse_positions,
  farmhouse_fields
)


# Experiment 2: Musical and temporal decomposition -------------------------
#
# A sound recording documents a performance of a folk song.
# A temporal segment documents a performance of its first verse.

song_extended <- tibble::tibble(
  row_id = 1L,
  recording = "urn:tilipi:recording",
  recording_predicate = "records_performance_of",
  segment_predicate = "has_segment",
  segment = "urn:tilipi:segment:1",
  segment_relation = "records_performance_of",
  subject = "urn:tilipi:song",
  label = "Tilipi, talipa",
  verse_predicate = "has_part",
  verse = "urn:tilipi:verse:1",
  verse_label = "First verse"
)

song_positions <- c(
  recording = "upstream",
  segment = "upstream",
  subject = "focal",
  verse = "downstream"
)

song_fields <- tibble::tribble(
  ~column,               ~subject_column, ~predicate,    ~object_column,
  "recording_predicate", "recording",      NA_character_, "subject",
  "segment_predicate",   "recording",      NA_character_, "segment",
  "segment_relation",    "segment",        NA_character_, "verse",
  "label",               "subject",        "label",       NA_character_,
  "verse_predicate",     "subject",        NA_character_, "verse",
  "verse_label",         "verse",          "label",       NA_character_
)

song_review <- inspect_representation(
  song_extended,
  song_positions,
  song_fields
)


# Experiment 3: Statistical slicing ---------------------------------------
#
# A dataset contains a slice.
# The slice fixes certain dimensions and groups individual observations.
# Each observation also identifies its dataset.
#
# Source: W3C RDF Data Cube Vocabulary, Appendix C.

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

cube_positions <- c(
  dataset = "upstream",
  subject = "focal",
  observation = "downstream"
)

cube_fields <- tibble::tribble(
  ~column,                         ~subject_column, ~predicate,           ~object_column,
  "dataset_predicate",             "dataset",       NA_character_,        "subject",
  "sex",                           "subject",       "sdmx-dimension:sex", NA_character_,
  "period",                        "subject",       "eg:refPeriod",       NA_character_,
  "slice_predicate",               "subject",       NA_character_,        "observation",
  "area",                          "observation",   "eg:refArea",         NA_character_,
  "life_expectancy",               "observation",   "eg:lifeExpectancy",  NA_character_,
  "observation_dataset_predicate", "observation",   NA_character_,        "dataset"
)

cube_review <- inspect_representation(
  cube_extended,
  cube_positions,
  cube_fields
)


# Experiment 4: Cross-institutional heritage federation -------------------
#
# An archival floor plan documents a farmhouse.
# A library resource describes the farmhouse.
# A museum preserves a former component of its roof.
#
# The book and roof fragment are hypothetical fixture entities.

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

heritage_positions <- c(
  floorplan = "upstream",
  book = "upstream",
  subject = "focal",
  roof_fragment = "downstream"
)

heritage_fields <- tibble::tribble(
  ~column,               ~subject_column, ~predicate,    ~object_column,
  "floorplan_predicate", "floorplan",      NA_character_, "subject",
  "book_predicate",      "book",           NA_character_, "subject",
  "label",               "subject",        "label",       NA_character_,
  "roof_predicate",      "subject",        NA_character_, "roof_fragment",
  "roof_fragment_label", "roof_fragment",  "label",       NA_character_
)

heritage_review <- inspect_representation(
  heritage_extended,
  heritage_positions,
  heritage_fields
)


# Experiment 5: Multilingual lexical extension ----------------------------
#
# A photograph depicts a farmhouse.
# English and Hungarian lexemes are proposed as candidate designations.
#
# The lexemes are independently identifiable subjects.
# Their associations do not imply exact semantic equivalence.

lexical_extended <- tibble::tibble(
  row_id = 1L,
  photograph = "urn:delini:photo:P7101565",
  photograph_predicate = "depicts",
  subject = "fuds:Q7328",
  label = "Dēliņi farmhouse",
  english_predicate = "has_candidate_designation",
  english_lexeme = "urn:lexeme:en:farmhouse",
  english_lemma = "farmhouse",
  english_language = "en",
  english_language_range = "en | hu | lv | liv",
  hungarian_predicate = "has_candidate_designation",
  hungarian_lexeme = "urn:lexeme:hu:lakohaz",
  hungarian_lemma = "lakóház",
  hungarian_language = "hu",
  hungarian_language_range = "en | hu | lv | liv"
)

lexical_positions <- c(
  photograph = "upstream",
  subject = "focal",
  english_lexeme = "downstream",
  hungarian_lexeme = "downstream"
)

lexical_fields <- tibble::tribble(
  ~column,                ~subject_column,    ~predicate,    ~object_column,
  "photograph_predicate", "photograph",        NA_character_, "subject",
  "label",                "subject",           "label",       NA_character_,
  "english_predicate",    "subject",           NA_character_, "english_lexeme",
  "english_lemma",        "english_lexeme",    "lemma",       NA_character_,
  "english_language",     "english_lexeme",    "language",    NA_character_,
  "hungarian_predicate",  "subject",           NA_character_, "hungarian_lexeme",
  "hungarian_lemma",      "hungarian_lexeme",  "lemma",       NA_character_,
  "hungarian_language",   "hungarian_lexeme",  "language",    NA_character_
)

lexical_review <- inspect_representation(
  lexical_extended,
  lexical_positions,
  lexical_fields
)


# Comparative examination -------------------------------------------------

experiments <- list(
  farmhouse = farmhouse_review,
  song = song_review,
  cube = cube_review,
  heritage = heritage_review,
  lexical = lexical_review
)

# Examine the original multi-wide representations.

lapply(experiments, function(x) x$data)

# Examine structural column classification.

lapply(experiments, function(x) x$column_roles)

# Examine the reconstructed graph relationships.

lapply(experiments, function(x) x$relationships)

# Compare structural complexity.

experiment_summary <- dplyr::bind_rows(
  lapply(names(experiments), function(name) {
    experiment <- experiments[[name]]
    roles <- experiment$column_roles

    tibble::tibble(
      experiment = name,
      rows = nrow(experiment$data),
      columns = ncol(experiment$data),
      subjects = sum(roles$role == "subject"),
      upstream_subjects = sum(
        roles$role == "subject" &
          roles$position == "upstream",
        na.rm = TRUE
      ),
      focal_subjects = sum(
        roles$role == "subject" &
          roles$position == "focal",
        na.rm = TRUE
      ),
      downstream_subjects = sum(
        roles$role == "subject" &
          roles$position == "downstream",
        na.rm = TRUE
      ),
      connecting_fields = sum(
        roles$role == "link_predicate"
      ),
      projected_relationships = nrow(
        experiment$relationships
      )
    )
  })
)

print(experiment_summary)
