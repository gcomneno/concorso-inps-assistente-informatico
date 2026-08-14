#!/usr/bin/env bash

require_prepared=0

for arg in "$@"; do
  if [ "$arg" = "--require-prepared" ]; then
    require_prepared=1
  else
    printf 'ERRORE: argomento non riconosciuto: %s\n' "$arg"
    exit 2
  fi
done

failures=0

check_file() {
  path="$1"
  if [ -f "$path" ]; then
    printf 'OK: file presente: %s\n' "$path"
  else
    printf 'ERRORE: file mancante: %s\n' "$path"
    failures=$((failures + 1))
  fi
}

check_dir() {
  path="$1"
  if [ -d "$path" ]; then
    printf 'OK: directory presente: %s\n' "$path"
  else
    printf 'ERRORE: directory mancante: %s\n' "$path"
    failures=$((failures + 1))
  fi
}

printf '\n===== STRUTTURA CANONICA =====\n'
check_file README.md
check_file .editorconfig
check_file .gitattributes
check_file docs/README.md
check_file docs/architecture.md
check_file docs/progress/README.md
check_file docs/source-coverage/README.md
check_file docs/study-map/README.md
check_file docs/coverage-review.md
check_file sources/README.md
check_file simulations/README.md
check_dir docs/lessons
check_dir docs/quiz
check_dir docs/answer-keys
check_dir docs/glossary
check_dir scripts

printf '\n===== ENTRYPOINT VALIDATOR =====\n'
check_file scripts/check-repository.sh

printf '\n===== CI USA ENTRYPOINT LOCALE =====\n'
check_file .github/workflows/check.yml
if [ -f .github/workflows/check.yml ]; then
  if grep -F 'scripts/check-repository.sh' .github/workflows/check.yml >/dev/null 2>&1; then
    printf 'OK: CI chiama scripts/check-repository.sh\n'
  else
    printf 'ERRORE: CI non chiama scripts/check-repository.sh\n'
    failures=$((failures + 1))
  fi
fi

printf '\n===== QUIZ / ANSWER KEY SEPARATE =====\n'
if command -v find >/dev/null 2>&1; then
  quiz_count=$(find docs/quiz -type f -name '*.md' 2>/dev/null | wc -l)
  key_count=$(find docs/answer-keys -type f -name '*.md' 2>/dev/null | wc -l)
  printf 'Quiz markdown: %s\n' "$quiz_count"
  printf 'Answer key markdown: %s\n' "$key_count"
  if [ "$quiz_count" -lt 1 ]; then
    printf 'ERRORE: nessun quiz markdown trovato.\n'
    failures=$((failures + 1))
  fi
  if [ "$key_count" -lt 1 ]; then
    printf 'ERRORE: nessuna answer key markdown trovata.\n'
    failures=$((failures + 1))
  fi
else
  printf 'ERRORE: find non disponibile.\n'
  failures=$((failures + 1))
fi

printf '\n===== ANTI-LEAKAGE QUIZ =====\n'
leak_pattern='risposta corretta|correct answer|answer key|solution|soluzione|motivazione|takeaway|errore mentale|riferimento'
if command -v rg >/dev/null 2>&1; then
  if rg -n -i "$leak_pattern" docs/quiz; then
    printf 'ERRORE: possibile leakage nei quiz.\n'
    failures=$((failures + 1))
  else
    printf 'OK: nessun leakage lessicale nei quiz.\n'
  fi
else
  printf 'INFO: rg non disponibile, uso grep come fallback.\n'
  if grep -R -n -i -E "$leak_pattern" docs/quiz; then
    printf 'ERRORE: possibile leakage nei quiz.\n'
    failures=$((failures + 1))
  else
    printf 'OK: nessun leakage lessicale nei quiz.\n'
  fi
fi

printf '\n===== COVERAGE REVIEW =====\n'
if [ -f docs/coverage-review.md ]; then
  if grep -Fx 'Stato review: Content preparation complete' docs/coverage-review.md >/dev/null 2>&1; then
    printf 'OK: coverage review dichiara Content preparation complete.\n'
  else
    printf 'ERRORE: coverage review senza marker esatto Content preparation complete.\n'
    failures=$((failures + 1))
  fi
fi

printf '\n===== PROGRESS STATE =====\n'
if [ -f docs/progress/README.md ]; then
  prep_in_progress_count=$(grep -Fx 'Stato corrente: Preparation in progress' docs/progress/README.md 2>/dev/null | wc -l)
  prepared_count=$(grep -Fx 'Stato corrente: Prepared' docs/progress/README.md 2>/dev/null | wc -l)
  learner_not_studied_count=$(grep -Fx 'Stato corrente: not studied' docs/progress/README.md 2>/dev/null | wc -l)

  printf 'Marker Preparation in progress: %s\n' "$prep_in_progress_count"
  printf 'Marker Prepared: %s\n' "$prepared_count"
  printf 'Marker learner not studied: %s\n' "$learner_not_studied_count"

  if [ "$learner_not_studied_count" -ne 1 ]; then
    printf 'ERRORE: marker learner not studied assente o duplicato.\n'
    failures=$((failures + 1))
  fi

  if [ "$require_prepared" -eq 1 ]; then
    if [ "$prepared_count" -ne 1 ]; then
      printf 'ERRORE: --require-prepared richiesto ma marker esatto Prepared assente.\n'
      failures=$((failures + 1))
    fi
    if [ "$prep_in_progress_count" -ne 0 ]; then
      printf 'ERRORE: --require-prepared richiesto ma Preparation in progress è ancora presente.\n'
      failures=$((failures + 1))
    fi
  else
    if [ "$prep_in_progress_count" -ne 1 ] && [ "$prepared_count" -ne 1 ]; then
      printf 'ERRORE: stato repository preparation assente.\n'
      failures=$((failures + 1))
    fi
  fi
fi

printf '\n===== FONTI E PRIVATO =====\n'
if grep -Fx 'sources/private/' .gitignore >/dev/null 2>&1; then
  printf 'OK: sources/private/ ignorato.\n'
else
  printf 'ERRORE: sources/private/ non risulta ignorato in .gitignore.\n'
  failures=$((failures + 1))
fi

if git check-ignore -q sources/private/example.txt 2>/dev/null; then
  printf 'OK: git ignora sources/private/example.txt.\n'
else
  printf 'ERRORE: git non ignora sources/private/example.txt.\n'
  failures=$((failures + 1))
fi

printf '\n===== WHITESPACE TRACKED + UNTRACKED CANDIDATI =====\n'
candidate_file=$(mktemp)
if [ -n "$candidate_file" ]; then
  git ls-files > "$candidate_file" 2>/dev/null
  git ls-files --others --exclude-standard >> "$candidate_file" 2>/dev/null

  while IFS= read -r file_path; do
    if [ -f "$file_path" ]; then
      case "$file_path" in
        *.md|*.sh|*.yml|*.yaml|*.toml|*.json|*.txt|.gitignore|.editorconfig|.gitattributes)
          if LC_ALL=C grep -n '[[:blank:]]$' "$file_path" >/dev/null 2>&1; then
            printf 'ERRORE: whitespace finale in %s\n' "$file_path"
            failures=$((failures + 1))
          fi
          ;;
      esac
    fi
  done < "$candidate_file"

  rm -f "$candidate_file"
else
  printf 'ERRORE: impossibile creare file temporaneo.\n'
  failures=$((failures + 1))
fi

printf '\n===== RISULTATO =====\n'
if [ "$failures" -eq 0 ]; then
  printf 'OK: repository validation passed.\n'
  exit 0
else
  printf 'ERRORE: repository validation failed con %s problema/i.\n' "$failures"
  exit 1
fi
