NAME		= gnl_test

CC			= cc
CFLAGS		= -Wall -Wextra -Werror -D BUFFER_SIZE=42
RM			= rm -f

INC_DIR		= include
SRC_DIR		= src
TEST_DIR	= test

INCLUDES	= -I$(INC_DIR)

SRC			= $(SRC_DIR)/get_next_line.c \
			  $(SRC_DIR)/get_next_line_utils.c \
			  $(TEST_DIR)/main.c

OBJ			= $(SRC:.c=.o)

all: $(NAME)

$(NAME): $(OBJ)
	$(CC) $(CFLAGS) $(OBJ) -o $(NAME)

%.o: %.c $(INC_DIR)/get_next_line.h
	$(CC) $(CFLAGS) $(INCLUDES) -c $< -o $@

clean:
	$(RM) $(OBJ)

fclean: clean
	$(RM) $(NAME)

re: fclean all

.PHONY: all clean fclean re