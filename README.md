*This project has been created as part of the 42 curriculum by
oaletham.*

# 42-get_next_line

## Description

`get_next_line` is a C function that reads a file descriptor and returns
one line at a time.

The goal of this project is to understand low-level file I/O using the
`read` system call and to learn how static variables work in C.

Each call to `get_next_line(fd)` returns the next line from the file,
including the newline character when present. When there is nothing left
to read or an error occurs, the function returns NULL.

------------------------------------------------------------------------

## Instructions

### Build

``` bash
make
```

### Run test

``` bash
./gnl_test
```

### Clean

``` bash
make clean
make fclean
```

------------------------------------------------------------------------

## Project Structure

    include/
        get_next_line.h

    src/
        get_next_line.c
        get_next_line_utils.c

    tests/
        main.c
        test.txt

Note: The Makefile and test files were added for demonstration purposes
to make the project easier to run and understand.

------------------------------------------------------------------------

## Algorithm Explanation

The implementation is based on reading chunks from a file descriptor
using a buffer of size `BUFFER_SIZE`.

1.  Read from file using `read`
2.  Store data in a static buffer
3.  Extract a line when a newline is found
4.  Save the remaining data for the next call
5.  Repeat until EOF

A static variable is used to preserve leftover data between function
calls.

The function ensures: - Efficient reading (not reading the entire file
at once) - Returning one line per call - Correct memory management

------------------------------------------------------------------------

## Technical Details

-   Language: C
-   Functions used: read, malloc, free
-   Compilation flags: -Wall -Wextra -Werror
-   Supports variable BUFFER_SIZE

------------------------------------------------------------------------

## Resources

-   42 subject PDF
-   man pages (read, malloc, free)
-   C documentation

### AI Usage

AI was used for: - Structuring the repository - Writing the README -
Clarifying concepts

All implementation logic was written manually.

------------------------------------------------------------------------

## Notes

-   Works with files and standard input
-   Does not read the whole file at once
-   Designed to handle different BUFFER_SIZE values
