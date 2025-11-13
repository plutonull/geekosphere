#include <gtk/gtk.h>


void
texture_map_filebox_clicked            (GtkButton       *button,
                                        gpointer         user_data);

void
env_map_filebox_button_clicked         (GtkButton       *button,
                                        gpointer         user_data);

void
config_ok                              (GtkButton       *button,
                                        gpointer         user_data);

void
config_cancel_clicked                  (GtkButton       *button,
                                        gpointer         user_data);

void
config_ok_clicked                      (GtkButton       *button,
                                        gpointer         user_data);

void
config_cancel_clicked                  (GtkButton       *button,
                                        gpointer         user_data);

void
on_filesel_ok_button_clicked           (GtkButton       *button,
                                        gpointer         user_data);

void
on_filesel_cancel_button_clicked       (GtkButton       *button,
                                        gpointer         user_data);

void
apply_button_clicked                   (GtkButton       *button,
                                        gpointer         user_data);

void
config_apply_clicked                   (GtkButton       *button,
                                        gpointer         user_data);

gboolean
close_config_window                    (GtkWidget       *widget,
                                        GdkEvent        *event,
                                        gpointer         user_data);

gboolean
close_filesel_window                   (GtkWidget       *widget,
                                        GdkEvent        *event,
                                        gpointer         user_data);
