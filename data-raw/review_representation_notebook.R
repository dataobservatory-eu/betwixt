# Betwixt representation experiments: computational notebook
# ==========================================================
#
# Human-centric meta-competencies
# ------------------------------
# Open, decentralised human-agent knowledge production must support:
# - printability: stable, human-readable manifestation;
# - recordability, referentiality and attributability: identifiable claims,
#   occurrences, sources, contributions and agents;
# - reviewability, contestability, testability and conformability: independent
#   scrutiny, peer review, unit tests and agreed acceptance criteria;
# - auditability, preservability and exchangeability: accountable records,
#   archiving and open protocols independent of the originating software.
#
# Epistemic validity (justified true belief), governance validity (justified
# true control) and economic recognition are distinct. Document background
# and foreground knowledge to enable assessment of novelty, responsibility
# and intellectual capital accumulation; documentation alone establishes
# neither legal protection nor economic value.
#

# Normalise for semantic integrity and preservation; project for human
# comprehension and review.
#
# The Data Cube vocabulary provides an especially valuable precedent.
# Its data structure description and statistical content are distinguishable
# information objects, but the interpretation of the content depends on their
# association. Separability of representation does not imply independence of
# meaning.
#
# Betwixt could build on this principle while generalising beyond statistical
# observations to heterogeneous semantic assertions.
# Much like Tidy Data, its eventual contribution could be a relatively small
# set of intelligible conventions grounded in considerably deeper theory.


# Research scope
# --------------
# This notebook investigates the semantics of knowledge represented in a
# candidate dataset, before review-state transitions are introduced.
# We distinguish three connected layers of the research programme:
#
# 1. Data structure semantics: how identifiable subjects, assertions,
#    relationships, values, evidence and context are represented and exchanged.
# 2. State transition semantics: how candidate, reviewed and subsequent states
#    are related by identifiable review activities (reserved for later work).
# 3. Subject matter competencies: what a reviewer or machine must understand
#    to judge the claims, independently of the validity of their representation.
#
# Theoretical connections (Eviota/papers)
# ---------------------------------------
# Semantic Knowledge Production (2026-12-22): structural commitments,
# descriptive knowledge, evidentiary relationships and human judgement.
# Review Algebra (2026-12-12): assertion occurrences, review operations and
# the preservation of their identities across representations and states.
# Betwixt (2026-12-22): long, wide and multi-subject relational projections;
# ontological degrees of freedom and structural profiles.
# Betwixt Retold (2026-12-23): multimodal and cross-institutional heritage
# description, including the distinction between carriers and subject matter.
# Bounded Federation: exchange of identifiable knowledge across systems.
# December 2026 reader: background on information packages and interoperability.
#
# Current hypotheses
# ------------------
# H1 Common structure: heterogeneous subject matter can be expressed using
#    one column-role and relationship-projection mechanism (experiments 1-6).
# H2 Structural freedom: a profile can describe several identifiable subjects
#    and their relationships without prescribing their subject-matter ontology
#    (experiments 1-6). Upstream/focal/downstream are relative to the review
#    focus, not the direction of every predicate or a judgement of evidence.
# H3 Granularity: the same mechanism accommodates component, segment, slice,
#    cross-institutional, lexical and temporal relationships (experiments 1-6).
# H4 Graph reconstruction: a profile determines the connecting assertions
#    represented in a table (exact comparison for experiment 1; counts for
#    the other fixtures are descriptive, not independent graph validation).
# H5 Representation independence: reordering columns preserves the projected
#    candidate occurrences, including R value types (experiment 7).
#
# H1-H3 are examined through contrasting fixtures, not proved by their
# successful execution. H4-H5 have explicit, narrower acceptance tests.
#
# Planned operational hypotheses (not executed in this notebook)
# -------------------------------------------------------------
# H6 Semantic preservation: independently specify each fixture's expected
#    subjects, predicate identities, typed/language-tagged values, occurrence
#    identities, relationship endpoints, contextual fields and provenance.
#    Verify projection and round-trip reconstruction against these expectations;
#    distinguish missing values, repeated claims and distinct occurrences.
#    This extends H4-H5 beyond one fixture and mere column permutation.
#
# H7 Information-package exchange: can a candidate review package function
#    as a dissemination information package (DIP) for the sender and a
#    submission information package (SIP) for the receiving archive?
#    Specify the sender/receiver roles and an agreed OAIS application profile.
#    Test package identity, content and representation information, applicable
#    preservation description information, manifest completeness, reference
#    resolution, fixity and receiver ingest requirements. A successful test
#    establishes fitness for that profile, not universal OAIS conformity.
#    Compare GSIM/DDI information objects and SDMX, WARC 1.1 and Frictionless
#    exchange/container mechanisms without treating them as interchangeable.
#
# H8 Nanopublication exchange: serialise candidate claims and their provenance
#    through a head, assertion, provenance and publication-information graph.
#    Define whether the assertion graph describes a proposed claim or asserts
#    it as accepted knowledge; candidate status must not silently become truth.
#    Use the provenance table to associate assertion occurrences, sources,
#    agents and activities; distinguish claim provenance from publication info.
#    Check graph/reference consistency and independently parse the serialisation
#    back against the expected semantic objects. No signature is required for
#    this experimental profile. An OAIS package and a nanopublication need not
#    have the same boundaries: the latter may be one object within the former.
#
# H9 Review-state semantics (later): test successive candidate/reviewed states,
#    preservation of prior claims, reviewer activities and explicit decisions.
#    Separate lifecycle events from dates occurring in subject-matter claims.
#
# H10 Subject matter competencies (later): identify domain-specific questions,
#     compare human or machine judgements with independently assessed examples,
#     and test disagreement. Structural validity cannot demonstrate competence.
#
# Additional current hypotheses (experiments 8-9)
# -----------------------------------------------
# H11 Occurrence accountability: repeated semantic statements can be
#     consolidated logically without losing their distinct source coordinates.
#     Test the statistical slice against its independently specified counts
#     and repeated dataset-to-slice edge. Local coordinates are not yet PIDs.
# H12 Independent structural manifestation: a column profile is a separate,
#     human-readable, machine-reusable representation of structural knowledge.
#     Export and reimport it as CSV, then compare the profile and all projected
#     candidate occurrences for every fixture. Human printability is supported
#     by the text manifestation; comprehension and archival fitness are untested.
#
# Execution: source this file from the Betwixt development environment.
# Existing fixtures and their exploratory checks are retained from commit
# cbb1377e746017c4008c2d0910af112b5a99966b.

devtools::load_all()

# Experimental column classification -------------------------------------
# A structural profile establishes roles and endpoints; column names and
# position alone do not determine the subject-matter meaning of an assertion.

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
# Extract linking predicates and their subjects/objects without imposing
# a fixed ontology of links.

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
# H1-H4: two parallel decompositions and depiction across their levels.
# Distinguish the information carrier and its region from physical objects.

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
# H1-H3: test whether the same relational mechanism applies to temporal
# media segments and parts of a musical work, rather than image regions.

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
# H1-H3: test statistical slicing and shared subjects across several rows;
# distinguish a slice of a dataset from a part of a physical artefact.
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
# H1-H3: independently managed archival, bibliographic and museum objects
# can be related to a common focal subject without merging their identities.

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
# H1-H3: lexical designations can themselves be reviewable subjects.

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
# H1-H3: subject-matter temporal relations are distinct from the temporal
# sequence of reviews (H9).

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
# H4: test an independently specified set of four connecting triples.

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


# Experiment 7: Representation independence -------------------------------
# H5: compare the candidate occurrences after reversing column order.
# row_id and assertion_column act as local occurrence coordinates here.
# This does not yet test persistent identity, reversibility or package exchange.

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


# Experiment 8: Occurrences and distinct statements -----------------------
# H11: recordability, referentiality and auditability.
# The same dataset-to-slice edge occurs in four source rows. Its logical
# consolidation must not remove the four locally identifiable occurrences.
# Distinct source positions are not proof of distinct evidence or authorship.

message("\nExperiment 8: Occurrences and distinct statements")

cube_occurrences <- project_assertions(
  cube_review$data,
  cube_review$column_roles
)

link_fields <- cube_review$column_roles$column[
  cube_review$column_roles$role == "link_predicate"
]

cube_links <- cube_occurrences |>
  dplyr::filter(assertion_column %in% link_fields) |>
  dplyr::mutate(
    value = vapply(value, as.character, character(1))
  )

# Preserve occurrence coordinates in the grouped statement representation.
cube_statements <- cube_links |>
  dplyr::group_by(subject, predicate, value) |>
  dplyr::summarise(
    occurrences = dplyr::n(),
    coordinates = list(
      tibble::tibble(
        row_id = row_id,
        assertion_column = assertion_column
      )
    ),
    .groups = "drop"
  )

repeated_edge <- cube_statements |>
  dplyr::filter(
    subject == "eg:dataset-le3",
    predicate == "qb:slice",
    value == "eg:slice1"
  )

stopifnot(
  nrow(cube_links) == 12L,
  nrow(cube_statements) == 9L,
  sum(cube_statements$occurrences) == 12L,
  nrow(repeated_edge) == 1L,
  repeated_edge$occurrences == 4L,
  identical(sort(repeated_edge$coordinates[[1L]]$row_id), 1:4),
  all(repeated_edge$coordinates[[1L]]$assertion_column == "dataset_predicate")
)

# Expand the grouped statements and verify recovery of all source positions.
recovered_links <- dplyr::bind_rows(
  lapply(seq_len(nrow(cube_statements)), function(i) {
    coordinates <- cube_statements$coordinates[[i]]
    tibble::tibble(
      row_id = coordinates$row_id,
      assertion_column = coordinates$assertion_column,
      subject = cube_statements$subject[i],
      predicate = cube_statements$predicate[i],
      value = cube_statements$value[i]
    )
  })
)

stopifnot(
  identical(
    normalise_order(cube_links),
    normalise_order(recovered_links)
  )
)

print(cube_statements, n = Inf, width = Inf)
print(repeated_edge$coordinates[[1L]])
message("Occurrence accountability verified for the statistical slice.")


# Experiment 9: Independent manifestation of the structural profile -------
# H12: printability, reviewability and exchangeability.
# The profile is not the candidate dataset. It explicitly describes the
# roles, predicate mappings, subject associations and link endpoints.
# Test whether it can be exchanged as readable text without the original
# classification function, and still drive the same assertion projection.

message("\nExperiment 9: Independent structural manifestation")

manifest_profile <- function(profile) {
  path <- tempfile(fileext = ".csv")
  on.exit(unlink(path), add = TRUE)

  # An explicit missing-value marker avoids confusing missing and empty cells.
  # Reject a collision rather than silently changing the meaning of a field.
  missing_marker <- "__BETWIXT_MISSING__"
  stopifnot(
    !any(unlist(profile, use.names = FALSE) == missing_marker, na.rm = TRUE)
  )

  utils::write.csv(
    profile,
    file = path,
    row.names = FALSE,
    na = missing_marker,
    fileEncoding = "UTF-8"
  )

  list(
    text = readLines(path, encoding = "UTF-8"),
    profile = utils::read.csv(
      path,
      colClasses = "character",
      na.strings = missing_marker,
      check.names = FALSE,
      fileEncoding = "UTF-8",
      stringsAsFactors = FALSE
    )
  )
}

profile_manifestations <- lapply(experiments, function(result) {
  manifested <- manifest_profile(result$column_roles)

  stopifnot(
    identical(result$column_roles, manifested$profile),
    identical(
      normalise_order(
        project_assertions(result$data, result$column_roles)
      ),
      normalise_order(
        project_assertions(result$data, manifested$profile)
      )
    )
  )

  manifested
})

message("Farmhouse structural profile (independent CSV manifestation):")
cat(paste(profile_manifestations$farmhouse$text, collapse = "\n"), "\n")
message(
  "Structural manifestation verified for ",
  length(profile_manifestations), " fixtures."
)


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

