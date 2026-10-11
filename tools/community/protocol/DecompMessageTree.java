// Ghidra headless script: decompile every message (de)serializer from message_table.csv
// plus every function transitively called from them (bounded depth), so the
// protocol generator can follow nested structures.
// Args: <message_table.csv> <outdir> [maxDepth=6]
// Writes <outdir>/fn/<addr>.c (one file per unique function) and <outdir>/callgraph.tsv.
// Output is decompiled client code: keep it OUT of the published docs repo.
//@category WildStar
import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.*;
import ghidra.program.model.address.Address;
import ghidra.program.model.listing.Function;
import ghidra.program.model.symbol.SourceType;
import java.io.*;
import java.nio.file.*;
import java.util.*;

public class DecompMessageTree extends GhidraScript {
    Function fn(Address a) throws Exception {
        Function f = getFunctionAt(a);
        if (f == null) f = getFunctionContaining(a);
        if (f == null) { disassemble(a); f = createFunction(a, null); }
        return f;
    }

    @Override
    public void run() throws Exception {
        String[] args = getScriptArgs();
        List<String> lines = Files.readAllLines(Paths.get(args[0]));
        Path out = Paths.get(args[1]);
        int maxDepth = args.length > 2 ? Integer.parseInt(args[2]) : 6;
        Files.createDirectories(out.resolve("fn"));
        String[] hdr = lines.get(0).split(",", -1);
        Map<String, Integer> col = new HashMap<>();
        for (int i = 0; i < hdr.length; i++) col.put(hdr[i], i);
        Deque<Object[]> q = new ArrayDeque<>();
        Set<Address> seen = new HashSet<>();
        for (String line : lines.subList(1, lines.size())) {
            String[] v = line.split(",", -1);
            String id = v[col.get("id_hex")];
            String nm = v[col.get("nf_name")].isEmpty() ? "Unk" : v[col.get("nf_name")];
            for (String k : new String[]{"unpack_fn", "pack_fn", "size_fn"}) {
                String a = v[col.get(k)];
                if (a.isEmpty()) continue;
                Function f = fn(toAddr(Long.parseUnsignedLong(a.substring(2), 16)));
                if (f == null) continue;
                if (f.getName().startsWith("FUN_"))
                    f.setName("Msg_" + id.substring(2) + "_" + nm + "_" + k.replace("_fn", ""), SourceType.USER_DEFINED);
                if (seen.add(f.getEntryPoint())) q.add(new Object[]{f, 0});
            }
        }
        DecompInterface di = new DecompInterface();
        di.openProgram(currentProgram);
        PrintWriter cg = new PrintWriter(Files.newBufferedWriter(out.resolve("callgraph.tsv")));
        PrintWriter tb = new PrintWriter(Files.newBufferedWriter(out.resolve("tables.tsv")));
        Set<Address> tablesSeen = new HashSet<>();
        List<Function> order = new ArrayList<>();
        Map<Function, Integer> depthOf = new HashMap<>();
        int n = 0;
        while (!q.isEmpty() && !monitor.isCancelled()) {
            Object[] e = q.poll();
            Function f = (Function) e[0];
            int d = (Integer) e[1];
            DecompileResults r = di.decompileFunction(f, 120, monitor);
            String c = (r != null && r.decompileCompleted()) ? r.getDecompiledFunction().getC()
                     : "/* decompile failed */\n";
            order.add(f); depthOf.put(f, d);
            n++;
            // union dispatch tables: (&PTR_FUN_xxx)[discriminant](...) -> read pointer table
            java.util.regex.Matcher m = java.util.regex.Pattern.compile("PTR_\\w*?_(14[0-9a-f]{7})\\b").matcher(c);
            while (m.find()) {
                Address ta = toAddr(Long.parseUnsignedLong(m.group(1), 16));
                if (!tablesSeen.add(ta)) continue;
                StringBuilder sb = new StringBuilder();
                for (int i = 0; i < 256; i++) {
                    long pv;
                    try { pv = getLong(ta.add(8L * i)); } catch (Exception ex) { break; }
                    Address pa = toAddr(pv);
                    var blk = currentProgram.getMemory().getBlock(pa);
                    if (blk == null || !blk.isExecute()) break;
                    if (i > 0 && getSymbolAt(ta.add(8L * i)) != null && getSymbolAt(ta.add(8L * i)).getName().startsWith("PTR_")) break;
                    Function tf = fn(pa);
                    if (tf == null) break;
                    sb.append(i == 0 ? "" : ",").append("0x").append(tf.getEntryPoint().toString());
                    if (d + 1 <= maxDepth + 2 && seen.add(tf.getEntryPoint())) q.add(new Object[]{tf, d + 1});
                }
                tb.println("0x" + ta + "\t" + sb);
            }
            for (Function callee : f.getCalledFunctions(monitor)) {
                cg.println(f.getEntryPoint() + "\t" + callee.getEntryPoint() + "\t" + callee.getName());
                if (d + 1 <= maxDepth && seen.add(callee.getEntryPoint()))
                    q.add(new Object[]{callee, d + 1});
            }
        }
        cg.close();
        tb.close();
        // Commit the decompiler's parameter inference so callers show full argument lists
        // (otherwise nested-struct calls often decompile as FUN_x(param_1) with args dropped).
        for (int pass = 0; pass < 2; pass++) {
            for (int i = order.size() - 1; i >= 0; i--) {
                Function f = order.get(i);
                if (f.isThunk() || f.isExternal()) continue;
                DecompileResults r = di.decompileFunction(f, 120, monitor);
                if (r == null || !r.decompileCompleted()) continue;
                try {
                    ghidra.program.model.pcode.HighFunctionDBUtil.commitParamsToDatabase(
                        r.getHighFunction(), true,
                        ghidra.program.model.pcode.HighFunctionDBUtil.ReturnCommitOption.COMMIT,
                        SourceType.ANALYSIS);
                } catch (Exception ex) { }
            }
        }
        for (Function f : order) {
            DecompileResults r = di.decompileFunction(f, 120, monitor);
            String c = (r != null && r.decompileCompleted()) ? r.getDecompiledFunction().getC()
                     : "/* decompile failed */\n";
            Files.writeString(out.resolve("fn").resolve("0x" + f.getEntryPoint().toString() + ".c"),
                "// " + f.getName() + " @ 0x" + f.getEntryPoint() + " depth=" + depthOf.get(f) + "\n" + c);
        }
        println("DecompMessageTree: wrote " + n + " functions");
    }
}
