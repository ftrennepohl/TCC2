; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/longest_constant_subseq.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/longest_constant_subseq.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !12 {
entry:
  %cmp.reg2mem = alloca i1
  %value.reg2mem = alloca i32*
  %i.reg2mem = alloca i32*
  %prev.reg2mem = alloca i32*
  %current_len.reg2mem = alloca i32*
  %max_len.reg2mem = alloca i32*
  %argv.addr.reg2mem = alloca i8***
  %argc.addr.reg2mem = alloca i32*
  %retval.reg2mem = alloca i32*
  %.reg2mem24 = alloca i1
  %.reg2mem = alloca i1
  %0 = load i32, i32* @x
  %1 = load i32, i32* @y
  %2 = sub i32 0, 1
  %3 = add i32 %0, %2
  %4 = sub i32 %0, 1
  %5 = mul i32 %0, %3
  %6 = urem i32 %5, 2
  %7 = icmp eq i32 %6, 0
  store i1 %7, i1* %.reg2mem
  %8 = icmp slt i32 %1, 10
  store i1 %8, i1* %.reg2mem24
  %switchVar = alloca i32
  store i32 1075227057, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar23 = load i32, i32* %switchVar
  switch i32 %switchVar23, label %switchDefault [
    i32 1075227057, label %first
    i32 -1997794936, label %originalBB
    i32 -1106398022, label %originalBBpart2
    i32 1970288411, label %if.then
    i32 654502121, label %if.end
    i32 210424685, label %for.cond
    i32 1654894460, label %for.body
    i32 322772157, label %if.then5
    i32 -338639751, label %if.else
    i32 1793158755, label %if.then7
    i32 1086009146, label %if.end8
    i32 175497385, label %if.end9
    i32 559588856, label %originalBB15
    i32 -1783849167, label %originalBBpart217
    i32 -9202428, label %for.inc
    i32 -999811801, label %for.end
    i32 1449309853, label %if.then12
    i32 2006208696, label %originalBB19
    i32 -1549997505, label %originalBBpart221
    i32 -1283553357, label %if.end13
    i32 1203038515, label %return
    i32 1843489384, label %originalBBalteredBB
    i32 -2089951037, label %originalBB15alteredBB
    i32 -2123748004, label %originalBB19alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload25 = load volatile i1, i1* %.reg2mem24
  %9 = and i1 %.reload, %.reload25
  %10 = xor i1 %.reload, %.reload25
  %11 = or i1 %9, %10
  %12 = or i1 %.reload, %.reload25
  %13 = select i1 %11, i32 -1997794936, i32 1843489384
  store i32 %13, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %retval = alloca i32, align 4
  store i32* %retval, i32** %retval.reg2mem
  %argc.addr = alloca i32, align 4
  store i32* %argc.addr, i32** %argc.addr.reg2mem
  %argv.addr = alloca i8**, align 8
  store i8*** %argv.addr, i8**** %argv.addr.reg2mem
  %max_len = alloca i32, align 4
  store i32* %max_len, i32** %max_len.reg2mem
  %current_len = alloca i32, align 4
  store i32* %current_len, i32** %current_len.reg2mem
  %prev = alloca i32, align 4
  store i32* %prev, i32** %prev.reg2mem
  %i = alloca i32, align 4
  store i32* %i, i32** %i.reg2mem
  %value = alloca i32, align 4
  store i32* %value, i32** %value.reg2mem
  %retval.reload28 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload28, align 4
  %argc.addr.reload30 = load volatile i32*, i32** %argc.addr.reg2mem
  store i32 %argc, i32* %argc.addr.reload30, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  %argv.addr.reload32 = load volatile i8***, i8**** %argv.addr.reg2mem
  store i8** %argv, i8*** %argv.addr.reload32, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %argc.addr.reload29 = load volatile i32*, i32** %argc.addr.reg2mem
  %14 = load i32, i32* %argc.addr.reload29, align 4, !dbg !22
  %cmp = icmp sle i32 %14, 1, !dbg !24
  store i1 %cmp, i1* %cmp.reg2mem
  %15 = load i32, i32* @x
  %16 = load i32, i32* @y
  %17 = add i32 %15, -76109430
  %18 = sub i32 %17, 1
  %19 = sub i32 %18, -76109430
  %20 = sub i32 %15, 1
  %21 = mul i32 %15, %19
  %22 = urem i32 %21, 2
  %23 = icmp eq i32 %22, 0
  %24 = icmp slt i32 %16, 10
  %25 = and i1 %23, %24
  %26 = xor i1 %23, %24
  %27 = or i1 %25, %26
  %28 = or i1 %23, %24
  %29 = select i1 %27, i32 -1106398022, i32 1843489384
  store i32 %29, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %30 = select i1 %cmp.reload, i32 1970288411, i32 654502121
  store i32 %30, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %retval.reload27 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload27, align 4, !dbg !25
  store i32 1203038515, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %max_len, metadata !27, metadata !DIExpression()), !dbg !28
  %max_len.reload38 = load volatile i32*, i32** %max_len.reg2mem
  store i32 1, i32* %max_len.reload38, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %current_len, metadata !29, metadata !DIExpression()), !dbg !30
  %current_len.reload46 = load volatile i32*, i32** %current_len.reg2mem
  store i32 1, i32* %current_len.reload46, align 4, !dbg !30
  call void @llvm.dbg.declare(metadata i32* %prev, metadata !31, metadata !DIExpression()), !dbg !32
  %argv.addr.reload31 = load volatile i8***, i8**** %argv.addr.reg2mem
  %31 = load i8**, i8*** %argv.addr.reload31, align 8, !dbg !33
  %arrayidx = getelementptr inbounds i8*, i8** %31, i64 1, !dbg !33
  %32 = load i8*, i8** %arrayidx, align 8, !dbg !33
  %call = call i32 @atoi(i8* %32), !dbg !34
  %prev.reload48 = load volatile i32*, i32** %prev.reg2mem
  store i32 %call, i32* %prev.reload48, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata i32* %i, metadata !35, metadata !DIExpression()), !dbg !37
  %i.reload52 = load volatile i32*, i32** %i.reg2mem
  store i32 2, i32* %i.reload52, align 4, !dbg !37
  store i32 210424685, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %i.reload51 = load volatile i32*, i32** %i.reg2mem
  %33 = load i32, i32* %i.reload51, align 4, !dbg !38
  %argc.addr.reload = load volatile i32*, i32** %argc.addr.reg2mem
  %34 = load i32, i32* %argc.addr.reload, align 4, !dbg !40
  %cmp1 = icmp slt i32 %33, %34, !dbg !41
  %35 = select i1 %cmp1, i32 1654894460, i32 -999811801
  store i32 %35, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !42, metadata !DIExpression()), !dbg !44
  %argv.addr.reload = load volatile i8***, i8**** %argv.addr.reg2mem
  %36 = load i8**, i8*** %argv.addr.reload, align 8, !dbg !45
  %i.reload50 = load volatile i32*, i32** %i.reg2mem
  %37 = load i32, i32* %i.reload50, align 4, !dbg !46
  %idxprom = sext i32 %37 to i64, !dbg !45
  %arrayidx2 = getelementptr inbounds i8*, i8** %36, i64 %idxprom, !dbg !45
  %38 = load i8*, i8** %arrayidx2, align 8, !dbg !45
  %call3 = call i32 @atoi(i8* %38), !dbg !47
  %value.reload54 = load volatile i32*, i32** %value.reg2mem
  store i32 %call3, i32* %value.reload54, align 4, !dbg !44
  %value.reload53 = load volatile i32*, i32** %value.reg2mem
  %39 = load i32, i32* %value.reload53, align 4, !dbg !48
  %prev.reload47 = load volatile i32*, i32** %prev.reg2mem
  %40 = load i32, i32* %prev.reload47, align 4, !dbg !50
  %cmp4 = icmp eq i32 %39, %40, !dbg !51
  %41 = select i1 %cmp4, i32 322772157, i32 -338639751
  store i32 %41, i32* %switchVar
  br label %loopEnd

if.then5:                                         ; preds = %loopEntry
  %current_len.reload45 = load volatile i32*, i32** %current_len.reg2mem
  %42 = load i32, i32* %current_len.reload45, align 4, !dbg !52
  %43 = sub i32 0, 1
  %44 = sub i32 %42, %43
  %inc = add nsw i32 %42, 1, !dbg !52
  %current_len.reload44 = load volatile i32*, i32** %current_len.reg2mem
  store i32 %44, i32* %current_len.reload44, align 4, !dbg !52
  store i32 175497385, i32* %switchVar
  br label %loopEnd

if.else:                                          ; preds = %loopEntry
  %current_len.reload43 = load volatile i32*, i32** %current_len.reg2mem
  %45 = load i32, i32* %current_len.reload43, align 4, !dbg !54
  %max_len.reload37 = load volatile i32*, i32** %max_len.reg2mem
  %46 = load i32, i32* %max_len.reload37, align 4, !dbg !57
  %cmp6 = icmp sgt i32 %45, %46, !dbg !58
  %47 = select i1 %cmp6, i32 1793158755, i32 1086009146
  store i32 %47, i32* %switchVar
  br label %loopEnd

if.then7:                                         ; preds = %loopEntry
  %current_len.reload42 = load volatile i32*, i32** %current_len.reg2mem
  %48 = load i32, i32* %current_len.reload42, align 4, !dbg !59
  %max_len.reload36 = load volatile i32*, i32** %max_len.reg2mem
  store i32 %48, i32* %max_len.reload36, align 4, !dbg !61
  store i32 1086009146, i32* %switchVar
  br label %loopEnd

if.end8:                                          ; preds = %loopEntry
  %current_len.reload41 = load volatile i32*, i32** %current_len.reg2mem
  store i32 1, i32* %current_len.reload41, align 4, !dbg !62
  %value.reload = load volatile i32*, i32** %value.reg2mem
  %49 = load i32, i32* %value.reload, align 4, !dbg !63
  %prev.reload = load volatile i32*, i32** %prev.reg2mem
  store i32 %49, i32* %prev.reload, align 4, !dbg !64
  store i32 175497385, i32* %switchVar
  br label %loopEnd

if.end9:                                          ; preds = %loopEntry
  %50 = load i32, i32* @x
  %51 = load i32, i32* @y
  %52 = add i32 %50, 790099921
  %53 = sub i32 %52, 1
  %54 = sub i32 %53, 790099921
  %55 = sub i32 %50, 1
  %56 = mul i32 %50, %54
  %57 = urem i32 %56, 2
  %58 = icmp eq i32 %57, 0
  %59 = icmp slt i32 %51, 10
  %60 = and i1 %58, %59
  %61 = xor i1 %58, %59
  %62 = or i1 %60, %61
  %63 = or i1 %58, %59
  %64 = select i1 %62, i32 559588856, i32 -2089951037
  store i32 %64, i32* %switchVar
  br label %loopEnd

originalBB15:                                     ; preds = %loopEntry
  %65 = load i32, i32* @x
  %66 = load i32, i32* @y
  %67 = add i32 %65, -705399520
  %68 = sub i32 %67, 1
  %69 = sub i32 %68, -705399520
  %70 = sub i32 %65, 1
  %71 = mul i32 %65, %69
  %72 = urem i32 %71, 2
  %73 = icmp eq i32 %72, 0
  %74 = icmp slt i32 %66, 10
  %75 = xor i1 %73, true
  %76 = xor i1 %74, true
  %77 = xor i1 false, true
  %78 = and i1 %75, false
  %79 = and i1 %73, %77
  %80 = and i1 %76, false
  %81 = and i1 %74, %77
  %82 = or i1 %78, %79
  %83 = or i1 %80, %81
  %84 = xor i1 %82, %83
  %85 = or i1 %75, %76
  %86 = xor i1 %85, true
  %87 = or i1 false, %77
  %88 = and i1 %86, %87
  %89 = or i1 %84, %88
  %90 = or i1 %73, %74
  %91 = select i1 %89, i32 -1783849167, i32 -2089951037
  store i32 %91, i32* %switchVar
  br label %loopEnd

originalBBpart217:                                ; preds = %loopEntry
  store i32 -9202428, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %i.reload49 = load volatile i32*, i32** %i.reg2mem
  %92 = load i32, i32* %i.reload49, align 4, !dbg !65
  %93 = sub i32 0, 1
  %94 = sub i32 %92, %93
  %inc10 = add nsw i32 %92, 1, !dbg !65
  %i.reload = load volatile i32*, i32** %i.reg2mem
  store i32 %94, i32* %i.reload, align 4, !dbg !65
  store i32 210424685, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %current_len.reload40 = load volatile i32*, i32** %current_len.reg2mem
  %95 = load i32, i32* %current_len.reload40, align 4, !dbg !66
  %max_len.reload35 = load volatile i32*, i32** %max_len.reg2mem
  %96 = load i32, i32* %max_len.reload35, align 4, !dbg !68
  %cmp11 = icmp sgt i32 %95, %96, !dbg !69
  %97 = select i1 %cmp11, i32 1449309853, i32 -1283553357
  store i32 %97, i32* %switchVar
  br label %loopEnd

if.then12:                                        ; preds = %loopEntry
  %98 = load i32, i32* @x
  %99 = load i32, i32* @y
  %100 = sub i32 0, 1
  %101 = add i32 %98, %100
  %102 = sub i32 %98, 1
  %103 = mul i32 %98, %101
  %104 = urem i32 %103, 2
  %105 = icmp eq i32 %104, 0
  %106 = icmp slt i32 %99, 10
  %107 = and i1 %105, %106
  %108 = xor i1 %105, %106
  %109 = or i1 %107, %108
  %110 = or i1 %105, %106
  %111 = select i1 %109, i32 2006208696, i32 -2123748004
  store i32 %111, i32* %switchVar
  br label %loopEnd

originalBB19:                                     ; preds = %loopEntry
  %current_len.reload39 = load volatile i32*, i32** %current_len.reg2mem
  %112 = load i32, i32* %current_len.reload39, align 4, !dbg !70
  %max_len.reload34 = load volatile i32*, i32** %max_len.reg2mem
  store i32 %112, i32* %max_len.reload34, align 4, !dbg !72
  %113 = load i32, i32* @x
  %114 = load i32, i32* @y
  %115 = sub i32 0, 1
  %116 = add i32 %113, %115
  %117 = sub i32 %113, 1
  %118 = mul i32 %113, %116
  %119 = urem i32 %118, 2
  %120 = icmp eq i32 %119, 0
  %121 = icmp slt i32 %114, 10
  %122 = xor i1 %120, true
  %123 = xor i1 %121, true
  %124 = xor i1 false, true
  %125 = and i1 %122, false
  %126 = and i1 %120, %124
  %127 = and i1 %123, false
  %128 = and i1 %121, %124
  %129 = or i1 %125, %126
  %130 = or i1 %127, %128
  %131 = xor i1 %129, %130
  %132 = or i1 %122, %123
  %133 = xor i1 %132, true
  %134 = or i1 false, %124
  %135 = and i1 %133, %134
  %136 = or i1 %131, %135
  %137 = or i1 %120, %121
  %138 = select i1 %136, i32 -1549997505, i32 -2123748004
  store i32 %138, i32* %switchVar
  br label %loopEnd

originalBBpart221:                                ; preds = %loopEntry
  store i32 -1283553357, i32* %switchVar
  br label %loopEnd

if.end13:                                         ; preds = %loopEntry
  %max_len.reload33 = load volatile i32*, i32** %max_len.reg2mem
  %139 = load i32, i32* %max_len.reload33, align 4, !dbg !73
  store i32 %139, i32* @result, align 4, !dbg !74
  %call14 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !75
  %retval.reload26 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload26, align 4, !dbg !76
  store i32 1203038515, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %retval.reload = load volatile i32*, i32** %retval.reg2mem
  %140 = load i32, i32* %retval.reload, align 4, !dbg !77
  ret i32 %140, !dbg !77

originalBBalteredBB:                              ; preds = %loopEntry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %max_lenalteredBB = alloca i32, align 4
  %current_lenalteredBB = alloca i32, align 4
  %prevalteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %valuealteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !78, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !84, metadata !DIExpression()), !dbg !21
  %141 = load i32, i32* %argc.addralteredBB, align 4, !dbg !22
  %cmpalteredBB = icmp sle i32 %141, 1, !dbg !24
  store i32 -1997794936, i32* %switchVar
  br label %loopEnd

originalBB15alteredBB:                            ; preds = %loopEntry
  store i32 559588856, i32* %switchVar
  br label %loopEnd

originalBB19alteredBB:                            ; preds = %loopEntry
  %current_len.reload = load volatile i32*, i32** %current_len.reg2mem
  %142 = load i32, i32* %current_len.reload, align 4, !dbg !70
  %max_len.reload = load volatile i32*, i32** %max_len.reg2mem
  store i32 %142, i32* %max_len.reload, align 4, !dbg !72
  store i32 2006208696, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB19alteredBB, %originalBB15alteredBB, %originalBBalteredBB, %if.end13, %originalBBpart221, %originalBB19, %if.then12, %for.end, %for.inc, %originalBBpart217, %originalBB15, %if.end9, %if.end8, %if.then7, %if.else, %if.then5, %for.body, %for.cond, %if.end, %if.then, %originalBBpart2, %originalBB, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 19, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/longest_constant_subseq.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/longest_constant_subseq.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 24, type: !13, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 24, type: !7)
!19 = !DILocation(line: 24, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 24, type: !15)
!21 = !DILocation(line: 24, column: 26, scope: !12)
!22 = !DILocation(line: 25, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 25, column: 9)
!24 = !DILocation(line: 25, column: 14, scope: !23)
!25 = !DILocation(line: 26, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 25, column: 20)
!27 = !DILocalVariable(name: "max_len", scope: !12, file: !6, line: 29, type: !7)
!28 = !DILocation(line: 29, column: 9, scope: !12)
!29 = !DILocalVariable(name: "current_len", scope: !12, file: !6, line: 30, type: !7)
!30 = !DILocation(line: 30, column: 9, scope: !12)
!31 = !DILocalVariable(name: "prev", scope: !12, file: !6, line: 32, type: !7)
!32 = !DILocation(line: 32, column: 9, scope: !12)
!33 = !DILocation(line: 32, column: 21, scope: !12)
!34 = !DILocation(line: 32, column: 16, scope: !12)
!35 = !DILocalVariable(name: "i", scope: !36, file: !6, line: 34, type: !7)
!36 = distinct !DILexicalBlock(scope: !12, file: !6, line: 34, column: 5)
!37 = !DILocation(line: 34, column: 14, scope: !36)
!38 = !DILocation(line: 34, column: 21, scope: !39)
!39 = distinct !DILexicalBlock(scope: !36, file: !6, line: 34, column: 5)
!40 = !DILocation(line: 34, column: 25, scope: !39)
!41 = !DILocation(line: 34, column: 23, scope: !39)
!42 = !DILocalVariable(name: "value", scope: !43, file: !6, line: 35, type: !7)
!43 = distinct !DILexicalBlock(scope: !39, file: !6, line: 34, column: 36)
!44 = !DILocation(line: 35, column: 13, scope: !43)
!45 = !DILocation(line: 35, column: 26, scope: !43)
!46 = !DILocation(line: 35, column: 31, scope: !43)
!47 = !DILocation(line: 35, column: 21, scope: !43)
!48 = !DILocation(line: 36, column: 13, scope: !49)
!49 = distinct !DILexicalBlock(scope: !43, file: !6, line: 36, column: 13)
!50 = !DILocation(line: 36, column: 22, scope: !49)
!51 = !DILocation(line: 36, column: 19, scope: !49)
!52 = !DILocation(line: 37, column: 24, scope: !53)
!53 = distinct !DILexicalBlock(scope: !49, file: !6, line: 36, column: 28)
!54 = !DILocation(line: 39, column: 17, scope: !55)
!55 = distinct !DILexicalBlock(scope: !56, file: !6, line: 39, column: 17)
!56 = distinct !DILexicalBlock(scope: !49, file: !6, line: 38, column: 16)
!57 = !DILocation(line: 39, column: 31, scope: !55)
!58 = !DILocation(line: 39, column: 29, scope: !55)
!59 = !DILocation(line: 40, column: 27, scope: !60)
!60 = distinct !DILexicalBlock(scope: !55, file: !6, line: 39, column: 40)
!61 = !DILocation(line: 40, column: 25, scope: !60)
!62 = !DILocation(line: 42, column: 25, scope: !56)
!63 = !DILocation(line: 43, column: 20, scope: !56)
!64 = !DILocation(line: 43, column: 18, scope: !56)
!65 = !DILocation(line: 34, column: 31, scope: !39)
!66 = !DILocation(line: 47, column: 9, scope: !67)
!67 = distinct !DILexicalBlock(scope: !12, file: !6, line: 47, column: 9)
!68 = !DILocation(line: 47, column: 23, scope: !67)
!69 = !DILocation(line: 47, column: 21, scope: !67)
!70 = !DILocation(line: 48, column: 19, scope: !71)
!71 = distinct !DILexicalBlock(scope: !67, file: !6, line: 47, column: 32)
!72 = !DILocation(line: 48, column: 17, scope: !71)
!73 = !DILocation(line: 51, column: 14, scope: !12)
!74 = !DILocation(line: 51, column: 12, scope: !12)
!75 = !DILocation(line: 53, column: 5, scope: !12)
!76 = !DILocation(line: 55, column: 5, scope: !12)
!77 = !DILocation(line: 56, column: 1, scope: !12)
!78 = !DILocalVariable(name: "argc", arg: 1, scope: !79, file: !6, line: 24, type: !7)
!79 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 24, type: !13, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !80, retainedNodes: !4)
!80 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !81, splitDebugInlining: false, nameTableKind: None)
!81 = !{!82}
!82 = !DIGlobalVariableExpression(var: !83, expr: !DIExpression())
!83 = distinct !DIGlobalVariable(name: "result", scope: !80, file: !6, line: 19, type: !7, isLocal: false, isDefinition: true)
!84 = !DILocalVariable(name: "argv", arg: 2, scope: !79, file: !6, line: 24, type: !15)
