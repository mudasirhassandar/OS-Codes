#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/wait.h>

int main()
{
    pid_t pid;

    // Create a child process
    pid = fork();

    if (pid < 0)
    {
        perror("Fork failed");
        exit(1);
    }

    else if (pid == 0)
    {
        // Child process
        printf("Child Process Created.\n");
        printf("Child PID: %d\n", getpid());

        // Execute the ls command
        printf("Child process executing ls command:\n");
        execlp("ls", "ls", "-l", NULL);

        // Executes only if exec fails
        perror("Exec failed");
        exit(1);
    }

    else
    {
        // Parent process
        printf("Parent Process.\n");
        printf("Parent PID: %d\n", getpid());

        // Wait for child process to complete
        wait(NULL);

        printf("Child process completed.\n");
        printf("Parent process resumes execution.\n");
    }

    return 0;
}
