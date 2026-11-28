; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/shell_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/shell_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !15 {
entry:
  %.reg2mem72 = alloca i32
  %cmp19.reg2mem = alloca i1
  %cmp14.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %data = alloca i32*, align 8
  %i = alloca i32, align 4
  %gap = alloca i32, align 4
  %i12 = alloca i32, align 4
  %temp = alloca i32, align 4
  %j = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !21, metadata !DIExpression()), !dbg !22
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !23, metadata !DIExpression()), !dbg !24
  %0 = load i32, i32* %argc.addr, align 4, !dbg !25
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -1804338385, i32* %switchVar
  %.reg2mem74 = alloca i1
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar71 = load i32, i32* %switchVar
  switch i32 %switchVar71, label %switchDefault [
    i32 -1804338385, label %first
    i32 -1884389757, label %if.then
    i32 -874908205, label %if.end
    i32 1893721445, label %if.then1
    i32 1901918024, label %if.end2
    i32 1140863545, label %for.cond
    i32 -2214393, label %for.body
    i32 -1497899707, label %for.inc
    i32 917010968, label %for.end
    i32 1880056271, label %originalBB
    i32 -1295969491, label %originalBBpart2
    i32 -1149003967, label %for.cond8
    i32 -617619080, label %for.body11
    i32 -1137922948, label %for.cond13
    i32 -1306279422, label %originalBB49
    i32 -204155877, label %originalBBpart251
    i32 1456348347, label %for.body16
    i32 -927519474, label %while.cond
    i32 -518521990, label %originalBB53
    i32 385649084, label %originalBBpart255
    i32 2066292717, label %land.rhs
    i32 -86137306, label %land.end
    i32 -1443080139, label %while.body
    i32 233672968, label %while.end
    i32 -157603540, label %for.inc34
    i32 -1639204424, label %for.end36
    i32 824665923, label %for.inc37
    i32 2131776250, label %originalBB57
    i32 182707690, label %originalBBpart261
    i32 539950580, label %for.end39
    i32 -1563113010, label %originalBB63
    i32 1382812309, label %originalBBpart265
    i32 509228607, label %return
    i32 311710728, label %originalBB67
    i32 -779429490, label %originalBBpart269
    i32 1269799033, label %originalBBalteredBB
    i32 2059391325, label %originalBB49alteredBB
    i32 -972911692, label %originalBB53alteredBB
    i32 1210351439, label %originalBB57alteredBB
    i32 -788959397, label %originalBB63alteredBB
    i32 1402848958, label %originalBB67alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !27
  %1 = select i1 %cmp, i32 -1884389757, i32 -874908205
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !28
  store i32 509228607, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !30, metadata !DIExpression()), !dbg !31
  %2 = load i32, i32* %argc.addr, align 4, !dbg !32
  %3 = sub i32 %2, -1815491922
  %4 = sub i32 %3, 1
  %5 = add i32 %4, -1815491922
  %sub = sub nsw i32 %2, 1, !dbg !33
  store i32 %5, i32* %n, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata i32** %data, metadata !34, metadata !DIExpression()), !dbg !35
  %6 = load i32, i32* %n, align 4, !dbg !36
  %conv = sext i32 %6 to i64, !dbg !37
  %mul = mul i64 %conv, 4, !dbg !38
  %call = call i8* @malloc(i64 %mul), !dbg !39
  %7 = bitcast i8* %call to i32*, !dbg !40
  store i32* %7, i32** %data, align 8, !dbg !35
  %8 = load i32*, i32** %data, align 8, !dbg !41
  %tobool = icmp ne i32* %8, null, !dbg !41
  %9 = select i1 %tobool, i32 1901918024, i32 1893721445
  store i32 %9, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !43
  store i32 509228607, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !44, metadata !DIExpression()), !dbg !46
  store i32 0, i32* %i, align 4, !dbg !46
  store i32 1140863545, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %10 = load i32, i32* %i, align 4, !dbg !47
  %11 = load i32, i32* %n, align 4, !dbg !49
  %cmp3 = icmp slt i32 %10, %11, !dbg !50
  %12 = select i1 %cmp3, i32 -2214393, i32 917010968
  store i32 %12, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %13 = load i8**, i8*** %argv.addr, align 8, !dbg !51
  %14 = load i32, i32* %i, align 4, !dbg !53
  %15 = sub i32 0, %14
  %16 = sub i32 0, 1
  %17 = add i32 %15, %16
  %18 = sub i32 0, %17
  %add = add nsw i32 %14, 1, !dbg !54
  %idxprom = sext i32 %18 to i64, !dbg !51
  %arrayidx = getelementptr inbounds i8*, i8** %13, i64 %idxprom, !dbg !51
  %19 = load i8*, i8** %arrayidx, align 8, !dbg !51
  %call5 = call i32 @atoi(i8* %19), !dbg !55
  %20 = load i32*, i32** %data, align 8, !dbg !56
  %21 = load i32, i32* %i, align 4, !dbg !57
  %idxprom6 = sext i32 %21 to i64, !dbg !56
  %arrayidx7 = getelementptr inbounds i32, i32* %20, i64 %idxprom6, !dbg !56
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !58
  store i32 -1497899707, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %22 = load i32, i32* %i, align 4, !dbg !59
  %23 = sub i32 0, 1
  %24 = sub i32 %22, %23
  %inc = add nsw i32 %22, 1, !dbg !59
  store i32 %24, i32* %i, align 4, !dbg !59
  store i32 1140863545, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %gap, metadata !60, metadata !DIExpression()), !dbg !62
  %25 = load i32, i32* @x
  %26 = load i32, i32* @y
  %27 = add i32 %25, 1183450862
  %28 = sub i32 %27, 1
  %29 = sub i32 %28, 1183450862
  %30 = sub i32 %25, 1
  %31 = mul i32 %25, %29
  %32 = urem i32 %31, 2
  %33 = icmp eq i32 %32, 0
  %34 = icmp slt i32 %26, 10
  %35 = and i1 %33, %34
  %36 = xor i1 %33, %34
  %37 = or i1 %35, %36
  %38 = or i1 %33, %34
  %39 = select i1 %37, i32 1880056271, i32 1269799033
  store i32 %39, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %40 = load i32, i32* %n, align 4, !dbg !63
  %div = sdiv i32 %40, 2, !dbg !64
  store i32 %div, i32* %gap, align 4, !dbg !62
  %41 = load i32, i32* @x
  %42 = load i32, i32* @y
  %43 = sub i32 0, 1
  %44 = add i32 %41, %43
  %45 = sub i32 %41, 1
  %46 = mul i32 %41, %44
  %47 = urem i32 %46, 2
  %48 = icmp eq i32 %47, 0
  %49 = icmp slt i32 %42, 10
  %50 = xor i1 %48, true
  %51 = xor i1 %49, true
  %52 = xor i1 false, true
  %53 = and i1 %50, false
  %54 = and i1 %48, %52
  %55 = and i1 %51, false
  %56 = and i1 %49, %52
  %57 = or i1 %53, %54
  %58 = or i1 %55, %56
  %59 = xor i1 %57, %58
  %60 = or i1 %50, %51
  %61 = xor i1 %60, true
  %62 = or i1 false, %52
  %63 = and i1 %61, %62
  %64 = or i1 %59, %63
  %65 = or i1 %48, %49
  %66 = select i1 %64, i32 -1295969491, i32 1269799033
  store i32 %66, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -1149003967, i32* %switchVar
  br label %loopEnd

for.cond8:                                        ; preds = %loopEntry
  %67 = load i32, i32* %gap, align 4, !dbg !65
  %cmp9 = icmp sgt i32 %67, 0, !dbg !67
  %68 = select i1 %cmp9, i32 -617619080, i32 539950580
  store i32 %68, i32* %switchVar
  br label %loopEnd

for.body11:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i12, metadata !68, metadata !DIExpression()), !dbg !71
  %69 = load i32, i32* %gap, align 4, !dbg !72
  store i32 %69, i32* %i12, align 4, !dbg !71
  store i32 -1137922948, i32* %switchVar
  br label %loopEnd

for.cond13:                                       ; preds = %loopEntry
  %70 = load i32, i32* @x
  %71 = load i32, i32* @y
  %72 = sub i32 0, 1
  %73 = add i32 %70, %72
  %74 = sub i32 %70, 1
  %75 = mul i32 %70, %73
  %76 = urem i32 %75, 2
  %77 = icmp eq i32 %76, 0
  %78 = icmp slt i32 %71, 10
  %79 = and i1 %77, %78
  %80 = xor i1 %77, %78
  %81 = or i1 %79, %80
  %82 = or i1 %77, %78
  %83 = select i1 %81, i32 -1306279422, i32 2059391325
  store i32 %83, i32* %switchVar
  br label %loopEnd

originalBB49:                                     ; preds = %loopEntry
  %84 = load i32, i32* %i12, align 4, !dbg !73
  %85 = load i32, i32* %n, align 4, !dbg !75
  %cmp14 = icmp slt i32 %84, %85, !dbg !76
  store i1 %cmp14, i1* %cmp14.reg2mem
  %86 = load i32, i32* @x
  %87 = load i32, i32* @y
  %88 = add i32 %86, 366040912
  %89 = sub i32 %88, 1
  %90 = sub i32 %89, 366040912
  %91 = sub i32 %86, 1
  %92 = mul i32 %86, %90
  %93 = urem i32 %92, 2
  %94 = icmp eq i32 %93, 0
  %95 = icmp slt i32 %87, 10
  %96 = and i1 %94, %95
  %97 = xor i1 %94, %95
  %98 = or i1 %96, %97
  %99 = or i1 %94, %95
  %100 = select i1 %98, i32 -204155877, i32 2059391325
  store i32 %100, i32* %switchVar
  br label %loopEnd

originalBBpart251:                                ; preds = %loopEntry
  %cmp14.reload = load volatile i1, i1* %cmp14.reg2mem
  %101 = select i1 %cmp14.reload, i32 1456348347, i32 -1639204424
  store i32 %101, i32* %switchVar
  br label %loopEnd

for.body16:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %temp, metadata !77, metadata !DIExpression()), !dbg !79
  %102 = load i32*, i32** %data, align 8, !dbg !80
  %103 = load i32, i32* %i12, align 4, !dbg !81
  %idxprom17 = sext i32 %103 to i64, !dbg !80
  %arrayidx18 = getelementptr inbounds i32, i32* %102, i64 %idxprom17, !dbg !80
  %104 = load i32, i32* %arrayidx18, align 4, !dbg !80
  store i32 %104, i32* %temp, align 4, !dbg !79
  call void @llvm.dbg.declare(metadata i32* %j, metadata !82, metadata !DIExpression()), !dbg !83
  %105 = load i32, i32* %i12, align 4, !dbg !84
  store i32 %105, i32* %j, align 4, !dbg !83
  store i32 -927519474, i32* %switchVar
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %106 = load i32, i32* @x
  %107 = load i32, i32* @y
  %108 = sub i32 %106, 480516635
  %109 = sub i32 %108, 1
  %110 = add i32 %109, 480516635
  %111 = sub i32 %106, 1
  %112 = mul i32 %106, %110
  %113 = urem i32 %112, 2
  %114 = icmp eq i32 %113, 0
  %115 = icmp slt i32 %107, 10
  %116 = xor i1 %114, true
  %117 = xor i1 %115, true
  %118 = xor i1 false, true
  %119 = and i1 %116, false
  %120 = and i1 %114, %118
  %121 = and i1 %117, false
  %122 = and i1 %115, %118
  %123 = or i1 %119, %120
  %124 = or i1 %121, %122
  %125 = xor i1 %123, %124
  %126 = or i1 %116, %117
  %127 = xor i1 %126, true
  %128 = or i1 false, %118
  %129 = and i1 %127, %128
  %130 = or i1 %125, %129
  %131 = or i1 %114, %115
  %132 = select i1 %130, i32 -518521990, i32 -972911692
  store i32 %132, i32* %switchVar
  br label %loopEnd

originalBB53:                                     ; preds = %loopEntry
  %133 = load i32, i32* %j, align 4, !dbg !85
  %134 = load i32, i32* %gap, align 4, !dbg !86
  %cmp19 = icmp sge i32 %133, %134, !dbg !87
  store i1 %cmp19, i1* %cmp19.reg2mem
  %135 = load i32, i32* @x
  %136 = load i32, i32* @y
  %137 = add i32 %135, -843193831
  %138 = sub i32 %137, 1
  %139 = sub i32 %138, -843193831
  %140 = sub i32 %135, 1
  %141 = mul i32 %135, %139
  %142 = urem i32 %141, 2
  %143 = icmp eq i32 %142, 0
  %144 = icmp slt i32 %136, 10
  %145 = xor i1 %143, true
  %146 = xor i1 %144, true
  %147 = xor i1 true, true
  %148 = and i1 %145, true
  %149 = and i1 %143, %147
  %150 = and i1 %146, true
  %151 = and i1 %144, %147
  %152 = or i1 %148, %149
  %153 = or i1 %150, %151
  %154 = xor i1 %152, %153
  %155 = or i1 %145, %146
  %156 = xor i1 %155, true
  %157 = or i1 true, %147
  %158 = and i1 %156, %157
  %159 = or i1 %154, %158
  %160 = or i1 %143, %144
  %161 = select i1 %159, i32 385649084, i32 -972911692
  store i32 %161, i32* %switchVar
  br label %loopEnd

originalBBpart255:                                ; preds = %loopEntry
  %cmp19.reload = load volatile i1, i1* %cmp19.reg2mem
  %162 = select i1 %cmp19.reload, i32 2066292717, i32 -86137306
  store i32 %162, i32* %switchVar
  store i1 false, i1* %.reg2mem74
  br label %loopEnd

land.rhs:                                         ; preds = %loopEntry
  %163 = load i32*, i32** %data, align 8, !dbg !88
  %164 = load i32, i32* %j, align 4, !dbg !89
  %165 = load i32, i32* %gap, align 4, !dbg !90
  %166 = add i32 %164, -2069276704
  %167 = sub i32 %166, %165
  %168 = sub i32 %167, -2069276704
  %sub21 = sub nsw i32 %164, %165, !dbg !91
  %idxprom22 = sext i32 %168 to i64, !dbg !88
  %arrayidx23 = getelementptr inbounds i32, i32* %163, i64 %idxprom22, !dbg !88
  %169 = load i32, i32* %arrayidx23, align 4, !dbg !88
  %170 = load i32, i32* %temp, align 4, !dbg !92
  %cmp24 = icmp sgt i32 %169, %170, !dbg !93
  store i32 -86137306, i32* %switchVar
  store i1 %cmp24, i1* %.reg2mem74
  br label %loopEnd

land.end:                                         ; preds = %loopEntry
  %.reload75 = load i1, i1* %.reg2mem74
  %171 = select i1 %.reload75, i32 -1443080139, i32 233672968
  store i32 %171, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  %172 = load i32*, i32** %data, align 8, !dbg !94
  %173 = load i32, i32* %j, align 4, !dbg !96
  %174 = load i32, i32* %gap, align 4, !dbg !97
  %175 = add i32 %173, -1414522412
  %176 = sub i32 %175, %174
  %177 = sub i32 %176, -1414522412
  %sub26 = sub nsw i32 %173, %174, !dbg !98
  %idxprom27 = sext i32 %177 to i64, !dbg !94
  %arrayidx28 = getelementptr inbounds i32, i32* %172, i64 %idxprom27, !dbg !94
  %178 = load i32, i32* %arrayidx28, align 4, !dbg !94
  %179 = load i32*, i32** %data, align 8, !dbg !99
  %180 = load i32, i32* %j, align 4, !dbg !100
  %idxprom29 = sext i32 %180 to i64, !dbg !99
  %arrayidx30 = getelementptr inbounds i32, i32* %179, i64 %idxprom29, !dbg !99
  store i32 %178, i32* %arrayidx30, align 4, !dbg !101
  %181 = load i32, i32* %gap, align 4, !dbg !102
  %182 = load i32, i32* %j, align 4, !dbg !103
  %183 = sub i32 0, %181
  %184 = add i32 %182, %183
  %sub31 = sub nsw i32 %182, %181, !dbg !103
  store i32 %184, i32* %j, align 4, !dbg !103
  store i32 -927519474, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  %185 = load i32, i32* %temp, align 4, !dbg !104
  %186 = load i32*, i32** %data, align 8, !dbg !105
  %187 = load i32, i32* %j, align 4, !dbg !106
  %idxprom32 = sext i32 %187 to i64, !dbg !105
  %arrayidx33 = getelementptr inbounds i32, i32* %186, i64 %idxprom32, !dbg !105
  store i32 %185, i32* %arrayidx33, align 4, !dbg !107
  store i32 -157603540, i32* %switchVar
  br label %loopEnd

for.inc34:                                        ; preds = %loopEntry
  %188 = load i32, i32* %i12, align 4, !dbg !108
  %189 = sub i32 0, %188
  %190 = sub i32 0, 1
  %191 = add i32 %189, %190
  %192 = sub i32 0, %191
  %inc35 = add nsw i32 %188, 1, !dbg !108
  store i32 %192, i32* %i12, align 4, !dbg !108
  store i32 -1137922948, i32* %switchVar
  br label %loopEnd

for.end36:                                        ; preds = %loopEntry
  store i32 824665923, i32* %switchVar
  br label %loopEnd

for.inc37:                                        ; preds = %loopEntry
  %193 = load i32, i32* @x
  %194 = load i32, i32* @y
  %195 = sub i32 %193, 755401938
  %196 = sub i32 %195, 1
  %197 = add i32 %196, 755401938
  %198 = sub i32 %193, 1
  %199 = mul i32 %193, %197
  %200 = urem i32 %199, 2
  %201 = icmp eq i32 %200, 0
  %202 = icmp slt i32 %194, 10
  %203 = and i1 %201, %202
  %204 = xor i1 %201, %202
  %205 = or i1 %203, %204
  %206 = or i1 %201, %202
  %207 = select i1 %205, i32 2131776250, i32 1210351439
  store i32 %207, i32* %switchVar
  br label %loopEnd

originalBB57:                                     ; preds = %loopEntry
  %208 = load i32, i32* %gap, align 4, !dbg !109
  %div38 = sdiv i32 %208, 2, !dbg !109
  store i32 %div38, i32* %gap, align 4, !dbg !109
  %209 = load i32, i32* @x
  %210 = load i32, i32* @y
  %211 = sub i32 0, 1
  %212 = add i32 %209, %211
  %213 = sub i32 %209, 1
  %214 = mul i32 %209, %212
  %215 = urem i32 %214, 2
  %216 = icmp eq i32 %215, 0
  %217 = icmp slt i32 %210, 10
  %218 = and i1 %216, %217
  %219 = xor i1 %216, %217
  %220 = or i1 %218, %219
  %221 = or i1 %216, %217
  %222 = select i1 %220, i32 182707690, i32 1210351439
  store i32 %222, i32* %switchVar
  br label %loopEnd

originalBBpart261:                                ; preds = %loopEntry
  store i32 -1149003967, i32* %switchVar
  br label %loopEnd

for.end39:                                        ; preds = %loopEntry
  %223 = load i32, i32* @x
  %224 = load i32, i32* @y
  %225 = sub i32 %223, -1744634477
  %226 = sub i32 %225, 1
  %227 = add i32 %226, -1744634477
  %228 = sub i32 %223, 1
  %229 = mul i32 %223, %227
  %230 = urem i32 %229, 2
  %231 = icmp eq i32 %230, 0
  %232 = icmp slt i32 %224, 10
  %233 = and i1 %231, %232
  %234 = xor i1 %231, %232
  %235 = or i1 %233, %234
  %236 = or i1 %231, %232
  %237 = select i1 %235, i32 -1563113010, i32 -788959397
  store i32 %237, i32* %switchVar
  br label %loopEnd

originalBB63:                                     ; preds = %loopEntry
  %238 = load i32*, i32** %data, align 8, !dbg !110
  %arrayidx40 = getelementptr inbounds i32, i32* %238, i64 0, !dbg !110
  %239 = load i32, i32* %arrayidx40, align 4, !dbg !110
  store i32 %239, i32* @result, align 4, !dbg !111
  %240 = load i32*, i32** %data, align 8, !dbg !112
  %241 = bitcast i32* %240 to i8*, !dbg !112
  call void @free(i8* %241), !dbg !113
  %call41 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !114
  store i32 0, i32* %retval, align 4, !dbg !115
  %242 = load i32, i32* @x
  %243 = load i32, i32* @y
  %244 = sub i32 0, 1
  %245 = add i32 %242, %244
  %246 = sub i32 %242, 1
  %247 = mul i32 %242, %245
  %248 = urem i32 %247, 2
  %249 = icmp eq i32 %248, 0
  %250 = icmp slt i32 %243, 10
  %251 = and i1 %249, %250
  %252 = xor i1 %249, %250
  %253 = or i1 %251, %252
  %254 = or i1 %249, %250
  %255 = select i1 %253, i32 1382812309, i32 -788959397
  store i32 %255, i32* %switchVar
  br label %loopEnd

originalBBpart265:                                ; preds = %loopEntry
  store i32 509228607, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %256 = load i32, i32* @x
  %257 = load i32, i32* @y
  %258 = sub i32 0, 1
  %259 = add i32 %256, %258
  %260 = sub i32 %256, 1
  %261 = mul i32 %256, %259
  %262 = urem i32 %261, 2
  %263 = icmp eq i32 %262, 0
  %264 = icmp slt i32 %257, 10
  %265 = xor i1 %263, true
  %266 = xor i1 %264, true
  %267 = xor i1 false, true
  %268 = and i1 %265, false
  %269 = and i1 %263, %267
  %270 = and i1 %266, false
  %271 = and i1 %264, %267
  %272 = or i1 %268, %269
  %273 = or i1 %270, %271
  %274 = xor i1 %272, %273
  %275 = or i1 %265, %266
  %276 = xor i1 %275, true
  %277 = or i1 false, %267
  %278 = and i1 %276, %277
  %279 = or i1 %274, %278
  %280 = or i1 %263, %264
  %281 = select i1 %279, i32 311710728, i32 1402848958
  store i32 %281, i32* %switchVar
  br label %loopEnd

originalBB67:                                     ; preds = %loopEntry
  %282 = load i32, i32* %retval, align 4, !dbg !116
  store i32 %282, i32* %.reg2mem72
  %283 = load i32, i32* @x
  %284 = load i32, i32* @y
  %285 = sub i32 0, 1
  %286 = add i32 %283, %285
  %287 = sub i32 %283, 1
  %288 = mul i32 %283, %286
  %289 = urem i32 %288, 2
  %290 = icmp eq i32 %289, 0
  %291 = icmp slt i32 %284, 10
  %292 = and i1 %290, %291
  %293 = xor i1 %290, %291
  %294 = or i1 %292, %293
  %295 = or i1 %290, %291
  %296 = select i1 %294, i32 -779429490, i32 1402848958
  store i32 %296, i32* %switchVar
  br label %loopEnd

originalBBpart269:                                ; preds = %loopEntry
  %.reload73 = load volatile i32, i32* %.reg2mem72
  ret i32 %.reload73, !dbg !116

originalBBalteredBB:                              ; preds = %loopEntry
  %297 = load i32, i32* %n, align 4, !dbg !63
  %_ = shl i32 %297, 2
  %298 = sub i32 0, 740730150
  %299 = sub i32 %298, %297
  %300 = add i32 %299, 740730150
  %_42 = sub i32 0, %297
  %301 = sub i32 0, 2
  %302 = sub i32 %300, %301
  %gen = add i32 %300, 2
  %303 = sub i32 0, 2
  %304 = add i32 %297, %303
  %_43 = sub i32 %297, 2
  %gen44 = mul i32 %304, 2
  %305 = sub i32 %297, -1475963569
  %306 = sub i32 %305, 2
  %307 = add i32 %306, -1475963569
  %_45 = sub i32 %297, 2
  %gen46 = mul i32 %307, 2
  %308 = sub i32 0, 2
  %309 = add i32 %297, %308
  %_47 = sub i32 %297, 2
  %gen48 = mul i32 %309, 2
  %divalteredBB = sdiv i32 %297, 2, !dbg !64
  store i32 %divalteredBB, i32* %gap, align 4, !dbg !62
  store i32 1880056271, i32* %switchVar
  br label %loopEnd

originalBB49alteredBB:                            ; preds = %loopEntry
  %310 = load i32, i32* %i12, align 4, !dbg !73
  %311 = load i32, i32* %n, align 4, !dbg !75
  %cmp14alteredBB = icmp slt i32 %310, %311, !dbg !76
  store i32 -1306279422, i32* %switchVar
  br label %loopEnd

originalBB53alteredBB:                            ; preds = %loopEntry
  %312 = load i32, i32* %j, align 4, !dbg !85
  %313 = load i32, i32* %gap, align 4, !dbg !86
  %cmp19alteredBB = icmp sge i32 %312, %313, !dbg !87
  store i32 -518521990, i32* %switchVar
  br label %loopEnd

originalBB57alteredBB:                            ; preds = %loopEntry
  %314 = load i32, i32* %gap, align 4, !dbg !109
  %315 = sub i32 %314, -1237875827
  %316 = sub i32 %315, 2
  %317 = add i32 %316, -1237875827
  %_58 = sub i32 %314, 2
  %gen59 = mul i32 %317, 2
  %div38alteredBB = sdiv i32 %314, 2, !dbg !109
  store i32 %div38alteredBB, i32* %gap, align 4, !dbg !109
  store i32 2131776250, i32* %switchVar
  br label %loopEnd

originalBB63alteredBB:                            ; preds = %loopEntry
  %318 = load i32*, i32** %data, align 8, !dbg !110
  %arrayidx40alteredBB = getelementptr inbounds i32, i32* %318, i64 0, !dbg !110
  %319 = load i32, i32* %arrayidx40alteredBB, align 4, !dbg !110
  store i32 %319, i32* @result, align 4, !dbg !111
  %320 = load i32*, i32** %data, align 8, !dbg !112
  %321 = bitcast i32* %320 to i8*, !dbg !112
  call void @free(i8* %321), !dbg !113
  %call41alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !114
  store i32 0, i32* %retval, align 4, !dbg !115
  store i32 -1563113010, i32* %switchVar
  br label %loopEnd

originalBB67alteredBB:                            ; preds = %loopEntry
  %322 = load i32, i32* %retval, align 4, !dbg !116
  store i32 311710728, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB67alteredBB, %originalBB63alteredBB, %originalBB57alteredBB, %originalBB53alteredBB, %originalBB49alteredBB, %originalBBalteredBB, %originalBB67, %return, %originalBBpart265, %originalBB63, %for.end39, %originalBBpart261, %originalBB57, %for.inc37, %for.end36, %for.inc34, %while.end, %while.body, %land.end, %land.rhs, %originalBBpart255, %originalBB53, %while.cond, %for.body16, %originalBBpart251, %originalBB49, %for.cond13, %for.body11, %for.cond8, %originalBBpart2, %originalBB, %for.end, %for.inc, %for.body, %for.cond, %if.end2, %if.then1, %if.end, %if.then, %first, %switchDefault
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
!llvm.module.flags = !{!11, !12, !13}
!llvm.ident = !{!14}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 14, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !9, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/shell_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !{!0}
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/shell_sort.c", directory: "/CC-Artifact")
!11 = !{i32 7, !"Dwarf Version", i32 4}
!12 = !{i32 2, !"Debug Info Version", i32 3}
!13 = !{i32 1, !"wchar_size", i32 4}
!14 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!15 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 21, type: !16, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{!7, !7, !18}
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 64)
!20 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!21 = !DILocalVariable(name: "argc", arg: 1, scope: !15, file: !10, line: 21, type: !7)
!22 = !DILocation(line: 21, column: 14, scope: !15)
!23 = !DILocalVariable(name: "argv", arg: 2, scope: !15, file: !10, line: 21, type: !18)
!24 = !DILocation(line: 21, column: 26, scope: !15)
!25 = !DILocation(line: 23, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !15, file: !10, line: 23, column: 9)
!27 = !DILocation(line: 23, column: 14, scope: !26)
!28 = !DILocation(line: 24, column: 9, scope: !29)
!29 = distinct !DILexicalBlock(scope: !26, file: !10, line: 23, column: 20)
!30 = !DILocalVariable(name: "n", scope: !15, file: !10, line: 27, type: !7)
!31 = !DILocation(line: 27, column: 9, scope: !15)
!32 = !DILocation(line: 27, column: 13, scope: !15)
!33 = !DILocation(line: 27, column: 18, scope: !15)
!34 = !DILocalVariable(name: "data", scope: !15, file: !10, line: 30, type: !6)
!35 = !DILocation(line: 30, column: 10, scope: !15)
!36 = !DILocation(line: 30, column: 46, scope: !15)
!37 = !DILocation(line: 30, column: 31, scope: !15)
!38 = !DILocation(line: 30, column: 48, scope: !15)
!39 = !DILocation(line: 30, column: 24, scope: !15)
!40 = !DILocation(line: 30, column: 17, scope: !15)
!41 = !DILocation(line: 31, column: 10, scope: !42)
!42 = distinct !DILexicalBlock(scope: !15, file: !10, line: 31, column: 9)
!43 = !DILocation(line: 31, column: 16, scope: !42)
!44 = !DILocalVariable(name: "i", scope: !45, file: !10, line: 34, type: !7)
!45 = distinct !DILexicalBlock(scope: !15, file: !10, line: 34, column: 5)
!46 = !DILocation(line: 34, column: 14, scope: !45)
!47 = !DILocation(line: 34, column: 21, scope: !48)
!48 = distinct !DILexicalBlock(scope: !45, file: !10, line: 34, column: 5)
!49 = !DILocation(line: 34, column: 25, scope: !48)
!50 = !DILocation(line: 34, column: 23, scope: !48)
!51 = !DILocation(line: 35, column: 24, scope: !52)
!52 = distinct !DILexicalBlock(scope: !48, file: !10, line: 34, column: 33)
!53 = !DILocation(line: 35, column: 29, scope: !52)
!54 = !DILocation(line: 35, column: 31, scope: !52)
!55 = !DILocation(line: 35, column: 19, scope: !52)
!56 = !DILocation(line: 35, column: 9, scope: !52)
!57 = !DILocation(line: 35, column: 14, scope: !52)
!58 = !DILocation(line: 35, column: 17, scope: !52)
!59 = !DILocation(line: 34, column: 28, scope: !48)
!60 = !DILocalVariable(name: "gap", scope: !61, file: !10, line: 39, type: !7)
!61 = distinct !DILexicalBlock(scope: !15, file: !10, line: 39, column: 5)
!62 = !DILocation(line: 39, column: 14, scope: !61)
!63 = !DILocation(line: 39, column: 20, scope: !61)
!64 = !DILocation(line: 39, column: 22, scope: !61)
!65 = !DILocation(line: 39, column: 27, scope: !66)
!66 = distinct !DILexicalBlock(scope: !61, file: !10, line: 39, column: 5)
!67 = !DILocation(line: 39, column: 31, scope: !66)
!68 = !DILocalVariable(name: "i", scope: !69, file: !10, line: 40, type: !7)
!69 = distinct !DILexicalBlock(scope: !70, file: !10, line: 40, column: 9)
!70 = distinct !DILexicalBlock(scope: !66, file: !10, line: 39, column: 46)
!71 = !DILocation(line: 40, column: 18, scope: !69)
!72 = !DILocation(line: 40, column: 22, scope: !69)
!73 = !DILocation(line: 40, column: 27, scope: !74)
!74 = distinct !DILexicalBlock(scope: !69, file: !10, line: 40, column: 9)
!75 = !DILocation(line: 40, column: 31, scope: !74)
!76 = !DILocation(line: 40, column: 29, scope: !74)
!77 = !DILocalVariable(name: "temp", scope: !78, file: !10, line: 41, type: !7)
!78 = distinct !DILexicalBlock(scope: !74, file: !10, line: 40, column: 39)
!79 = !DILocation(line: 41, column: 17, scope: !78)
!80 = !DILocation(line: 41, column: 24, scope: !78)
!81 = !DILocation(line: 41, column: 29, scope: !78)
!82 = !DILocalVariable(name: "j", scope: !78, file: !10, line: 42, type: !7)
!83 = !DILocation(line: 42, column: 17, scope: !78)
!84 = !DILocation(line: 42, column: 21, scope: !78)
!85 = !DILocation(line: 43, column: 20, scope: !78)
!86 = !DILocation(line: 43, column: 25, scope: !78)
!87 = !DILocation(line: 43, column: 22, scope: !78)
!88 = !DILocation(line: 43, column: 32, scope: !78)
!89 = !DILocation(line: 43, column: 37, scope: !78)
!90 = !DILocation(line: 43, column: 41, scope: !78)
!91 = !DILocation(line: 43, column: 39, scope: !78)
!92 = !DILocation(line: 43, column: 48, scope: !78)
!93 = !DILocation(line: 43, column: 46, scope: !78)
!94 = !DILocation(line: 44, column: 27, scope: !95)
!95 = distinct !DILexicalBlock(scope: !78, file: !10, line: 43, column: 54)
!96 = !DILocation(line: 44, column: 32, scope: !95)
!97 = !DILocation(line: 44, column: 36, scope: !95)
!98 = !DILocation(line: 44, column: 34, scope: !95)
!99 = !DILocation(line: 44, column: 17, scope: !95)
!100 = !DILocation(line: 44, column: 22, scope: !95)
!101 = !DILocation(line: 44, column: 25, scope: !95)
!102 = !DILocation(line: 45, column: 22, scope: !95)
!103 = !DILocation(line: 45, column: 19, scope: !95)
!104 = !DILocation(line: 47, column: 23, scope: !78)
!105 = !DILocation(line: 47, column: 13, scope: !78)
!106 = !DILocation(line: 47, column: 18, scope: !78)
!107 = !DILocation(line: 47, column: 21, scope: !78)
!108 = !DILocation(line: 40, column: 34, scope: !74)
!109 = !DILocation(line: 39, column: 40, scope: !66)
!110 = !DILocation(line: 52, column: 14, scope: !15)
!111 = !DILocation(line: 52, column: 12, scope: !15)
!112 = !DILocation(line: 54, column: 10, scope: !15)
!113 = !DILocation(line: 54, column: 5, scope: !15)
!114 = !DILocation(line: 56, column: 5, scope: !15)
!115 = !DILocation(line: 57, column: 5, scope: !15)
!116 = !DILocation(line: 58, column: 1, scope: !15)
