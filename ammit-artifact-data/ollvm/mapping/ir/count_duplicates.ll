; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/mapping/count_duplicates.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/mapping/count_duplicates.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.Pair = type { i32, i32 }

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !18 {
entry:
  %cmp7.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %hist = alloca %struct.Pair*, align 8
  %hist_size = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  %found = alloca i32, align 4
  %j = alloca i32, align 4
  %duplicates = alloca i32, align 4
  %i33 = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !24, metadata !DIExpression()), !dbg !25
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !26, metadata !DIExpression()), !dbg !27
  %0 = load i32, i32* %argc.addr, align 4, !dbg !28
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 865629154, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar67 = load i32, i32* %switchVar
  switch i32 %switchVar67, label %switchDefault [
    i32 865629154, label %first
    i32 -699048529, label %if.then
    i32 435522936, label %if.end
    i32 1554033018, label %if.then1
    i32 1937690785, label %if.end2
    i32 1760206363, label %for.cond
    i32 -788153649, label %for.body
    i32 -437510561, label %for.cond6
    i32 879683116, label %originalBB
    i32 -1632174680, label %originalBBpart2
    i32 -1928256772, label %for.body9
    i32 1291398719, label %if.then15
    i32 1808534289, label %if.end18
    i32 697069732, label %originalBB50
    i32 210532095, label %originalBBpart252
    i32 425349640, label %for.inc
    i32 1237781464, label %for.end
    i32 -2100519212, label %if.then21
    i32 475704191, label %if.end29
    i32 2014186170, label %for.inc30
    i32 90107523, label %originalBB54
    i32 -1807208247, label %originalBBpart261
    i32 1511968862, label %for.end32
    i32 1803413762, label %for.cond34
    i32 -915600227, label %for.body37
    i32 2054886567, label %if.then43
    i32 316537964, label %if.end45
    i32 -544352361, label %originalBB63
    i32 -897106490, label %originalBBpart265
    i32 -828518023, label %for.inc46
    i32 963127960, label %for.end48
    i32 1072294644, label %return
    i32 -600114354, label %originalBBalteredBB
    i32 1338832011, label %originalBB50alteredBB
    i32 -874990610, label %originalBB54alteredBB
    i32 841532972, label %originalBB63alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !30
  %1 = select i1 %cmp, i32 -699048529, i32 435522936
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !31
  store i32 1072294644, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata %struct.Pair** %hist, metadata !33, metadata !DIExpression()), !dbg !34
  %2 = load i32, i32* %argc.addr, align 4, !dbg !35
  %3 = sub i32 0, 1
  %4 = add i32 %2, %3
  %sub = sub nsw i32 %2, 1, !dbg !36
  %conv = sext i32 %4 to i64, !dbg !37
  %mul = mul i64 %conv, 8, !dbg !38
  %call = call i8* @malloc(i64 %mul), !dbg !39
  %5 = bitcast i8* %call to %struct.Pair*, !dbg !40
  store %struct.Pair* %5, %struct.Pair** %hist, align 8, !dbg !34
  %6 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !41
  %tobool = icmp ne %struct.Pair* %6, null, !dbg !41
  %7 = select i1 %tobool, i32 1937690785, i32 1554033018
  store i32 %7, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !43
  store i32 1072294644, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %hist_size, metadata !45, metadata !DIExpression()), !dbg !46
  store i32 0, i32* %hist_size, align 4, !dbg !46
  call void @llvm.dbg.declare(metadata i32* %i, metadata !47, metadata !DIExpression()), !dbg !49
  store i32 1, i32* %i, align 4, !dbg !49
  store i32 1760206363, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %8 = load i32, i32* %i, align 4, !dbg !50
  %9 = load i32, i32* %argc.addr, align 4, !dbg !52
  %cmp3 = icmp slt i32 %8, %9, !dbg !53
  %10 = select i1 %cmp3, i32 -788153649, i32 1511968862
  store i32 %10, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !54, metadata !DIExpression()), !dbg !56
  %11 = load i8**, i8*** %argv.addr, align 8, !dbg !57
  %12 = load i32, i32* %i, align 4, !dbg !58
  %idxprom = sext i32 %12 to i64, !dbg !57
  %arrayidx = getelementptr inbounds i8*, i8** %11, i64 %idxprom, !dbg !57
  %13 = load i8*, i8** %arrayidx, align 8, !dbg !57
  %call5 = call i32 @atoi(i8* %13), !dbg !59
  store i32 %call5, i32* %value, align 4, !dbg !56
  call void @llvm.dbg.declare(metadata i32* %found, metadata !60, metadata !DIExpression()), !dbg !61
  store i32 0, i32* %found, align 4, !dbg !61
  call void @llvm.dbg.declare(metadata i32* %j, metadata !62, metadata !DIExpression()), !dbg !64
  store i32 0, i32* %j, align 4, !dbg !64
  store i32 -437510561, i32* %switchVar
  br label %loopEnd

for.cond6:                                        ; preds = %loopEntry
  %14 = load i32, i32* @x
  %15 = load i32, i32* @y
  %16 = sub i32 0, 1
  %17 = add i32 %14, %16
  %18 = sub i32 %14, 1
  %19 = mul i32 %14, %17
  %20 = urem i32 %19, 2
  %21 = icmp eq i32 %20, 0
  %22 = icmp slt i32 %15, 10
  %23 = xor i1 %21, true
  %24 = xor i1 %22, true
  %25 = xor i1 false, true
  %26 = and i1 %23, false
  %27 = and i1 %21, %25
  %28 = and i1 %24, false
  %29 = and i1 %22, %25
  %30 = or i1 %26, %27
  %31 = or i1 %28, %29
  %32 = xor i1 %30, %31
  %33 = or i1 %23, %24
  %34 = xor i1 %33, true
  %35 = or i1 false, %25
  %36 = and i1 %34, %35
  %37 = or i1 %32, %36
  %38 = or i1 %21, %22
  %39 = select i1 %37, i32 879683116, i32 -600114354
  store i32 %39, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %40 = load i32, i32* %j, align 4, !dbg !65
  %41 = load i32, i32* %hist_size, align 4, !dbg !67
  %cmp7 = icmp slt i32 %40, %41, !dbg !68
  store i1 %cmp7, i1* %cmp7.reg2mem
  %42 = load i32, i32* @x
  %43 = load i32, i32* @y
  %44 = sub i32 0, 1
  %45 = add i32 %42, %44
  %46 = sub i32 %42, 1
  %47 = mul i32 %42, %45
  %48 = urem i32 %47, 2
  %49 = icmp eq i32 %48, 0
  %50 = icmp slt i32 %43, 10
  %51 = xor i1 %49, true
  %52 = xor i1 %50, true
  %53 = xor i1 true, true
  %54 = and i1 %51, true
  %55 = and i1 %49, %53
  %56 = and i1 %52, true
  %57 = and i1 %50, %53
  %58 = or i1 %54, %55
  %59 = or i1 %56, %57
  %60 = xor i1 %58, %59
  %61 = or i1 %51, %52
  %62 = xor i1 %61, true
  %63 = or i1 true, %53
  %64 = and i1 %62, %63
  %65 = or i1 %60, %64
  %66 = or i1 %49, %50
  %67 = select i1 %65, i32 -1632174680, i32 -600114354
  store i32 %67, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp7.reload = load volatile i1, i1* %cmp7.reg2mem
  %68 = select i1 %cmp7.reload, i32 -1928256772, i32 1237781464
  store i32 %68, i32* %switchVar
  br label %loopEnd

for.body9:                                        ; preds = %loopEntry
  %69 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !69
  %70 = load i32, i32* %j, align 4, !dbg !72
  %idxprom10 = sext i32 %70 to i64, !dbg !69
  %arrayidx11 = getelementptr inbounds %struct.Pair, %struct.Pair* %69, i64 %idxprom10, !dbg !69
  %value12 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx11, i32 0, i32 0, !dbg !73
  %71 = load i32, i32* %value12, align 4, !dbg !73
  %72 = load i32, i32* %value, align 4, !dbg !74
  %cmp13 = icmp eq i32 %71, %72, !dbg !75
  %73 = select i1 %cmp13, i32 1291398719, i32 1808534289
  store i32 %73, i32* %switchVar
  br label %loopEnd

if.then15:                                        ; preds = %loopEntry
  %74 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !76
  %75 = load i32, i32* %j, align 4, !dbg !78
  %idxprom16 = sext i32 %75 to i64, !dbg !76
  %arrayidx17 = getelementptr inbounds %struct.Pair, %struct.Pair* %74, i64 %idxprom16, !dbg !76
  %count = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx17, i32 0, i32 1, !dbg !79
  %76 = load i32, i32* %count, align 4, !dbg !80
  %77 = add i32 %76, -466661913
  %78 = add i32 %77, 1
  %79 = sub i32 %78, -466661913
  %inc = add nsw i32 %76, 1, !dbg !80
  store i32 %79, i32* %count, align 4, !dbg !80
  store i32 1, i32* %found, align 4, !dbg !81
  store i32 1237781464, i32* %switchVar
  br label %loopEnd

if.end18:                                         ; preds = %loopEntry
  %80 = load i32, i32* @x
  %81 = load i32, i32* @y
  %82 = sub i32 0, 1
  %83 = add i32 %80, %82
  %84 = sub i32 %80, 1
  %85 = mul i32 %80, %83
  %86 = urem i32 %85, 2
  %87 = icmp eq i32 %86, 0
  %88 = icmp slt i32 %81, 10
  %89 = and i1 %87, %88
  %90 = xor i1 %87, %88
  %91 = or i1 %89, %90
  %92 = or i1 %87, %88
  %93 = select i1 %91, i32 697069732, i32 1338832011
  store i32 %93, i32* %switchVar
  br label %loopEnd

originalBB50:                                     ; preds = %loopEntry
  %94 = load i32, i32* @x
  %95 = load i32, i32* @y
  %96 = sub i32 0, 1
  %97 = add i32 %94, %96
  %98 = sub i32 %94, 1
  %99 = mul i32 %94, %97
  %100 = urem i32 %99, 2
  %101 = icmp eq i32 %100, 0
  %102 = icmp slt i32 %95, 10
  %103 = xor i1 %101, true
  %104 = xor i1 %102, true
  %105 = xor i1 true, true
  %106 = and i1 %103, true
  %107 = and i1 %101, %105
  %108 = and i1 %104, true
  %109 = and i1 %102, %105
  %110 = or i1 %106, %107
  %111 = or i1 %108, %109
  %112 = xor i1 %110, %111
  %113 = or i1 %103, %104
  %114 = xor i1 %113, true
  %115 = or i1 true, %105
  %116 = and i1 %114, %115
  %117 = or i1 %112, %116
  %118 = or i1 %101, %102
  %119 = select i1 %117, i32 210532095, i32 1338832011
  store i32 %119, i32* %switchVar
  br label %loopEnd

originalBBpart252:                                ; preds = %loopEntry
  store i32 425349640, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %120 = load i32, i32* %j, align 4, !dbg !82
  %121 = sub i32 0, 1
  %122 = sub i32 %120, %121
  %inc19 = add nsw i32 %120, 1, !dbg !82
  store i32 %122, i32* %j, align 4, !dbg !82
  store i32 -437510561, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %123 = load i32, i32* %found, align 4, !dbg !83
  %tobool20 = icmp ne i32 %123, 0, !dbg !83
  %124 = select i1 %tobool20, i32 475704191, i32 -2100519212
  store i32 %124, i32* %switchVar
  br label %loopEnd

if.then21:                                        ; preds = %loopEntry
  %125 = load i32, i32* %value, align 4, !dbg !85
  %126 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !87
  %127 = load i32, i32* %hist_size, align 4, !dbg !88
  %idxprom22 = sext i32 %127 to i64, !dbg !87
  %arrayidx23 = getelementptr inbounds %struct.Pair, %struct.Pair* %126, i64 %idxprom22, !dbg !87
  %value24 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx23, i32 0, i32 0, !dbg !89
  store i32 %125, i32* %value24, align 4, !dbg !90
  %128 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !91
  %129 = load i32, i32* %hist_size, align 4, !dbg !92
  %idxprom25 = sext i32 %129 to i64, !dbg !91
  %arrayidx26 = getelementptr inbounds %struct.Pair, %struct.Pair* %128, i64 %idxprom25, !dbg !91
  %count27 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx26, i32 0, i32 1, !dbg !93
  store i32 1, i32* %count27, align 4, !dbg !94
  %130 = load i32, i32* %hist_size, align 4, !dbg !95
  %131 = sub i32 0, 1
  %132 = sub i32 %130, %131
  %inc28 = add nsw i32 %130, 1, !dbg !95
  store i32 %132, i32* %hist_size, align 4, !dbg !95
  store i32 475704191, i32* %switchVar
  br label %loopEnd

if.end29:                                         ; preds = %loopEntry
  store i32 2014186170, i32* %switchVar
  br label %loopEnd

for.inc30:                                        ; preds = %loopEntry
  %133 = load i32, i32* @x
  %134 = load i32, i32* @y
  %135 = sub i32 0, 1
  %136 = add i32 %133, %135
  %137 = sub i32 %133, 1
  %138 = mul i32 %133, %136
  %139 = urem i32 %138, 2
  %140 = icmp eq i32 %139, 0
  %141 = icmp slt i32 %134, 10
  %142 = and i1 %140, %141
  %143 = xor i1 %140, %141
  %144 = or i1 %142, %143
  %145 = or i1 %140, %141
  %146 = select i1 %144, i32 90107523, i32 -874990610
  store i32 %146, i32* %switchVar
  br label %loopEnd

originalBB54:                                     ; preds = %loopEntry
  %147 = load i32, i32* %i, align 4, !dbg !96
  %148 = sub i32 0, 1
  %149 = sub i32 %147, %148
  %inc31 = add nsw i32 %147, 1, !dbg !96
  store i32 %149, i32* %i, align 4, !dbg !96
  %150 = load i32, i32* @x
  %151 = load i32, i32* @y
  %152 = sub i32 0, 1
  %153 = add i32 %150, %152
  %154 = sub i32 %150, 1
  %155 = mul i32 %150, %153
  %156 = urem i32 %155, 2
  %157 = icmp eq i32 %156, 0
  %158 = icmp slt i32 %151, 10
  %159 = and i1 %157, %158
  %160 = xor i1 %157, %158
  %161 = or i1 %159, %160
  %162 = or i1 %157, %158
  %163 = select i1 %161, i32 -1807208247, i32 -874990610
  store i32 %163, i32* %switchVar
  br label %loopEnd

originalBBpart261:                                ; preds = %loopEntry
  store i32 1760206363, i32* %switchVar
  br label %loopEnd

for.end32:                                        ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %duplicates, metadata !97, metadata !DIExpression()), !dbg !98
  store i32 0, i32* %duplicates, align 4, !dbg !98
  call void @llvm.dbg.declare(metadata i32* %i33, metadata !99, metadata !DIExpression()), !dbg !101
  store i32 0, i32* %i33, align 4, !dbg !101
  store i32 1803413762, i32* %switchVar
  br label %loopEnd

for.cond34:                                       ; preds = %loopEntry
  %164 = load i32, i32* %i33, align 4, !dbg !102
  %165 = load i32, i32* %hist_size, align 4, !dbg !104
  %cmp35 = icmp slt i32 %164, %165, !dbg !105
  %166 = select i1 %cmp35, i32 -915600227, i32 963127960
  store i32 %166, i32* %switchVar
  br label %loopEnd

for.body37:                                       ; preds = %loopEntry
  %167 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !106
  %168 = load i32, i32* %i33, align 4, !dbg !109
  %idxprom38 = sext i32 %168 to i64, !dbg !106
  %arrayidx39 = getelementptr inbounds %struct.Pair, %struct.Pair* %167, i64 %idxprom38, !dbg !106
  %count40 = getelementptr inbounds %struct.Pair, %struct.Pair* %arrayidx39, i32 0, i32 1, !dbg !110
  %169 = load i32, i32* %count40, align 4, !dbg !110
  %cmp41 = icmp sgt i32 %169, 1, !dbg !111
  %170 = select i1 %cmp41, i32 2054886567, i32 316537964
  store i32 %170, i32* %switchVar
  br label %loopEnd

if.then43:                                        ; preds = %loopEntry
  %171 = load i32, i32* %duplicates, align 4, !dbg !112
  %172 = add i32 %171, 857000003
  %173 = add i32 %172, 1
  %174 = sub i32 %173, 857000003
  %inc44 = add nsw i32 %171, 1, !dbg !112
  store i32 %174, i32* %duplicates, align 4, !dbg !112
  store i32 316537964, i32* %switchVar
  br label %loopEnd

if.end45:                                         ; preds = %loopEntry
  %175 = load i32, i32* @x
  %176 = load i32, i32* @y
  %177 = sub i32 %175, 1056615334
  %178 = sub i32 %177, 1
  %179 = add i32 %178, 1056615334
  %180 = sub i32 %175, 1
  %181 = mul i32 %175, %179
  %182 = urem i32 %181, 2
  %183 = icmp eq i32 %182, 0
  %184 = icmp slt i32 %176, 10
  %185 = xor i1 %183, true
  %186 = xor i1 %184, true
  %187 = xor i1 true, true
  %188 = and i1 %185, true
  %189 = and i1 %183, %187
  %190 = and i1 %186, true
  %191 = and i1 %184, %187
  %192 = or i1 %188, %189
  %193 = or i1 %190, %191
  %194 = xor i1 %192, %193
  %195 = or i1 %185, %186
  %196 = xor i1 %195, true
  %197 = or i1 true, %187
  %198 = and i1 %196, %197
  %199 = or i1 %194, %198
  %200 = or i1 %183, %184
  %201 = select i1 %199, i32 -544352361, i32 841532972
  store i32 %201, i32* %switchVar
  br label %loopEnd

originalBB63:                                     ; preds = %loopEntry
  %202 = load i32, i32* @x
  %203 = load i32, i32* @y
  %204 = sub i32 %202, -916972913
  %205 = sub i32 %204, 1
  %206 = add i32 %205, -916972913
  %207 = sub i32 %202, 1
  %208 = mul i32 %202, %206
  %209 = urem i32 %208, 2
  %210 = icmp eq i32 %209, 0
  %211 = icmp slt i32 %203, 10
  %212 = and i1 %210, %211
  %213 = xor i1 %210, %211
  %214 = or i1 %212, %213
  %215 = or i1 %210, %211
  %216 = select i1 %214, i32 -897106490, i32 841532972
  store i32 %216, i32* %switchVar
  br label %loopEnd

originalBBpart265:                                ; preds = %loopEntry
  store i32 -828518023, i32* %switchVar
  br label %loopEnd

for.inc46:                                        ; preds = %loopEntry
  %217 = load i32, i32* %i33, align 4, !dbg !114
  %218 = sub i32 %217, -2102294738
  %219 = add i32 %218, 1
  %220 = add i32 %219, -2102294738
  %inc47 = add nsw i32 %217, 1, !dbg !114
  store i32 %220, i32* %i33, align 4, !dbg !114
  store i32 1803413762, i32* %switchVar
  br label %loopEnd

for.end48:                                        ; preds = %loopEntry
  %221 = load i32, i32* %duplicates, align 4, !dbg !115
  store i32 %221, i32* @result, align 4, !dbg !116
  %222 = load %struct.Pair*, %struct.Pair** %hist, align 8, !dbg !117
  %223 = bitcast %struct.Pair* %222 to i8*, !dbg !117
  call void @free(i8* %223), !dbg !118
  %call49 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !119
  store i32 0, i32* %retval, align 4, !dbg !120
  store i32 1072294644, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %224 = load i32, i32* %retval, align 4, !dbg !121
  ret i32 %224, !dbg !121

originalBBalteredBB:                              ; preds = %loopEntry
  %225 = load i32, i32* %j, align 4, !dbg !65
  %226 = load i32, i32* %hist_size, align 4, !dbg !67
  %cmp7alteredBB = icmp slt i32 %225, %226, !dbg !68
  store i32 879683116, i32* %switchVar
  br label %loopEnd

originalBB50alteredBB:                            ; preds = %loopEntry
  store i32 697069732, i32* %switchVar
  br label %loopEnd

originalBB54alteredBB:                            ; preds = %loopEntry
  %227 = load i32, i32* %i, align 4, !dbg !96
  %228 = sub i32 %227, -287904095
  %229 = sub i32 %228, 1
  %230 = add i32 %229, -287904095
  %_ = sub i32 %227, 1
  %gen = mul i32 %230, 1
  %231 = sub i32 %227, 110134710
  %232 = sub i32 %231, 1
  %233 = add i32 %232, 110134710
  %_55 = sub i32 %227, 1
  %gen56 = mul i32 %233, 1
  %_57 = shl i32 %227, 1
  %234 = sub i32 %227, 807445573
  %235 = sub i32 %234, 1
  %236 = add i32 %235, 807445573
  %_58 = sub i32 %227, 1
  %gen59 = mul i32 %236, 1
  %237 = sub i32 0, %227
  %238 = sub i32 0, 1
  %239 = add i32 %237, %238
  %240 = sub i32 0, %239
  %inc31alteredBB = add nsw i32 %227, 1, !dbg !96
  store i32 %240, i32* %i, align 4, !dbg !96
  store i32 90107523, i32* %switchVar
  br label %loopEnd

originalBB63alteredBB:                            ; preds = %loopEntry
  store i32 -544352361, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB63alteredBB, %originalBB54alteredBB, %originalBB50alteredBB, %originalBBalteredBB, %for.end48, %for.inc46, %originalBBpart265, %originalBB63, %if.end45, %if.then43, %for.body37, %for.cond34, %for.end32, %originalBBpart261, %originalBB54, %for.inc30, %if.end29, %if.then21, %for.end, %for.inc, %originalBBpart252, %originalBB50, %if.end18, %if.then15, %for.body9, %originalBBpart2, %originalBB, %for.cond6, %for.body, %for.cond, %if.end2, %if.then1, %if.end, %if.then, %first, %switchDefault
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
!llvm.module.flags = !{!14, !15, !16}
!llvm.ident = !{!17}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !8, line: 20, type: !11, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !13, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/mapping/count_duplicates.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Pair", file: !8, line: 27, size: 64, elements: !9)
!8 = !DIFile(filename: "ammit/Benchmarks/IntList/mapping/count_duplicates.c", directory: "/CC-Artifact")
!9 = !{!10, !12}
!10 = !DIDerivedType(tag: DW_TAG_member, name: "value", scope: !7, file: !8, line: 28, baseType: !11, size: 32)
!11 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!12 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !7, file: !8, line: 29, baseType: !11, size: 32, offset: 32)
!13 = !{!0}
!14 = !{i32 7, !"Dwarf Version", i32 4}
!15 = !{i32 2, !"Debug Info Version", i32 3}
!16 = !{i32 1, !"wchar_size", i32 4}
!17 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!18 = distinct !DISubprogram(name: "main", scope: !8, file: !8, line: 32, type: !19, scopeLine: 32, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!19 = !DISubroutineType(types: !20)
!20 = !{!11, !11, !21}
!21 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !22, size: 64)
!22 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 64)
!23 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!24 = !DILocalVariable(name: "argc", arg: 1, scope: !18, file: !8, line: 32, type: !11)
!25 = !DILocation(line: 32, column: 14, scope: !18)
!26 = !DILocalVariable(name: "argv", arg: 2, scope: !18, file: !8, line: 32, type: !21)
!27 = !DILocation(line: 32, column: 26, scope: !18)
!28 = !DILocation(line: 33, column: 9, scope: !29)
!29 = distinct !DILexicalBlock(scope: !18, file: !8, line: 33, column: 9)
!30 = !DILocation(line: 33, column: 14, scope: !29)
!31 = !DILocation(line: 34, column: 9, scope: !32)
!32 = distinct !DILexicalBlock(scope: !29, file: !8, line: 33, column: 20)
!33 = !DILocalVariable(name: "hist", scope: !18, file: !8, line: 38, type: !6)
!34 = !DILocation(line: 38, column: 18, scope: !18)
!35 = !DILocation(line: 38, column: 48, scope: !18)
!36 = !DILocation(line: 38, column: 53, scope: !18)
!37 = !DILocation(line: 38, column: 47, scope: !18)
!38 = !DILocation(line: 38, column: 58, scope: !18)
!39 = !DILocation(line: 38, column: 40, scope: !18)
!40 = !DILocation(line: 38, column: 25, scope: !18)
!41 = !DILocation(line: 39, column: 10, scope: !42)
!42 = distinct !DILexicalBlock(scope: !18, file: !8, line: 39, column: 9)
!43 = !DILocation(line: 40, column: 9, scope: !44)
!44 = distinct !DILexicalBlock(scope: !42, file: !8, line: 39, column: 16)
!45 = !DILocalVariable(name: "hist_size", scope: !18, file: !8, line: 43, type: !11)
!46 = !DILocation(line: 43, column: 9, scope: !18)
!47 = !DILocalVariable(name: "i", scope: !48, file: !8, line: 45, type: !11)
!48 = distinct !DILexicalBlock(scope: !18, file: !8, line: 45, column: 5)
!49 = !DILocation(line: 45, column: 14, scope: !48)
!50 = !DILocation(line: 45, column: 21, scope: !51)
!51 = distinct !DILexicalBlock(scope: !48, file: !8, line: 45, column: 5)
!52 = !DILocation(line: 45, column: 25, scope: !51)
!53 = !DILocation(line: 45, column: 23, scope: !51)
!54 = !DILocalVariable(name: "value", scope: !55, file: !8, line: 46, type: !11)
!55 = distinct !DILexicalBlock(scope: !51, file: !8, line: 45, column: 36)
!56 = !DILocation(line: 46, column: 13, scope: !55)
!57 = !DILocation(line: 46, column: 26, scope: !55)
!58 = !DILocation(line: 46, column: 31, scope: !55)
!59 = !DILocation(line: 46, column: 21, scope: !55)
!60 = !DILocalVariable(name: "found", scope: !55, file: !8, line: 47, type: !11)
!61 = !DILocation(line: 47, column: 13, scope: !55)
!62 = !DILocalVariable(name: "j", scope: !63, file: !8, line: 48, type: !11)
!63 = distinct !DILexicalBlock(scope: !55, file: !8, line: 48, column: 9)
!64 = !DILocation(line: 48, column: 18, scope: !63)
!65 = !DILocation(line: 48, column: 25, scope: !66)
!66 = distinct !DILexicalBlock(scope: !63, file: !8, line: 48, column: 9)
!67 = !DILocation(line: 48, column: 29, scope: !66)
!68 = !DILocation(line: 48, column: 27, scope: !66)
!69 = !DILocation(line: 49, column: 17, scope: !70)
!70 = distinct !DILexicalBlock(scope: !71, file: !8, line: 49, column: 17)
!71 = distinct !DILexicalBlock(scope: !66, file: !8, line: 48, column: 45)
!72 = !DILocation(line: 49, column: 22, scope: !70)
!73 = !DILocation(line: 49, column: 25, scope: !70)
!74 = !DILocation(line: 49, column: 34, scope: !70)
!75 = !DILocation(line: 49, column: 31, scope: !70)
!76 = !DILocation(line: 50, column: 17, scope: !77)
!77 = distinct !DILexicalBlock(scope: !70, file: !8, line: 49, column: 41)
!78 = !DILocation(line: 50, column: 22, scope: !77)
!79 = !DILocation(line: 50, column: 25, scope: !77)
!80 = !DILocation(line: 50, column: 30, scope: !77)
!81 = !DILocation(line: 51, column: 23, scope: !77)
!82 = !DILocation(line: 48, column: 40, scope: !66)
!83 = !DILocation(line: 55, column: 14, scope: !84)
!84 = distinct !DILexicalBlock(scope: !55, file: !8, line: 55, column: 13)
!85 = !DILocation(line: 56, column: 37, scope: !86)
!86 = distinct !DILexicalBlock(scope: !84, file: !8, line: 55, column: 21)
!87 = !DILocation(line: 56, column: 13, scope: !86)
!88 = !DILocation(line: 56, column: 18, scope: !86)
!89 = !DILocation(line: 56, column: 29, scope: !86)
!90 = !DILocation(line: 56, column: 35, scope: !86)
!91 = !DILocation(line: 57, column: 13, scope: !86)
!92 = !DILocation(line: 57, column: 18, scope: !86)
!93 = !DILocation(line: 57, column: 29, scope: !86)
!94 = !DILocation(line: 57, column: 35, scope: !86)
!95 = !DILocation(line: 58, column: 22, scope: !86)
!96 = !DILocation(line: 45, column: 31, scope: !51)
!97 = !DILocalVariable(name: "duplicates", scope: !18, file: !8, line: 63, type: !11)
!98 = !DILocation(line: 63, column: 9, scope: !18)
!99 = !DILocalVariable(name: "i", scope: !100, file: !8, line: 64, type: !11)
!100 = distinct !DILexicalBlock(scope: !18, file: !8, line: 64, column: 5)
!101 = !DILocation(line: 64, column: 14, scope: !100)
!102 = !DILocation(line: 64, column: 21, scope: !103)
!103 = distinct !DILexicalBlock(scope: !100, file: !8, line: 64, column: 5)
!104 = !DILocation(line: 64, column: 25, scope: !103)
!105 = !DILocation(line: 64, column: 23, scope: !103)
!106 = !DILocation(line: 65, column: 13, scope: !107)
!107 = distinct !DILexicalBlock(scope: !108, file: !8, line: 65, column: 13)
!108 = distinct !DILexicalBlock(scope: !103, file: !8, line: 64, column: 41)
!109 = !DILocation(line: 65, column: 18, scope: !107)
!110 = !DILocation(line: 65, column: 21, scope: !107)
!111 = !DILocation(line: 65, column: 27, scope: !107)
!112 = !DILocation(line: 66, column: 23, scope: !113)
!113 = distinct !DILexicalBlock(scope: !107, file: !8, line: 65, column: 32)
!114 = !DILocation(line: 64, column: 36, scope: !103)
!115 = !DILocation(line: 70, column: 14, scope: !18)
!116 = !DILocation(line: 70, column: 12, scope: !18)
!117 = !DILocation(line: 72, column: 10, scope: !18)
!118 = !DILocation(line: 72, column: 5, scope: !18)
!119 = !DILocation(line: 74, column: 5, scope: !18)
!120 = !DILocation(line: 76, column: 5, scope: !18)
!121 = !DILocation(line: 77, column: 1, scope: !18)
