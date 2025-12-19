; Keywords
[
  "val"
  "def"
  "if"
  "else"
] @keyword

; Boolean literals
[
  "true"
  "false"
] @boolean

; Types
[
  "Any"
  "Unit"
  "Boolean"
  "Byte"
  "Short"
  "Int"
  "Long"
  "BigInt"
  "UnsignedBigInt"
  "SigmaProp"
  "AvlTree"
  "GroupElement"
  "Box"
  "Option"
  "Coll"
  "Header"
  "PreHeader"
  "Context"
] @type

; Built-in context variables
[
  "CONTEXT"
  "HEIGHT"
  "SELF"
  "INPUTS"
  "OUTPUTS"
  "LastBlockUtxoRootHash"
] @variable.special

; Built-in functions
[
  "sigmaProp"
  "proveDlog"
  "proveDHTuple"
  "atLeast"
  "anyOf"
  "allOf"
  "xorOf"
  "blake2b256"
  "sha256"
  "byteArrayToBigInt"
  "longToByteArray"
  "decodePoint"
  "getVar"
  "deserialize"
  "deserializeTo"
  "fromBase16"
  "fromBase58"
  "fromBase64"
  "substConstants"
  "executeFromVar"
  "PK"
  "min"
  "max"
  "serialize"
] @function.builtin

; Operators
[
  "+"
  "-"
  "*"
  "/"
  "%"
  ">"
  "<"
  ">="
  "<="
  "=="
  "!="
  "&&"
  "||"
  "&"
  "|"
  "^"
  "++"
  "=>"
  "="
] @operator

; Comments
(comment) @comment
(block_comment) @comment

; Strings
(string) @string
(string_content) @string

; Numbers
(number) @number

; Identifiers
(identifier) @variable
(type_identifier) @type

; Function definitions
(function_definition
  name: (identifier) @function)

; Function calls
(call_expression
  function: (identifier) @function)

; Method calls
(method_call
  method: (identifier) @function.method)

; Parameters
(parameter
  name: (identifier) @variable.parameter)

; Lambda parameters
(lambda_parameter) @variable.parameter

; Property access
(property_access
  property: (identifier) @property)

; Punctuation
[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

[
  ","
  "."
  ":"
] @punctuation.delimiter
