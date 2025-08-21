# Makefile for the Parallel Solution

# Defining  the Java compiler and runtime 
JAVAC=javac
JAVA=java

# Defining  the source directory 
SRC=Assignment1


# Listing all the  three PARALLEL Java files here.
CLASSES = $(SRC)/DungeonMapParallel.java $(SRC)/HuntParallel.java $(SRC)/DungeonHunterParallel.java

# Define default arguments
ARGS ?= 100 0.2 0

# The 'all' rule compiles the classes
all:
	$(JAVAC) $(CLASSES)



run: all  #Indicating the main class of all the full project
	$(JAVA) -cp $(SRC) DungeonHunterParallel $(ARGS)

# The 'clean' rule removes compiled files 
clean:
	rm -f $(SRC)/*.class