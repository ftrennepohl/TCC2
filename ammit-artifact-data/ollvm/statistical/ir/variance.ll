; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/statistical/variance.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/statistical/variance.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !14 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %values = alloca i32*, align 8
  %sum = alloca i32, align 4
  %i = alloca i32, align 4
  %val = alloca i32, align 4
  %mean = alloca i32, align 4
  %squared_diff_sum = alloca i32, align 4
  %i9 = alloca i32, align 4
  %diff = alloca i32, align 4
  %variance = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !20, metadata !DIExpression()), !dbg !21
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !22, metadata !DIExpression()), !dbg !23
  %0 = load i32, i32* %argc.addr, align 4, !dbg !24
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 367427625, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar60 = load i32, i32* %switchVar
  switch i32 %switchVar60, label %switchDefault [
    i32 367427625, label %first
    i32 1556002360, label %if.then
    i32 4106924, label %if.end
    i32 449130347, label %if.then1
    i32 946935209, label %if.end2
    i32 1928402204, label %for.cond
    i32 883445760, label %for.body
    i32 -928625812, label %for.inc
    i32 1135925469, label %originalBB
    i32 1783224998, label %originalBBpart2
    i32 1318653936, label %for.end
    i32 931001548, label %originalBB32
    i32 -1977040537, label %originalBBpart247
    i32 -1348218176, label %for.cond10
    i32 -607721297, label %for.body13
    i32 1765483340, label %for.inc19
    i32 288545629, label %for.end21
    i32 -1454460312, label %originalBB49
    i32 -635250830, label %originalBBpart258
    i32 -1864562816, label %return
    i32 -1231143479, label %originalBBalteredBB
    i32 -1136216092, label %originalBB32alteredBB
    i32 1200945495, label %originalBB49alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !26
  %1 = select i1 %cmp, i32 1556002360, i32 4106924
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !27
  store i32 -1864562816, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !29, metadata !DIExpression()), !dbg !30
  %2 = load i32, i32* %argc.addr, align 4, !dbg !31
  %3 = add i32 %2, 2061962434
  %4 = sub i32 %3, 1
  %5 = sub i32 %4, 2061962434
  %sub = sub nsw i32 %2, 1, !dbg !32
  store i32 %5, i32* %n, align 4, !dbg !30
  call void @llvm.dbg.declare(metadata i32** %values, metadata !33, metadata !DIExpression()), !dbg !34
  %6 = load i32, i32* %n, align 4, !dbg !35
  %conv = sext i32 %6 to i64, !dbg !35
  %mul = mul i64 %conv, 4, !dbg !36
  %call = call i8* @malloc(i64 %mul), !dbg !37
  %7 = bitcast i8* %call to i32*, !dbg !38
  store i32* %7, i32** %values, align 8, !dbg !34
  %8 = load i32*, i32** %values, align 8, !dbg !39
  %tobool = icmp ne i32* %8, null, !dbg !39
  %9 = select i1 %tobool, i32 946935209, i32 449130347
  store i32 %9, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !41
  store i32 -1864562816, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %sum, metadata !43, metadata !DIExpression()), !dbg !44
  store i32 0, i32* %sum, align 4, !dbg !44
  call void @llvm.dbg.declare(metadata i32* %i, metadata !45, metadata !DIExpression()), !dbg !47
  store i32 0, i32* %i, align 4, !dbg !47
  store i32 1928402204, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %10 = load i32, i32* %i, align 4, !dbg !48
  %11 = load i32, i32* %n, align 4, !dbg !50
  %cmp3 = icmp slt i32 %10, %11, !dbg !51
  %12 = select i1 %cmp3, i32 883445760, i32 1318653936
  store i32 %12, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %val, metadata !52, metadata !DIExpression()), !dbg !54
  %13 = load i8**, i8*** %argv.addr, align 8, !dbg !55
  %14 = load i32, i32* %i, align 4, !dbg !56
  %15 = add i32 %14, -1324509974
  %16 = add i32 %15, 1
  %17 = sub i32 %16, -1324509974
  %add = add nsw i32 %14, 1, !dbg !57
  %idxprom = sext i32 %17 to i64, !dbg !55
  %arrayidx = getelementptr inbounds i8*, i8** %13, i64 %idxprom, !dbg !55
  %18 = load i8*, i8** %arrayidx, align 8, !dbg !55
  %call5 = call i32 @atoi(i8* %18), !dbg !58
  store i32 %call5, i32* %val, align 4, !dbg !54
  %19 = load i32, i32* %val, align 4, !dbg !59
  %20 = load i32*, i32** %values, align 8, !dbg !60
  %21 = load i32, i32* %i, align 4, !dbg !61
  %idxprom6 = sext i32 %21 to i64, !dbg !60
  %arrayidx7 = getelementptr inbounds i32, i32* %20, i64 %idxprom6, !dbg !60
  store i32 %19, i32* %arrayidx7, align 4, !dbg !62
  %22 = load i32, i32* %val, align 4, !dbg !63
  %23 = load i32, i32* %sum, align 4, !dbg !64
  %24 = add i32 %23, -853570665
  %25 = add i32 %24, %22
  %26 = sub i32 %25, -853570665
  %add8 = add nsw i32 %23, %22, !dbg !64
  store i32 %26, i32* %sum, align 4, !dbg !64
  store i32 -928625812, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %27 = load i32, i32* @x
  %28 = load i32, i32* @y
  %29 = sub i32 %27, 237269380
  %30 = sub i32 %29, 1
  %31 = add i32 %30, 237269380
  %32 = sub i32 %27, 1
  %33 = mul i32 %27, %31
  %34 = urem i32 %33, 2
  %35 = icmp eq i32 %34, 0
  %36 = icmp slt i32 %28, 10
  %37 = and i1 %35, %36
  %38 = xor i1 %35, %36
  %39 = or i1 %37, %38
  %40 = or i1 %35, %36
  %41 = select i1 %39, i32 1135925469, i32 -1231143479
  store i32 %41, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %42 = load i32, i32* %i, align 4, !dbg !65
  %43 = sub i32 %42, 717522524
  %44 = add i32 %43, 1
  %45 = add i32 %44, 717522524
  %inc = add nsw i32 %42, 1, !dbg !65
  store i32 %45, i32* %i, align 4, !dbg !65
  %46 = load i32, i32* @x
  %47 = load i32, i32* @y
  %48 = sub i32 %46, 1938751059
  %49 = sub i32 %48, 1
  %50 = add i32 %49, 1938751059
  %51 = sub i32 %46, 1
  %52 = mul i32 %46, %50
  %53 = urem i32 %52, 2
  %54 = icmp eq i32 %53, 0
  %55 = icmp slt i32 %47, 10
  %56 = and i1 %54, %55
  %57 = xor i1 %54, %55
  %58 = or i1 %56, %57
  %59 = or i1 %54, %55
  %60 = select i1 %58, i32 1783224998, i32 -1231143479
  store i32 %60, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 1928402204, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %mean, metadata !66, metadata !DIExpression()), !dbg !67
  %61 = load i32, i32* @x
  %62 = load i32, i32* @y
  %63 = sub i32 0, 1
  %64 = add i32 %61, %63
  %65 = sub i32 %61, 1
  %66 = mul i32 %61, %64
  %67 = urem i32 %66, 2
  %68 = icmp eq i32 %67, 0
  %69 = icmp slt i32 %62, 10
  %70 = and i1 %68, %69
  %71 = xor i1 %68, %69
  %72 = or i1 %70, %71
  %73 = or i1 %68, %69
  %74 = select i1 %72, i32 931001548, i32 -1136216092
  store i32 %74, i32* %switchVar
  br label %loopEnd

originalBB32:                                     ; preds = %loopEntry
  %75 = load i32, i32* %sum, align 4, !dbg !68
  %76 = load i32, i32* %n, align 4, !dbg !69
  %div = sdiv i32 %75, %76, !dbg !70
  store i32 %div, i32* %mean, align 4, !dbg !67
  call void @llvm.dbg.declare(metadata i32* %squared_diff_sum, metadata !71, metadata !DIExpression()), !dbg !72
  store i32 0, i32* %squared_diff_sum, align 4, !dbg !72
  call void @llvm.dbg.declare(metadata i32* %i9, metadata !73, metadata !DIExpression()), !dbg !75
  store i32 0, i32* %i9, align 4, !dbg !75
  %77 = load i32, i32* @x
  %78 = load i32, i32* @y
  %79 = sub i32 0, 1
  %80 = add i32 %77, %79
  %81 = sub i32 %77, 1
  %82 = mul i32 %77, %80
  %83 = urem i32 %82, 2
  %84 = icmp eq i32 %83, 0
  %85 = icmp slt i32 %78, 10
  %86 = xor i1 %84, true
  %87 = xor i1 %85, true
  %88 = xor i1 true, true
  %89 = and i1 %86, true
  %90 = and i1 %84, %88
  %91 = and i1 %87, true
  %92 = and i1 %85, %88
  %93 = or i1 %89, %90
  %94 = or i1 %91, %92
  %95 = xor i1 %93, %94
  %96 = or i1 %86, %87
  %97 = xor i1 %96, true
  %98 = or i1 true, %88
  %99 = and i1 %97, %98
  %100 = or i1 %95, %99
  %101 = or i1 %84, %85
  %102 = select i1 %100, i32 -1977040537, i32 -1136216092
  store i32 %102, i32* %switchVar
  br label %loopEnd

originalBBpart247:                                ; preds = %loopEntry
  store i32 -1348218176, i32* %switchVar
  br label %loopEnd

for.cond10:                                       ; preds = %loopEntry
  %103 = load i32, i32* %i9, align 4, !dbg !76
  %104 = load i32, i32* %n, align 4, !dbg !78
  %cmp11 = icmp slt i32 %103, %104, !dbg !79
  %105 = select i1 %cmp11, i32 -607721297, i32 288545629
  store i32 %105, i32* %switchVar
  br label %loopEnd

for.body13:                                       ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %diff, metadata !80, metadata !DIExpression()), !dbg !82
  %106 = load i32*, i32** %values, align 8, !dbg !83
  %107 = load i32, i32* %i9, align 4, !dbg !84
  %idxprom14 = sext i32 %107 to i64, !dbg !83
  %arrayidx15 = getelementptr inbounds i32, i32* %106, i64 %idxprom14, !dbg !83
  %108 = load i32, i32* %arrayidx15, align 4, !dbg !83
  %109 = load i32, i32* %mean, align 4, !dbg !85
  %110 = sub i32 0, %109
  %111 = add i32 %108, %110
  %sub16 = sub nsw i32 %108, %109, !dbg !86
  store i32 %111, i32* %diff, align 4, !dbg !82
  %112 = load i32, i32* %diff, align 4, !dbg !87
  %113 = load i32, i32* %diff, align 4, !dbg !88
  %mul17 = mul nsw i32 %112, %113, !dbg !89
  %114 = load i32, i32* %squared_diff_sum, align 4, !dbg !90
  %115 = sub i32 0, %114
  %116 = sub i32 0, %mul17
  %117 = add i32 %115, %116
  %118 = sub i32 0, %117
  %add18 = add nsw i32 %114, %mul17, !dbg !90
  store i32 %118, i32* %squared_diff_sum, align 4, !dbg !90
  store i32 1765483340, i32* %switchVar
  br label %loopEnd

for.inc19:                                        ; preds = %loopEntry
  %119 = load i32, i32* %i9, align 4, !dbg !91
  %120 = sub i32 0, 1
  %121 = sub i32 %119, %120
  %inc20 = add nsw i32 %119, 1, !dbg !91
  store i32 %121, i32* %i9, align 4, !dbg !91
  store i32 -1348218176, i32* %switchVar
  br label %loopEnd

for.end21:                                        ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %variance, metadata !92, metadata !DIExpression()), !dbg !93
  %122 = load i32, i32* @x
  %123 = load i32, i32* @y
  %124 = sub i32 %122, 989403030
  %125 = sub i32 %124, 1
  %126 = add i32 %125, 989403030
  %127 = sub i32 %122, 1
  %128 = mul i32 %122, %126
  %129 = urem i32 %128, 2
  %130 = icmp eq i32 %129, 0
  %131 = icmp slt i32 %123, 10
  %132 = and i1 %130, %131
  %133 = xor i1 %130, %131
  %134 = or i1 %132, %133
  %135 = or i1 %130, %131
  %136 = select i1 %134, i32 -1454460312, i32 1200945495
  store i32 %136, i32* %switchVar
  br label %loopEnd

originalBB49:                                     ; preds = %loopEntry
  %137 = load i32, i32* %squared_diff_sum, align 4, !dbg !94
  %138 = load i32, i32* %n, align 4, !dbg !95
  %div22 = sdiv i32 %137, %138, !dbg !96
  store i32 %div22, i32* %variance, align 4, !dbg !93
  %139 = load i32, i32* %variance, align 4, !dbg !97
  store i32 %139, i32* @result, align 4, !dbg !98
  %140 = load i32*, i32** %values, align 8, !dbg !99
  %141 = bitcast i32* %140 to i8*, !dbg !99
  call void @free(i8* %141), !dbg !100
  %call23 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !101
  store i32 0, i32* %retval, align 4, !dbg !102
  %142 = load i32, i32* @x
  %143 = load i32, i32* @y
  %144 = sub i32 %142, 1909448553
  %145 = sub i32 %144, 1
  %146 = add i32 %145, 1909448553
  %147 = sub i32 %142, 1
  %148 = mul i32 %142, %146
  %149 = urem i32 %148, 2
  %150 = icmp eq i32 %149, 0
  %151 = icmp slt i32 %143, 10
  %152 = and i1 %150, %151
  %153 = xor i1 %150, %151
  %154 = or i1 %152, %153
  %155 = or i1 %150, %151
  %156 = select i1 %154, i32 -635250830, i32 1200945495
  store i32 %156, i32* %switchVar
  br label %loopEnd

originalBBpart258:                                ; preds = %loopEntry
  store i32 -1864562816, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %157 = load i32, i32* %retval, align 4, !dbg !103
  ret i32 %157, !dbg !103

originalBBalteredBB:                              ; preds = %loopEntry
  %158 = load i32, i32* %i, align 4, !dbg !65
  %159 = add i32 0, -1390948775
  %160 = sub i32 %159, %158
  %161 = sub i32 %160, -1390948775
  %_ = sub i32 0, %158
  %162 = sub i32 %161, -621490691
  %163 = add i32 %162, 1
  %164 = add i32 %163, -621490691
  %gen = add i32 %161, 1
  %165 = sub i32 0, 1
  %166 = add i32 %158, %165
  %_24 = sub i32 %158, 1
  %gen25 = mul i32 %166, 1
  %_26 = shl i32 %158, 1
  %167 = sub i32 0, %158
  %168 = add i32 0, %167
  %_27 = sub i32 0, %158
  %169 = sub i32 %168, -419166079
  %170 = add i32 %169, 1
  %171 = add i32 %170, -419166079
  %gen28 = add i32 %168, 1
  %_29 = shl i32 %158, 1
  %172 = add i32 0, 585153643
  %173 = sub i32 %172, %158
  %174 = sub i32 %173, 585153643
  %_30 = sub i32 0, %158
  %175 = sub i32 %174, 348364045
  %176 = add i32 %175, 1
  %177 = add i32 %176, 348364045
  %gen31 = add i32 %174, 1
  %178 = sub i32 %158, 1236121988
  %179 = add i32 %178, 1
  %180 = add i32 %179, 1236121988
  %incalteredBB = add nsw i32 %158, 1, !dbg !65
  store i32 %180, i32* %i, align 4, !dbg !65
  store i32 1135925469, i32* %switchVar
  br label %loopEnd

originalBB32alteredBB:                            ; preds = %loopEntry
  %181 = load i32, i32* %sum, align 4, !dbg !68
  %182 = load i32, i32* %n, align 4, !dbg !69
  %_33 = shl i32 %181, %182
  %183 = add i32 0, 1167378081
  %184 = sub i32 %183, %181
  %185 = sub i32 %184, 1167378081
  %_34 = sub i32 0, %181
  %186 = sub i32 %185, -1677035850
  %187 = add i32 %186, %182
  %188 = add i32 %187, -1677035850
  %gen35 = add i32 %185, %182
  %189 = sub i32 0, %181
  %190 = add i32 0, %189
  %_36 = sub i32 0, %181
  %191 = sub i32 0, %190
  %192 = sub i32 0, %182
  %193 = add i32 %191, %192
  %194 = sub i32 0, %193
  %gen37 = add i32 %190, %182
  %195 = sub i32 0, %182
  %196 = add i32 %181, %195
  %_38 = sub i32 %181, %182
  %gen39 = mul i32 %196, %182
  %197 = sub i32 0, %181
  %198 = add i32 0, %197
  %_40 = sub i32 0, %181
  %199 = sub i32 0, %182
  %200 = sub i32 %198, %199
  %gen41 = add i32 %198, %182
  %201 = sub i32 0, -115664693
  %202 = sub i32 %201, %181
  %203 = add i32 %202, -115664693
  %_42 = sub i32 0, %181
  %204 = sub i32 0, %182
  %205 = sub i32 %203, %204
  %gen43 = add i32 %203, %182
  %206 = sub i32 0, -2074388527
  %207 = sub i32 %206, %181
  %208 = add i32 %207, -2074388527
  %_44 = sub i32 0, %181
  %209 = sub i32 0, %182
  %210 = sub i32 %208, %209
  %gen45 = add i32 %208, %182
  %divalteredBB = sdiv i32 %181, %182, !dbg !70
  store i32 %divalteredBB, i32* %mean, align 4, !dbg !67
  call void @llvm.dbg.declare(metadata !4, metadata !104, metadata !DIExpression()), !dbg !72
  store i32 0, i32* %squared_diff_sum, align 4, !dbg !72
  call void @llvm.dbg.declare(metadata !4, metadata !110, metadata !DIExpression()), !dbg !75
  store i32 0, i32* %i9, align 4, !dbg !75
  store i32 931001548, i32* %switchVar
  br label %loopEnd

originalBB49alteredBB:                            ; preds = %loopEntry
  %211 = load i32, i32* %squared_diff_sum, align 4, !dbg !94
  %212 = load i32, i32* %n, align 4, !dbg !95
  %213 = sub i32 0, %212
  %214 = add i32 %211, %213
  %_50 = sub i32 %211, %212
  %gen51 = mul i32 %214, %212
  %215 = sub i32 0, %212
  %216 = add i32 %211, %215
  %_52 = sub i32 %211, %212
  %gen53 = mul i32 %216, %212
  %_54 = shl i32 %211, %212
  %217 = sub i32 0, -458993319
  %218 = sub i32 %217, %211
  %219 = add i32 %218, -458993319
  %_55 = sub i32 0, %211
  %220 = sub i32 %219, 840377990
  %221 = add i32 %220, %212
  %222 = add i32 %221, 840377990
  %gen56 = add i32 %219, %212
  %div22alteredBB = sdiv i32 %211, %212, !dbg !96
  store i32 %div22alteredBB, i32* %variance, align 4, !dbg !93
  %223 = load i32, i32* %variance, align 4, !dbg !97
  store i32 %223, i32* @result, align 4, !dbg !98
  %224 = load i32*, i32** %values, align 8, !dbg !99
  %225 = bitcast i32* %224 to i8*, !dbg !99
  call void @free(i8* %225), !dbg !100
  %call23alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !101
  store i32 0, i32* %retval, align 4, !dbg !102
  store i32 -1454460312, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB49alteredBB, %originalBB32alteredBB, %originalBBalteredBB, %originalBBpart258, %originalBB49, %for.end21, %for.inc19, %for.body13, %for.cond10, %originalBBpart247, %originalBB32, %for.end, %originalBBpart2, %originalBB, %for.inc, %for.body, %for.cond, %if.end2, %if.then1, %if.end, %if.then, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 22, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/statistical/variance.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/statistical/variance.c", directory: "/CC-Artifact")
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 4}
!13 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!14 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 24, type: !15, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{!7, !7, !17}
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!20 = !DILocalVariable(name: "argc", arg: 1, scope: !14, file: !9, line: 24, type: !7)
!21 = !DILocation(line: 24, column: 14, scope: !14)
!22 = !DILocalVariable(name: "argv", arg: 2, scope: !14, file: !9, line: 24, type: !17)
!23 = !DILocation(line: 24, column: 26, scope: !14)
!24 = !DILocation(line: 25, column: 9, scope: !25)
!25 = distinct !DILexicalBlock(scope: !14, file: !9, line: 25, column: 9)
!26 = !DILocation(line: 25, column: 14, scope: !25)
!27 = !DILocation(line: 26, column: 9, scope: !28)
!28 = distinct !DILexicalBlock(scope: !25, file: !9, line: 25, column: 20)
!29 = !DILocalVariable(name: "n", scope: !14, file: !9, line: 29, type: !7)
!30 = !DILocation(line: 29, column: 9, scope: !14)
!31 = !DILocation(line: 29, column: 13, scope: !14)
!32 = !DILocation(line: 29, column: 18, scope: !14)
!33 = !DILocalVariable(name: "values", scope: !14, file: !9, line: 30, type: !6)
!34 = !DILocation(line: 30, column: 10, scope: !14)
!35 = !DILocation(line: 30, column: 33, scope: !14)
!36 = !DILocation(line: 30, column: 35, scope: !14)
!37 = !DILocation(line: 30, column: 26, scope: !14)
!38 = !DILocation(line: 30, column: 19, scope: !14)
!39 = !DILocation(line: 31, column: 10, scope: !40)
!40 = distinct !DILexicalBlock(scope: !14, file: !9, line: 31, column: 9)
!41 = !DILocation(line: 32, column: 9, scope: !42)
!42 = distinct !DILexicalBlock(scope: !40, file: !9, line: 31, column: 18)
!43 = !DILocalVariable(name: "sum", scope: !14, file: !9, line: 35, type: !7)
!44 = !DILocation(line: 35, column: 9, scope: !14)
!45 = !DILocalVariable(name: "i", scope: !46, file: !9, line: 36, type: !7)
!46 = distinct !DILexicalBlock(scope: !14, file: !9, line: 36, column: 5)
!47 = !DILocation(line: 36, column: 14, scope: !46)
!48 = !DILocation(line: 36, column: 21, scope: !49)
!49 = distinct !DILexicalBlock(scope: !46, file: !9, line: 36, column: 5)
!50 = !DILocation(line: 36, column: 25, scope: !49)
!51 = !DILocation(line: 36, column: 23, scope: !49)
!52 = !DILocalVariable(name: "val", scope: !53, file: !9, line: 37, type: !7)
!53 = distinct !DILexicalBlock(scope: !49, file: !9, line: 36, column: 33)
!54 = !DILocation(line: 37, column: 13, scope: !53)
!55 = !DILocation(line: 37, column: 24, scope: !53)
!56 = !DILocation(line: 37, column: 29, scope: !53)
!57 = !DILocation(line: 37, column: 31, scope: !53)
!58 = !DILocation(line: 37, column: 19, scope: !53)
!59 = !DILocation(line: 38, column: 21, scope: !53)
!60 = !DILocation(line: 38, column: 9, scope: !53)
!61 = !DILocation(line: 38, column: 16, scope: !53)
!62 = !DILocation(line: 38, column: 19, scope: !53)
!63 = !DILocation(line: 39, column: 16, scope: !53)
!64 = !DILocation(line: 39, column: 13, scope: !53)
!65 = !DILocation(line: 36, column: 28, scope: !49)
!66 = !DILocalVariable(name: "mean", scope: !14, file: !9, line: 42, type: !7)
!67 = !DILocation(line: 42, column: 9, scope: !14)
!68 = !DILocation(line: 42, column: 16, scope: !14)
!69 = !DILocation(line: 42, column: 22, scope: !14)
!70 = !DILocation(line: 42, column: 20, scope: !14)
!71 = !DILocalVariable(name: "squared_diff_sum", scope: !14, file: !9, line: 44, type: !7)
!72 = !DILocation(line: 44, column: 9, scope: !14)
!73 = !DILocalVariable(name: "i", scope: !74, file: !9, line: 45, type: !7)
!74 = distinct !DILexicalBlock(scope: !14, file: !9, line: 45, column: 5)
!75 = !DILocation(line: 45, column: 14, scope: !74)
!76 = !DILocation(line: 45, column: 21, scope: !77)
!77 = distinct !DILexicalBlock(scope: !74, file: !9, line: 45, column: 5)
!78 = !DILocation(line: 45, column: 25, scope: !77)
!79 = !DILocation(line: 45, column: 23, scope: !77)
!80 = !DILocalVariable(name: "diff", scope: !81, file: !9, line: 46, type: !7)
!81 = distinct !DILexicalBlock(scope: !77, file: !9, line: 45, column: 33)
!82 = !DILocation(line: 46, column: 13, scope: !81)
!83 = !DILocation(line: 46, column: 20, scope: !81)
!84 = !DILocation(line: 46, column: 27, scope: !81)
!85 = !DILocation(line: 46, column: 32, scope: !81)
!86 = !DILocation(line: 46, column: 30, scope: !81)
!87 = !DILocation(line: 47, column: 29, scope: !81)
!88 = !DILocation(line: 47, column: 36, scope: !81)
!89 = !DILocation(line: 47, column: 34, scope: !81)
!90 = !DILocation(line: 47, column: 26, scope: !81)
!91 = !DILocation(line: 45, column: 28, scope: !77)
!92 = !DILocalVariable(name: "variance", scope: !14, file: !9, line: 50, type: !7)
!93 = !DILocation(line: 50, column: 9, scope: !14)
!94 = !DILocation(line: 50, column: 20, scope: !14)
!95 = !DILocation(line: 50, column: 39, scope: !14)
!96 = !DILocation(line: 50, column: 37, scope: !14)
!97 = !DILocation(line: 52, column: 14, scope: !14)
!98 = !DILocation(line: 52, column: 12, scope: !14)
!99 = !DILocation(line: 54, column: 10, scope: !14)
!100 = !DILocation(line: 54, column: 5, scope: !14)
!101 = !DILocation(line: 56, column: 5, scope: !14)
!102 = !DILocation(line: 58, column: 5, scope: !14)
!103 = !DILocation(line: 59, column: 1, scope: !14)
!104 = !DILocalVariable(name: "squared_diff_sum", scope: !105, file: !9, line: 44, type: !7)
!105 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 24, type: !15, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !106, retainedNodes: !4)
!106 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !107, splitDebugInlining: false, nameTableKind: None)
!107 = !{!108}
!108 = !DIGlobalVariableExpression(var: !109, expr: !DIExpression())
!109 = distinct !DIGlobalVariable(name: "result", scope: !106, file: !9, line: 22, type: !7, isLocal: false, isDefinition: true)
!110 = !DILocalVariable(name: "i", scope: !111, file: !9, line: 45, type: !7)
!111 = distinct !DILexicalBlock(scope: !105, file: !9, line: 45, column: 5)
