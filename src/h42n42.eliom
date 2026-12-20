(* Entry point of the h42n42 Eliom application (infrastructure, no game code).

   The client program (static/h42n42.js) is built from this module: a module
   in src/ is only linked into the client if it is referenced from here.
   This is why every src/*.eliom module must be listed below, on both sides.
   If you forget one, `make` stops with "Some modules are missing in
   h42n42.eliom".

   The game itself lives in src/main.eliom. It must create the Eliom
   application with application_name = "h42n42" (the name of the client
   JavaScript file) and register its services there. *)

module%shared Main = Main
