; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/positional/second_smallest.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/positional/second_smallest.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !12 {
entry:
  %cmp6.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %first = alloca i32, align 4
  %second = alloca i32, align 4
  %temp = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %0 = load i32, i32* %argc.addr, align 4, !dbg !22
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 980473205, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar30 = load i32, i32* %switchVar
  switch i32 %switchVar30, label %switchDefault [
    i32 980473205, label %first29
    i32 2007638886, label %if.then
    i32 -1496014457, label %if.end
    i32 -2027484020, label %if.then4
    i32 -631349422, label %if.end5
    i32 678368827, label %originalBB
    i32 2041574353, label %originalBBpart2
    i32 -460535451, label %for.cond
    i32 -485163751, label %originalBB17
    i32 431874516, label %originalBBpart219
    i32 242185586, label %for.body
    i32 -1561784984, label %if.then10
    i32 -953783404, label %if.else
    i32 -619793767, label %land.lhs.true
    i32 -675246360, label %if.then13
    i32 1874360392, label %originalBB21
    i32 -1458910515, label %originalBBpart223
    i32 -694205714, label %if.end14
    i32 1431202538, label %if.end15
    i32 2073396172, label %for.inc
    i32 -1122824905, label %for.end
    i32 823938847, label %originalBB25
    i32 -1087221034, label %originalBBpart227
    i32 24933960, label %return
    i32 -1553324864, label %originalBBalteredBB
    i32 1948247651, label %originalBB17alteredBB
    i32 81504854, label %originalBB21alteredBB
    i32 -393513079, label %originalBB25alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first29:                                          ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 2, !dbg !24
  %1 = select i1 %cmp, i32 2007638886, i32 -1496014457
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 24933960, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %first, metadata !27, metadata !DIExpression()), !dbg !28
  %2 = load i8**, i8*** %argv.addr, align 8, !dbg !29
  %arrayidx = getelementptr inbounds i8*, i8** %2, i64 1, !dbg !29
  %3 = load i8*, i8** %arrayidx, align 8, !dbg !29
  %call = call i32 @atoi(i8* %3), !dbg !30
  store i32 %call, i32* %first, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %second, metadata !31, metadata !DIExpression()), !dbg !32
  %4 = load i8**, i8*** %argv.addr, align 8, !dbg !33
  %arrayidx1 = getelementptr inbounds i8*, i8** %4, i64 2, !dbg !33
  %5 = load i8*, i8** %arrayidx1, align 8, !dbg !33
  %call2 = call i32 @atoi(i8* %5), !dbg !34
  store i32 %call2, i32* %second, align 4, !dbg !32
  %6 = load i32, i32* %second, align 4, !dbg !35
  %7 = load i32, i32* %first, align 4, !dbg !37
  %cmp3 = icmp slt i32 %6, %7, !dbg !38
  %8 = select i1 %cmp3, i32 -2027484020, i32 -631349422
  store i32 %8, i32* %switchVar
  br label %loopEnd

if.then4:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %temp, metadata !39, metadata !DIExpression()), !dbg !41
  %9 = load i32, i32* %first, align 4, !dbg !42
  store i32 %9, i32* %temp, align 4, !dbg !41
  %10 = load i32, i32* %second, align 4, !dbg !43
  store i32 %10, i32* %first, align 4, !dbg !44
  %11 = load i32, i32* %temp, align 4, !dbg !45
  store i32 %11, i32* %second, align 4, !dbg !46
  store i32 -631349422, i32* %switchVar
  br label %loopEnd

if.end5:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !47, metadata !DIExpression()), !dbg !49
  %12 = load i32, i32* @x
  %13 = load i32, i32* @y
  %14 = add i32 %12, 477986239
  %15 = sub i32 %14, 1
  %16 = sub i32 %15, 477986239
  %17 = sub i32 %12, 1
  %18 = mul i32 %12, %16
  %19 = urem i32 %18, 2
  %20 = icmp eq i32 %19, 0
  %21 = icmp slt i32 %13, 10
  %22 = and i1 %20, %21
  %23 = xor i1 %20, %21
  %24 = or i1 %22, %23
  %25 = or i1 %20, %21
  %26 = select i1 %24, i32 678368827, i32 -1553324864
  store i32 %26, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 3, i32* %i, align 4, !dbg !49
  %27 = load i32, i32* @x
  %28 = load i32, i32* @y
  %29 = add i32 %27, -87216219
  %30 = sub i32 %29, 1
  %31 = sub i32 %30, -87216219
  %32 = sub i32 %27, 1
  %33 = mul i32 %27, %31
  %34 = urem i32 %33, 2
  %35 = icmp eq i32 %34, 0
  %36 = icmp slt i32 %28, 10
  %37 = and i1 %35, %36
  %38 = xor i1 %35, %36
  %39 = or i1 %37, %38
  %40 = or i1 %35, %36
  %41 = select i1 %39, i32 2041574353, i32 -1553324864
  store i32 %41, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -460535451, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %42 = load i32, i32* @x
  %43 = load i32, i32* @y
  %44 = sub i32 0, 1
  %45 = add i32 %42, %44
  %46 = sub i32 %42, 1
  %47 = mul i32 %42, %45
  %48 = urem i32 %47, 2
  %49 = icmp eq i32 %48, 0
  %50 = icmp slt i32 %43, 10
  %51 = and i1 %49, %50
  %52 = xor i1 %49, %50
  %53 = or i1 %51, %52
  %54 = or i1 %49, %50
  %55 = select i1 %53, i32 -485163751, i32 1948247651
  store i32 %55, i32* %switchVar
  br label %loopEnd

originalBB17:                                     ; preds = %loopEntry
  %56 = load i32, i32* %i, align 4, !dbg !50
  %57 = load i32, i32* %argc.addr, align 4, !dbg !52
  %cmp6 = icmp slt i32 %56, %57, !dbg !53
  store i1 %cmp6, i1* %cmp6.reg2mem
  %58 = load i32, i32* @x
  %59 = load i32, i32* @y
  %60 = sub i32 %58, -1685307096
  %61 = sub i32 %60, 1
  %62 = add i32 %61, -1685307096
  %63 = sub i32 %58, 1
  %64 = mul i32 %58, %62
  %65 = urem i32 %64, 2
  %66 = icmp eq i32 %65, 0
  %67 = icmp slt i32 %59, 10
  %68 = and i1 %66, %67
  %69 = xor i1 %66, %67
  %70 = or i1 %68, %69
  %71 = or i1 %66, %67
  %72 = select i1 %70, i32 431874516, i32 1948247651
  store i32 %72, i32* %switchVar
  br label %loopEnd

originalBBpart219:                                ; preds = %loopEntry
  %cmp6.reload = load volatile i1, i1* %cmp6.reg2mem
  %73 = select i1 %cmp6.reload, i32 242185586, i32 -1122824905
  store i32 %73, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !54, metadata !DIExpression()), !dbg !56
  %74 = load i8**, i8*** %argv.addr, align 8, !dbg !57
  %75 = load i32, i32* %i, align 4, !dbg !58
  %idxprom = sext i32 %75 to i64, !dbg !57
  %arrayidx7 = getelementptr inbounds i8*, i8** %74, i64 %idxprom, !dbg !57
  %76 = load i8*, i8** %arrayidx7, align 8, !dbg !57
  %call8 = call i32 @atoi(i8* %76), !dbg !59
  store i32 %call8, i32* %value, align 4, !dbg !56
  %77 = load i32, i32* %value, align 4, !dbg !60
  %78 = load i32, i32* %first, align 4, !dbg !62
  %cmp9 = icmp slt i32 %77, %78, !dbg !63
  %79 = select i1 %cmp9, i32 -1561784984, i32 -953783404
  store i32 %79, i32* %switchVar
  br label %loopEnd

if.then10:                                        ; preds = %loopEntry
  %80 = load i32, i32* %first, align 4, !dbg !64
  store i32 %80, i32* %second, align 4, !dbg !66
  %81 = load i32, i32* %value, align 4, !dbg !67
  store i32 %81, i32* %first, align 4, !dbg !68
  store i32 1431202538, i32* %switchVar
  br label %loopEnd

if.else:                                          ; preds = %loopEntry
  %82 = load i32, i32* %value, align 4, !dbg !69
  %83 = load i32, i32* %second, align 4, !dbg !71
  %cmp11 = icmp slt i32 %82, %83, !dbg !72
  %84 = select i1 %cmp11, i32 -619793767, i32 -694205714
  store i32 %84, i32* %switchVar
  br label %loopEnd

land.lhs.true:                                    ; preds = %loopEntry
  %85 = load i32, i32* %value, align 4, !dbg !73
  %86 = load i32, i32* %first, align 4, !dbg !74
  %cmp12 = icmp ne i32 %85, %86, !dbg !75
  %87 = select i1 %cmp12, i32 -675246360, i32 -694205714
  store i32 %87, i32* %switchVar
  br label %loopEnd

if.then13:                                        ; preds = %loopEntry
  %88 = load i32, i32* @x
  %89 = load i32, i32* @y
  %90 = sub i32 %88, -614398754
  %91 = sub i32 %90, 1
  %92 = add i32 %91, -614398754
  %93 = sub i32 %88, 1
  %94 = mul i32 %88, %92
  %95 = urem i32 %94, 2
  %96 = icmp eq i32 %95, 0
  %97 = icmp slt i32 %89, 10
  %98 = xor i1 %96, true
  %99 = xor i1 %97, true
  %100 = xor i1 false, true
  %101 = and i1 %98, false
  %102 = and i1 %96, %100
  %103 = and i1 %99, false
  %104 = and i1 %97, %100
  %105 = or i1 %101, %102
  %106 = or i1 %103, %104
  %107 = xor i1 %105, %106
  %108 = or i1 %98, %99
  %109 = xor i1 %108, true
  %110 = or i1 false, %100
  %111 = and i1 %109, %110
  %112 = or i1 %107, %111
  %113 = or i1 %96, %97
  %114 = select i1 %112, i32 1874360392, i32 81504854
  store i32 %114, i32* %switchVar
  br label %loopEnd

originalBB21:                                     ; preds = %loopEntry
  %115 = load i32, i32* %value, align 4, !dbg !76
  store i32 %115, i32* %second, align 4, !dbg !78
  %116 = load i32, i32* @x
  %117 = load i32, i32* @y
  %118 = sub i32 %116, 552867169
  %119 = sub i32 %118, 1
  %120 = add i32 %119, 552867169
  %121 = sub i32 %116, 1
  %122 = mul i32 %116, %120
  %123 = urem i32 %122, 2
  %124 = icmp eq i32 %123, 0
  %125 = icmp slt i32 %117, 10
  %126 = and i1 %124, %125
  %127 = xor i1 %124, %125
  %128 = or i1 %126, %127
  %129 = or i1 %124, %125
  %130 = select i1 %128, i32 -1458910515, i32 81504854
  store i32 %130, i32* %switchVar
  br label %loopEnd

originalBBpart223:                                ; preds = %loopEntry
  store i32 -694205714, i32* %switchVar
  br label %loopEnd

if.end14:                                         ; preds = %loopEntry
  store i32 1431202538, i32* %switchVar
  br label %loopEnd

if.end15:                                         ; preds = %loopEntry
  store i32 2073396172, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %131 = load i32, i32* %i, align 4, !dbg !79
  %132 = sub i32 0, %131
  %133 = sub i32 0, 1
  %134 = add i32 %132, %133
  %135 = sub i32 0, %134
  %inc = add nsw i32 %131, 1, !dbg !79
  store i32 %135, i32* %i, align 4, !dbg !79
  store i32 -460535451, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %136 = load i32, i32* @x
  %137 = load i32, i32* @y
  %138 = sub i32 %136, -1704607563
  %139 = sub i32 %138, 1
  %140 = add i32 %139, -1704607563
  %141 = sub i32 %136, 1
  %142 = mul i32 %136, %140
  %143 = urem i32 %142, 2
  %144 = icmp eq i32 %143, 0
  %145 = icmp slt i32 %137, 10
  %146 = xor i1 %144, true
  %147 = xor i1 %145, true
  %148 = xor i1 false, true
  %149 = and i1 %146, false
  %150 = and i1 %144, %148
  %151 = and i1 %147, false
  %152 = and i1 %145, %148
  %153 = or i1 %149, %150
  %154 = or i1 %151, %152
  %155 = xor i1 %153, %154
  %156 = or i1 %146, %147
  %157 = xor i1 %156, true
  %158 = or i1 false, %148
  %159 = and i1 %157, %158
  %160 = or i1 %155, %159
  %161 = or i1 %144, %145
  %162 = select i1 %160, i32 823938847, i32 -393513079
  store i32 %162, i32* %switchVar
  br label %loopEnd

originalBB25:                                     ; preds = %loopEntry
  %163 = load i32, i32* %second, align 4, !dbg !80
  store i32 %163, i32* @result, align 4, !dbg !81
  %call16 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !82
  store i32 0, i32* %retval, align 4, !dbg !83
  %164 = load i32, i32* @x
  %165 = load i32, i32* @y
  %166 = add i32 %164, -7270084
  %167 = sub i32 %166, 1
  %168 = sub i32 %167, -7270084
  %169 = sub i32 %164, 1
  %170 = mul i32 %164, %168
  %171 = urem i32 %170, 2
  %172 = icmp eq i32 %171, 0
  %173 = icmp slt i32 %165, 10
  %174 = and i1 %172, %173
  %175 = xor i1 %172, %173
  %176 = or i1 %174, %175
  %177 = or i1 %172, %173
  %178 = select i1 %176, i32 -1087221034, i32 -393513079
  store i32 %178, i32* %switchVar
  br label %loopEnd

originalBBpart227:                                ; preds = %loopEntry
  store i32 24933960, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %179 = load i32, i32* %retval, align 4, !dbg !84
  ret i32 %179, !dbg !84

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 3, i32* %i, align 4, !dbg !49
  store i32 678368827, i32* %switchVar
  br label %loopEnd

originalBB17alteredBB:                            ; preds = %loopEntry
  %180 = load i32, i32* %i, align 4, !dbg !50
  %181 = load i32, i32* %argc.addr, align 4, !dbg !52
  %cmp6alteredBB = icmp slt i32 %180, %181, !dbg !53
  store i32 -485163751, i32* %switchVar
  br label %loopEnd

originalBB21alteredBB:                            ; preds = %loopEntry
  %182 = load i32, i32* %value, align 4, !dbg !76
  store i32 %182, i32* %second, align 4, !dbg !78
  store i32 1874360392, i32* %switchVar
  br label %loopEnd

originalBB25alteredBB:                            ; preds = %loopEntry
  %183 = load i32, i32* %second, align 4, !dbg !80
  store i32 %183, i32* @result, align 4, !dbg !81
  %call16alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !82
  store i32 0, i32* %retval, align 4, !dbg !83
  store i32 823938847, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB25alteredBB, %originalBB21alteredBB, %originalBB17alteredBB, %originalBBalteredBB, %originalBBpart227, %originalBB25, %for.end, %for.inc, %if.end15, %if.end14, %originalBBpart223, %originalBB21, %if.then13, %land.lhs.true, %if.else, %if.then10, %for.body, %originalBBpart219, %originalBB17, %for.cond, %originalBBpart2, %originalBB, %if.end5, %if.then4, %if.end, %if.then, %first29, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 16, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/positional/second_smallest.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/positional/second_smallest.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 21, type: !13, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 21, type: !7)
!19 = !DILocation(line: 21, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 21, type: !15)
!21 = !DILocation(line: 21, column: 26, scope: !12)
!22 = !DILocation(line: 22, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 22, column: 9)
!24 = !DILocation(line: 22, column: 14, scope: !23)
!25 = !DILocation(line: 23, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 22, column: 20)
!27 = !DILocalVariable(name: "first", scope: !12, file: !6, line: 26, type: !7)
!28 = !DILocation(line: 26, column: 9, scope: !12)
!29 = !DILocation(line: 26, column: 22, scope: !12)
!30 = !DILocation(line: 26, column: 17, scope: !12)
!31 = !DILocalVariable(name: "second", scope: !12, file: !6, line: 27, type: !7)
!32 = !DILocation(line: 27, column: 9, scope: !12)
!33 = !DILocation(line: 27, column: 23, scope: !12)
!34 = !DILocation(line: 27, column: 18, scope: !12)
!35 = !DILocation(line: 29, column: 9, scope: !36)
!36 = distinct !DILexicalBlock(scope: !12, file: !6, line: 29, column: 9)
!37 = !DILocation(line: 29, column: 18, scope: !36)
!38 = !DILocation(line: 29, column: 16, scope: !36)
!39 = !DILocalVariable(name: "temp", scope: !40, file: !6, line: 30, type: !7)
!40 = distinct !DILexicalBlock(scope: !36, file: !6, line: 29, column: 25)
!41 = !DILocation(line: 30, column: 13, scope: !40)
!42 = !DILocation(line: 30, column: 20, scope: !40)
!43 = !DILocation(line: 31, column: 17, scope: !40)
!44 = !DILocation(line: 31, column: 15, scope: !40)
!45 = !DILocation(line: 32, column: 18, scope: !40)
!46 = !DILocation(line: 32, column: 16, scope: !40)
!47 = !DILocalVariable(name: "i", scope: !48, file: !6, line: 35, type: !7)
!48 = distinct !DILexicalBlock(scope: !12, file: !6, line: 35, column: 5)
!49 = !DILocation(line: 35, column: 14, scope: !48)
!50 = !DILocation(line: 35, column: 21, scope: !51)
!51 = distinct !DILexicalBlock(scope: !48, file: !6, line: 35, column: 5)
!52 = !DILocation(line: 35, column: 25, scope: !51)
!53 = !DILocation(line: 35, column: 23, scope: !51)
!54 = !DILocalVariable(name: "value", scope: !55, file: !6, line: 36, type: !7)
!55 = distinct !DILexicalBlock(scope: !51, file: !6, line: 35, column: 36)
!56 = !DILocation(line: 36, column: 13, scope: !55)
!57 = !DILocation(line: 36, column: 26, scope: !55)
!58 = !DILocation(line: 36, column: 31, scope: !55)
!59 = !DILocation(line: 36, column: 21, scope: !55)
!60 = !DILocation(line: 37, column: 13, scope: !61)
!61 = distinct !DILexicalBlock(scope: !55, file: !6, line: 37, column: 13)
!62 = !DILocation(line: 37, column: 21, scope: !61)
!63 = !DILocation(line: 37, column: 19, scope: !61)
!64 = !DILocation(line: 38, column: 22, scope: !65)
!65 = distinct !DILexicalBlock(scope: !61, file: !6, line: 37, column: 28)
!66 = !DILocation(line: 38, column: 20, scope: !65)
!67 = !DILocation(line: 39, column: 21, scope: !65)
!68 = !DILocation(line: 39, column: 19, scope: !65)
!69 = !DILocation(line: 40, column: 20, scope: !70)
!70 = distinct !DILexicalBlock(scope: !61, file: !6, line: 40, column: 20)
!71 = !DILocation(line: 40, column: 28, scope: !70)
!72 = !DILocation(line: 40, column: 26, scope: !70)
!73 = !DILocation(line: 40, column: 38, scope: !70)
!74 = !DILocation(line: 40, column: 47, scope: !70)
!75 = !DILocation(line: 40, column: 44, scope: !70)
!76 = !DILocation(line: 41, column: 22, scope: !77)
!77 = distinct !DILexicalBlock(scope: !70, file: !6, line: 40, column: 54)
!78 = !DILocation(line: 41, column: 20, scope: !77)
!79 = !DILocation(line: 35, column: 31, scope: !51)
!80 = !DILocation(line: 46, column: 14, scope: !12)
!81 = !DILocation(line: 46, column: 12, scope: !12)
!82 = !DILocation(line: 48, column: 5, scope: !12)
!83 = !DILocation(line: 50, column: 5, scope: !12)
!84 = !DILocation(line: 51, column: 1, scope: !12)
