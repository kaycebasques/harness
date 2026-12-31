type tool_call = { name : string; input : string }

type role =
  | User
  | Assistant

type message =
  | User of string
  | Assistant of string
  | Tool_use of tool_call
  | Tool_result of string

type response = Reply of string | Call_tool of tool_call



let role_name role =
  match role with
  | User -> "you"
  | Assistant -> "agent"

let print_message msg =
  match msg with
  | User text -> print_endline ("you> " ^ text)
  | Assistant text -> print_endline ("agent>" ^ text)
  | Tool_use call ->
      print_endline (Printf.sprintf "tool> %s(%s)" call.name call.input)
  | Tool_result output -> print_endline ("result> " ^ output)

let fake_model messages =
  let count = List.length messages in
    Printf.sprintf "I see %d message(s) in the convo." count

let read_prompt () =
  print_string "you> ";
  flush stdout;
  In_channel.input_line stdin

let rec loop model messages =
  match read_prompt () with
  | None -> print_newline ()
  | Some input ->
    let messages = { role = User; content = input } :: messages in
      let reply = model (List.rev messages) in
        let assistant_msg = { role = Assistant; content = reply } in
          print_message assistant_msg;
    loop model (assistant_msg :: messages)

let () = loop fake_model []
