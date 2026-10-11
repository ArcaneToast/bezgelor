// Ghidra headless post-script: label every message's pack/unpack/size function from
// message_table.csv and export each one's decompiled C, so you can read the client's exact field
// widths for a message. Part of the Bezgelor client-oracle tooling
// (see docs/community/oracle/README.md). Optional: the oracle itself only needs message_table.csv.
//
// The output is decompiled client code: keep it in a private workspace, never publish it.
//
// Args: <message_table.csv> <outdir> [extraAddrsCommaSeparated (hex, absolute, e.g. 0x14006c090)]
//   - writes <outdir>/msgs/<id>_<name>_{unpack,pack,size}.c for every table row
//   - writes <outdir>/<addr>_<fnname>.c for each extra address (helpers, dispatcher, crash frames)
// Functions still named FUN_* are renamed Msg_<id>_<name>_<kind>. Several ids share one function,
// so a shared function keeps the name of the first message that labelled it.
//@category WildStar
import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.*;
import ghidra.program.model.address.Address;
import ghidra.program.model.listing.Function;
import ghidra.program.model.symbol.SourceType;
import java.nio.file.*;
import java.util.*;

public class ExportMessages extends GhidraScript {
    DecompInterface di;

    // Function at (or containing) an address; create one if auto-analysis missed it.
    Function fn(Address a) throws Exception {
        Function f = getFunctionAt(a);
        if (f == null) f = getFunctionContaining(a);
        if (f == null) { disassemble(a); f = createFunction(a, null); }
        return f;
    }

    void dump(Function f, Path out, String header) throws Exception {
        DecompileResults r = di.decompileFunction(f, 120, monitor);
        String c = (r != null && r.decompileCompleted())
            ? r.getDecompiledFunction().getC()
            : "/* decompile failed: " + (r == null ? "null" : r.getErrorMessage()) + " */\n";
        Files.writeString(out, header + c);
    }

    void label(Function f, String name) throws Exception {
        if (f.getName().startsWith("FUN_")) f.setName(name, SourceType.USER_DEFINED);
    }

    @Override
    public void run() throws Exception {
        String[] args = getScriptArgs();
        Path csv = Paths.get(args[0]);
        Path outdir = Paths.get(args[1]);
        Files.createDirectories(outdir.resolve("msgs"));
        di = new DecompInterface();
        di.openProgram(currentProgram);

        List<String> lines = Files.readAllLines(csv);
        String[] hdr = lines.get(0).split(",", -1);
        Map<String, Integer> col = new HashMap<>();
        for (int i = 0; i < hdr.length; i++) col.put(hdr[i], i);

        int n = 0;
        for (String line : lines.subList(1, lines.size())) {
            if (monitor.isCancelled()) break;
            String[] v = line.split(",", -1);
            String id = v[col.get("id_hex")];
            String nm = v[col.get("nf_name")].isEmpty() ? "Unk" : v[col.get("nf_name")];
            String base = "Msg_" + id.substring(2) + "_" + nm;
            String[][] kinds = {{"unpack_fn", "unpack"}, {"pack_fn", "pack"}, {"size_fn", "size"}};
            for (String[] k : kinds) {
                String a = v[col.get(k[0])];
                if (a.isEmpty()) continue;
                Function f = fn(toAddr(Long.parseUnsignedLong(a.substring(2), 16)));
                if (f == null) continue;
                label(f, base + "_" + k[1]);
                String h = "// " + id + " " + nm + " " + k[1] + " @ " + a
                         + " struct_size=" + v[col.get("struct_size")] + "\n";
                dump(f, outdir.resolve("msgs").resolve(id + "_" + nm + "_" + k[1] + ".c"), h);
                n++;
            }
        }

        if (args.length > 2 && !args[2].isEmpty()) {
            for (String a : args[2].split(",")) {
                Address ad = toAddr(Long.parseUnsignedLong(a.replace("0x", ""), 16));
                Function f = fn(ad);
                if (f == null) { println("no function at " + a); continue; }
                dump(f, outdir.resolve(a + "_" + f.getName() + ".c"),
                     "// requested " + a + " -> " + f.getName() + " @ " + f.getEntryPoint()
                     + " (+" + Long.toHexString(ad.subtract(f.getEntryPoint())) + ")\n");
                n++;
            }
        }
        println("ExportMessages: wrote " + n + " functions");
    }
}
