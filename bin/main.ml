type tool_call = { name : string; input : string }

type message =
  | User of string
  | Assistant of string
  | Tool_use of tool_call
  | Tool_result of string

type response = Reply of string | Call_tool of tool_call

let print_message msg =
  match msg with
  | User text -> print_endline ("you> " ^ text)
  | Assistant text -> print_endline ("agent> " ^ text)
  | Tool_use call -> 
      print_endline (Printf.sprintf "tool> %s(%s)" call.name call.input)
  | Tool_result output -> print_endline ("result> " ^ output)

let fake_model messages =
  match List.rev messages with
  | Tool_result output :: _ -> Reply ("Tool returned: " ^ output)
  | User input :: _ -> (
    match String.split_on_char ' ' input with
    | [ "read"; path ] -> Call_tool { name = "read_file"; input = path}
    | _ -> Reply ("You said: " ^ input))
  | _ -> Reply "Nothing to say."

let fake_tool call =
  match call.name with
  | "read_file" -> Printf.sprintf "(fake contents of %s)" call.input
  | _ -> "unknown tool: " ^ call.name

let read_prompt () =
  print_string "you> ";
  flush stdout;
  In_channel.input_line stdin

let rec run_turn model run_tool messages =
  match model (List.rev messages) with
  | Reply text ->
      let msg = Assistant text in
      print_message msg;
      msg :: messages
  | Call_tool call ->
      let call_msg = Tool_use call in
      print_message call_msg;
      let output = run_tool call in
      let result_msg = Tool_result output in
      print_message result_msg;
      run_turn model run_tool (result_msg :: call_msg :: messages)

let rec loop model run_tool messages =
  match read_prompt () with
  | None -> print_newline ()
  | Some input ->
      let messages = run_turn model run_tool (User input :: messages) in
      loop model run_tool messages

let () = loop fake_model fake_tool []
