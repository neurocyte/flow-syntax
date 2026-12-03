const std = @import("std");
const builtin = @import("builtin");

pub fn build(b: *std.Build) void {
    const use_tree_sitter = b.option(bool, "use_tree_sitter", "Enable tree-sitter (default: yes)") orelse true;
    const use_llvm = b.option(bool, "use-llvm", "Enable llvm backend (default: none)");

    const all = b.option(bool, "all-langs", "Enable all languages") orelse true;
    const lang_agda = lang_opt(b, "agda") orelse all;
    const lang_asm = lang_opt(b, "asm") orelse all;
    const lang_asciidoc = lang_opt(b, "asciidoc") orelse all;
    const lang_asciidoc_inline = lang_opt(b, "asciidoc_inline") orelse all;
    const lang_astro = lang_opt(b, "astro") orelse all;
    const lang_awk = lang_opt(b, "awk") orelse all;
    const lang_bash = lang_opt(b, "bash") orelse all;
    const lang_bibtex = lang_opt(b, "bibtex") orelse all;
    const lang_c = lang_opt(b, "c") orelse all;
    const lang_c3 = lang_opt(b, "c3") orelse all;
    const lang_c_sharp = lang_opt(b, "c-sharp") orelse all;
    const lang_capnp = lang_opt(b, "capnp") orelse all;
    const lang_comment = lang_opt(b, "comment") orelse all;
    const lang_conf = lang_opt(b, "conf") orelse all;
    const lang_cmake = lang_opt(b, "cmake") orelse all;
    const lang_cpp = lang_opt(b, "cpp") orelse all;
    const lang_csproj = lang_opt(b, "csproj") orelse all;
    const lang_css = lang_opt(b, "css") orelse all;
    const lang_d = lang_opt(b, "d") orelse all;
    const lang_devicetree = lang_opt(b, "devicetree") orelse all;
    const lang_diff = lang_opt(b, "diff") orelse all;
    const lang_dockerfile = lang_opt(b, "dockerfile") orelse all;
    const lang_dot = lang_opt(b, "dot") orelse all;
    const lang_dtd = lang_opt(b, "dtd") orelse all;
    const lang_elixir = lang_opt(b, "elixir") orelse all;
    const lang_elm = lang_opt(b, "elm") orelse all;
    const lang_fish = lang_opt(b, "fish") orelse all;
    const lang_flow_script = lang_opt(b, "flow-script") orelse all;
    const lang_fortran = lang_opt(b, "fortran") orelse all;
    const lang_fsharp = lang_opt(b, "fsharp") orelse all;
    const lang_gdscript = lang_opt(b, "gdscript") orelse all;
    const lang_gdshader = lang_opt(b, "gdshader") orelse all;
    const lang_git_rebase = lang_opt(b, "git-rebase") orelse all;
    const lang_gitcommit = lang_opt(b, "gitcommit") orelse all;
    const lang_gleam = lang_opt(b, "gleam") orelse all;
    const lang_glsl = lang_opt(b, "glsl") orelse all;
    const lang_go = lang_opt(b, "go") orelse all;
    const lang_godot_resource = lang_opt(b, "godot-resource") orelse all;
    const lang_hare = lang_opt(b, "hare") orelse all;
    const lang_haskell = lang_opt(b, "haskell") orelse all;
    const lang_hcl = lang_opt(b, "hcl") orelse all;
    const lang_heex = lang_opt(b, "heex") orelse all;
    const lang_html = lang_opt(b, "html") orelse all;
    const lang_superhtml = lang_opt(b, "superhtml") orelse all;
    const lang_hurl = lang_opt(b, "hurl") orelse all;
    const lang_idris = lang_opt(b, "idris") orelse all;
    const lang_ink = lang_opt(b, "ink") orelse all;
    const lang_java = lang_opt(b, "java") orelse all;
    const lang_javascript = lang_opt(b, "javascript") orelse all;
    const lang_jsdoc = lang_opt(b, "jsdoc") orelse all;
    const lang_json = lang_opt(b, "json") orelse all;
    const lang_julia = lang_opt(b, "julia") orelse all;
    const lang_just = lang_opt(b, "just") orelse all;
    const lang_kdl = lang_opt(b, "kdl") orelse all;
    const lang_kotlin = lang_opt(b, "kotlin") orelse all;
    const lang_latex = lang_opt(b, "latex") orelse all;
    const lang_commonlisp = lang_opt(b, "commonlisp") orelse all;
    const lang_llvm = lang_opt(b, "llvm") orelse all;
    const lang_lua = lang_opt(b, "lua") orelse all;
    const lang_mail = lang_opt(b, "mail") orelse all;
    const lang_make = lang_opt(b, "make") orelse all;
    const lang_markdown = lang_opt(b, "markdown") orelse all;
    const lang_markdown_inline = lang_opt(b, "markdown-inline") orelse all;
    const lang_mojo = lang_opt(b, "mojo") orelse all;
    const lang_nasm = lang_opt(b, "nasm") orelse all;
    const lang_nickel = lang_opt(b, "nickel") orelse all;
    const lang_nim = lang_opt(b, "nim") orelse all;
    const lang_nimble = lang_opt(b, "nimble") orelse all;
    const lang_ninja = lang_opt(b, "ninja") orelse all;
    const lang_nix = lang_opt(b, "nix") orelse all;
    const lang_nu = lang_opt(b, "nu") orelse all;
    const lang_objc = lang_opt(b, "objc") orelse all;
    const lang_ocaml = lang_opt(b, "ocaml") orelse all;
    const lang_odin = lang_opt(b, "odin") orelse all;
    const lang_openscad = lang_opt(b, "openscad") orelse all;
    const lang_org = lang_opt(b, "org") orelse all;
    const lang_pascal = lang_opt(b, "pascal") orelse all;
    const lang_perl = lang_opt(b, "perl") orelse all;
    const lang_php = lang_opt(b, "php") orelse all;
    const lang_po = lang_opt(b, "po") orelse all;
    const lang_powershell = lang_opt(b, "powershell") orelse all;
    const lang_prolog = lang_opt(b, "prolog") orelse all;
    const lang_props = lang_opt(b, "props") orelse all;
    const lang_proto = lang_opt(b, "proto") orelse all;
    const lang_purescript = lang_opt(b, "purescript") orelse all;
    const lang_python = lang_opt(b, "python") orelse all;
    const lang_regex = lang_opt(b, "regex") orelse all;
    const lang_roc = lang_opt(b, "roc") orelse all;
    const lang_rpmbash = lang_opt(b, "rpmbash") orelse all;
    const lang_rpmspec = lang_opt(b, "rpmspec") orelse all;
    const lang_rst = lang_opt(b, "rst") orelse all;
    const lang_ruby = lang_opt(b, "ruby") orelse all;
    const lang_rust = lang_opt(b, "rust") orelse all;
    const lang_query = lang_opt(b, "query") orelse all;
    // const lang_scala = lang_opt(b, "scala");
    const lang_scheme = lang_opt(b, "scheme") orelse all;
    const lang_scss = lang_opt(b, "scss") orelse all;
    const lang_sql = lang_opt(b, "sql") orelse all;
    const lang_ssh_config = lang_opt(b, "ssh-config") orelse all;
    const lang_supermd = lang_opt(b, "supermd") orelse all;
    const lang_supermd_inline = lang_opt(b, "supermd_inline") orelse all;
    const lang_svelte = lang_opt(b, "svelte") orelse all;
    const lang_svg = lang_opt(b, "svg") orelse all;
    const lang_swift = lang_opt(b, "swift") orelse all;
    const lang_systemverilog = lang_opt(b, "systemverilog") orelse all;
    const lang_thrift = lang_opt(b, "thrift") orelse all;
    const lang_toml = lang_opt(b, "toml") orelse all;
    const lang_tsx = lang_opt(b, "tsx") orelse all;
    const lang_typescript = lang_opt(b, "typescript") orelse all;
    const lang_typst = lang_opt(b, "typst") orelse all;
    const lang_unison = lang_opt(b, "unison") orelse all;
    const lang_uxntal = lang_opt(b, "uxntal") orelse all;
    const lang_v = lang_opt(b, "v") orelse all;
    const lang_vim = lang_opt(b, "vim") orelse all;
    const lang_vue = lang_opt(b, "vue") orelse all;
    const lang_wat = lang_opt(b, "wat") orelse all;
    const lang_wgsl = lang_opt(b, "wgsl") orelse all;
    const lang_wikitext = lang_opt(b, "wikitext") orelse all;
    const lang_xml = lang_opt(b, "xml") orelse all;
    const lang_yaml = lang_opt(b, "yaml") orelse all;
    const lang_zig = lang_opt(b, "zig") orelse all;
    const lang_ziggy = lang_opt(b, "ziggy") orelse all;
    const lang_ziggy_schema = lang_opt(b, "ziggy-schema") orelse all;

    const options = b.addOptions();
    options.addOption(bool, "use_tree_sitter", use_tree_sitter);
    options.addOption(bool, "lang_agda", lang_agda);
    options.addOption(bool, "lang_asm", lang_asm);
    options.addOption(bool, "lang_asciidoc", lang_asciidoc);
    options.addOption(bool, "lang_asciidoc_inline", lang_asciidoc_inline);
    options.addOption(bool, "lang_astro", lang_astro);
    options.addOption(bool, "lang_awk", lang_awk);
    options.addOption(bool, "lang_bash", lang_bash);
    options.addOption(bool, "lang_bibtex", lang_bibtex);
    options.addOption(bool, "lang_c", lang_c);
    options.addOption(bool, "lang_c3", lang_c3);
    options.addOption(bool, "lang_c_sharp", lang_c_sharp);
    options.addOption(bool, "lang_capnp", lang_capnp);
    options.addOption(bool, "lang_comment", lang_comment);
    options.addOption(bool, "lang_conf", lang_conf);
    options.addOption(bool, "lang_cmake", lang_cmake);
    options.addOption(bool, "lang_cpp", lang_cpp);
    options.addOption(bool, "lang_csproj", lang_csproj);
    options.addOption(bool, "lang_css", lang_css);
    options.addOption(bool, "lang_d", lang_d);
    options.addOption(bool, "lang_devicetree", lang_devicetree);
    options.addOption(bool, "lang_diff", lang_diff);
    options.addOption(bool, "lang_dockerfile", lang_dockerfile);
    options.addOption(bool, "lang_dot", lang_dot);
    options.addOption(bool, "lang_dtd", lang_dtd);
    options.addOption(bool, "lang_elixir", lang_elixir);
    options.addOption(bool, "lang_elm", lang_elm);
    options.addOption(bool, "lang_fish", lang_fish);
    options.addOption(bool, "lang_flow_script", lang_flow_script);
    options.addOption(bool, "lang_fortran", lang_fortran);
    options.addOption(bool, "lang_fsharp", lang_fsharp);
    options.addOption(bool, "lang_gdscript", lang_gdscript);
    options.addOption(bool, "lang_gdshader", lang_gdshader);
    options.addOption(bool, "lang_git_rebase", lang_git_rebase);
    options.addOption(bool, "lang_gitcommit", lang_gitcommit);
    options.addOption(bool, "lang_gleam", lang_gleam);
    options.addOption(bool, "lang_glsl", lang_glsl);
    options.addOption(bool, "lang_go", lang_go);
    options.addOption(bool, "lang_godot_resource", lang_godot_resource);
    options.addOption(bool, "lang_hare", lang_hare);
    options.addOption(bool, "lang_haskell", lang_haskell);
    options.addOption(bool, "lang_hcl", lang_hcl);
    options.addOption(bool, "lang_heex", lang_heex);
    options.addOption(bool, "lang_html", lang_html);
    options.addOption(bool, "lang_superhtml", lang_superhtml);
    options.addOption(bool, "lang_hurl", lang_hurl);
    options.addOption(bool, "lang_idris", lang_idris);
    options.addOption(bool, "lang_ink", lang_ink);
    options.addOption(bool, "lang_java", lang_java);
    options.addOption(bool, "lang_javascript", lang_javascript);
    options.addOption(bool, "lang_jsdoc", lang_jsdoc);
    options.addOption(bool, "lang_json", lang_json);
    options.addOption(bool, "lang_julia", lang_julia);
    options.addOption(bool, "lang_just", lang_just);
    options.addOption(bool, "lang_kdl", lang_kdl);
    options.addOption(bool, "lang_kotlin", lang_kotlin);
    options.addOption(bool, "lang_latex", lang_latex);
    options.addOption(bool, "lang_commonlisp", lang_commonlisp);
    options.addOption(bool, "lang_llvm", lang_llvm);
    options.addOption(bool, "lang_lua", lang_lua);
    options.addOption(bool, "lang_mail", lang_mail);
    options.addOption(bool, "lang_make", lang_make);
    options.addOption(bool, "lang_markdown", lang_markdown);
    options.addOption(bool, "lang_markdown_inline", lang_markdown_inline);
    options.addOption(bool, "lang_mojo", lang_mojo);
    options.addOption(bool, "lang_nasm", lang_nasm);
    options.addOption(bool, "lang_nickel", lang_nickel);
    options.addOption(bool, "lang_nim", lang_nim);
    options.addOption(bool, "lang_nimble", lang_nimble);
    options.addOption(bool, "lang_ninja", lang_ninja);
    options.addOption(bool, "lang_nix", lang_nix);
    options.addOption(bool, "lang_nu", lang_nu);
    options.addOption(bool, "lang_objc", lang_objc);
    options.addOption(bool, "lang_ocaml", lang_ocaml);
    options.addOption(bool, "lang_odin", lang_odin);
    options.addOption(bool, "lang_openscad", lang_openscad);
    options.addOption(bool, "lang_org", lang_org);
    options.addOption(bool, "lang_pascal", lang_pascal);
    options.addOption(bool, "lang_perl", lang_perl);
    options.addOption(bool, "lang_php", lang_php);
    options.addOption(bool, "lang_po", lang_po);
    options.addOption(bool, "lang_powershell", lang_powershell);
    options.addOption(bool, "lang_prolog", lang_prolog);
    options.addOption(bool, "lang_props", lang_props);
    options.addOption(bool, "lang_proto", lang_proto);
    options.addOption(bool, "lang_purescript", lang_purescript);
    options.addOption(bool, "lang_python", lang_python);
    options.addOption(bool, "lang_regex", lang_regex);
    options.addOption(bool, "lang_roc", lang_roc);
    options.addOption(bool, "lang_rpmbash", lang_rpmbash);
    options.addOption(bool, "lang_rpmspec", lang_rpmspec);
    options.addOption(bool, "lang_rst", lang_rst);
    options.addOption(bool, "lang_ruby", lang_ruby);
    options.addOption(bool, "lang_rust", lang_rust);
    options.addOption(bool, "lang_query", lang_query);
    // options.addOption(bool, "lang_scala", lang_scala);
    options.addOption(bool, "lang_scheme", lang_scheme);
    options.addOption(bool, "lang_scss", lang_scss);
    options.addOption(bool, "lang_sql", lang_sql);
    options.addOption(bool, "lang_ssh_config", lang_ssh_config);
    options.addOption(bool, "lang_supermd", lang_supermd);
    options.addOption(bool, "lang_supermd_inline", lang_supermd_inline);
    options.addOption(bool, "lang_svelte", lang_svelte);
    options.addOption(bool, "lang_svg", lang_svg);
    options.addOption(bool, "lang_swift", lang_swift);
    options.addOption(bool, "lang_systemverilog", lang_systemverilog);
    options.addOption(bool, "lang_thrift", lang_thrift);
    options.addOption(bool, "lang_toml", lang_toml);
    options.addOption(bool, "lang_tsx", lang_tsx);
    options.addOption(bool, "lang_typescript", lang_typescript);
    options.addOption(bool, "lang_typst", lang_typst);
    options.addOption(bool, "lang_unison", lang_unison);
    options.addOption(bool, "lang_uxntal", lang_uxntal);
    options.addOption(bool, "lang_v", lang_v);
    options.addOption(bool, "lang_vim", lang_vim);
    options.addOption(bool, "lang_vue", lang_vue);
    options.addOption(bool, "lang_wat", lang_wat);
    options.addOption(bool, "lang_wgsl", lang_wgsl);
    options.addOption(bool, "lang_wikitext", lang_wikitext);
    options.addOption(bool, "lang_xml", lang_xml);
    options.addOption(bool, "lang_yaml", lang_yaml);
    options.addOption(bool, "lang_zig", lang_zig);
    options.addOption(bool, "lang_ziggy", lang_ziggy);
    options.addOption(bool, "lang_ziggy_schema", lang_ziggy_schema);
    const options_mod = options.createModule();

    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const tree_sitter_dep = b.dependency("tree_sitter", .{
        .target = target,
        .optimize = optimize,
    });

    const tree_sitter_host_dep = b.dependency("tree_sitter", .{});

    const cbor_dep = b.dependency("cbor", .{
        .target = target,
        .optimize = optimize,
    });

    const ts_bin_query_gen = b.addExecutable(.{
        .name = "ts_bin_query_gen",
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/ts_bin_query_gen.zig"),
            .target = b.graph.host,
            .optimize = .Debug,
        }),
    });
    ts_bin_query_gen.use_llvm = use_llvm;
    ts_bin_query_gen.use_lld = if (builtin.os.tag.isDarwin()) null else use_llvm;
    ts_bin_query_gen.root_module.link_libc = true;
    ts_bin_query_gen.root_module.addImport("cbor", cbor_dep.module("cbor"));
    ts_bin_query_gen.root_module.addImport("treez", tree_sitter_host_dep.module("treez"));
    ts_bin_query_gen.root_module.addImport("build_options", options_mod);

    if (lang_cmake) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "queries/cmake/highlights.scm");
    if (lang_agda) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-agda/queries/highlights.scm");
    if (lang_asciidoc) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-asciidoc/tree-sitter-asciidoc/queries/highlights.scm");
    if (lang_asciidoc_inline) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-asciidoc/tree-sitter-asciidoc_inline/queries/highlights.scm");
    if (lang_asm) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-asm/queries/asm/highlights.scm");
    if (lang_astro) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-astro/queries/highlights.scm");
    if (lang_awk) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-awk/queries/highlights.scm");
    if (lang_bash) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-bash/queries/highlights.scm");
    if (lang_bibtex) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-bibtex/queries/highlights.scm");
    if (lang_c) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-c-sharp/queries/highlights.scm");
    if (lang_c) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-c/queries/highlights.scm");
    if (lang_c3) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-c3/queries/highlights.scm");
    if (lang_cpp) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-cpp/queries/highlights.scm");
    if (lang_css) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-css/queries/highlights.scm");
    if (lang_d) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "queries/d/highlights.scm");
    if (lang_diff) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "queries/diff/highlights.scm");
    if (lang_dockerfile) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-dockerfile/queries/highlights.scm");
    if (lang_elixir) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/elixir/highlights.scm");
    if (lang_heex) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/heex/highlights.scm");
    if (lang_elm) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-elm/queries/highlights.scm");
    if (lang_git_rebase) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-git-rebase/queries/highlights.scm");
    if (lang_gitcommit) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-gitcommit/queries/highlights.scm");
    if (lang_gleam) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-gleam/queries/highlights.scm");
    if (lang_go) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-go/queries/highlights.scm");
    if (lang_fish) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-fish/queries/highlights.scm");
    if (lang_fortran) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/fortran/highlights.scm");
    if (lang_html) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/html_tags/highlights.scm");
    if (lang_html) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/html/highlights.scm");
    if (lang_svelte) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/svelte/highlights.scm");
    if (lang_pascal) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/pascal/highlights.scm");
    if (lang_dot) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/dot/highlights.scm");
    if (lang_devicetree) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/devicetree/highlights.scm");
    if (lang_capnp) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/capnp/highlights.scm");
    if (lang_idris) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/idris/highlights.scm");
    if (lang_gdshader) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/gdshader/highlights.scm");
    if (lang_godot_resource) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/godot_resource/highlights.scm");
    if (lang_fsharp) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-fsharp/queries/highlights.scm");
    if (lang_haskell) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-haskell/queries/highlights.scm");
    if (lang_hare) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-hare/queries/highlights.scm");
    if (lang_html) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-html/queries/highlights.scm");
    if (lang_hurl) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-hurl/queries/highlights.scm");
    if (lang_ink) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-ink/queries/highlights.scm");
    if (lang_java) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-java/queries/highlights.scm");
    if (lang_javascript) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-javascript/queries/highlights.scm");
    if (lang_javascript) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-javascript/queries/highlights-jsx.scm");
    if (lang_jsdoc) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-jsdoc/queries/highlights.scm");
    if (lang_json) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-json/queries/highlights.scm");
    if (lang_julia) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-julia/queries/highlights.scm");
    if (lang_just) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-just/queries/just/highlights.scm");
    if (lang_kdl) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-kdl/queries/highlights.scm");
    if (lang_kotlin) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-kotlin/queries/highlights.scm");
    if (lang_lua) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-lua/queries/highlights.scm");
    if (lang_mail) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-mail/queries/highlights.scm");
    if (lang_make) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-make/queries/highlights.scm");
    if (lang_markdown) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-markdown/tree-sitter-markdown/queries/highlights.scm");
    if (lang_markdown) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-markdown/tree-sitter-markdown-inline/queries/highlights.scm");
    if (lang_mojo) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-mojo/queries/highlights.scm");
    if (lang_nasm) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-nasm/queries/highlights.scm");
    if (lang_nickel) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-nickel/queries/highlights.scm");
    if (lang_nim) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-nim/queries/highlights.scm");
    if (lang_ninja) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-ninja/queries/highlights.scm");
    if (lang_nix) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-nix/queries/highlights.scm");
    if (lang_nu) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-nu/queries/nu/highlights.scm");
    if (lang_objc) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-objc/queries/highlights.scm");
    if (lang_ocaml) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-ocaml/queries/highlights.scm");
    if (lang_odin) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-odin/queries/highlights.scm");
    if (lang_openscad) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-openscad/queries/highlights.scm");
    if (lang_org) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-org/queries/highlights.scm");
    if (lang_perl) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-perl/queries/highlights.scm");
    if (lang_php) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-php/queries/highlights.scm");
    if (lang_po) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-po/queries/highlights.scm");
    if (lang_powershell) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-powershell/queries/highlights.scm");
    if (lang_prolog) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-prolog/tree-sitter-prolog/queries/highlights.scm");
    if (lang_proto) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-proto/queries/highlights.scm");
    if (lang_python) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-python/queries/highlights.scm");
    if (lang_purescript) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-purescript/queries/highlights.scm");
    if (lang_query) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-query/queries/query/highlights.scm");
    if (lang_regex) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-regex/queries/highlights.scm");
    if (lang_rpmspec) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-rpmspec/rpmbash/queries/highlights.scm");
    if (lang_rpmspec) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-rpmspec/rpmspec/queries/highlights.scm");
    if (lang_roc) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-roc/queries/highlights.scm");
    if (lang_ruby) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-ruby/queries/highlights.scm");
    if (lang_rust) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "queries/rust/highlights.scm");
    if (lang_ssh_config) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-ssh-config/queries/highlights.scm");
    // if (lang_scala) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-scala/queries/highlights.scm");
    if (lang_scheme) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-scheme/queries/highlights.scm");
    if (lang_superhtml) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-superhtml/tree-sitter-superhtml/queries/highlights.scm");
    if (lang_supermd) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-supermd/tree-sitter/supermd/queries/highlights.scm");
    if (lang_supermd) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-supermd/tree-sitter/supermd-inline/queries/highlights.scm");
    if (lang_sql) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-sql/queries/highlights.scm");
    if (lang_swift) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-swift/queries/highlights.scm");
    if (lang_toml) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-toml/queries/highlights.scm");
    if (lang_typescript) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-typescript/queries/highlights.scm");
    if (lang_typst) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-typst/queries/typst/highlights.scm");
    if (lang_uxntal) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-uxntal/queries/highlights.scm");
    if (lang_vim) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-vim/queries/vim/highlights.scm");
    if (lang_vue) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-vue/queries/html_tags/highlights.scm");
    if (lang_vue) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-vue/queries/vue/highlights.scm");
    if (lang_wat) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-wat/queries/highlights.scm");
    if (lang_wikitext) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-wikitext/queries/highlights.scm");
    if (lang_xml) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-xml/queries/dtd/highlights.scm");
    if (lang_xml) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-xml/queries/xml/highlights.scm");
    if (lang_yaml) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/yaml/highlights.scm");
    if (lang_zig) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-zig/queries/highlights.scm");
    if (lang_ziggy) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-ziggy/tree-sitter-ziggy/queries/highlights.scm");
    if (lang_ziggy) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-ziggy/tree-sitter-ziggy-schema/queries/highlights.scm");
    if (lang_systemverilog) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/systemverilog/highlights.scm");
    if (lang_comment) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/comment/highlights.scm");
    if (lang_commonlisp) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/commonlisp/highlights.scm");
    if (lang_latex) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/latex/highlights.scm");
    if (lang_llvm) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/llvm/highlights.scm");
    if (lang_hcl) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/hcl/highlights.scm");
    if (lang_hurl) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/hurl/highlights.scm");
    if (lang_rst) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/rst/highlights.scm");
    if (lang_v) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/v/highlights.scm");
    if (lang_gdscript) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/gdscript/highlights.scm");
    if (lang_css) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/css/highlights.scm");
    if (lang_scss) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/scss/highlights.scm");
    if (lang_wgsl) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/wgsl/highlights.scm");
    if (lang_unison) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/unison/highlights.scm");
    if (lang_thrift) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/thrift/highlights.scm");

    if (lang_cmake) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "queries/cmake/injections.scm");
    if (lang_asciidoc) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-asciidoc/tree-sitter-asciidoc/queries/injections.scm");
    if (lang_asciidoc) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-asciidoc/tree-sitter-asciidoc_inline/queries/injections.scm");
    if (lang_asm) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-asm/queries/asm/injections.scm");
    if (lang_astro) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-astro/queries/injections.scm");
    if (lang_cpp) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-cpp/queries/injections.scm");
    if (lang_d) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "queries/d/injections.scm");
    if (lang_elixir) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/elixir/injections.scm");
    if (lang_heex) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/heex/injections.scm");
    if (lang_elm) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-elm/queries/injections.scm");
    if (lang_fortran) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/fortran/injections.scm");
    if (lang_html) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/html_tags/injections.scm");
    if (lang_svelte) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/svelte/injections.scm");
    if (lang_pascal) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/pascal/injections.scm");
    if (lang_devicetree) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/devicetree/injections.scm");
    if (lang_capnp) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/capnp/injections.scm");
    if (lang_idris) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/idris/injections.scm");
    if (lang_gdshader) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/gdshader/injections.scm");
    if (lang_godot_resource) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/godot_resource/injections.scm");
    if (lang_dot) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/dot/injections.scm");
    if (lang_fsharp) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-fsharp/queries/injections.scm");
    if (lang_gitcommit) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-gitcommit/queries/injections.scm");
    if (lang_hare) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-hare/queries/injections.scm");
    if (lang_html) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-html/queries/injections.scm");
    if (lang_hurl) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-hurl/queries/injections.scm");
    if (lang_javascript) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-javascript/queries/injections.scm");
    if (lang_just) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-just/queries/just/injections.scm");
    if (lang_kdl) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-kdl/queries/injections.scm");
    if (lang_lua) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-lua/queries/injections.scm");
    if (lang_markdown) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-markdown/tree-sitter-markdown-inline/queries/injections.scm");
    if (lang_markdown) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-markdown/tree-sitter-markdown/queries/injections.scm");
    if (lang_mojo) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-mojo/queries/injections.scm");
    if (lang_nasm) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-nasm/queries/injections.scm");
    if (lang_nickel) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-nickel/queries/injections.scm");
    if (lang_nix) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-nix/queries/injections.scm");
    if (lang_nu) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-nu/queries/nu/injections.scm");
    if (lang_objc) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-objc/queries/injections.scm");
    if (lang_odin) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-odin/queries/injections.scm");
    if (lang_openscad) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-openscad/queries/injections.scm");
    if (lang_perl) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-perl/queries/injections.scm");
    if (lang_php) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-php/queries/injections.scm");
    if (lang_po) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-po/queries/injections.scm");
    if (lang_purescript) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-purescript/queries/injections.scm");
    if (lang_purescript) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-purescript/vim_queries/injections.scm");
    if (lang_query) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-query/queries/query/injections.scm");
    if (lang_rpmspec) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-rpmspec/rpmspec/queries/injections.scm");
    if (lang_roc) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-roc/queries/injections.scm");
    if (lang_rust) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "queries/rust/injections.scm");
    if (lang_superhtml) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-superhtml/tree-sitter-superhtml/queries/injections.scm");
    if (lang_supermd) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-supermd/tree-sitter/supermd/queries/injections.scm");
    if (lang_supermd) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-supermd/tree-sitter/supermd-inline/queries/injections.scm");
    if (lang_swift) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-swift/queries/injections.scm");
    if (lang_typst) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-typst/queries/typst/injections.scm");
    if (lang_uxntal) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-uxntal/queries/injections.scm");
    if (lang_vim) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-vim/queries/vim/injections.scm");
    if (lang_vue) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-vue/queries/html_tags/injections.scm");
    if (lang_vue) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-vue/queries/vue/injections.scm");
    if (lang_wikitext) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-wikitext/queries/injections.scm");
    if (lang_zig) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "tree-sitter-zig/queries/injections.scm");
    if (lang_systemverilog) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/systemverilog/injections.scm");
    if (lang_commonlisp) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/commonlisp/injections.scm");
    if (lang_latex) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/latex/injections.scm");
    if (lang_llvm) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/llvm/injections.scm");
    if (lang_hcl) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/hcl/injections.scm");
    if (lang_hurl) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/hurl/injections.scm");
    if (lang_rst) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/rst/injections.scm");
    if (lang_v) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/v/injections.scm");
    if (lang_gdscript) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/gdscript/injections.scm");
    if (lang_wgsl) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/wgsl/injections.scm");
    if (lang_unison) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/unison/injections.scm");
    if (lang_thrift) ts_queryfile(b, tree_sitter_dep, ts_bin_query_gen, "nvim-treesitter/runtime/queries/thrift/injections.scm");

    const syntax_mod = b.addModule("syntax", .{
        .root_source_file = b.path("src/syntax.zig"),
        .imports = &.{
            .{ .name = "build_options", .module = options_mod },
            .{ .name = "cbor", .module = cbor_dep.module("cbor") },
            .{ .name = "treez", .module = tree_sitter_dep.module("treez") },
        },
    });

    const tests = b.addTest(.{
        .root_module = b.createModule(.{
            .root_source_file = b.path("src/syntax.zig"),
            .target = target,
            .optimize = optimize,
            .imports = &.{
                .{ .name = "build_options", .module = options_mod },
                .{ .name = "cbor", .module = cbor_dep.module("cbor") },
                .{ .name = "treez", .module = tree_sitter_dep.module("treez") },
            },
        }),
    });
    tests.use_llvm = use_llvm;
    tests.use_lld = if (builtin.os.tag.isDarwin()) null else use_llvm;

    if (use_tree_sitter) {
        const ts_bin_query_gen_step = b.addRunArtifact(ts_bin_query_gen);
        const output = ts_bin_query_gen_step.addOutputFileArg("bin_queries.cbor");
        syntax_mod.addAnonymousImport("syntax_bin_queries", .{ .root_source_file = output });
        tests.root_module.addAnonymousImport("syntax_bin_queries", .{ .root_source_file = output });
    }

    const test_run_cmd = b.addRunArtifact(tests);
    const test_step = b.step("test", "Run unit tests");
    test_step.dependOn(&test_run_cmd.step);
}

fn ts_queryfile(b: *std.Build, dep: *std.Build.Dependency, bin_gen: *std.Build.Step.Compile, comptime sub_path: []const u8) void {
    const module = b.createModule(.{ .root_source_file = dep.path(sub_path) });
    bin_gen.root_module.addImport(sub_path, module);
}

fn lang_opt(b: *std.Build, name: []const u8) ?bool {
    const gpa = b.allocator;
    return b.option(
        bool,
        gpa.print("lang-{s}", .{name}) catch @panic("OOM"),
        gpa.print("Enable language {q}", .{name}) catch @panic("OOM"),
    );
}
