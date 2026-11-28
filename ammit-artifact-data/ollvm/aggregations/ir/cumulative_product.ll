; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/aggregations/cumulative_product.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/cumulative_product.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !12 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %running_product = alloca i32, align 4
  %cumulative_product = alloca i32, align 4
  %i = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %0 = load i32, i32* %argc.addr, align 4, !dbg !22
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 167433091, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar18 = load i32, i32* %switchVar
  switch i32 %switchVar18, label %switchDefault [
    i32 167433091, label %first
    i32 -910852232, label %if.then
    i32 -186844869, label %originalBB
    i32 -1727505257, label %originalBBpart2
    i32 232313091, label %if.end
    i32 1698977198, label %originalBB4
    i32 1055497585, label %originalBBpart26
    i32 -1233197417, label %for.cond
    i32 -1034611327, label %for.body
    i32 -1763249780, label %for.inc
    i32 323347995, label %originalBB8
    i32 -157709084, label %originalBBpart212
    i32 -1188111348, label %for.end
    i32 761839610, label %originalBB14
    i32 1848936314, label %originalBBpart216
    i32 1571743378, label %return
    i32 -2121858255, label %originalBBalteredBB
    i32 1796089881, label %originalBB4alteredBB
    i32 1407093226, label %originalBB8alteredBB
    i32 1074099296, label %originalBB14alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !24
  %1 = select i1 %cmp, i32 -910852232, i32 232313091
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %2 = load i32, i32* @x
  %3 = load i32, i32* @y
  %4 = sub i32 0, 1
  %5 = add i32 %2, %4
  %6 = sub i32 %2, 1
  %7 = mul i32 %2, %5
  %8 = urem i32 %7, 2
  %9 = icmp eq i32 %8, 0
  %10 = icmp slt i32 %3, 10
  %11 = xor i1 %9, true
  %12 = xor i1 %10, true
  %13 = xor i1 false, true
  %14 = and i1 %11, false
  %15 = and i1 %9, %13
  %16 = and i1 %12, false
  %17 = and i1 %10, %13
  %18 = or i1 %14, %15
  %19 = or i1 %16, %17
  %20 = xor i1 %18, %19
  %21 = or i1 %11, %12
  %22 = xor i1 %21, true
  %23 = or i1 false, %13
  %24 = and i1 %22, %23
  %25 = or i1 %20, %24
  %26 = or i1 %9, %10
  %27 = select i1 %25, i32 -186844869, i32 -2121858255
  store i32 %27, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  %28 = load i32, i32* @x
  %29 = load i32, i32* @y
  %30 = sub i32 %28, -896911548
  %31 = sub i32 %30, 1
  %32 = add i32 %31, -896911548
  %33 = sub i32 %28, 1
  %34 = mul i32 %28, %32
  %35 = urem i32 %34, 2
  %36 = icmp eq i32 %35, 0
  %37 = icmp slt i32 %29, 10
  %38 = xor i1 %36, true
  %39 = xor i1 %37, true
  %40 = xor i1 true, true
  %41 = and i1 %38, true
  %42 = and i1 %36, %40
  %43 = and i1 %39, true
  %44 = and i1 %37, %40
  %45 = or i1 %41, %42
  %46 = or i1 %43, %44
  %47 = xor i1 %45, %46
  %48 = or i1 %38, %39
  %49 = xor i1 %48, true
  %50 = or i1 true, %40
  %51 = and i1 %49, %50
  %52 = or i1 %47, %51
  %53 = or i1 %36, %37
  %54 = select i1 %52, i32 -1727505257, i32 -2121858255
  store i32 %54, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 1571743378, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %running_product, metadata !27, metadata !DIExpression()), !dbg !28
  %55 = load i32, i32* @x
  %56 = load i32, i32* @y
  %57 = add i32 %55, -723737172
  %58 = sub i32 %57, 1
  %59 = sub i32 %58, -723737172
  %60 = sub i32 %55, 1
  %61 = mul i32 %55, %59
  %62 = urem i32 %61, 2
  %63 = icmp eq i32 %62, 0
  %64 = icmp slt i32 %56, 10
  %65 = and i1 %63, %64
  %66 = xor i1 %63, %64
  %67 = or i1 %65, %66
  %68 = or i1 %63, %64
  %69 = select i1 %67, i32 1698977198, i32 1796089881
  store i32 %69, i32* %switchVar
  br label %loopEnd

originalBB4:                                      ; preds = %loopEntry
  store i32 1, i32* %running_product, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %cumulative_product, metadata !29, metadata !DIExpression()), !dbg !30
  store i32 1, i32* %cumulative_product, align 4, !dbg !30
  call void @llvm.dbg.declare(metadata i32* %i, metadata !31, metadata !DIExpression()), !dbg !33
  store i32 1, i32* %i, align 4, !dbg !33
  %70 = load i32, i32* @x
  %71 = load i32, i32* @y
  %72 = sub i32 %70, -760225053
  %73 = sub i32 %72, 1
  %74 = add i32 %73, -760225053
  %75 = sub i32 %70, 1
  %76 = mul i32 %70, %74
  %77 = urem i32 %76, 2
  %78 = icmp eq i32 %77, 0
  %79 = icmp slt i32 %71, 10
  %80 = and i1 %78, %79
  %81 = xor i1 %78, %79
  %82 = or i1 %80, %81
  %83 = or i1 %78, %79
  %84 = select i1 %82, i32 1055497585, i32 1796089881
  store i32 %84, i32* %switchVar
  br label %loopEnd

originalBBpart26:                                 ; preds = %loopEntry
  store i32 -1233197417, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %85 = load i32, i32* %i, align 4, !dbg !34
  %86 = load i32, i32* %argc.addr, align 4, !dbg !36
  %cmp1 = icmp slt i32 %85, %86, !dbg !37
  %87 = select i1 %cmp1, i32 -1034611327, i32 -1188111348
  store i32 %87, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %88 = load i8**, i8*** %argv.addr, align 8, !dbg !38
  %89 = load i32, i32* %i, align 4, !dbg !40
  %idxprom = sext i32 %89 to i64, !dbg !38
  %arrayidx = getelementptr inbounds i8*, i8** %88, i64 %idxprom, !dbg !38
  %90 = load i8*, i8** %arrayidx, align 8, !dbg !38
  %call = call i32 @atoi(i8* %90), !dbg !41
  %91 = load i32, i32* %running_product, align 4, !dbg !42
  %mul = mul nsw i32 %91, %call, !dbg !42
  store i32 %mul, i32* %running_product, align 4, !dbg !42
  %92 = load i32, i32* %running_product, align 4, !dbg !43
  %93 = load i32, i32* %cumulative_product, align 4, !dbg !44
  %mul2 = mul nsw i32 %93, %92, !dbg !44
  store i32 %mul2, i32* %cumulative_product, align 4, !dbg !44
  store i32 -1763249780, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %94 = load i32, i32* @x
  %95 = load i32, i32* @y
  %96 = sub i32 %94, -2047903412
  %97 = sub i32 %96, 1
  %98 = add i32 %97, -2047903412
  %99 = sub i32 %94, 1
  %100 = mul i32 %94, %98
  %101 = urem i32 %100, 2
  %102 = icmp eq i32 %101, 0
  %103 = icmp slt i32 %95, 10
  %104 = xor i1 %102, true
  %105 = xor i1 %103, true
  %106 = xor i1 true, true
  %107 = and i1 %104, true
  %108 = and i1 %102, %106
  %109 = and i1 %105, true
  %110 = and i1 %103, %106
  %111 = or i1 %107, %108
  %112 = or i1 %109, %110
  %113 = xor i1 %111, %112
  %114 = or i1 %104, %105
  %115 = xor i1 %114, true
  %116 = or i1 true, %106
  %117 = and i1 %115, %116
  %118 = or i1 %113, %117
  %119 = or i1 %102, %103
  %120 = select i1 %118, i32 323347995, i32 1407093226
  store i32 %120, i32* %switchVar
  br label %loopEnd

originalBB8:                                      ; preds = %loopEntry
  %121 = load i32, i32* %i, align 4, !dbg !45
  %122 = add i32 %121, -1089159381
  %123 = add i32 %122, 1
  %124 = sub i32 %123, -1089159381
  %inc = add nsw i32 %121, 1, !dbg !45
  store i32 %124, i32* %i, align 4, !dbg !45
  %125 = load i32, i32* @x
  %126 = load i32, i32* @y
  %127 = add i32 %125, 581974203
  %128 = sub i32 %127, 1
  %129 = sub i32 %128, 581974203
  %130 = sub i32 %125, 1
  %131 = mul i32 %125, %129
  %132 = urem i32 %131, 2
  %133 = icmp eq i32 %132, 0
  %134 = icmp slt i32 %126, 10
  %135 = and i1 %133, %134
  %136 = xor i1 %133, %134
  %137 = or i1 %135, %136
  %138 = or i1 %133, %134
  %139 = select i1 %137, i32 -157709084, i32 1407093226
  store i32 %139, i32* %switchVar
  br label %loopEnd

originalBBpart212:                                ; preds = %loopEntry
  store i32 -1233197417, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %140 = load i32, i32* @x
  %141 = load i32, i32* @y
  %142 = add i32 %140, -1846163594
  %143 = sub i32 %142, 1
  %144 = sub i32 %143, -1846163594
  %145 = sub i32 %140, 1
  %146 = mul i32 %140, %144
  %147 = urem i32 %146, 2
  %148 = icmp eq i32 %147, 0
  %149 = icmp slt i32 %141, 10
  %150 = xor i1 %148, true
  %151 = xor i1 %149, true
  %152 = xor i1 true, true
  %153 = and i1 %150, true
  %154 = and i1 %148, %152
  %155 = and i1 %151, true
  %156 = and i1 %149, %152
  %157 = or i1 %153, %154
  %158 = or i1 %155, %156
  %159 = xor i1 %157, %158
  %160 = or i1 %150, %151
  %161 = xor i1 %160, true
  %162 = or i1 true, %152
  %163 = and i1 %161, %162
  %164 = or i1 %159, %163
  %165 = or i1 %148, %149
  %166 = select i1 %164, i32 761839610, i32 1074099296
  store i32 %166, i32* %switchVar
  br label %loopEnd

originalBB14:                                     ; preds = %loopEntry
  %167 = load i32, i32* %cumulative_product, align 4, !dbg !46
  store i32 %167, i32* @result, align 4, !dbg !47
  %call3 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !48
  store i32 0, i32* %retval, align 4, !dbg !49
  %168 = load i32, i32* @x
  %169 = load i32, i32* @y
  %170 = add i32 %168, -1494696487
  %171 = sub i32 %170, 1
  %172 = sub i32 %171, -1494696487
  %173 = sub i32 %168, 1
  %174 = mul i32 %168, %172
  %175 = urem i32 %174, 2
  %176 = icmp eq i32 %175, 0
  %177 = icmp slt i32 %169, 10
  %178 = and i1 %176, %177
  %179 = xor i1 %176, %177
  %180 = or i1 %178, %179
  %181 = or i1 %176, %177
  %182 = select i1 %180, i32 1848936314, i32 1074099296
  store i32 %182, i32* %switchVar
  br label %loopEnd

originalBBpart216:                                ; preds = %loopEntry
  store i32 1571743378, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %183 = load i32, i32* %retval, align 4, !dbg !50
  ret i32 %183, !dbg !50

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 -186844869, i32* %switchVar
  br label %loopEnd

originalBB4alteredBB:                             ; preds = %loopEntry
  store i32 1, i32* %running_product, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata !4, metadata !51, metadata !DIExpression()), !dbg !30
  store i32 1, i32* %cumulative_product, align 4, !dbg !30
  call void @llvm.dbg.declare(metadata !4, metadata !57, metadata !DIExpression()), !dbg !33
  store i32 1, i32* %i, align 4, !dbg !33
  store i32 1698977198, i32* %switchVar
  br label %loopEnd

originalBB8alteredBB:                             ; preds = %loopEntry
  %184 = load i32, i32* %i, align 4, !dbg !45
  %_ = shl i32 %184, 1
  %185 = sub i32 0, -1196552886
  %186 = sub i32 %185, %184
  %187 = add i32 %186, -1196552886
  %_9 = sub i32 0, %184
  %188 = sub i32 0, 1
  %189 = sub i32 %187, %188
  %gen = add i32 %187, 1
  %_10 = shl i32 %184, 1
  %190 = sub i32 %184, 873828816
  %191 = add i32 %190, 1
  %192 = add i32 %191, 873828816
  %incalteredBB = add nsw i32 %184, 1, !dbg !45
  store i32 %192, i32* %i, align 4, !dbg !45
  store i32 323347995, i32* %switchVar
  br label %loopEnd

originalBB14alteredBB:                            ; preds = %loopEntry
  %193 = load i32, i32* %cumulative_product, align 4, !dbg !46
  store i32 %193, i32* @result, align 4, !dbg !47
  %call3alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !48
  store i32 0, i32* %retval, align 4, !dbg !49
  store i32 761839610, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB14alteredBB, %originalBB8alteredBB, %originalBB4alteredBB, %originalBBalteredBB, %originalBBpart216, %originalBB14, %for.end, %originalBBpart212, %originalBB8, %for.inc, %for.body, %for.cond, %originalBBpart26, %originalBB4, %if.end, %originalBBpart2, %originalBB, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare dso_local i32 @atoi(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!8, !9, !10}
!llvm.ident = !{!11}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 21, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/aggregations/cumulative_product.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/aggregations/cumulative_product.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 26, type: !13, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 26, type: !7)
!19 = !DILocation(line: 26, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 26, type: !15)
!21 = !DILocation(line: 26, column: 26, scope: !12)
!22 = !DILocation(line: 27, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 27, column: 9)
!24 = !DILocation(line: 27, column: 14, scope: !23)
!25 = !DILocation(line: 28, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 27, column: 20)
!27 = !DILocalVariable(name: "running_product", scope: !12, file: !6, line: 31, type: !7)
!28 = !DILocation(line: 31, column: 9, scope: !12)
!29 = !DILocalVariable(name: "cumulative_product", scope: !12, file: !6, line: 32, type: !7)
!30 = !DILocation(line: 32, column: 9, scope: !12)
!31 = !DILocalVariable(name: "i", scope: !32, file: !6, line: 34, type: !7)
!32 = distinct !DILexicalBlock(scope: !12, file: !6, line: 34, column: 5)
!33 = !DILocation(line: 34, column: 14, scope: !32)
!34 = !DILocation(line: 34, column: 21, scope: !35)
!35 = distinct !DILexicalBlock(scope: !32, file: !6, line: 34, column: 5)
!36 = !DILocation(line: 34, column: 25, scope: !35)
!37 = !DILocation(line: 34, column: 23, scope: !35)
!38 = !DILocation(line: 35, column: 33, scope: !39)
!39 = distinct !DILexicalBlock(scope: !35, file: !6, line: 34, column: 36)
!40 = !DILocation(line: 35, column: 38, scope: !39)
!41 = !DILocation(line: 35, column: 28, scope: !39)
!42 = !DILocation(line: 35, column: 25, scope: !39)
!43 = !DILocation(line: 36, column: 31, scope: !39)
!44 = !DILocation(line: 36, column: 28, scope: !39)
!45 = !DILocation(line: 34, column: 31, scope: !35)
!46 = !DILocation(line: 39, column: 14, scope: !12)
!47 = !DILocation(line: 39, column: 12, scope: !12)
!48 = !DILocation(line: 41, column: 5, scope: !12)
!49 = !DILocation(line: 43, column: 5, scope: !12)
!50 = !DILocation(line: 44, column: 1, scope: !12)
!51 = !DILocalVariable(name: "cumulative_product", scope: !52, file: !6, line: 32, type: !7)
!52 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 26, type: !13, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !53, retainedNodes: !4)
!53 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !54, splitDebugInlining: false, nameTableKind: None)
!54 = !{!55}
!55 = !DIGlobalVariableExpression(var: !56, expr: !DIExpression())
!56 = distinct !DIGlobalVariable(name: "result", scope: !53, file: !6, line: 21, type: !7, isLocal: false, isDefinition: true)
!57 = !DILocalVariable(name: "i", scope: !58, file: !6, line: 34, type: !7)
!58 = distinct !DILexicalBlock(scope: !52, file: !6, line: 34, column: 5)
