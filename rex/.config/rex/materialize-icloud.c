#include <stdio.h>
#include <sys/resource.h>
#include <unistd.h>

int main(int argc, char **argv) {
    if (argc < 2) {
        fprintf(stderr, "Usage: %s /path/to/program [args ...]\n", argv[0]);
        return 64;
    }

    if (setiopolicy_np(IOPOL_TYPE_VFS_MATERIALIZE_DATALESS_FILES,
                      IOPOL_SCOPE_PROCESS, IOPOL_MATERIALIZE_DATALESS_FILES_ON) == -1) {
        perror("rex-materialize-icloud: setiopolicy_np");
        return 1;
    }

    execv(argv[1], argv + 1);
    perror(argv[1]);
    return 126;
}
