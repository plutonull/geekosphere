SOURCES = about.c \
	  camera.c \
	  config.c \
	  interface.c \
	  light.c \
	  main.c \
	  material.c \
	  nurbs.c \
	  object.c \
	  rgb.c \
	  support.c \
	  texture.c 
#	  callbacks.h \
#	  interface.h \
#	  material.h \
#	  prog.h \
#	  rgb.h \
#	  support.h

.DEFAULT:thingy

OBJECTS = $(SOURCES:.c=.o)
CC = gcc
CFLAGS = -fPIC -DHAVE_SCHED_SETSCHEDULER -DDATADIR=\"/usr/local/share/xmms\" -DPACKAGE=\"geekosphere\" -DVERSION=\"0.7\" -DHAVE_GL_GL_H -DHAVE_GL_GLX_H -I.  -I/usr/local/include -I/usr/local/include/xmms -I/usr/local/include/gtk-1.2 -I/usr/local/include/glib-1.2 -I/usr/local/lib/glib/include -pthread -g3

LIBS = -L/usr/lib -L/usr/local/lib -lgtk -lgdk -lxmms -lGL -lGLX -lGLU -lpthread
thing : $(OBJECTS)
thingy: thing
	$(CC) -fPIC -shared -Wl,-soname,libgeekosphere.so -Wl,--as-needed -o libgeekosphere.so $(OBJECTS) $(LIBS)
clean:
	rm -f libgeekosphere.so *.o


.PHONY:clean thing thingy

