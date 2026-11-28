; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/positional/min_difference.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/positional/min_difference.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !14 {
entry:
  %cmp25.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %count = alloca i32, align 4
  %values = alloca i32*, align 8
  %i = alloca i32, align 4
  %min_diff = alloca i32, align 4
  %i18 = alloca i32, align 4
  %j = alloca i32, align 4
  %diff = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !20, metadata !DIExpression()), !dbg !21
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !22, metadata !DIExpression()), !dbg !23
  %0 = load i32, i32* %argc.addr, align 4, !dbg !24
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 9968131, i32* %switchVar
  %cond.reg2mem = alloca i32
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar63 = load i32, i32* %switchVar
  switch i32 %switchVar63, label %switchDefault [
    i32 9968131, label %first
    i32 1546635801, label %if.then
    i32 -74327700, label %if.end
    i32 732740406, label %if.then1
    i32 -774665960, label %originalBB
    i32 -606506097, label %originalBBpart2
    i32 -347377206, label %if.end2
    i32 1843625173, label %for.cond
    i32 1715821077, label %for.body
    i32 -608415758, label %for.inc
    i32 -453225603, label %for.end
    i32 1340000663, label %cond.true
    i32 1936768869, label %cond.false
    i32 -123596698, label %cond.end
    i32 1291148835, label %for.cond19
    i32 658137084, label %for.body22
    i32 -1586721784, label %originalBB49
    i32 2098467778, label %originalBBpart257
    i32 935031363, label %for.cond24
    i32 -2056413006, label %originalBB59
    i32 -479761978, label %originalBBpart261
    i32 -941578570, label %for.body27
    i32 629404937, label %if.then35
    i32 -1103178086, label %if.end37
    i32 1004205393, label %if.then40
    i32 -789542262, label %if.end41
    i32 1526644328, label %for.inc42
    i32 -462408813, label %for.end44
    i32 1283369059, label %for.inc45
    i32 -1420636001, label %for.end47
    i32 605599139, label %return
    i32 -1474832632, label %originalBBalteredBB
    i32 -1175091365, label %originalBB49alteredBB
    i32 -794195419, label %originalBB59alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 2, !dbg !26
  %1 = select i1 %cmp, i32 1546635801, i32 -74327700
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !27
  store i32 605599139, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %count, metadata !29, metadata !DIExpression()), !dbg !30
  %2 = load i32, i32* %argc.addr, align 4, !dbg !31
  %3 = sub i32 0, 1
  %4 = add i32 %2, %3
  %sub = sub nsw i32 %2, 1, !dbg !32
  store i32 %4, i32* %count, align 4, !dbg !30
  call void @llvm.dbg.declare(metadata i32** %values, metadata !33, metadata !DIExpression()), !dbg !34
  %5 = load i32, i32* %count, align 4, !dbg !35
  %conv = sext i32 %5 to i64, !dbg !35
  %mul = mul i64 %conv, 4, !dbg !36
  %call = call i8* @malloc(i64 %mul), !dbg !37
  %6 = bitcast i8* %call to i32*, !dbg !38
  store i32* %6, i32** %values, align 8, !dbg !34
  %7 = load i32*, i32** %values, align 8, !dbg !39
  %tobool = icmp ne i32* %7, null, !dbg !39
  %8 = select i1 %tobool, i32 -347377206, i32 732740406
  store i32 %8, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  %9 = load i32, i32* @x
  %10 = load i32, i32* @y
  %11 = sub i32 0, 1
  %12 = add i32 %9, %11
  %13 = sub i32 %9, 1
  %14 = mul i32 %9, %12
  %15 = urem i32 %14, 2
  %16 = icmp eq i32 %15, 0
  %17 = icmp slt i32 %10, 10
  %18 = xor i1 %16, true
  %19 = xor i1 %17, true
  %20 = xor i1 true, true
  %21 = and i1 %18, true
  %22 = and i1 %16, %20
  %23 = and i1 %19, true
  %24 = and i1 %17, %20
  %25 = or i1 %21, %22
  %26 = or i1 %23, %24
  %27 = xor i1 %25, %26
  %28 = or i1 %18, %19
  %29 = xor i1 %28, true
  %30 = or i1 true, %20
  %31 = and i1 %29, %30
  %32 = or i1 %27, %31
  %33 = or i1 %16, %17
  %34 = select i1 %32, i32 -774665960, i32 -1474832632
  store i32 %34, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !41
  %35 = load i32, i32* @x
  %36 = load i32, i32* @y
  %37 = sub i32 %35, 1333363166
  %38 = sub i32 %37, 1
  %39 = add i32 %38, 1333363166
  %40 = sub i32 %35, 1
  %41 = mul i32 %35, %39
  %42 = urem i32 %41, 2
  %43 = icmp eq i32 %42, 0
  %44 = icmp slt i32 %36, 10
  %45 = xor i1 %43, true
  %46 = xor i1 %44, true
  %47 = xor i1 true, true
  %48 = and i1 %45, true
  %49 = and i1 %43, %47
  %50 = and i1 %46, true
  %51 = and i1 %44, %47
  %52 = or i1 %48, %49
  %53 = or i1 %50, %51
  %54 = xor i1 %52, %53
  %55 = or i1 %45, %46
  %56 = xor i1 %55, true
  %57 = or i1 true, %47
  %58 = and i1 %56, %57
  %59 = or i1 %54, %58
  %60 = or i1 %43, %44
  %61 = select i1 %59, i32 -606506097, i32 -1474832632
  store i32 %61, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 605599139, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !43, metadata !DIExpression()), !dbg !45
  store i32 0, i32* %i, align 4, !dbg !45
  store i32 1843625173, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %62 = load i32, i32* %i, align 4, !dbg !46
  %63 = load i32, i32* %count, align 4, !dbg !48
  %cmp3 = icmp slt i32 %62, %63, !dbg !49
  %64 = select i1 %cmp3, i32 1715821077, i32 -453225603
  store i32 %64, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %65 = load i8**, i8*** %argv.addr, align 8, !dbg !50
  %66 = load i32, i32* %i, align 4, !dbg !52
  %67 = sub i32 %66, -1330589113
  %68 = add i32 %67, 1
  %69 = add i32 %68, -1330589113
  %add = add nsw i32 %66, 1, !dbg !53
  %idxprom = sext i32 %69 to i64, !dbg !50
  %arrayidx = getelementptr inbounds i8*, i8** %65, i64 %idxprom, !dbg !50
  %70 = load i8*, i8** %arrayidx, align 8, !dbg !50
  %call5 = call i32 @atoi(i8* %70), !dbg !54
  %71 = load i32*, i32** %values, align 8, !dbg !55
  %72 = load i32, i32* %i, align 4, !dbg !56
  %idxprom6 = sext i32 %72 to i64, !dbg !55
  %arrayidx7 = getelementptr inbounds i32, i32* %71, i64 %idxprom6, !dbg !55
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !57
  store i32 -608415758, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %73 = load i32, i32* %i, align 4, !dbg !58
  %74 = sub i32 %73, -2097462021
  %75 = add i32 %74, 1
  %76 = add i32 %75, -2097462021
  %inc = add nsw i32 %73, 1, !dbg !58
  store i32 %76, i32* %i, align 4, !dbg !58
  store i32 1843625173, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %min_diff, metadata !59, metadata !DIExpression()), !dbg !60
  %77 = load i32*, i32** %values, align 8, !dbg !61
  %arrayidx8 = getelementptr inbounds i32, i32* %77, i64 0, !dbg !61
  %78 = load i32, i32* %arrayidx8, align 4, !dbg !61
  %79 = load i32*, i32** %values, align 8, !dbg !62
  %arrayidx9 = getelementptr inbounds i32, i32* %79, i64 1, !dbg !62
  %80 = load i32, i32* %arrayidx9, align 4, !dbg !62
  %cmp10 = icmp sgt i32 %78, %80, !dbg !63
  %81 = select i1 %cmp10, i32 1340000663, i32 1936768869
  store i32 %81, i32* %switchVar
  br label %loopEnd

cond.true:                                        ; preds = %loopEntry
  %82 = load i32*, i32** %values, align 8, !dbg !64
  %arrayidx12 = getelementptr inbounds i32, i32* %82, i64 0, !dbg !64
  %83 = load i32, i32* %arrayidx12, align 4, !dbg !64
  %84 = load i32*, i32** %values, align 8, !dbg !65
  %arrayidx13 = getelementptr inbounds i32, i32* %84, i64 1, !dbg !65
  %85 = load i32, i32* %arrayidx13, align 4, !dbg !65
  %86 = add i32 %83, 1380792614
  %87 = sub i32 %86, %85
  %88 = sub i32 %87, 1380792614
  %sub14 = sub nsw i32 %83, %85, !dbg !66
  store i32 -123596698, i32* %switchVar
  store i32 %88, i32* %cond.reg2mem
  br label %loopEnd

cond.false:                                       ; preds = %loopEntry
  %89 = load i32*, i32** %values, align 8, !dbg !67
  %arrayidx15 = getelementptr inbounds i32, i32* %89, i64 1, !dbg !67
  %90 = load i32, i32* %arrayidx15, align 4, !dbg !67
  %91 = load i32*, i32** %values, align 8, !dbg !68
  %arrayidx16 = getelementptr inbounds i32, i32* %91, i64 0, !dbg !68
  %92 = load i32, i32* %arrayidx16, align 4, !dbg !68
  %93 = sub i32 %90, 1130423103
  %94 = sub i32 %93, %92
  %95 = add i32 %94, 1130423103
  %sub17 = sub nsw i32 %90, %92, !dbg !69
  store i32 -123596698, i32* %switchVar
  store i32 %95, i32* %cond.reg2mem
  br label %loopEnd

cond.end:                                         ; preds = %loopEntry
  %cond.reload = load i32, i32* %cond.reg2mem
  store i32 %cond.reload, i32* %min_diff, align 4, !dbg !60
  call void @llvm.dbg.declare(metadata i32* %i18, metadata !70, metadata !DIExpression()), !dbg !72
  store i32 0, i32* %i18, align 4, !dbg !72
  store i32 1291148835, i32* %switchVar
  br label %loopEnd

for.cond19:                                       ; preds = %loopEntry
  %96 = load i32, i32* %i18, align 4, !dbg !73
  %97 = load i32, i32* %count, align 4, !dbg !75
  %cmp20 = icmp slt i32 %96, %97, !dbg !76
  %98 = select i1 %cmp20, i32 658137084, i32 -1420636001
  store i32 %98, i32* %switchVar
  br label %loopEnd

for.body22:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %j, metadata !77, metadata !DIExpression()), !dbg !80
  %99 = load i32, i32* @x
  %100 = load i32, i32* @y
  %101 = sub i32 %99, -1156359694
  %102 = sub i32 %101, 1
  %103 = add i32 %102, -1156359694
  %104 = sub i32 %99, 1
  %105 = mul i32 %99, %103
  %106 = urem i32 %105, 2
  %107 = icmp eq i32 %106, 0
  %108 = icmp slt i32 %100, 10
  %109 = and i1 %107, %108
  %110 = xor i1 %107, %108
  %111 = or i1 %109, %110
  %112 = or i1 %107, %108
  %113 = select i1 %111, i32 -1586721784, i32 -1175091365
  store i32 %113, i32* %switchVar
  br label %loopEnd

originalBB49:                                     ; preds = %loopEntry
  %114 = load i32, i32* %i18, align 4, !dbg !81
  %115 = sub i32 0, 1
  %116 = sub i32 %114, %115
  %add23 = add nsw i32 %114, 1, !dbg !82
  store i32 %116, i32* %j, align 4, !dbg !80
  %117 = load i32, i32* @x
  %118 = load i32, i32* @y
  %119 = sub i32 %117, -2118532431
  %120 = sub i32 %119, 1
  %121 = add i32 %120, -2118532431
  %122 = sub i32 %117, 1
  %123 = mul i32 %117, %121
  %124 = urem i32 %123, 2
  %125 = icmp eq i32 %124, 0
  %126 = icmp slt i32 %118, 10
  %127 = and i1 %125, %126
  %128 = xor i1 %125, %126
  %129 = or i1 %127, %128
  %130 = or i1 %125, %126
  %131 = select i1 %129, i32 2098467778, i32 -1175091365
  store i32 %131, i32* %switchVar
  br label %loopEnd

originalBBpart257:                                ; preds = %loopEntry
  store i32 935031363, i32* %switchVar
  br label %loopEnd

for.cond24:                                       ; preds = %loopEntry
  %132 = load i32, i32* @x
  %133 = load i32, i32* @y
  %134 = add i32 %132, -2108482747
  %135 = sub i32 %134, 1
  %136 = sub i32 %135, -2108482747
  %137 = sub i32 %132, 1
  %138 = mul i32 %132, %136
  %139 = urem i32 %138, 2
  %140 = icmp eq i32 %139, 0
  %141 = icmp slt i32 %133, 10
  %142 = and i1 %140, %141
  %143 = xor i1 %140, %141
  %144 = or i1 %142, %143
  %145 = or i1 %140, %141
  %146 = select i1 %144, i32 -2056413006, i32 -794195419
  store i32 %146, i32* %switchVar
  br label %loopEnd

originalBB59:                                     ; preds = %loopEntry
  %147 = load i32, i32* %j, align 4, !dbg !83
  %148 = load i32, i32* %count, align 4, !dbg !85
  %cmp25 = icmp slt i32 %147, %148, !dbg !86
  store i1 %cmp25, i1* %cmp25.reg2mem
  %149 = load i32, i32* @x
  %150 = load i32, i32* @y
  %151 = sub i32 %149, 1325285985
  %152 = sub i32 %151, 1
  %153 = add i32 %152, 1325285985
  %154 = sub i32 %149, 1
  %155 = mul i32 %149, %153
  %156 = urem i32 %155, 2
  %157 = icmp eq i32 %156, 0
  %158 = icmp slt i32 %150, 10
  %159 = xor i1 %157, true
  %160 = xor i1 %158, true
  %161 = xor i1 true, true
  %162 = and i1 %159, true
  %163 = and i1 %157, %161
  %164 = and i1 %160, true
  %165 = and i1 %158, %161
  %166 = or i1 %162, %163
  %167 = or i1 %164, %165
  %168 = xor i1 %166, %167
  %169 = or i1 %159, %160
  %170 = xor i1 %169, true
  %171 = or i1 true, %161
  %172 = and i1 %170, %171
  %173 = or i1 %168, %172
  %174 = or i1 %157, %158
  %175 = select i1 %173, i32 -479761978, i32 -794195419
  store i32 %175, i32* %switchVar
  br label %loopEnd

originalBBpart261:                                ; preds = %loopEntry
  %cmp25.reload = load volatile i1, i1* %cmp25.reg2mem
  %176 = select i1 %cmp25.reload, i32 -941578570, i32 -462408813
  store i32 %176, i32* %switchVar
  br label %loopEnd

for.body27:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %diff, metadata !87, metadata !DIExpression()), !dbg !89
  %177 = load i32*, i32** %values, align 8, !dbg !90
  %178 = load i32, i32* %i18, align 4, !dbg !91
  %idxprom28 = sext i32 %178 to i64, !dbg !90
  %arrayidx29 = getelementptr inbounds i32, i32* %177, i64 %idxprom28, !dbg !90
  %179 = load i32, i32* %arrayidx29, align 4, !dbg !90
  %180 = load i32*, i32** %values, align 8, !dbg !92
  %181 = load i32, i32* %j, align 4, !dbg !93
  %idxprom30 = sext i32 %181 to i64, !dbg !92
  %arrayidx31 = getelementptr inbounds i32, i32* %180, i64 %idxprom30, !dbg !92
  %182 = load i32, i32* %arrayidx31, align 4, !dbg !92
  %183 = sub i32 0, %182
  %184 = add i32 %179, %183
  %sub32 = sub nsw i32 %179, %182, !dbg !94
  store i32 %184, i32* %diff, align 4, !dbg !89
  %185 = load i32, i32* %diff, align 4, !dbg !95
  %cmp33 = icmp slt i32 %185, 0, !dbg !97
  %186 = select i1 %cmp33, i32 629404937, i32 -1103178086
  store i32 %186, i32* %switchVar
  br label %loopEnd

if.then35:                                        ; preds = %loopEntry
  %187 = load i32, i32* %diff, align 4, !dbg !98
  %188 = sub i32 0, %187
  %189 = add i32 0, %188
  %sub36 = sub nsw i32 0, %187, !dbg !100
  store i32 %189, i32* %diff, align 4, !dbg !101
  store i32 -1103178086, i32* %switchVar
  br label %loopEnd

if.end37:                                         ; preds = %loopEntry
  %190 = load i32, i32* %diff, align 4, !dbg !102
  %191 = load i32, i32* %min_diff, align 4, !dbg !104
  %cmp38 = icmp slt i32 %190, %191, !dbg !105
  %192 = select i1 %cmp38, i32 1004205393, i32 -789542262
  store i32 %192, i32* %switchVar
  br label %loopEnd

if.then40:                                        ; preds = %loopEntry
  %193 = load i32, i32* %diff, align 4, !dbg !106
  store i32 %193, i32* %min_diff, align 4, !dbg !108
  store i32 -789542262, i32* %switchVar
  br label %loopEnd

if.end41:                                         ; preds = %loopEntry
  store i32 1526644328, i32* %switchVar
  br label %loopEnd

for.inc42:                                        ; preds = %loopEntry
  %194 = load i32, i32* %j, align 4, !dbg !109
  %195 = add i32 %194, 1779070128
  %196 = add i32 %195, 1
  %197 = sub i32 %196, 1779070128
  %inc43 = add nsw i32 %194, 1, !dbg !109
  store i32 %197, i32* %j, align 4, !dbg !109
  store i32 935031363, i32* %switchVar
  br label %loopEnd

for.end44:                                        ; preds = %loopEntry
  store i32 1283369059, i32* %switchVar
  br label %loopEnd

for.inc45:                                        ; preds = %loopEntry
  %198 = load i32, i32* %i18, align 4, !dbg !110
  %199 = sub i32 0, 1
  %200 = sub i32 %198, %199
  %inc46 = add nsw i32 %198, 1, !dbg !110
  store i32 %200, i32* %i18, align 4, !dbg !110
  store i32 1291148835, i32* %switchVar
  br label %loopEnd

for.end47:                                        ; preds = %loopEntry
  %201 = load i32, i32* %min_diff, align 4, !dbg !111
  store i32 %201, i32* @result, align 4, !dbg !112
  %202 = load i32*, i32** %values, align 8, !dbg !113
  %203 = bitcast i32* %202 to i8*, !dbg !113
  call void @free(i8* %203), !dbg !114
  %call48 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !115
  store i32 0, i32* %retval, align 4, !dbg !116
  store i32 605599139, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %204 = load i32, i32* %retval, align 4, !dbg !117
  ret i32 %204, !dbg !117

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !41
  store i32 -774665960, i32* %switchVar
  br label %loopEnd

originalBB49alteredBB:                            ; preds = %loopEntry
  %205 = load i32, i32* %i18, align 4, !dbg !81
  %206 = sub i32 0, -131162928
  %207 = sub i32 %206, %205
  %208 = add i32 %207, -131162928
  %_ = sub i32 0, %205
  %209 = sub i32 0, 1
  %210 = sub i32 %208, %209
  %gen = add i32 %208, 1
  %211 = sub i32 0, %205
  %212 = add i32 0, %211
  %_50 = sub i32 0, %205
  %213 = sub i32 %212, -25398345
  %214 = add i32 %213, 1
  %215 = add i32 %214, -25398345
  %gen51 = add i32 %212, 1
  %_52 = shl i32 %205, 1
  %216 = sub i32 0, -448773836
  %217 = sub i32 %216, %205
  %218 = add i32 %217, -448773836
  %_53 = sub i32 0, %205
  %219 = add i32 %218, 1806382898
  %220 = add i32 %219, 1
  %221 = sub i32 %220, 1806382898
  %gen54 = add i32 %218, 1
  %_55 = shl i32 %205, 1
  %222 = sub i32 %205, -189532857
  %223 = add i32 %222, 1
  %224 = add i32 %223, -189532857
  %add23alteredBB = add nsw i32 %205, 1, !dbg !82
  store i32 %224, i32* %j, align 4, !dbg !80
  store i32 -1586721784, i32* %switchVar
  br label %loopEnd

originalBB59alteredBB:                            ; preds = %loopEntry
  %225 = load i32, i32* %j, align 4, !dbg !83
  %226 = load i32, i32* %count, align 4, !dbg !85
  %cmp25alteredBB = icmp slt i32 %225, %226, !dbg !86
  store i32 -2056413006, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB59alteredBB, %originalBB49alteredBB, %originalBBalteredBB, %for.end47, %for.inc45, %for.end44, %for.inc42, %if.end41, %if.then40, %if.end37, %if.then35, %for.body27, %originalBBpart261, %originalBB59, %for.cond24, %originalBBpart257, %originalBB49, %for.body22, %for.cond19, %cond.end, %cond.false, %cond.true, %for.end, %for.inc, %for.body, %for.cond, %if.end2, %originalBBpart2, %originalBB, %if.then1, %if.end, %if.then, %first, %switchDefault
  br label %loopEntry
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

declare dso_local i8* @malloc(i64) #2

declare dso_local i32 @atoi(i8*) #2

declare dso_local void @free(i8*) #2

declare dso_local i32 @printf(i8*, ...) #2

attributes #0 = { noinline nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { nounwind readnone speculatable willreturn }
attributes #2 = { "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="all" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!10, !11, !12}
!llvm.ident = !{!13}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 20, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/positional/min_difference.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/positional/min_difference.c", directory: "/CC-Artifact")
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 4}
!13 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!14 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 27, type: !15, scopeLine: 27, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{!7, !7, !17}
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!20 = !DILocalVariable(name: "argc", arg: 1, scope: !14, file: !9, line: 27, type: !7)
!21 = !DILocation(line: 27, column: 14, scope: !14)
!22 = !DILocalVariable(name: "argv", arg: 2, scope: !14, file: !9, line: 27, type: !17)
!23 = !DILocation(line: 27, column: 26, scope: !14)
!24 = !DILocation(line: 28, column: 9, scope: !25)
!25 = distinct !DILexicalBlock(scope: !14, file: !9, line: 28, column: 9)
!26 = !DILocation(line: 28, column: 14, scope: !25)
!27 = !DILocation(line: 29, column: 9, scope: !28)
!28 = distinct !DILexicalBlock(scope: !25, file: !9, line: 28, column: 20)
!29 = !DILocalVariable(name: "count", scope: !14, file: !9, line: 32, type: !7)
!30 = !DILocation(line: 32, column: 9, scope: !14)
!31 = !DILocation(line: 32, column: 17, scope: !14)
!32 = !DILocation(line: 32, column: 22, scope: !14)
!33 = !DILocalVariable(name: "values", scope: !14, file: !9, line: 33, type: !6)
!34 = !DILocation(line: 33, column: 10, scope: !14)
!35 = !DILocation(line: 33, column: 33, scope: !14)
!36 = !DILocation(line: 33, column: 39, scope: !14)
!37 = !DILocation(line: 33, column: 26, scope: !14)
!38 = !DILocation(line: 33, column: 19, scope: !14)
!39 = !DILocation(line: 34, column: 10, scope: !40)
!40 = distinct !DILexicalBlock(scope: !14, file: !9, line: 34, column: 9)
!41 = !DILocation(line: 35, column: 9, scope: !42)
!42 = distinct !DILexicalBlock(scope: !40, file: !9, line: 34, column: 18)
!43 = !DILocalVariable(name: "i", scope: !44, file: !9, line: 38, type: !7)
!44 = distinct !DILexicalBlock(scope: !14, file: !9, line: 38, column: 5)
!45 = !DILocation(line: 38, column: 14, scope: !44)
!46 = !DILocation(line: 38, column: 21, scope: !47)
!47 = distinct !DILexicalBlock(scope: !44, file: !9, line: 38, column: 5)
!48 = !DILocation(line: 38, column: 25, scope: !47)
!49 = !DILocation(line: 38, column: 23, scope: !47)
!50 = !DILocation(line: 39, column: 26, scope: !51)
!51 = distinct !DILexicalBlock(scope: !47, file: !9, line: 38, column: 37)
!52 = !DILocation(line: 39, column: 31, scope: !51)
!53 = !DILocation(line: 39, column: 33, scope: !51)
!54 = !DILocation(line: 39, column: 21, scope: !51)
!55 = !DILocation(line: 39, column: 9, scope: !51)
!56 = !DILocation(line: 39, column: 16, scope: !51)
!57 = !DILocation(line: 39, column: 19, scope: !51)
!58 = !DILocation(line: 38, column: 32, scope: !47)
!59 = !DILocalVariable(name: "min_diff", scope: !14, file: !9, line: 42, type: !7)
!60 = !DILocation(line: 42, column: 9, scope: !14)
!61 = !DILocation(line: 42, column: 20, scope: !14)
!62 = !DILocation(line: 42, column: 32, scope: !14)
!63 = !DILocation(line: 42, column: 30, scope: !14)
!64 = !DILocation(line: 42, column: 44, scope: !14)
!65 = !DILocation(line: 42, column: 56, scope: !14)
!66 = !DILocation(line: 42, column: 54, scope: !14)
!67 = !DILocation(line: 42, column: 68, scope: !14)
!68 = !DILocation(line: 42, column: 80, scope: !14)
!69 = !DILocation(line: 42, column: 78, scope: !14)
!70 = !DILocalVariable(name: "i", scope: !71, file: !9, line: 44, type: !7)
!71 = distinct !DILexicalBlock(scope: !14, file: !9, line: 44, column: 5)
!72 = !DILocation(line: 44, column: 14, scope: !71)
!73 = !DILocation(line: 44, column: 21, scope: !74)
!74 = distinct !DILexicalBlock(scope: !71, file: !9, line: 44, column: 5)
!75 = !DILocation(line: 44, column: 25, scope: !74)
!76 = !DILocation(line: 44, column: 23, scope: !74)
!77 = !DILocalVariable(name: "j", scope: !78, file: !9, line: 45, type: !7)
!78 = distinct !DILexicalBlock(scope: !79, file: !9, line: 45, column: 9)
!79 = distinct !DILexicalBlock(scope: !74, file: !9, line: 44, column: 37)
!80 = !DILocation(line: 45, column: 18, scope: !78)
!81 = !DILocation(line: 45, column: 22, scope: !78)
!82 = !DILocation(line: 45, column: 24, scope: !78)
!83 = !DILocation(line: 45, column: 29, scope: !84)
!84 = distinct !DILexicalBlock(scope: !78, file: !9, line: 45, column: 9)
!85 = !DILocation(line: 45, column: 33, scope: !84)
!86 = !DILocation(line: 45, column: 31, scope: !84)
!87 = !DILocalVariable(name: "diff", scope: !88, file: !9, line: 46, type: !7)
!88 = distinct !DILexicalBlock(scope: !84, file: !9, line: 45, column: 45)
!89 = !DILocation(line: 46, column: 17, scope: !88)
!90 = !DILocation(line: 46, column: 24, scope: !88)
!91 = !DILocation(line: 46, column: 31, scope: !88)
!92 = !DILocation(line: 46, column: 36, scope: !88)
!93 = !DILocation(line: 46, column: 43, scope: !88)
!94 = !DILocation(line: 46, column: 34, scope: !88)
!95 = !DILocation(line: 47, column: 17, scope: !96)
!96 = distinct !DILexicalBlock(scope: !88, file: !9, line: 47, column: 17)
!97 = !DILocation(line: 47, column: 22, scope: !96)
!98 = !DILocation(line: 48, column: 25, scope: !99)
!99 = distinct !DILexicalBlock(scope: !96, file: !9, line: 47, column: 27)
!100 = !DILocation(line: 48, column: 24, scope: !99)
!101 = !DILocation(line: 48, column: 22, scope: !99)
!102 = !DILocation(line: 50, column: 17, scope: !103)
!103 = distinct !DILexicalBlock(scope: !88, file: !9, line: 50, column: 17)
!104 = !DILocation(line: 50, column: 24, scope: !103)
!105 = !DILocation(line: 50, column: 22, scope: !103)
!106 = !DILocation(line: 51, column: 28, scope: !107)
!107 = distinct !DILexicalBlock(scope: !103, file: !9, line: 50, column: 34)
!108 = !DILocation(line: 51, column: 26, scope: !107)
!109 = !DILocation(line: 45, column: 40, scope: !84)
!110 = !DILocation(line: 44, column: 32, scope: !74)
!111 = !DILocation(line: 56, column: 14, scope: !14)
!112 = !DILocation(line: 56, column: 12, scope: !14)
!113 = !DILocation(line: 58, column: 10, scope: !14)
!114 = !DILocation(line: 58, column: 5, scope: !14)
!115 = !DILocation(line: 60, column: 5, scope: !14)
!116 = !DILocation(line: 62, column: 5, scope: !14)
!117 = !DILocation(line: 63, column: 1, scope: !14)
