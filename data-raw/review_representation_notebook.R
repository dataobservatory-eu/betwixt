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

# Project selectively for computation; return computational results as
# reviewable, attributable candidate knowledge.

# Research methodology
# --------------------
# A Lakatos-inspired research programme, informed by eXtreme Design
# and competency-question-based methodologies.
#
# Interactive hypothesis testing connects theoretical commitments,
# expected competencies, computational experiments and counterexamples.
# Results corroborate, challenge or defer hypotheses while refining
# both the implementation and our understanding of the competencies
# that the system should support.
#
# The notebook documents the evolution of the research programme,
# providing reproducible evidence for software development,
# scientific publication and the assessment of methodological
# and technological innovation.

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
#    represented in a table (initial exact comparison for experiment 1;
#    experiment 13 extends independent validation to all six fixtures).
# H5 Representation independence: reordering columns preserves the projected
#    candidate occurrences, including R value types (experiment 7).
#
# H1-H3 are examined through contrasting fixtures, not proved by their
# successful execution. H4-H5 have explicit, narrower acceptance tests.
#
# Operational hypotheses (H6 partially tested below; H7-H10 deferred)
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
# Relational and computational extensions (experiments 10-12)
# ----------------------------------------------------------
# H13 Lossless relational decomposition: separate a review projection into
#     entities, subject slots, distinct candidate statements, occurrences,
#     structural descriptions and ancillary cells; reconstruct all six
#     original typed tables, including missing values, ranges and context.
#     Reject a missing occurrence. No claim of general 3NF is made.
# H14 Functional dependencies: an explicit, scoped structural profile can
#     detect conflicting fixed dimensions and single-valued measurements
#     without overwriting competing claims or outlawing multi-valued relations.
#     Test valid repetitions, contradictory values and incomplete information.
# H15 Purpose-specific computational projection (weak form): encode selected
#     binary relations as labelled adjacency matrices and compose them to
#     propose a withheld link, with a score and traceable input occurrences.
#     This is a declared, defeasible rule, not learned link prediction.
#     Strong form (deferred): learn or estimate predictions using separate
#     training and evaluation data and independently assess their usefulness.
#
# Evidence extensions (experiments 13-15)
# ---------------------------------------
# H4: verify the exact row-addressed relationship multiset for all six
#     fixtures against independently written expectations. Challenge it with
#     reversed, misassociated, missing, unexpected and duplicate edges.
# H6: add a qualified term profile and occurrence provenance; test distinct
#     IRI/literal terms, datatypes, language tags and explicit missing states
#     through decomposition and reconstruction. Challenge earlier unqualified
#     statement identity. This is a local term model, not an RDF serializer.
# H15: challenge the declared numerical heuristic with independently stipulated
#     positive and negative scenarios, including missing supporting evidence.
#     Report fixture-specific precision and recall, not population estimates.
#     Learning a model and independent external validation remain deferred.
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


# Experiment 10: Lossless relational decomposition ------------------------
# H13: preserve content independently of its human-oriented projection.
# This is a finite-fixture reconstruction test, not a proof of 3NF or of a
# universal relational normal form. Typed missing cells are candidate slots,
# not asserted facts. Temporary integer keys are package-local, not PIDs.

message("\nExperiment 10: Lossless relational decomposition")

decompose_candidate <- function(x, profile) {
  stopifnot(
    identical(names(x), profile$column),
    !anyNA(x$row_id),
    !anyDuplicated(x$row_id),
    all(vapply(x, is.atomic, logical(1)))
  )

  cells <- function(columns) {
    dplyr::bind_rows(lapply(columns, function(column) {
      values <- as.list(x[[column]])

      tibble::tibble(
        row_id = x$row_id,
        column = column,
        value = values
      )
    }))
  }

  subjects <- cells(profile$column[profile$role == "subject"])
  entity_values <- vapply(subjects$value, as.character, character(1))
  stopifnot(!anyNA(entity_values), all(nzchar(entity_values)))
  entities <- tibble::tibble(
    entity_id = seq_along(unique(entity_values)),
    identifier = unique(entity_values)
  )

  subject_slots <- tibble::tibble(
    row_id = subjects$row_id,
    column = subjects$column,
    entity_id = match(entity_values, entities$identifier)
  )

  assertions <- project_assertions(x, profile)
  kinds <- ifelse(
    profile$role[match(assertions$assertion_column, profile$column)] ==
      "link_predicate",
    "reference", "literal"
  )

  # Keep the object kind and R value type in statement equality. A reference
  # and an equal-looking literal must not be collapsed into one statement.
  # Use an explicit equality comparison for these small experimental fixtures.
  unique_indices <- integer()
  statement_ids <- integer(nrow(assertions))
  for (i in seq_len(nrow(assertions))) {
    matches <- vapply(unique_indices, function(j) {
      identical(assertions$subject[i], assertions$subject[j]) &&
        identical(assertions$predicate[i], assertions$predicate[j]) &&
        identical(kinds[i], kinds[j]) &&
        identical(assertions$value[[i]], assertions$value[[j]])
    }, logical(1))

    if (!any(matches)) {
      unique_indices <- c(unique_indices, i)
      statement_ids[i] <- length(unique_indices)
    } else {
      statement_ids[i] <- which(matches)[1L]
    }
  }

  statements <- tibble::tibble(
    statement_id = seq_along(unique_indices),
    subject_id = match(assertions$subject[unique_indices], entities$identifier),
    predicate = assertions$predicate[unique_indices],
    object_kind = kinds[unique_indices],
    value = assertions$value[unique_indices]
  )

  occurrences <- tibble::tibble(
    row_id = assertions$row_id,
    column = assertions$assertion_column,
    statement_id = statement_ids
  )

  ancillary_columns <- profile$column[
    !profile$role %in% c("subject", "assertion", "link_predicate") &
      profile$column != "row_id"
  ]

  list(
    # Prototypes preserve column types and order but contain no observations.
    schema = lapply(x, function(v) v[0L]),
    row_order = x$row_id,
    profile = profile,
    entities = entities,
    subject_slots = subject_slots,
    statements = statements,
    occurrences = occurrences,
    ancillary = if (length(ancillary_columns)) {
      cells(ancillary_columns)
    } else {
      tibble::tibble(
        row_id = x$row_id[0L], column = character(), value = list()
      )
    }
  )
}

recompose_candidate <- function(parts) {
  profile <- parts$profile
  keys <- parts$row_order
  columns <- names(parts$schema)
  stopifnot(
    identical(profile$column, columns),
    !anyNA(keys), !anyDuplicated(keys),
    !anyNA(parts$entities$entity_id),
    !anyDuplicated(parts$entities$entity_id),
    !anyDuplicated(parts$entities$identifier),
    !anyNA(parts$statements$statement_id),
    !anyDuplicated(parts$statements$statement_id)
  )

  out <- tibble::as_tibble(lapply(parts$schema, function(proto) {
    proto[rep(NA_integer_, length(keys))]
  }))
  filled <- matrix(FALSE, nrow = length(keys), ncol = length(columns))

  # A cell is recoverable exactly once, including a typed NA. Missing cells
  # cannot be mistaken for recovered cells with a missing candidate value.
  put_cell <- function(row_id, column, value) {
    i <- match(row_id, keys)
    j <- match(column, columns)
    stopifnot(
      !is.na(i), !is.na(j), !filled[i, j],
      length(value) == 1L,
      identical(value[0L], parts$schema[[column]])
    )
    out[[column]][i] <<- value
    filled[i, j] <<- TRUE
  }

  entity <- function(id) {
    i <- match(id, parts$entities$entity_id)
    stopifnot(!is.na(i))
    parts$entities$identifier[i]
  }

  for (i in seq_along(keys)) {
    put_cell(keys[i], "row_id", keys[i])
  }

  for (i in seq_len(nrow(parts$subject_slots))) {
    slot <- parts$subject_slots[i, ]
    stopifnot(
      identical(profile$role[match(slot$column, columns)], "subject")
    )
    put_cell(slot$row_id, slot$column, entity(slot$entity_id))
  }

  for (i in seq_len(nrow(parts$occurrences))) {
    occurrence <- parts$occurrences[i, ]
    field <- profile[match(occurrence$column, columns), ]
    j <- match(occurrence$statement_id, parts$statements$statement_id)
    k <- match(occurrence$row_id, keys)
    stopifnot(
      !is.na(j), !is.na(k),
      field$role %in% c("assertion", "link_predicate")
    )
    statement <- parts$statements[j, ]

    subject_index <- match(field$subject_column, columns)
    stopifnot(
      filled[k, subject_index],
      identical(out[[field$subject_column]][k], entity(statement$subject_id))
    )

    if (field$role == "link_predicate") {
      object_index <- match(field$object_column, columns)
      stopifnot(
        identical(statement$object_kind, "reference"),
        filled[k, object_index],
        identical(out[[field$object_column]][k], statement$value[[1L]])
      )
      put_cell(occurrence$row_id, occurrence$column, statement$predicate)
    } else {
      stopifnot(
        identical(statement$object_kind, "literal"),
        identical(statement$predicate, field$predicate)
      )
      put_cell(occurrence$row_id, occurrence$column, statement$value[[1L]])
    }
  }

  for (i in seq_len(nrow(parts$ancillary))) {
    cell <- parts$ancillary[i, ]
    stopifnot(
      !profile$role[match(cell$column, columns)] %in%
        c("subject", "assertion", "link_predicate")
    )
    put_cell(cell$row_id, cell$column, cell$value[[1L]])
  }

  stopifnot(all(filled))
  out
}

relational_parts <- lapply(experiments, function(result) {
  parts <- decompose_candidate(result$data, result$column_roles)
  stopifnot(identical(result$data, recompose_candidate(parts)))
  parts
})

# Negative control: removing one occurrence must make reconstruction fail.
# The intact typed NA for door_material cannot conceal that omission.
incomplete_parts <- relational_parts$farmhouse
incomplete_parts$occurrences <- incomplete_parts$occurrences[
  incomplete_parts$occurrences$column != "door_material", ,
  drop = FALSE
]
incomplete_rejected <- tryCatch(
  { recompose_candidate(incomplete_parts); FALSE },
  error = function(e) TRUE
)
stopifnot(incomplete_rejected)

relational_summary <- dplyr::bind_rows(lapply(names(relational_parts), function(id) {
  p <- relational_parts[[id]]
  tibble::tibble(
    experiment = id,
    entities = nrow(p$entities),
    subject_slots = nrow(p$subject_slots),
    distinct_candidate_statements = nrow(p$statements),
    occurrences = nrow(p$occurrences),
    ancillary_cells = nrow(p$ancillary)
  )
}))

print(relational_summary, n = Inf, width = Inf)
message("All six fixture tables reconstructed exactly; missing occurrence rejected.")


# Experiment 11: Functional dependencies and semantic integrity -----------
# H14: constraints are commitments of a particular structural model, not
# global restrictions on predicates. Here both determinants are scoped to
# the dataset's candidate table. The DSD fixes sex and period for this slice.
# The observation-measure dependency is an explicit single-value assumption
# for this fixture, not a universal rule for competing statistical claims.

message("\nExperiment 11: Functional dependencies and semantic integrity")

cube_dependencies <- list(
  slice_sex = list(key = c("dataset", "subject"), dependent = "sex"),
  slice_period = list(key = c("dataset", "subject"), dependent = "period"),
  observation_area = list(key = c("dataset", "observation"), dependent = "area"),
  observation_measure = list(
    key = c("dataset", "observation"), dependent = "life_expectancy"
  )
)

check_dependency <- function(x, key, dependent) {
  stopifnot(
    all(c(key, dependent, "row_id") %in% names(x)),
    !anyNA(x[key])
  )

  x |>
    dplyr::group_by(dplyr::across(dplyr::all_of(key))) |>
    dplyr::summarise(
      coordinates = list(row_id),
      observed_values = list(unique(.data[[dependent]])),
      known_distinct = dplyr::n_distinct(.data[[dependent]], na.rm = TRUE),
      missing_count = sum(is.na(.data[[dependent]])),
      .groups = "drop"
    ) |>
    dplyr::mutate(
      status = dplyr::case_when(
        known_distinct > 1L ~ "conflict",
        missing_count > 0L ~ "incomplete",
        TRUE ~ "consistent"
      )
    )
}

check_cube <- function(x) {
  lapply(cube_dependencies, function(rule) {
    check_dependency(x, rule$key, rule$dependent)
  })
}

all_consistent <- function(reports) {
  all(vapply(reports, function(x) all(x$status == "consistent"), logical(1)))
}

cube_baseline <- check_cube(cube_extended)
stopifnot(all_consistent(cube_baseline))

# Valid repetition: another occurrence of the first observation with the
# same values is not an FD violation.
repeated_cube <- dplyr::bind_rows(cube_extended, cube_extended[1L, ])
repeated_cube$row_id[nrow(repeated_cube)] <- max(cube_extended$row_id) + 1L
stopifnot(all_consistent(check_cube(repeated_cube)))

# Counterexample 1: the same slice cannot have two fixed sex values.
conflicting_slice <- cube_extended
conflicting_slice$sex[2L] <- "Female"
slice_report <- check_cube(conflicting_slice)
stopifnot(
  sum(slice_report$slice_sex$status == "conflict") == 1L,
  all(slice_report$slice_period$status == "consistent"),
  length(slice_report$slice_sex$coordinates[[1L]]) == nrow(cube_extended)
)

# Counterexample 2: one observation now has competing candidate measurements.
conflicting_measure <- repeated_cube
conflicting_measure$life_expectancy[nrow(conflicting_measure)] <-
  conflicting_measure$life_expectancy[1L] + 1
measure_report <- check_cube(conflicting_measure)
stopifnot(
  sum(measure_report$observation_measure$status == "conflict") == 1L,
  all(measure_report$slice_sex$status == "consistent")
)

# Incomplete knowledge is not a contradictory value.
incomplete_cube <- cube_extended
incomplete_cube$sex[2L] <- NA_character_
incomplete_report <- check_cube(incomplete_cube)
stopifnot(
  identical(incomplete_report$slice_sex$status, "incomplete"),
  !any(incomplete_report$slice_sex$status == "conflict")
)

# A valid multivalued relationship must not be forced into the generic
# subject + predicate -> value dependency. The lexical example has two
# different candidate designations; neither overwrites the other.
designations <- lexical_review$relationships |>
  dplyr::filter(predicate == "has_candidate_designation")
stopifnot(
  nrow(designations) == 2L,
  dplyr::n_distinct(designations$subject) == 1L,
  dplyr::n_distinct(designations$value) == 2L
)

message("Conflicting slice dimensions:")
print(slice_report$slice_sex, n = Inf, width = Inf)
message("Competing observation measurements:")
print(
  dplyr::filter(measure_report$observation_measure, status == "conflict"),
  n = Inf, width = Inf
)
message("Incomplete dimension:")
print(incomplete_report$slice_sex, n = Inf, width = Inf)
message("Scoped dependencies verified; valid repetitions and multivalued links retained.")


# Experiment 12: Purpose-specific numerical projection --------------------
# H15 (weak): selective encoding, like dummy variables, serves an operation
# rather than replacing semantic knowledge. For two parallel decompositions,
# define a binary adjacency matrix D for depiction/performance and H for
# carrier containment. t(D) %*% H %*% D counts supporting carrier paths.
# This is a hand-specified heuristic, not logical entailment or a fitted
# model. A zero score means no support by this rule, not a false assertion.
# Withhold the target link; only its independently specified identity is
# used to assess the output, not to construct the input matrices.

message("\nExperiment 12: Purpose-specific numerical projection")

numerical_candidates <- function(result, case_id, mapping, omit_support = FALSE) {
  profile <- result$column_roles
  links <- project_assertions(result$data, profile) |>
    dplyr::filter(
      assertion_column %in% profile$column[profile$role == "link_predicate"]
    ) |>
    dplyr::mutate(value = vapply(value, as.character, character(1)))

  # Exclude every occurrence of the target predicate from the numerical input.
  # The output predicate is a rule parameter, not inferred from the holdout.
  input <- links[links$predicate %in% c(mapping$D, mapping$H), ]
  if (omit_support) {
    input <- input[input$predicate != mapping$H, ]
  }
  stopifnot(!any(input$predicate == mapping$target))

  nodes <- sort(unique(c(input$subject, input$value)))
  adjacency <- function(predicate) {
    m <- matrix(0, length(nodes), length(nodes), dimnames = list(nodes, nodes))
    edges <- input[input$predicate == predicate, ]
    if (nrow(edges)) {
      m[cbind(match(edges$subject, nodes), match(edges$value, nodes))] <- 1
    }
    m
  }

  D <- adjacency(mapping$D)
  H <- adjacency(mapping$H)
  scores <- t(D) %*% H %*% D
  positive <- which(scores > 0, arr.ind = TRUE)

  candidates <- tibble::tibble(
    candidate_id = if (nrow(positive)) {
      paste0(case_id, ":", seq_len(nrow(positive)))
    } else character(),
    subject = nodes[positive[, 1L]],
    predicate = rep(mapping$target, nrow(positive)),
    value = nodes[positive[, 2L]],
    score = as.numeric(scores[positive]),
    status = rep("candidate", nrow(positive))
  )

  # Trace each positive candidate back to the three supporting input edges.
  # Keep every matching occurrence even when the binary matrix collapses it.
  provenance <- dplyr::bind_rows(lapply(seq_len(nrow(candidates)), function(i) {
    candidate <- candidates[i, ]
    carrier_paths <- which(
      H > 0 & outer(D[, candidate$subject], D[, candidate$value]) > 0,
      arr.ind = TRUE
    )

    dplyr::bind_rows(lapply(seq_len(nrow(carrier_paths)), function(j) {
      a <- nodes[carrier_paths[j, 1L]]
      b <- nodes[carrier_paths[j, 2L]]
      support <- input[
        (input$subject == a & input$predicate == mapping$D &
           input$value == candidate$subject) |
          (input$subject == a & input$predicate == mapping$H &
             input$value == b) |
          (input$subject == b & input$predicate == mapping$D &
             input$value == candidate$value), ]
      tibble::add_column(
        support,
        candidate_id = candidate$candidate_id,
        source_fixture = case_id,
        path_id = j,
        rule = "t(D) %*% H %*% D",
        .before = 1L
      )
    }))
  }))

  list(candidates = candidates, provenance = provenance, scores = scores)
}

farmhouse_mapping <- list(D = "depicts", H = "has_detail", target = "has_part")
song_mapping <- list(
  D = "records_performance_of", H = "has_segment", target = "has_part"
)

farmhouse_prediction <- numerical_candidates(
  farmhouse_review, "farmhouse", farmhouse_mapping
)
song_prediction <- numerical_candidates(song_review, "song", song_mapping)

# Compare to an independently specified withheld edge for each fixture.
stopifnot(
  nrow(farmhouse_prediction$candidates) == 1L,
  identical(farmhouse_prediction$candidates$subject, "fuds:Q7328"),
  identical(farmhouse_prediction$candidates$value, "urn:delini:house:door"),
  nrow(song_prediction$candidates) == 1L,
  identical(song_prediction$candidates$subject, "urn:tilipi:song"),
  identical(song_prediction$candidates$value, "urn:tilipi:verse:1"),
  all(farmhouse_prediction$candidates$score == 1),
  all(song_prediction$candidates$score == 1),
  nrow(farmhouse_prediction$provenance) == 3L,
  nrow(song_prediction$provenance) == 3L,
  !any(farmhouse_prediction$provenance$predicate == "has_part"),
  !any(song_prediction$provenance$predicate == "has_part")
)

# Negative control: without the carrier-containment edge the rule has no
# support for any candidate. No claim is made about real-world falsity.
unsupported_prediction <- numerical_candidates(
  farmhouse_review, "farmhouse", farmhouse_mapping, omit_support = TRUE
)
stopifnot(nrow(unsupported_prediction$candidates) == 0L)

predicted_candidates <- dplyr::bind_rows(
  farmhouse_prediction$candidates, song_prediction$candidates
)
prediction_provenance <- dplyr::bind_rows(
  farmhouse_prediction$provenance, song_prediction$provenance
)
print(predicted_candidates, n = Inf, width = Inf)
print(prediction_provenance, n = Inf, width = Inf)
message("Withheld links recovered by declared numerical rule; negative control passed.")


# Experiment 13: Independent relationship reconstruction -----------------
# H4: independent expected edge multisets, including source row coordinates.
# A count of edges cannot establish correctness; neither can set equality
# alone detect unintended duplicate occurrences within a source row.

message("\nExperiment 13: Independent relationship reconstruction")

expected_links <- list(
  farmhouse = tibble::tribble(
    ~row_id, ~subject, ~predicate, ~value,
    1L, "urn:delini:photo:P7101565", "depicts", "fuds:Q7328",
    1L, "urn:delini:photo:P7101565", "has_detail", "urn:delini:detail:door",
    1L, "urn:delini:detail:door", "depicts", "urn:delini:house:door",
    1L, "fuds:Q7328", "has_part", "urn:delini:house:door"
  ),
  song = tibble::tribble(
    ~row_id, ~subject, ~predicate, ~value,
    1L, "urn:tilipi:recording", "records_performance_of", "urn:tilipi:song",
    1L, "urn:tilipi:recording", "has_segment", "urn:tilipi:segment:1",
    1L, "urn:tilipi:segment:1", "records_performance_of", "urn:tilipi:verse:1",
    1L, "urn:tilipi:song", "has_part", "urn:tilipi:verse:1"
  ),
  cube = tibble::tribble(
    ~row_id, ~subject, ~predicate, ~value,
    1L, "eg:dataset-le3", "qb:slice", "eg:slice1",
    1L, "eg:slice1", "qb:observation", "eg:o11",
    1L, "eg:o11", "qb:dataSet", "eg:dataset-le3",
    2L, "eg:dataset-le3", "qb:slice", "eg:slice1",
    2L, "eg:slice1", "qb:observation", "eg:o12",
    2L, "eg:o12", "qb:dataSet", "eg:dataset-le3",
    3L, "eg:dataset-le3", "qb:slice", "eg:slice1",
    3L, "eg:slice1", "qb:observation", "eg:o13",
    3L, "eg:o13", "qb:dataSet", "eg:dataset-le3",
    4L, "eg:dataset-le3", "qb:slice", "eg:slice1",
    4L, "eg:slice1", "qb:observation", "eg:o14",
    4L, "eg:o14", "qb:dataSet", "eg:dataset-le3"
  ),
  heritage = tibble::tribble(
    ~row_id, ~subject, ~predicate, ~value,
    1L, "urn:delini:archive:floorplan", "documents", "fuds:Q7328",
    1L, "urn:delini:library:book", "describes", "fuds:Q7328",
    1L, "fuds:Q7328", "formerly_had_part", "urn:delini:museum:roof-fragment"
  ),
  lexical = tibble::tribble(
    ~row_id, ~subject, ~predicate, ~value,
    1L, "urn:delini:photo:P7101565", "depicts", "fuds:Q7328",
    1L, "fuds:Q7328", "has_candidate_designation", "urn:lexeme:en:farmhouse",
    1L, "fuds:Q7328", "has_candidate_designation", "urn:lexeme:hu:lakohaz"
  ),
  temporal = tibble::tribble(
    ~row_id, ~subject, ~predicate, ~value,
    1L, "urn:heritage:act:2001-01", "followed_in_force_by",
    "urn:heritage:act:2008-2"
  )
)

compare_edge_multisets <- function(actual, expected) {
  count_edges <- function(x) {
    stopifnot(all(c("row_id", "subject", "predicate", "value") %in% names(x)))
    x |>
      dplyr::count(row_id, subject, predicate, value, name = "multiplicity")
  }

  dplyr::setequal(count_edges(actual), count_edges(expected))
}

graph_checks <- dplyr::bind_rows(
  lapply(names(expected_links), function(id) {
    actual <- experiments[[id]]$relationships
    expected <- expected_links[[id]]

    exact_match <- compare_edge_multisets(
      actual,
      expected
    )

    tibble::tibble(
      experiment = id,
      expected = nrow(expected),
      observed = nrow(actual),
      exact_multiset = exact_match
    )
  })
)
stopifnot(all(graph_checks$exact_multiset))
print(graph_checks, n = Inf, width = Inf)

# Negative controls. The first two preserve the original number of edges.
correct <- experiments$farmhouse$relationships
reversed_edge <- correct
reversed_edge$subject[1L] <- correct$value[1L]
reversed_edge$value[1L] <- correct$subject[1L]

wrong_subject <- correct
wrong_subject$subject[1L] <- "urn:delini:detail:door"

extra_edge <- tibble::tibble(
  row_id = 1L, subject = "fuds:Q7328", predicate = "depicts",
  value = "urn:delini:detail:door"
)

wrong_row <- experiments$cube$relationships
wrong_row$row_id[1L] <- 2L

graph_negatives <- list(
  reversed = reversed_edge,
  misassociated = wrong_subject,
  missing = correct[-1L, ],
  unexpected = dplyr::bind_rows(correct, extra_edge),
  duplicate = dplyr::bind_rows(correct, correct[1L, ])
)

graph_negative_results <- vapply(graph_negatives, function(x) {
  !compare_edge_multisets(x, expected_links$farmhouse)
}, logical(1))
graph_negative_results <- c(
  graph_negative_results,
  wrong_row = !compare_edge_multisets(wrong_row, expected_links$cube)
)
stopifnot(all(graph_negative_results))
print(graph_negative_results)
message("All six edge multisets verified; all six negative controls detected.")


# Experiment 14: Qualified semantic terms and documentary provenance --------
# H6: the original scalar value alone is not always sufficient for term
# identity. A new synthetic fixture deliberately includes equal-looking
# references, literals, language-tagged terms and missing-value states.
# Source and agent identities qualify occurrences, not the abstract claim.
# This local profile does not assert missing/unknown slots as RDF triples,
# and uses only explicitly supported term types (not general RDF validation).

message("\nExperiment 14: Qualified semantic terms and documentary provenance")

typed_candidate <- tibble::tibble(
  row_id = 1:2,
  subject = "urn:example:item",
  target = "urn:example:target",
  ref_predicate = "urn:example:reference",
  literal_reference = "urn:example:target",
  number_integer = 1L,
  number_text = "1",
  label_en = "hotel",
  label_hu = "hotel",
  missing_label = NA_character_,
  unknown_label = NA_character_,
  inapplicable_label = NA_character_,
  literal_marker = "<unknown>"
)

typed_positions <- c(subject = "focal", target = "downstream")
typed_fields <- tibble::tribble(
  ~column, ~subject_column, ~predicate, ~object_column,
  "ref_predicate", "subject", NA_character_, "target",
  "literal_reference", "subject", "urn:example:reference", NA_character_,
  "number_integer", "subject", "urn:example:number", NA_character_,
  "number_text", "subject", "urn:example:number", NA_character_,
  "label_en", "subject", "urn:example:label", NA_character_,
  "label_hu", "subject", "urn:example:label", NA_character_,
  "missing_label", "subject", "urn:example:label", NA_character_,
  "unknown_label", "subject", "urn:example:label", NA_character_,
  "inapplicable_label", "subject", "urn:example:label", NA_character_,
  "literal_marker", "subject", "urn:example:label", NA_character_
)

typed_roles <- classify_betwixt_columns(
  typed_candidate, typed_positions, typed_fields
)

xsd_string <- "http://www.w3.org/2001/XMLSchema#string"
xsd_integer <- "http://www.w3.org/2001/XMLSchema#integer"
rdf_lang_string <- "http://www.w3.org/1999/02/22-rdf-syntax-ns#langString"

# Representation information: qualifiers explicitly associated with fields.
# NA in a scalar cell is not by itself a description of its epistemic status.
term_profile <- tibble::tribble(
  ~assertion_column, ~kind, ~datatype, ~language, ~value_state,
  "ref_predicate", "iri", NA_character_, NA_character_, "present",
  "literal_reference", "literal", xsd_string, NA_character_, "present",
  "number_integer", "literal", xsd_integer, NA_character_, "present",
  "number_text", "literal", xsd_string, NA_character_, "present",
  "label_en", "literal", rdf_lang_string, "en", "present",
  "label_hu", "literal", rdf_lang_string, "hu", "present",
  "missing_label", "literal", xsd_string, NA_character_, "missing",
  "unknown_label", "literal", xsd_string, NA_character_, "unknown",
  "inapplicable_label", "literal", xsd_string, NA_character_, "inapplicable",
  "literal_marker", "literal", xsd_string, NA_character_, "present"
)

# Explicit experimental provenance, not inferred authorship. Each row is
# attributed to a different source, agent and extraction activity here.
typed_sources <- tibble::tribble(
  ~row_id, ~source, ~agent, ~activity,
  1L, "urn:source:A", "urn:agent:A", "urn:activity:A",
  2L, "urn:source:B", "urn:agent:B", "urn:activity:B"
)

qualified_projection <- function(x, profile, terms, sources) {
  stopifnot(
    !anyDuplicated(terms$assertion_column),
    !anyDuplicated(sources$row_id),
    setequal(
      terms$assertion_column,
      profile$column[profile$role %in% c("assertion", "link_predicate")]
    ),
    setequal(sources$row_id, x$row_id)
  )
  projected <- project_assertions(x, profile) |>
    dplyr::left_join(terms, by = "assertion_column") |>
    dplyr::left_join(sources, by = "row_id")

  lexical <- vapply(projected$value, function(v) {
    stopifnot(length(v) == 1L)
    if (is.na(v)) NA_character_ else as.character(v)
  }, character(1))

  role <- profile$role[match(projected$assertion_column, profile$column)]
  stopifnot(
    all(projected$kind == ifelse(role == "link_predicate", "iri", "literal")),
    all(projected$value_state %in% c("present", "missing", "unknown", "inapplicable")),
    all(is.na(lexical) == (projected$value_state != "present")),
    all(is.na(projected$datatype[projected$kind == "iri"])),
    all(!is.na(projected$datatype[projected$kind == "literal"])),
    all(!is.na(projected$language) ==
          (!is.na(projected$datatype) & projected$datatype == rdf_lang_string)),
    !anyNA(projected$source), !anyNA(projected$agent), !anyNA(projected$activity)
  )

  projected$lexical <- lexical
  dplyr::select(
    projected, row_id, assertion_column, subject, predicate, kind,
    lexical, datatype, language, value_state, source, agent, activity
  )
}

qualified <- qualified_projection(
  typed_candidate, typed_roles, term_profile, typed_sources
)

# Independently written expected qualified terms, not obtained from the
# projection. The lexical forms and explicit states are semantically distinct.
expected_terms <- tibble::tribble(
  ~assertion_column, ~predicate, ~kind, ~lexical, ~datatype, ~language, ~value_state,
  "ref_predicate", "urn:example:reference", "iri", "urn:example:target",
  NA_character_, NA_character_, "present",
  "literal_reference", "urn:example:reference", "literal", "urn:example:target",
  xsd_string, NA_character_, "present",
  "number_integer", "urn:example:number", "literal", "1",
  xsd_integer, NA_character_, "present",
  "number_text", "urn:example:number", "literal", "1",
  xsd_string, NA_character_, "present",
  "label_en", "urn:example:label", "literal", "hotel",
  rdf_lang_string, "en", "present",
  "label_hu", "urn:example:label", "literal", "hotel",
  rdf_lang_string, "hu", "present",
  "missing_label", "urn:example:label", "literal", NA_character_,
  xsd_string, NA_character_, "missing",
  "unknown_label", "urn:example:label", "literal", NA_character_,
  xsd_string, NA_character_, "unknown",
  "inapplicable_label", "urn:example:label", "literal", NA_character_,
  xsd_string, NA_character_, "inapplicable",
  "literal_marker", "urn:example:label", "literal", "<unknown>",
  xsd_string, NA_character_, "present"
)

expected_qualified <- dplyr::bind_rows(
  dplyr::mutate(
    expected_terms, row_id = 1L, subject = "urn:example:item",
    source = "urn:source:A", agent = "urn:agent:A", activity = "urn:activity:A"
  ),
  dplyr::mutate(
    expected_terms, row_id = 2L, subject = "urn:example:item",
    source = "urn:source:B", agent = "urn:agent:B", activity = "urn:activity:B"
  )
) |>
  dplyr::select(dplyr::all_of(names(qualified)))

same_qualified <- function(x, y) {
  identical(normalise_order(x), normalise_order(y))
}
stopifnot(same_qualified(qualified, expected_qualified))

# H13's scalar relation still preserves the wide fixture; however its
# statement identity does not distinguish language tags or missing states.
typed_parts <- decompose_candidate(typed_candidate, typed_roles)
stopifnot(
  identical(recompose_candidate(typed_parts), typed_candidate),
  nrow(typed_parts$statements) == 7L
)

# Refine statement identity to include the qualified term, and preserve
# provenance in its own occurrence relation. The key is local, not global.
term_key <- c(
  "subject", "predicate", "kind", "lexical", "datatype", "language", "value_state"
)
term_dictionary <- qualified |>
  dplyr::select(dplyr::all_of(term_key)) |>
  dplyr::distinct() |>
  dplyr::mutate(semantic_statement_id = dplyr::row_number())

qualified_occurrences <- qualified |>
  dplyr::left_join(term_dictionary, by = term_key, na_matches = "na") |>
  dplyr::select(row_id, assertion_column, semantic_statement_id)

occurrence_provenance <- qualified |>
  dplyr::select(row_id, assertion_column, source, agent, activity)

# Independently reconstruct the qualified semantic occurrences from relations.
qualified_recovered <- qualified_occurrences |>
  dplyr::left_join(term_dictionary, by = "semantic_statement_id") |>
  dplyr::left_join(occurrence_provenance, by = c("row_id", "assertion_column")) |>
  dplyr::select(dplyr::all_of(names(qualified)))

stopifnot(
  nrow(term_dictionary) == 10L,
  nrow(qualified_occurrences) == 20L,
  nrow(occurrence_provenance) == 20L,
  !anyNA(qualified_occurrences$semantic_statement_id),
  !anyDuplicated(occurrence_provenance[c("row_id", "assertion_column")]),
  same_qualified(qualified_recovered, expected_qualified)
)

# The source values, their semantic interpretation and the attributed
# occurrences also survive a separate reconstruction of the wide table.
qualified_reprojected <- qualified_projection(
  recompose_candidate(typed_parts), typed_parts$profile,
  term_profile, typed_sources
)
stopifnot(same_qualified(qualified_reprojected, expected_qualified))

# Negative controls: equal-looking values must not erase distinctions.
wrong_language <- qualified_recovered
wrong_language$language[wrong_language$assertion_column == "label_hu"] <- "en"

wrong_state <- qualified_recovered
wrong_state$value_state[
  wrong_state$assertion_column == "unknown_label"
] <- "missing"

wrong_datatype <- qualified_recovered
wrong_datatype$datatype[
  wrong_datatype$assertion_column == "number_integer"
] <- xsd_string

wrong_kind <- qualified_recovered
wrong_kind$kind[wrong_kind$assertion_column == "ref_predicate"] <- "literal"

wrong_provenance <- qualified_recovered
wrong_provenance$source[wrong_provenance$row_id == 2L] <- "urn:source:A"

qualified_controls <- vapply(
  list(
    language = wrong_language, state = wrong_state,
    datatype = wrong_datatype, kind = wrong_kind, provenance = wrong_provenance
  ),
  function(x) !same_qualified(x, expected_qualified),
  logical(1)
)
stopifnot(all(qualified_controls))

print(tibble::tibble(
  unqualified_candidate_statements = nrow(typed_parts$statements),
  qualified_candidate_statements = nrow(term_dictionary),
  documented_occurrences = nrow(qualified_occurrences)
))
print(term_dictionary, n = Inf, width = Inf)
print(occurrence_provenance, n = Inf, width = Inf)
print(qualified_controls)
message("Qualified semantic terms and occurrence provenance recovered; controls detected.")


# Experiment 15: Limits of the numerical link heuristic --------------------
# H15: introduce subject-matter counterexamples with explicitly stipulated
# reference labels. Absence of a proposal is not evidence that the proposition
# is false. These six designed cases are a stress test, not a random sample,
# learned model, independent empirical validation or estimate of real accuracy.

message("\nExperiment 15: Limits of the numerical link heuristic")

# Positive scenarios: the house door and the verse are stipulated parts.
# Negative scenarios: a visitor and an unrelated tree appear in details
# of the farmhouse photograph but are not components of the farmhouse.
# The same carrier pattern exists; it does not entail a part relationship.

detail_variant <- function(object, label) {
  result <- farmhouse_review
  result$data$door <- object
  result$data$door_label <- label
  result$data$door_predicate <- NA_character_
  result
}

visitor_result <- detail_variant("urn:example:visitor", "Visitor")
tree_result <- detail_variant("urn:example:tree", "Unrelated tree")

# Gold labels are fixed by these hypothetical scenarios, never inferred
# from the scoring rule. Missing support distinguishes information available
# to the algorithm from the stipulated truth of the target proposition.
prediction_cases <- list(
  door_supported = list(
    result = farmhouse_review, mapping = farmhouse_mapping,
    subject = "fuds:Q7328", object = "urn:delini:house:door",
    truth = TRUE, omit_support = FALSE
  ),
  verse_supported = list(
    result = song_review, mapping = song_mapping,
    subject = "urn:tilipi:song", object = "urn:tilipi:verse:1",
    truth = TRUE, omit_support = FALSE
  ),
  visitor_supported = list(
    result = visitor_result, mapping = farmhouse_mapping,
    subject = "fuds:Q7328", object = "urn:example:visitor",
    truth = FALSE, omit_support = FALSE
  ),
  tree_supported = list(
    result = tree_result, mapping = farmhouse_mapping,
    subject = "fuds:Q7328", object = "urn:example:tree",
    truth = FALSE, omit_support = FALSE
  ),
  door_incomplete = list(
    result = farmhouse_review, mapping = farmhouse_mapping,
    subject = "fuds:Q7328", object = "urn:delini:house:door",
    truth = TRUE, omit_support = TRUE
  ),
  visitor_incomplete = list(
    result = visitor_result, mapping = farmhouse_mapping,
    subject = "fuds:Q7328", object = "urn:example:visitor",
    truth = FALSE, omit_support = TRUE
  )
)

case_predictions <- lapply(names(prediction_cases), function(id) {
  scenario <- prediction_cases[[id]]
  # Remove any target predicate values from the fixture before invoking
  # the operation, so the gold relation cannot contribute to its scores.
  input <- scenario$result
  for (column in input$column_roles$column[
    input$column_roles$role == "link_predicate"
  ]) {
    values <- input$data[[column]]
    values[!is.na(values) & values == scenario$mapping$target] <- NA_character_
    input$data[[column]] <- values
  }
  # The numerical function reads data and profile; do not retain stale edges.
  input$relationships <- NULL

  prediction <- numerical_candidates(
    input, id, scenario$mapping, omit_support = scenario$omit_support
  )

  matching <- prediction$candidates[
    prediction$candidates$subject == scenario$subject &
      prediction$candidates$predicate == scenario$mapping$target &
      prediction$candidates$value == scenario$object, ]
  # Every case has one predeclared target pair. Unexpected additional edges
  # would invalidate this deliberately small evaluation envelope.
  stopifnot(nrow(matching) == nrow(prediction$candidates), nrow(matching) <= 1L)

  list(
    evaluation = tibble::tibble(
      case = id, subject = scenario$subject, object = scenario$object,
      stipulated_truth = scenario$truth,
      proposed = nrow(matching) == 1L,
      support_score = if (nrow(matching)) matching$score else 0
    ),
    provenance = prediction$provenance
  )
})

heuristic_evaluation <- dplyr::bind_rows(lapply(case_predictions, function(x) {
  x$evaluation
})) |>
  dplyr::mutate(
    result = dplyr::case_when(
      stipulated_truth & proposed ~ "TP",
      !stipulated_truth & proposed ~ "FP",
      stipulated_truth & !proposed ~ "FN",
      TRUE ~ "TN"
    )
  )

tp <- sum(heuristic_evaluation$result == "TP")
fp <- sum(heuristic_evaluation$result == "FP")
fn <- sum(heuristic_evaluation$result == "FN")
tn <- sum(heuristic_evaluation$result == "TN")

heuristic_metrics <- tibble::tibble(
  tp = tp, fp = fp, fn = fn, tn = tn,
  precision = tp / (tp + fp),
  recall = tp / (tp + fn)
)

# The counterexamples are expected results, not failed software tests.
stopifnot(
  tp == 2L, fp == 2L, fn == 1L, tn == 1L,
  identical(heuristic_metrics$precision, 0.5),
  isTRUE(all.equal(heuristic_metrics$recall, 2 / 3))
)

heuristic_provenance <- dplyr::bind_rows(lapply(case_predictions, function(x) {
  x$provenance
}))
# A false positive is just as traceable as a true positive. Provenance is
# necessary for scrutiny but cannot confer truth on the proposed relation.
stopifnot(
  sum(heuristic_provenance$source_fixture == "visitor_supported") == 3L,
  sum(heuristic_provenance$source_fixture == "door_supported") == 3L
)

print(heuristic_evaluation, n = Inf, width = Inf)
print(heuristic_metrics)
message("Traceable support for a false-positive candidate:")
print(
  dplyr::filter(heuristic_provenance, source_fixture == "visitor_supported"),
  n = Inf, width = Inf
)
message("Counterexamples challenge the heuristic's semantic adequacy, not its arithmetic.")
message("Strong H15 remains deferred: independent data and competent evaluation are needed.")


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



