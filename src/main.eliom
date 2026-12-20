let%server application_name = "h42n42"
let%client application_name = Eliom_client.get_application_name()

module%shared App = Eliom_registration.App(struct
    let application_name=application_name
    let global_data_path=Some["__global_data__"]
end)

let%server main_service =
    Eliom_service.create ~path:(Eliom_service.Path [])
    ~meth:(Eliom_service.Get Eliom_parameter.unit) ()

let%client main_service = ~%main_service

let%shared ()=
    App.register ~service:main_service (fun () () -> 
        Lwt.return
            Eliom_content.Html.F.(
                html
                (head(title(txt "Test for 42 page of the project")) [])
                (body [div ~a:[a_style "position: absolute; left: 100px; top: 80px; width: 40px; height: 40px; border-radius: 50%; background-color: green;"][] ; h1[txt "Creature"]])))
                 