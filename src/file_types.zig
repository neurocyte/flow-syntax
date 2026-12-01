const file_type = @import("file_type.zig");
const options = @import("build_options");
const FirstLineMatch = file_type.FirstLineMatch;

pub const agda = .{
    .enabled = options.lang_agda,
    .description = "Agda",
    .extensions = .{"agda"},
    .comment = "--",
};

pub const @"asm" = .{
    .enabled = options.lang_asm,
    .description = "Assembly (asm)",
    .icon = "",
    .extensions = .{ "s", "S", "asm", "assembly" },
    .comment = "#",
    .highlights = "tree-sitter-asm/queries/asm/highlights.scm",
    .injections = "tree-sitter-asm/queries/asm/injections.scm",
};

pub const asciidoc = .{
    .enabled = options.lang_asciidoc,
    .description = "AsciiDoc",
    .extensions = .{ "adoc", "asciidoc", "asc" },
    .comment = "//",
    .highlights = "tree-sitter-asciidoc/tree-sitter-asciidoc/queries/highlights.scm",
    .injections = "tree-sitter-asciidoc/tree-sitter-asciidoc/queries/injections.scm",
};

pub const asciidoc_inline = .{
    .enabled = options.lang_asciidoc_inline,
    .description = "AsciiDoc (inline)",
    .extensions = .{},
    .comment = "//",
    .highlights = "tree-sitter-asciidoc/tree-sitter-asciidoc_inline/queries/highlights.scm",
    .injections = "tree-sitter-asciidoc/tree-sitter-asciidoc_inline/queries/injections.scm",
};

pub const astro = .{
    .enabled = options.lang_astro,
    .description = "Astro",
    .icon = "",
    .extensions = .{"astro"},
    .comment = "//",
};

pub const awk = .{
    .enabled = options.lang_awk,
    .description = "Awk",
    .icon = "",
    .extensions = .{ "awk", "gawk" },
    .comment = "#",
};

pub const bash = .{
    .enabled = options.lang_bash,
    .description = "Bash",
    .color = 0x3e474a,
    .icon = "󱆃",
    .extensions = .{ "sh", "bash", ".profile" },
    .comment = "#",
    .first_line_matches = FirstLineMatch{ .prefix = "#!", .content = "sh" },
};

pub const bibtex = .{
    .enabled = options.lang_bibtex,
    .description = "BibTeX",
    .color = 0xcbcb41,
    .icon = "󱉟",
    .extensions = .{"bib"},
    .comment = "%",
};

pub const c = .{
    .enabled = options.lang_c,
    .description = "C",
    .icon = "",
    .extensions = .{"c"},
    .comment = "//",
    .parser = @import("file_type.zig").Parser("c"),
};

pub const c3 = .{
    .enabled = options.lang_c3,
    .description = "C3",
    .color = 0x2d8efc,
    .icon = "C3",
    .extensions = .{"c3"},
    .comment = "//",
};

pub const @"c-sharp" = .{
    .enabled = options.lang_c_sharp,
    .description = "C#",
    .color = 0x68217a,
    .icon = "󰌛",
    .extensions = .{"cs"},
    .comment = "//",
};

pub const capnp = .{
    .enabled = options.lang_capnp,
    .description = "Cap'n Proto",
    .extensions = .{"capnp"},
    .comment = "#",
    .highlights = "nvim-treesitter/runtime/queries/capnp/highlights.scm",
    .injections = "nvim-treesitter/runtime/queries/capnp/injections.scm",
};

pub const comment = .{
    .enabled = options.lang_comment,
    .description = "Comment tags",
    .icon = "#",
    .extensions = .{},
    .comment = "#",
    .highlights = "nvim-treesitter/runtime/queries/comment/highlights.scm",
};

pub const conf = .{
    .enabled = options.lang_conf,
    .description = "Config",
    .color = 0x000000,
    .icon = "",
    .extensions = .{ "conf", "log", "config", ".gitconfig", "gui_config" },
    .highlights = fish.highlights,
    .comment = "#",
    .parser = fish.parser,
};

pub const cmake = .{
    .enabled = options.lang_cmake,
    .description = "CMake",
    .color = 0x004078,
    .icon = "",
    .extensions = .{ "CMakeLists.txt", "cmake", "cmake.in" },
    .comment = "#",
    .highlights = "queries/cmake/highlights.scm",
    .injections = "queries/cmake/injections.scm",
};

pub const cpp = .{
    .enabled = options.lang_cpp,
    .description = "C++",
    .color = 0x9c033a,
    .icon = "",
    .extensions = .{ "cc", "cpp", "cxx", "hpp", "hxx", "h", "ipp", "ixx" },
    .comment = "//",
    .highlights_list = .{
        "tree-sitter-c/queries/highlights.scm",
        "tree-sitter-cpp/queries/highlights.scm",
    },
    .injections = "tree-sitter-cpp/queries/injections.scm",
};

pub const csproj = .{
    .enabled = options.lang_csproj,
    .description = "C# Project",
    .color = 0x68217a,
    .icon = "󰌛",
    .extensions = .{"csproj"},
    .comment = "<!--",
    .highlights = "tree-sitter-xml/queries/xml/highlights.scm",
    .parser = xml.parser,
};

pub const css = .{
    .enabled = options.lang_css,
    .description = "CSS",
    .color = 0x3d8fc6,
    .icon = "󰌜",
    .extensions = .{"css"},
    .comment = "//",
};

pub const d = .{
    .enabled = options.lang_d,
    .description = "D",
    .color = 0xF54927,
    .icon = "",
    .extensions = .{ "d", "di" },
    .comment = "//",
    .highlights = "queries/d/highlights.scm",
    .injections = "queries/d/injections.scm",
};

pub const devicetree = .{
    .enabled = options.lang_devicetree,
    .description = "Device Tree",
    .extensions = .{ "dts", "dtsi", "dtso", "overlay" },
    .comment = "//",
    .highlights = "nvim-treesitter/runtime/queries/devicetree/highlights.scm",
    .injections = "nvim-treesitter/runtime/queries/devicetree/injections.scm",
};

pub const diff = .{
    .enabled = options.lang_diff,
    .description = "Diff",
    .extensions = .{ "diff", "patch", "rej" },
    .comment = "#",
    .highlights = "queries/diff/highlights.scm",
};

pub const dockerfile = .{
    .enabled = options.lang_dockerfile,
    .description = "Docker",
    .color = 0x019bc6,
    .icon = "",
    .extensions = .{ "Dockerfile", "dockerfile", "docker", "Containerfile", "container" },
    .comment = "#",
};

pub const dot = .{
    .enabled = options.lang_dot,
    .description = "Graphviz DOT",
    .color = 0x30638e,
    .icon = "󱁉",
    .extensions = .{ "dot", "gv" },
    .comment = "//",
    .highlights = "nvim-treesitter/runtime/queries/dot/highlights.scm",
    .injections = "nvim-treesitter/runtime/queries/dot/injections.scm",
};

pub const dtd = .{
    .enabled = options.lang_dtd,
    .description = "DTD",
    .icon = "󰗀",
    .extensions = .{"dtd"},
    .comment = "<!--",
    .highlights = "tree-sitter-xml/queries/dtd/highlights.scm",
};

pub const elixir = .{
    .enabled = options.lang_elixir,
    .description = "Elixir",
    .color = 0x4e2a8e,
    .icon = "",
    .extensions = .{ "ex", "exs" },
    .comment = "#",
    .highlights = "nvim-treesitter/runtime/queries/elixir/highlights.scm",
    .injections = "nvim-treesitter/runtime/queries/elixir/injections.scm",
};

pub const elm = .{
    .enabled = options.lang_elm,
    .description = "Elm",
    .color = 0x0e76ad,
    .icon = "",
    .extensions = .{"elm"},
    .comment = "--",
    .injections = "tree-sitter-elm/queries/injections.scm",
};

pub const fish = .{
    .enabled = options.lang_fish,
    .description = "Fish",
    .extensions = .{"fish"},
    .comment = "#",
    .parser = @import("file_type.zig").Parser("fish"),
    .highlights = "tree-sitter-fish/queries/highlights.scm",
};

pub const @"flow-script" = .{
    .enabled = options.lang_flow_script,
    .description = "Flow Control script",
    .icon = "󰯂",
    .extensions = .{"flow"},
    .highlights = fish.highlights,
    .comment = "#",
    .parser = fish.parser,
};

pub const fortran = .{
    .enabled = options.lang_fortran,
    .description = "Fortran",
    .color = 0x734f96,
    .icon = "",
    .extensions = .{ "f", "for", "f90", "f95", "f03", "f08", "f18", "F", "F90", "F95", "F03", "F08", "F18" },
    .comment = "!",
    .highlights = "nvim-treesitter/runtime/queries/fortran/highlights.scm",
    .injections = "nvim-treesitter/runtime/queries/fortran/injections.scm",
};

pub const fsharp = .{
    .enabled = options.lang_fsharp,
    .description = "F#",
    .color = 0x378bba,
    .icon = "",
    .extensions = .{"fs"},
    .comment = "//",
};

pub const gdscript = .{
    .enabled = options.lang_gdscript,
    .description = "GDScript",
    .color = 0x447da9,
    .icon = "",
    .extensions = .{"gd"},
    .comment = "#",
    .highlights = "nvim-treesitter/runtime/queries/gdscript/highlights.scm",
    .injections = "nvim-treesitter/runtime/queries/gdscript/injections.scm",
};

pub const gdshader = .{
    .enabled = options.lang_gdshader,
    .description = "Godot Shader",
    .color = 0x447da9,
    .icon = "",
    .extensions = .{ "gdshader", "gdshaderinc" },
    .comment = "//",
    .highlights = "nvim-treesitter/runtime/queries/gdshader/highlights.scm",
    .injections = "nvim-treesitter/runtime/queries/gdshader/injections.scm",
};

pub const @"git-rebase" = .{
    .enabled = options.lang_git_rebase,
    .description = "Git (rebase)",
    .color = 0xf34f29,
    .icon = "",
    .extensions = .{"git-rebase-todo"},
    .comment = "#",
};

pub const gitcommit = .{
    .enabled = options.lang_gitcommit,
    .description = "Git (commit)",
    .color = 0xf34f29,
    .icon = "",
    .extensions = .{"COMMIT_EDITMSG"},
    .comment = "#",
    .injections = "tree-sitter-gitcommit/queries/injections.scm",
};

pub const gleam = .{
    .enabled = options.lang_gleam,
    .description = "Gleam",
    .color = 0xffaff3,
    .icon = "󰦥",
    .extensions = .{"gleam"},
    .comment = "//",
};

pub const glsl = .{
    .enabled = options.lang_glsl,
    .description = "glsl",
    .icon = "",
    .extensions = .{"glsl"},
    .comment = "//",
    .highlights = "tree-sitter-c/queries/highlights.scm",
    .parser = c.parser,
};

pub const go = .{
    .enabled = options.lang_go,
    .description = "Go",
    .color = 0x00acd7,
    .icon = "󰟓",
    .extensions = .{"go"},
    .comment = "//",
};

pub const @"godot-resource" = .{
    .enabled = options.lang_godot_resource,
    .description = "Godot Resource",
    .color = 0x447da9,
    .icon = "",
    .extensions = .{ "tres", "tscn", "godot" },
    .comment = ";",
    .highlights = "nvim-treesitter/runtime/queries/godot_resource/highlights.scm",
    .injections = "nvim-treesitter/runtime/queries/godot_resource/injections.scm",
};

pub const hare = .{
    .enabled = options.lang_hare,
    .description = "Hare",
    .extensions = .{"ha"},
    .comment = "//",
};

pub const haskell = .{
    .enabled = options.lang_haskell,
    .description = "Haskell",
    .color = 0x5E5185,
    .icon = "󰲒",
    .extensions = .{"hs"},
    .comment = "--",
};

pub const hcl = .{
    .enabled = options.lang_hcl,
    .description = "Terraform/HCL",
    .color = 0x8956c4,
    .icon = "",
    .extensions = .{ "hcl", "tf", "tfvars" },
    .comment = "#",
    .highlights = "nvim-treesitter/runtime/queries/hcl/highlights.scm",
    .injections = "nvim-treesitter/runtime/queries/hcl/injections.scm",
};

pub const heex = .{
    .enabled = options.lang_heex,
    .description = "HEEx",
    .color = 0x4e2a8e,
    .icon = "",
    .extensions = .{"heex"},
    .comment = "<%!--",
    .highlights = "nvim-treesitter/runtime/queries/heex/highlights.scm",
    .injections = "nvim-treesitter/runtime/queries/heex/injections.scm",
};

pub const html = .{
    .enabled = options.lang_html,
    .description = "HTML",
    .color = 0xe54d26,
    .icon = "󰌝",
    .extensions = .{"html"},
    .comment = "<!--",
    .injections = "tree-sitter-html/queries/injections.scm",
};

pub const superhtml = .{
    .enabled = options.lang_superhtml,
    .description = "SuperHTML",
    .color = 0xe54d26,
    .icon = "󰌝",
    .extensions = .{"shtml"},
    .comment = "<!--",
    .highlights = "tree-sitter-superhtml/tree-sitter-superhtml/queries/highlights.scm",
    .injections = "tree-sitter-superhtml/tree-sitter-superhtml/queries/injections.scm",
};

pub const hurl = .{
    .enabled = options.lang_hurl,
    .description = "Hurl",
    .color = 0xff0087,
    .icon = "",
    .extensions = .{"hurl"},
    .comment = "#",
    .highlights = "nvim-treesitter/runtime/queries/hurl/highlights.scm",
    .injections = "nvim-treesitter/runtime/queries/hurl/injections.scm",
};

pub const idris = .{
    .enabled = options.lang_idris,
    .description = "Idris",
    .color = 0xb30000,
    .extensions = .{"idr"},
    .comment = "--",
    .highlights = "nvim-treesitter/runtime/queries/idris/highlights.scm",
    .injections = "nvim-treesitter/runtime/queries/idris/injections.scm",
};

pub const ink = .{
    .enabled = options.lang_ink,
    .description = "Ink",
    .icon = "i",
    .extensions = .{"ink"},
    .comment = "//",
};

pub const java = .{
    .enabled = options.lang_java,
    .description = "Java",
    .color = 0xEA2D2E,
    .icon = "",
    .extensions = .{"java"},
    .comment = "//",
};

pub const javascript = .{
    .enabled = options.lang_javascript,
    .description = "JavaScript",
    .color = 0xf0db4f,
    .icon = "󰌞",
    .extensions = .{"js"},
    .comment = "//",
    .injections = "tree-sitter-javascript/queries/injections.scm",
};

pub const jsdoc = .{
    .enabled = options.lang_jsdoc,
    .description = "JSDoc",
    .color = 0xf0db4f,
    .icon = "󰌞",
    .extensions = .{},
    .comment = "//",
};

pub const json = .{
    .enabled = options.lang_json,
    .description = "JSON",
    .extensions = .{"json"},
    .comment = "//",
};

pub const julia = .{
    .enabled = options.lang_julia,
    .description = "Julia",
    .color = 0x4D64AE,
    .icon = "",
    .extensions = .{"jl"},
    .comment = "#",
};

pub const just = .{
    .enabled = options.lang_just,
    .description = "Just",
    .color = 0x6d8086,
    .icon = "",
    .extensions = .{ "justfile", "Justfile", ".justfile", "just" },
    .comment = "#",
    .highlights = "tree-sitter-just/queries/just/highlights.scm",
    .injections = "tree-sitter-just/queries/just/injections.scm",
};

pub const kdl = .{
    .enabled = options.lang_kdl,
    .description = "KDL",
    .color = 0x000000,
    .icon = "",
    .extensions = .{"kdl"},
    .comment = "//",
};

pub const kotlin = .{
    .enabled = options.lang_kotlin,
    .description = "Kotlin",
    .color = 0x664ACC,
    .icon = "",
    .extensions = .{"kt"},
    .comment = "//",
    .highlights = "tree-sitter-kotlin/queries/highlights.scm",
};

pub const latex = .{
    .enabled = options.lang_latex,
    .description = "LaTeX",
    .color = 0x008080,
    .icon = "",
    .extensions = .{ "tex", "aux", "sty", "cls" },
    .comment = "%",
    .highlights = "nvim-treesitter/runtime/queries/latex/highlights.scm",
    .injections = "nvim-treesitter/runtime/queries/latex/injections.scm",
};

pub const commonlisp = .{
    .enabled = options.lang_commonlisp,
    .description = "Lisp",
    .color = 0xFFFFFF,
    .icon = "",
    .extensions = .{ "lisp", "ls", "el" },
    .comment = ";",
    .highlights = "nvim-treesitter/runtime/queries/commonlisp/highlights.scm",
    .injections = "nvim-treesitter/runtime/queries/commonlisp/injections.scm",
};

pub const llvm = .{
    .enabled = options.lang_llvm,
    .description = "Llvm",
    .icon = "",
    .extensions = .{ "llvm", "ll" },
    .comment = ";",
    .highlights = "nvim-treesitter/runtime/queries/llvm/highlights.scm",
    .injections = "nvim-treesitter/runtime/queries/llvm/injections.scm",
};

pub const lua = .{
    .enabled = options.lang_lua,
    .description = "Lua",
    .color = 0x02027d,
    .icon = "󰢱",
    .extensions = .{"lua"},
    .comment = "--",
    .injections = "tree-sitter-lua/queries/injections.scm",
    .first_line_matches = FirstLineMatch{ .prefix = "--", .content = "lua" },
};

pub const mail = .{
    .enabled = options.lang_mail,
    .description = "E-Mail",
    .icon = "󰇮",
    .extensions = .{ "eml", "mbox" },
    .comment = ">",
    .first_line_matches = FirstLineMatch{ .prefix = "From" },
};

pub const make = .{
    .enabled = options.lang_make,
    .description = "Make",
    .extensions = .{ "makefile", "Makefile", "MAKEFILE", "GNUmakefile", "mk", "mak", "dsp" },
    .comment = "#",
};

pub const markdown = .{
    .enabled = options.lang_markdown,
    .description = "Markdown",
    .color = 0x000000,
    .icon = "󰍔",
    .extensions = .{"md"},
    .comment = "<!--",
    .highlights = "tree-sitter-markdown/tree-sitter-markdown/queries/highlights.scm",
    .injections = "tree-sitter-markdown/tree-sitter-markdown/queries/injections.scm",
};

pub const @"markdown-inline" = .{
    .enabled = options.lang_markdown_inline,
    .description = "Markdown (inline)",
    .color = 0x000000,
    .icon = "󰍔",
    .extensions = .{},
    .comment = "<!--",
    .highlights = "tree-sitter-markdown/tree-sitter-markdown-inline/queries/highlights.scm",
    .injections = "tree-sitter-markdown/tree-sitter-markdown-inline/queries/injections.scm",
};

pub const mojo = .{
    .enabled = options.lang_mojo,
    .description = "Mojo",
    .color = 0xff4c1f,
    .icon = "",
    .extensions = .{ "mojo", "🔥" },
    .comment = "#",
    .injections = "tree-sitter-mojo/queries/injections.scm",
};

pub const nasm = .{
    .enabled = options.lang_nasm,
    .description = "Assembly (nasm)",
    .icon = "",
    .extensions = .{"nasm"},
    .comment = "#",
    .injections = "tree-sitter-nasm/queries/injections.scm",
};

pub const nickel = .{
    .enabled = options.lang_nickel,
    .description = "Nickel",
    .color = 0xe1c3fd,
    .icon = "",
    .extensions = .{"ncl"},
    .comment = "#",
    .injections = "tree-sitter-nickel/queries/injections.scm",
};

pub const nim = .{
    .enabled = options.lang_nim,
    .description = "Nim",
    .color = 0xffe953,
    .icon = "",
    .extensions = .{"nim"},
    .comment = "#",
};

pub const nimble = .{
    .enabled = options.lang_nimble,
    .description = "Nimble (nim)",
    .color = 0xffe953,
    .icon = "",
    .extensions = .{"nimble"},
    .highlights = toml.highlights,
    .comment = "#",
    .parser = toml.parser,
};

pub const ninja = .{
    .enabled = options.lang_ninja,
    .description = "Ninja",
    .extensions = .{"ninja"},
    .comment = "#",
};

pub const nix = .{
    .enabled = options.lang_nix,
    .description = "Nix",
    .color = 0x5277C3,
    .icon = "󱄅",
    .extensions = .{"nix"},
    .comment = "#",
    .injections = "tree-sitter-nix/queries/injections.scm",
};

pub const nu = .{
    .enabled = options.lang_nu,
    .description = "Nushell",
    .color = 0x3AA675,
    .icon = ">",
    .extensions = .{ "nu", "nushell" },
    .comment = "#",
    .highlights = "tree-sitter-nu/queries/nu/highlights.scm",
    .injections = "tree-sitter-nu/queries/nu/injections.scm",
};

pub const objc = .{
    .enabled = options.lang_objc,
    .description = "Objective-C",
    .color = 0xE95325,
    .icon = "",
    .extensions = .{ "m", "objc" },
    .comment = "//",
    .highlights_list = .{
        "tree-sitter-c/queries/highlights.scm",
        "tree-sitter-objc/queries/highlights.scm",
    },
    .injections = "tree-sitter-objc/queries/injections.scm",
};

pub const ocaml = .{
    .enabled = options.lang_ocaml,
    .description = "OCaml",
    .color = 0xF18803,
    .icon = "",
    .extensions = .{ "ml", "mli" },
    .comment = "(*",
};

pub const odin = .{
    .enabled = options.lang_odin,
    .description = "Odin",
    .extensions = .{"odin"},
    .comment = "//",
    .injections = "tree-sitter-odin/queries/injections.scm",
};

pub const openscad = .{
    .enabled = options.lang_openscad,
    .description = "OpenSCAD",
    .color = 0x000000,
    .icon = "󰻫",
    .extensions = .{"scad"},
    .comment = "//",
    .injections = "tree-sitter-openscad/queries/injections.scm",
};

pub const org = .{
    .enabled = options.lang_org,
    .description = "Org Mode",
    .icon = "",
    .extensions = .{"org"},
    .comment = "#",
};

pub const pascal = .{
    .enabled = options.lang_pascal,
    .description = "Pascal",
    .extensions = .{ "pas", "pp", "dpr", "lpr", "dpk" },
    .comment = "//",
    .highlights = "nvim-treesitter/runtime/queries/pascal/highlights.scm",
    .injections = "nvim-treesitter/runtime/queries/pascal/injections.scm",
};

pub const perl = .{
    .enabled = options.lang_perl,
    .description = "Perl",
    .color = 0x005c81,
    .icon = "",
    .extensions = .{ "pl", "pm", "t" },
    .comment = "#",
    .injections = "tree-sitter-perl/queries/injections.scm",
};

pub const php = .{
    .enabled = options.lang_php,
    .description = "PHP",
    .color = 0x6181b6,
    .icon = "󰌟",
    .extensions = .{"php"},
    .comment = "//",
    .injections = "tree-sitter-php/queries/injections.scm",
};

pub const po = .{
    .enabled = options.lang_po,
    .description = "Gettext (po)",
    .icon = "",
    .extensions = .{"po"},
    .comment = "#",
    .injections = "tree-sitter-po/queries/injections.scm",
};

pub const powershell = .{
    .enabled = options.lang_powershell,
    .description = "PowerShell",
    .color = 0x0873c5,
    .icon = "",
    .extensions = .{"ps1"},
    .comment = "#",
};

pub const prolog = .{
    .enabled = options.lang_prolog,
    .description = "Prolog",
    .color = 0xe4b854,
    .icon = "",
    .extensions = .{ "pro", "prolog" },
    .comment = "%",
    .highlights = "tree-sitter-prolog/tree-sitter-prolog/queries/highlights.scm",
};

pub const props = .{
    .enabled = options.lang_props,
    .description = "MSBuild Properties",
    .icon = "",
    .extensions = .{"Directory.Build.props"},
    .comment = "<!--",
    .highlights = "tree-sitter-xml/queries/xml/highlights.scm",
    .parser = xml.parser,
};

pub const proto = .{
    .enabled = options.lang_proto,
    .description = "protobuf (proto)",
    .extensions = .{"proto"},
    .comment = "//",
};

pub const purescript = .{
    .enabled = options.lang_purescript,
    .description = "PureScript",
    .color = 0x14161a,
    .icon = "",
    .extensions = .{"purs"},
    .comment = "--",
    .injections = "tree-sitter-purescript/queries/injections.scm",
};

pub const python = .{
    .enabled = options.lang_python,
    .description = "Python",
    .color = 0xffd845,
    .icon = "󰌠",
    .extensions = .{ "py", "pyi" },
    .comment = "#",
    .first_line_matches = FirstLineMatch{ .prefix = "#!", .content = "python" },
};

pub const regex = .{
    .enabled = options.lang_regex,
    .description = "Regular expression",
    .extensions = .{},
    .comment = "#",
};

pub const roc = .{
    .enabled = options.lang_roc,
    .description = "Roc",
    .color = 0x7c38f5,
    .extensions = .{"roc"},
    .comment = "#",
    .injections = "tree-sitter-roc/queries/injections.scm",
};

pub const rpmbash = .{
    .enabled = options.lang_rpmbash,
    .description = "RPM spec (bash)",
    .color = 0xff0000,
    .icon = "󱄛",
    .extensions = .{},
    .comment = "#",
    .highlights = "tree-sitter-rpmspec/rpmbash/queries/highlights.scm",
};

pub const rpmspec = .{
    .enabled = options.lang_rpmspec,
    .description = "RPM spec",
    .color = 0xff0000,
    .icon = "󱄛",
    .extensions = .{"spec"},
    .comment = "#",
    .highlights = "tree-sitter-rpmspec/rpmspec/queries/highlights.scm",
    .injections = "tree-sitter-rpmspec/rpmspec/queries/injections.scm",
};

pub const rst = .{
    .enabled = options.lang_rst,
    .description = "reStructuredText",
    .extensions = .{"rst"},
    .comment = "..",
    .highlights = "nvim-treesitter/runtime/queries/rst/highlights.scm",
    .injections = "nvim-treesitter/runtime/queries/rst/injections.scm",
};

pub const ruby = .{
    .enabled = options.lang_ruby,
    .description = "Ruby",
    .color = 0xd91404,
    .icon = "󰴭",
    .extensions = .{"rb"},
    .comment = "#",
};

pub const rust = .{
    .enabled = options.lang_rust,
    .description = "Rust",
    .color = 0x000000,
    .icon = "󱘗",
    .extensions = .{"rs"},
    .comment = "//",
    .highlights = "queries/rust/highlights.scm",
    .injections = "queries/rust/injections.scm",
};

pub const query = .{
    .enabled = options.lang_query,
    .description = "Query (tree-sitter)",
    .extensions = .{"scm"},
    .comment = ";",
    .highlights = "tree-sitter-query/queries/query/highlights.scm",
    .injections = "tree-sitter-query/queries/query/injections.scm",
};

pub const scheme = .{
    .enabled = options.lang_scheme,
    .description = "Scheme",
    .extensions = .{ "scm", "ss", "scheme" },
    .comment = ";",
};

// pub const scala = .{};

pub const scss = .{
    .enabled = options.lang_scss,
    .description = "SCSS",
    .color = 0xc6538c,
    .icon = "",
    .extensions = .{"scss"},
    .comment = "//",
    .highlights_list = .{
        "nvim-treesitter/runtime/queries/css/highlights.scm",
        "nvim-treesitter/runtime/queries/scss/highlights.scm",
    },
};

pub const sql = .{
    .enabled = options.lang_sql,
    .description = "SQL",
    .icon = "󰆼",
    .extensions = .{"sql"},
    .comment = "--",
};

pub const @"ssh-config" = .{
    .enabled = options.lang_ssh_config,
    .description = "SSH config",
    .extensions = .{".ssh/config"},
    .comment = "#",
};

pub const supermd = .{
    .enabled = options.lang_supermd,
    .description = "SuperMD",
    .color = 0xf7a41d,
    .icon = "󰍔",
    .extensions = .{"smd"},
    .comment = "<!--",
    .highlights = "tree-sitter-supermd/tree-sitter/supermd/queries/highlights.scm",
    .injections = "tree-sitter-supermd/tree-sitter/supermd/queries/injections.scm",
};

pub const supermd_inline = .{
    .enabled = options.lang_supermd_inline,
    .description = "SuperMD (inline)",
    .color = 0xf7a41d,
    .icon = "󰍔",
    .extensions = .{},
    .comment = "<!--",
    .highlights = "tree-sitter-supermd/tree-sitter/supermd-inline/queries/highlights.scm",
    .injections = "tree-sitter-supermd/tree-sitter/supermd-inline/queries/injections.scm",
};

pub const svelte = .{
    .enabled = options.lang_svelte,
    .description = "Svelte",
    .color = 0xff3e00,
    .icon = "",
    .extensions = .{"svelte"},
    .comment = "<!--",
    .highlights_list = .{
        "nvim-treesitter/runtime/queries/html_tags/highlights.scm",
        "nvim-treesitter/runtime/queries/html/highlights.scm",
        "nvim-treesitter/runtime/queries/svelte/highlights.scm",
    },
    .injections_list = .{
        "nvim-treesitter/runtime/queries/html_tags/injections.scm",
        "nvim-treesitter/runtime/queries/svelte/injections.scm",
    },
};

pub const svg = .{
    .enabled = options.lang_svg,
    .description = "SVG",
    .color = 0xffb13b,
    .icon = "󰜡",
    .extensions = .{"svg"},
    .comment = "<!--",
    .highlights = "tree-sitter-xml/queries/xml/highlights.scm",
    .parser = xml.parser,
};

pub const swift = .{
    .enabled = options.lang_swift,
    .description = "Swift",
    .color = 0xf05138,
    .icon = "󰛥",
    .extensions = .{ "swift", "swiftinterface" },
    .comment = "//",
};

pub const systemverilog = .{
    .enabled = options.lang_systemverilog,
    .description = "SystemVerilog",
    .extensions = .{ "sv", "svh", "v", "vh" },
    .comment = "//",
    .highlights = "nvim-treesitter/runtime/queries/systemverilog/highlights.scm",
    .injections = "nvim-treesitter/runtime/queries/systemverilog/injections.scm",
};

pub const thrift = .{
    .enabled = options.lang_thrift,
    .description = "Thrift",
    .extensions = .{"thrift"},
    .comment = "//",
    .highlights = "nvim-treesitter/runtime/queries/thrift/highlights.scm",
    .injections = "nvim-treesitter/runtime/queries/thrift/injections.scm",
};

pub const toml = .{
    .enabled = options.lang_toml,
    .description = "TOML",
    .extensions = .{ "toml", "ini" },
    .comment = "#",
    .highlights = "tree-sitter-toml/queries/highlights.scm",
    .parser = @import("file_type.zig").Parser("toml"),
};

pub const tsx = .{
    .enabled = options.lang_tsx,
    .description = "TypeScript (TSX)",
    .color = 0x1354bf,
    .icon = "",
    .extensions = .{"tsx"},
    .comment = "//",
    .highlights_list = .{
        "tree-sitter-javascript/queries/highlights.scm",
        "tree-sitter-javascript/queries/highlights-jsx.scm",
        "tree-sitter-typescript/queries/highlights.scm",
    },
    .injections = "tree-sitter-javascript/queries/injections.scm",
};

pub const typescript = .{
    .enabled = options.lang_typescript,
    .description = "TypeScript",
    .color = 0x007acc,
    .icon = "󰛦",
    .extensions = .{"ts"},
    .comment = "//",
    .highlights_list = .{
        "tree-sitter-javascript/queries/highlights.scm",
        "tree-sitter-typescript/queries/highlights.scm",
    },
    .injections = "tree-sitter-javascript/queries/injections.scm",
};

pub const typst = .{
    .enabled = options.lang_typst,
    .description = "Typst",
    .color = 0x23b6bc,
    .icon = "t",
    .extensions = .{ "typst", "typ" },
    .comment = "//",
    .highlights = "tree-sitter-typst/queries/typst/highlights.scm",
    .injections = "tree-sitter-typst/queries/typst/injections.scm",
};

pub const unison = .{
    .enabled = options.lang_unison,
    .description = "Unison",
    .icon = "U",
    .extensions = .{"u"},
    .comment = "--",
    .highlights = "nvim-treesitter/runtime/queries/unison/highlights.scm",
    .injections = "nvim-treesitter/runtime/queries/unison/injections.scm",
};

pub const uxntal = .{
    .enabled = options.lang_uxntal,
    .description = "Uxntal",
    .extensions = .{"tal"},
    .comment = "(",
};

pub const v = .{
    .enabled = options.lang_v,
    .description = "V",
    .color = 0x5d86be,
    .icon = "V",
    .extensions = .{ "v", "vv", "vsh", "v.mod" },
    .comment = "//",
    .highlights = "nvim-treesitter/runtime/queries/v/highlights.scm",
    .injections = "nvim-treesitter/runtime/queries/v/injections.scm",
};

pub const vim = .{
    .enabled = options.lang_vim,
    .description = "Vimscript",
    .color = 0x007f00,
    .icon = "",
    .extensions = .{"vim"},
    .comment = "\"",
    .highlights = "tree-sitter-vim/queries/vim/highlights.scm",
    .injections = "tree-sitter-vim/queries/vim/injections.scm",
};

pub const vue = .{
    .enabled = options.lang_vue,
    .description = "Vue",
    .color = 0x44b782,
    .icon = "",
    .extensions = .{"vue"},
    .comment = "//",
    .highlights_list = .{
        "tree-sitter-vue/queries/html_tags/highlights.scm",
        "tree-sitter-vue/queries/vue/highlights.scm",
    },
    .injections_list = .{
        "tree-sitter-vue/queries/html_tags/injections.scm",
        "tree-sitter-vue/queries/vue/injections.scm",
    },
};

pub const wat = .{
    .enabled = options.lang_wat,
    .description = "WebAssembly Text Format",
    .color = 0x654ff0,
    .icon = "",
    .extensions = .{"wat"},
    .comment = ";;",
};

pub const wgsl = .{
    .enabled = options.lang_wgsl,
    .description = "WGSL",
    .color = 0x005a9c,
    .icon = "",
    .extensions = .{"wgsl"},
    .comment = "//",
    .highlights = "nvim-treesitter/runtime/queries/wgsl/highlights.scm",
    .injections = "nvim-treesitter/runtime/queries/wgsl/injections.scm",
};

pub const wikitext = .{
    .enabled = options.lang_wikitext,
    .description = "MediaWiki",
    .icon = "󰖬",
    .extensions = .{ "wikitext", "mediawiki", "wikimedia" },
    .comment = "<!--",
    .injections = "tree-sitter-wikitext/queries/injections.scm",
};

pub const xml = .{
    .enabled = options.lang_xml,
    .description = "XML",
    .icon = "󰗀",
    .extensions = .{"xml"},
    .comment = "<!--",
    .highlights = "tree-sitter-xml/queries/xml/highlights.scm",
    .first_line_matches = FirstLineMatch{ .prefix = "<?xml " },
    .parser = @import("file_type.zig").Parser("xml"),
};

pub const yaml = .{
    .enabled = options.lang_yaml,
    .description = "YAML",
    .color = 0x000000,
    .icon = "",
    .extensions = .{ "yaml", "yml" },
    .comment = "#",
    .highlights = "nvim-treesitter/runtime/queries/yaml/highlights.scm",
};

pub const zig = .{
    .enabled = options.lang_zig,
    .description = "Zig",
    .color = 0xf7a41d,
    .icon = "",
    .extensions = .{ "zig", "zon" },
    .comment = "//",
    .injections = "tree-sitter-zig/queries/injections.scm",
};

pub const ziggy = .{
    .enabled = options.lang_ziggy,
    .description = "Ziggy",
    .color = 0xf7a41d,
    .icon = "",
    .extensions = .{ "ziggy", "zgy" },
    .comment = "//",
    .highlights = "tree-sitter-ziggy/tree-sitter-ziggy/queries/highlights.scm",
};

pub const @"ziggy-schema" = .{
    .enabled = options.lang_ziggy_schema,
    .description = "Ziggy (schema)",
    .color = 0xf7a41d,
    .icon = "",
    .extensions = .{ "ziggy-schema", "zgy-schema", ".ziggy-schema" },
    .comment = "//",
    .highlights = "tree-sitter-ziggy/tree-sitter-ziggy-schema/queries/highlights.scm",
};
