# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: endyildi <endyildi@student.42mulhouse.f    +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2026/11/26 22:03:17 by endyildi          #+#    #+#              #
#    Updated: 2026/11/28 17:26:48 by endyildi         ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

NAME			= get_next_line.a

CC				= cc
CFLAGS			= -Wall -Wextra -Werror
CFLAGS			+= $(if $(BUFFER_SIZE),-D BUFFER_SIZE=$(BUFFER_SIZE))
AR				= ar rcs
RM				= rm -f

HEADER			= get_next_line.h
HEADER_BONUS	= get_next_line_bonus.h

SRCS			= get_next_line.c \
				  get_next_line_utils.c

SRCS_BONUS		= get_next_line_bonus.c \
				  get_next_line_utils_bonus.c

OBJ_DIR			= obj
OBJS			= $(SRCS:%.c=$(OBJ_DIR)/%.o)
OBJS_BONUS		= $(SRCS_BONUS:%.c=$(OBJ_DIR)/%.o)

BONUS_FLAG		= .bonus

all: $(NAME)

$(NAME): $(OBJS)
	$(RM) $(NAME) $(BONUS_FLAG)
	$(AR) $(NAME) $(OBJS)

bonus: $(BONUS_FLAG)

$(BONUS_FLAG): $(OBJS_BONUS)
	$(RM) $(NAME)
	$(AR) $(NAME) $(OBJS_BONUS)
	touch $(BONUS_FLAG)

$(OBJ_DIR)/%_bonus.o: %_bonus.c $(HEADER_BONUS) Makefile | $(OBJ_DIR)
	$(CC) $(CFLAGS) -I. -c $< -o $@

$(OBJ_DIR)/%.o: %.c $(HEADER) Makefile | $(OBJ_DIR)
	$(CC) $(CFLAGS) -I. -c $< -o $@

$(OBJ_DIR):
	mkdir -p $(OBJ_DIR)

clean:
	$(RM) -r $(OBJ_DIR)
	$(RM) $(BONUS_FLAG)

fclean: clean
	$(RM) $(NAME) gnl_test gnl_test_bonus

re: fclean all

test: $(NAME)
	$(CC) $(CFLAGS) -I. main.c $(NAME) -o gnl_test

test_bonus: bonus
	$(CC) $(CFLAGS) -I. main.c $(NAME) -o gnl_test_bonus

.PHONY: all bonus clean fclean re test test_bonus