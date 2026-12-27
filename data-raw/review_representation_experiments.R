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

  # Validate the experimental structural description.

  stopifnot(
    "row_id" %in% columns,
    !anyDuplicated(fields$column),
    all(names(subject_positions) %in% columns),
    all(fields$column %in% columns),
    all(fields$subject_column %in% names(subject_positions)),
    all(
      na.omit(fields$object_column) %in%
        names(subject_positions)
    ),
    all(xor(
      is.na(fields$predicate),
      is.na(fields$object_column)
    ))
  )

  # Initial column roles.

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

  # Metadata must describe an existing column.

  stopifnot(
    all(na.omit(describes) %in% columns)
  )

  # Associate each field with its subject.

  subject_column <- fields$subject_column[
    match(base, fields$column)
  ]

  is_subject <- base %in% names(subject_positions)

  subject_column[is_subject] <- base[is_subject]

  # Structural position follows subject association.

  position <- unname(subject_positions[subject_column])

  # Connecting predicates specify a destination subject.

  object_column <- fields$object_column[field_index]

  # Ordinary assertions have a fixed semantic predicate.

  predicate <- fields$predicate[field_index]

  result <- data.frame(
    column = columns,
    role = role,
    position = position,
    describes = describes,
    subject_column = subject_column,
    object_column = object_column,
    predicate = predicate,
    stringsAsFactors = FALSE
  )

  # All assertion-bearing fields require subject association.

  stopifnot(
    !anyNA(
      result$subject_column[
        result$role %in% c("assertion", "link_predicate")
      ]
    )
  )

  return(result)
}


# Experimental projection of connecting relationships ---------------------

project_links <- function(x, column_roles) {
  links <- column_roles[
    column_roles$role == "link_predicate",
  ]

  if (!nrow(links)) {
    return(tibble::tibble(
      row_id = integer(),
      subject = character(),
      predicate = character(),
      value = character()
    ))
  }

  result <- dplyr::bind_rows(
    lapply(seq_len(nrow(x)), function(i) {
      dplyr::bind_rows(
        lapply(seq_len(nrow(links)), function(j) {
          field <- links[j, ]

          tibble::tibble(
            row_id = x$row_id[i],
            subject = as.character(
              x[[field$subject_column]][i]
            ),
            predicate = as.character(
              x[[field$column]][i]
            ),
            value = as.character(
              x[[field$object_column]][i]
            )
          )
        })
      )
    })
  )

  return(result)
}


# Execute and inspect one experiment --------------------------------------

run_experiment <- function(
    name,
    x,
    subject_positions,
    fields,
    expected_relationships
) {
  message("\n========================================")
  message("Experiment: ", name)
  message("========================================")

  message("\nCandidate representation:")
  print(x, n = Inf, width = Inf)

  roles <- classify_betwixt_columns(
    x,
    subject_positions,
    fields
  )

  message("\nColumn classification:")
  print(roles, row.names = FALSE)

  relationships <- project_links(x, roles)

  message("\nProjected relationships:")
  print(relationships, n = Inf, width = Inf)

  stopifnot(
    nrow(relationships) == expected_relationships
  )

  message(
    "\nVerification passed: ",
    expected_relationships,
    " projected relationships."
  )

  return(list(
    name = name,
    data = x,
    column_roles = roles,
    relationships = relationships
  ))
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

farmhouse_review <- run_experiment(
  name = "Photographic and architectural decomposition",
  x = farmhouse_extended,
  subject_positions = farmhouse_positions,
  fields = farmhouse_fields,
  expected_relationships = 4L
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

song_review <- run_experiment(
  name = "Musical and temporal decomposition",
  x = song_extended,
  subject_positions = song_positions,
  fields = song_fields,
  expected_relationships = 4L
)


# Experiment 3: Statistical slicing ---------------------------------------
#
# A dataset contains a slice.
# The slice fixes certain dimensions and groups individual observations.
# Each observation also identifies its dataset.
#
# Source: W3C RDF Data Cube Vocabulary, Appendix C.
#
# https://www.w3.org/TR/vocab-data-cube/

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

cube_review <- run_experiment(
  name = "Statistical slicing",
  x = cube_extended,
  subject_positions = cube_positions,
  fields = cube_fields,
  expected_relationships = 3L * nrow(cube_extended)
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

heritage_review <- run_experiment(
  name = "Cross-institutional heritage federation",
  x = heritage_extended,
  subject_positions = heritage_positions,
  fields = heritage_fields,
  expected_relationships = 3L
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

lexical_review <- run_experiment(
  name = "Multilingual lexical extension",
  x = lexical_extended,
  subject_positions = lexical_positions,
  fields = lexical_fields,
  expected_relationships = 3L
)


# Experiment 6: Temporal succession ---------------------------------------
#
# Two hypothetical heritage acts have successive periods of applicability.
#
# Act 2001-01: in force from 2002 through 2009.
# Act 2008-2:  in force from 2010, with no specified end.
#
# Chronological succession does not itself establish legal repeal,
# amendment or supersession.

temporal_extended <- tibble::tibble(
  row_id = 1L,
  subject = "urn:heritage:act:2001-01",
  label = "2001-01 Act on Heritage",
  instance_of = "legislative act",
  in_force_from = 2002L,
  in_force_until = 2009L,
  legal_status = "no longer in force",
  succession_predicate = "followed_in_force_by",
  successor = "urn:heritage:act:2008-2",
  successor_label = "2008-2 Act on Heritage",
  successor_type = "legislative act",
  successor_in_force_from = 2010L,
  successor_in_force_until = NA_integer_,
  successor_legal_status = "in force",
  succession_predicate_range = paste(
    "followed_in_force_by",
    "superseded_by",
    "amended_by",
    "<unknown>",
    "<other>",
    sep = " | "
  )
)

temporal_positions <- c(
  subject = "focal",
  successor = "downstream"
)

temporal_fields <- tibble::tribble(
  ~column,                    ~subject_column, ~predicate,       ~object_column,
  "label",                    "subject",       "label",          NA_character_,
  "instance_of",              "subject",       "instance_of",    NA_character_,
  "in_force_from",            "subject",       "in_force_from",   NA_character_,
  "in_force_until",           "subject",       "in_force_until",  NA_character_,
  "legal_status",             "subject",       "legal_status",    NA_character_,
  "succession_predicate",     "subject",       NA_character_,    "successor",
  "successor_label",          "successor",     "label",           NA_character_,
  "successor_type",           "successor",     "instance_of",     NA_character_,
  "successor_in_force_from",  "successor",     "in_force_from",   NA_character_,
  "successor_in_force_until", "successor",     "in_force_until",  NA_character_,
  "successor_legal_status",   "successor",     "legal_status",    NA_character_
)

temporal_review <- run_experiment(
  name = "Temporal succession",
  x = temporal_extended,
  subject_positions = temporal_positions,
  fields = temporal_fields,
  expected_relationships = 1L
)


# Verify individual experiments -------------------------------------------

expected_farmhouse_links <- tibble::tribble(
  ~subject,                   ~predicate,  ~value,
  "urn:delini:photo:P7101565", "depicts",    "fuds:Q7328",
  "urn:delini:photo:P7101565", "has_detail", "urn:delini:detail:door",
  "fuds:Q7328",               "has_part",   "urn:delini:house:door",
  "urn:delini:detail:door",    "depicts",    "urn:delini:house:door"
)

stopifnot(
  dplyr::setequal(
    dplyr::select(
      farmhouse_review$relationships,
      -row_id
    ),
    expected_farmhouse_links
  )
)

message("\nFarmhouse graph reconstruction verified.")


# Comparative examination -------------------------------------------------

experiments <- list(
  farmhouse = farmhouse_review,
  song = song_review,
  cube = cube_review,
  heritage = heritage_review,
  lexical = lexical_review,
  temporal = temporal_review
)

# Verify that every experiment has the expected return structure.

for (experiment_name in names(experiments)) {
  result <- experiments[[experiment_name]]

  stopifnot(
    is.list(result),
    is.data.frame(result$data),
    is.data.frame(result$column_roles),
    is.data.frame(result$relationships)
  )
}


# Summarise the experiments -----------------------------------------------

summarise_experiment <- function(result, name) {
  stopifnot(is.list(result))

  roles <- result$column_roles

  tibble::tibble(
    experiment = name,
    rows = nrow(result$data),
    columns = ncol(result$data),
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
    projected_relationships = nrow(result$relationships)
  )
}

summary_rows <- vector(
  mode = "list",
  length = length(experiments)
)

for (i in seq_along(experiments)) {
  summary_rows[[i]] <- summarise_experiment(
    result = experiments[[i]],
    name = names(experiments)[i]
  )
}

experiment_summary <- dplyr::bind_rows(summary_rows)

message("\n========================================")
message("Comparative experiment summary")
message("========================================\n")

print(experiment_summary, n = Inf, width = Inf)

message("\nAll representation experiments completed.")

print(experiment_summary)

# Experiment 7: Representation independence -------------------------------

project_assertions <- function(x, column_roles) {
  fields <- column_roles[
    column_roles$role %in% c(
      "assertion",
      "link_predicate"
    ),
  ]

  dplyr::bind_rows(
    lapply(seq_len(nrow(x)), function(i) {
      dplyr::bind_rows(
        lapply(seq_len(nrow(fields)), function(j) {
          field <- fields[j, ]

          is_link <- field$role == "link_predicate"

          predicate <- if (is_link) {
            x[[field$column]][i]
          } else {
            field$predicate
          }

          value <- if (is_link) {
            x[[field$object_column]][i]
          } else {
            x[[field$column]][i]
          }

          tibble::tibble(
            row_id = x$row_id[i],
            assertion_column = field$column,
            subject = x[[field$subject_column]][i],
            predicate = predicate,
            value = list(value)
          )
        })
      )
    })
  )
}


# Compare the original and reordered representations.

original <- project_assertions(
  farmhouse_extended,
  farmhouse_review$column_roles
)

reordered <- farmhouse_extended[
  rev(names(farmhouse_extended))
]

reordered_roles <- classify_betwixt_columns(
  reordered,
  farmhouse_positions,
  farmhouse_fields
)

reconstructed <- project_assertions(
  reordered,
  reordered_roles
)

normalise_order <- function(x) {
  dplyr::arrange(x, row_id, assertion_column)
}

stopifnot(
  identical(
    normalise_order(original),
    normalise_order(reconstructed)
  )
)

print(original, n = Inf, width = Inf)

message("Representation independence verified.")

# H5: Structural representation independence
#
# Theoretical foundations:
# - Betwixt: relational projections as semantic coordinate systems.
# - Review Algebra: independently identifiable assertion occurrences.
# - Semantic Knowledge Production: separation of structural
#   commitments from descriptive knowledge.
#
# Experiment:
# Reorder the columns of a multi-wide representation and reconstruct
# its candidate assertion occurrences using the same structural profile.
#
# Acceptance criterion:
# The reconstructed subjects, predicates, typed values and occurrence
# coordinates remain identical after normalising presentation order.
#
# Result:
# Verified for the farmhouse fixture.
#
# Limitation:
# This does not yet establish persistent assertion identity,
# reversible projection or lossless information-package exchange.
