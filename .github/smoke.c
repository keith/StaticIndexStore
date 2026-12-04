#include <indexstore/indexstore.h>
#include <stdio.h>
#include <string.h>

int main(int argc, const char **argv) {
  if (argc != 4) {
    fprintf(stderr, "usage: %s <store> <unit> <expected-main-file-suffix>\n", argv[0]);
    return 2;
  }

  indexstore_error_t error = NULL;
  indexstore_t store = indexstore_store_create(argv[1], &error);
  if (!store) {
    fprintf(stderr, "error: %s\n", indexstore_error_get_description(error));
    return 1;
  }

  indexstore_unit_reader_t reader = indexstore_unit_reader_create(store, argv[2], &error);
  if (!reader) {
    fprintf(stderr, "error: %s\n", indexstore_error_get_description(error));
    return 1;
  }

  indexstore_string_ref_t main_file = indexstore_unit_reader_get_main_file(reader);
  printf("%.*s\n", (int)main_file.length, main_file.data);

  size_t suffix_length = strlen(argv[3]);
  if (main_file.length < suffix_length ||
      memcmp(main_file.data + main_file.length - suffix_length, argv[3], suffix_length) != 0) {
    fprintf(stderr, "error: unexpected main file\n");
    return 1;
  }

  return 0;
}
