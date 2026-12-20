(* Run by dune from _build/default/gen: prints one rule per src/*.eliom
   (and src/*.eliomi) file, producing the client-side .ml (.mli) file in
   _build/default/client. *)

let src_dir = "src"

let handle_file_client nm =
  if Filename.check_suffix nm ".pp.eliom"
  then ()
  else if Filename.check_suffix nm ".pp.eliomi"
  then ()
  else (
    if Filename.check_suffix nm ".eliom"
    then (
      let nm = Filename.chop_suffix nm ".eliom" in
      Printf.printf
        "(rule (target %s.ml) (deps ../%s/%s.eliom)\n\  (action\n\    (with-stdout-to %%{target}\n\      (chdir .. (run tools/eliom_ppx_client.exe --as-pp -server-cmo %%{cmo:../%s/%s} --impl %s/%s.eliom)))))\n"
        nm src_dir nm src_dir nm src_dir nm);
    if Filename.check_suffix nm ".eliomi"
    then
      let nm = Filename.chop_suffix nm ".eliomi" in
      Printf.printf
        "(rule (target %s.mli) (deps ../%s/%s.eliomi)\n\  (action\n\    (with-stdout-to %%{target}\n\      (chdir .. (run tools/eliom_ppx_client.exe --as-pp --intf %%{deps})))))\n"
        nm src_dir nm)

let () =
  Sys.readdir (Filename.concat ".." src_dir)
  |> Array.to_list |> List.sort compare
  |> List.filter (fun nm -> nm.[0] <> '.')
  |> List.iter handle_file_client
