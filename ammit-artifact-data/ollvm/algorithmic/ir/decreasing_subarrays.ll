; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/decreasing_subarrays.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/decreasing_subarrays.c"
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
  %n = alloca i32, align 4
  %total = alloca i32, align 4
  %length = alloca i32, align 4
  %i = alloca i32, align 4
  %prev = alloca i32, align 4
  %curr = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %0 = load i32, i32* %argc.addr, align 4, !dbg !22
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 386328677, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar37 = load i32, i32* %switchVar
  switch i32 %switchVar37, label %switchDefault [
    i32 386328677, label %first
    i32 1740540722, label %if.then
    i32 -2114600970, label %if.end
    i32 -1842077103, label %originalBB
    i32 1935710866, label %originalBBpart2
    i32 -1098695474, label %for.cond
    i32 1992823190, label %for.body
    i32 -1582284764, label %originalBB12
    i32 -1967908712, label %originalBBpart223
    i32 927228860, label %if.then7
    i32 -1947835776, label %if.else
    i32 535145508, label %if.end8
    i32 -1370852913, label %originalBB25
    i32 1382403187, label %originalBBpart235
    i32 2116962458, label %for.inc
    i32 -765355094, label %for.end
    i32 -286647986, label %return
    i32 1261382459, label %originalBBalteredBB
    i32 144900188, label %originalBB12alteredBB
    i32 270501075, label %originalBB25alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !24
  %1 = select i1 %cmp, i32 1740540722, i32 -2114600970
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 -286647986, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !27, metadata !DIExpression()), !dbg !28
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
  %27 = select i1 %25, i32 -1842077103, i32 1261382459
  store i32 %27, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %28 = load i32, i32* %argc.addr, align 4, !dbg !29
  %29 = sub i32 0, 1
  %30 = add i32 %28, %29
  %sub = sub nsw i32 %28, 1, !dbg !30
  store i32 %30, i32* %n, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %total, metadata !31, metadata !DIExpression()), !dbg !32
  store i32 0, i32* %total, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata i32* %length, metadata !33, metadata !DIExpression()), !dbg !34
  store i32 1, i32* %length, align 4, !dbg !34
  call void @llvm.dbg.declare(metadata i32* %i, metadata !35, metadata !DIExpression()), !dbg !37
  store i32 2, i32* %i, align 4, !dbg !37
  %31 = load i32, i32* @x
  %32 = load i32, i32* @y
  %33 = add i32 %31, 1406259472
  %34 = sub i32 %33, 1
  %35 = sub i32 %34, 1406259472
  %36 = sub i32 %31, 1
  %37 = mul i32 %31, %35
  %38 = urem i32 %37, 2
  %39 = icmp eq i32 %38, 0
  %40 = icmp slt i32 %32, 10
  %41 = and i1 %39, %40
  %42 = xor i1 %39, %40
  %43 = or i1 %41, %42
  %44 = or i1 %39, %40
  %45 = select i1 %43, i32 1935710866, i32 1261382459
  store i32 %45, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -1098695474, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %46 = load i32, i32* %i, align 4, !dbg !38
  %47 = load i32, i32* %n, align 4, !dbg !40
  %cmp1 = icmp sle i32 %46, %47, !dbg !41
  %48 = select i1 %cmp1, i32 1992823190, i32 -765355094
  store i32 %48, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %prev, metadata !42, metadata !DIExpression()), !dbg !44
  %49 = load i32, i32* @x
  %50 = load i32, i32* @y
  %51 = add i32 %49, -1416431389
  %52 = sub i32 %51, 1
  %53 = sub i32 %52, -1416431389
  %54 = sub i32 %49, 1
  %55 = mul i32 %49, %53
  %56 = urem i32 %55, 2
  %57 = icmp eq i32 %56, 0
  %58 = icmp slt i32 %50, 10
  %59 = and i1 %57, %58
  %60 = xor i1 %57, %58
  %61 = or i1 %59, %60
  %62 = or i1 %57, %58
  %63 = select i1 %61, i32 -1582284764, i32 144900188
  store i32 %63, i32* %switchVar
  br label %loopEnd

originalBB12:                                     ; preds = %loopEntry
  %64 = load i8**, i8*** %argv.addr, align 8, !dbg !45
  %65 = load i32, i32* %i, align 4, !dbg !46
  %66 = add i32 %65, -1981718754
  %67 = sub i32 %66, 1
  %68 = sub i32 %67, -1981718754
  %sub2 = sub nsw i32 %65, 1, !dbg !47
  %idxprom = sext i32 %68 to i64, !dbg !45
  %arrayidx = getelementptr inbounds i8*, i8** %64, i64 %idxprom, !dbg !45
  %69 = load i8*, i8** %arrayidx, align 8, !dbg !45
  %call = call i32 @atoi(i8* %69), !dbg !48
  store i32 %call, i32* %prev, align 4, !dbg !44
  call void @llvm.dbg.declare(metadata i32* %curr, metadata !49, metadata !DIExpression()), !dbg !50
  %70 = load i8**, i8*** %argv.addr, align 8, !dbg !51
  %71 = load i32, i32* %i, align 4, !dbg !52
  %idxprom3 = sext i32 %71 to i64, !dbg !51
  %arrayidx4 = getelementptr inbounds i8*, i8** %70, i64 %idxprom3, !dbg !51
  %72 = load i8*, i8** %arrayidx4, align 8, !dbg !51
  %call5 = call i32 @atoi(i8* %72), !dbg !53
  store i32 %call5, i32* %curr, align 4, !dbg !50
  %73 = load i32, i32* %curr, align 4, !dbg !54
  %74 = load i32, i32* %prev, align 4, !dbg !56
  %cmp6 = icmp slt i32 %73, %74, !dbg !57
  store i1 %cmp6, i1* %cmp6.reg2mem
  %75 = load i32, i32* @x
  %76 = load i32, i32* @y
  %77 = sub i32 %75, 1371368294
  %78 = sub i32 %77, 1
  %79 = add i32 %78, 1371368294
  %80 = sub i32 %75, 1
  %81 = mul i32 %75, %79
  %82 = urem i32 %81, 2
  %83 = icmp eq i32 %82, 0
  %84 = icmp slt i32 %76, 10
  %85 = xor i1 %83, true
  %86 = xor i1 %84, true
  %87 = xor i1 true, true
  %88 = and i1 %85, true
  %89 = and i1 %83, %87
  %90 = and i1 %86, true
  %91 = and i1 %84, %87
  %92 = or i1 %88, %89
  %93 = or i1 %90, %91
  %94 = xor i1 %92, %93
  %95 = or i1 %85, %86
  %96 = xor i1 %95, true
  %97 = or i1 true, %87
  %98 = and i1 %96, %97
  %99 = or i1 %94, %98
  %100 = or i1 %83, %84
  %101 = select i1 %99, i32 -1967908712, i32 144900188
  store i32 %101, i32* %switchVar
  br label %loopEnd

originalBBpart223:                                ; preds = %loopEntry
  %cmp6.reload = load volatile i1, i1* %cmp6.reg2mem
  %102 = select i1 %cmp6.reload, i32 927228860, i32 -1947835776
  store i32 %102, i32* %switchVar
  br label %loopEnd

if.then7:                                         ; preds = %loopEntry
  %103 = load i32, i32* %length, align 4, !dbg !58
  %104 = add i32 %103, -2076139682
  %105 = add i32 %104, 1
  %106 = sub i32 %105, -2076139682
  %inc = add nsw i32 %103, 1, !dbg !58
  store i32 %106, i32* %length, align 4, !dbg !58
  store i32 535145508, i32* %switchVar
  br label %loopEnd

if.else:                                          ; preds = %loopEntry
  store i32 1, i32* %length, align 4, !dbg !60
  store i32 535145508, i32* %switchVar
  br label %loopEnd

if.end8:                                          ; preds = %loopEntry
  %107 = load i32, i32* @x
  %108 = load i32, i32* @y
  %109 = sub i32 %107, 1472162558
  %110 = sub i32 %109, 1
  %111 = add i32 %110, 1472162558
  %112 = sub i32 %107, 1
  %113 = mul i32 %107, %111
  %114 = urem i32 %113, 2
  %115 = icmp eq i32 %114, 0
  %116 = icmp slt i32 %108, 10
  %117 = xor i1 %115, true
  %118 = xor i1 %116, true
  %119 = xor i1 true, true
  %120 = and i1 %117, true
  %121 = and i1 %115, %119
  %122 = and i1 %118, true
  %123 = and i1 %116, %119
  %124 = or i1 %120, %121
  %125 = or i1 %122, %123
  %126 = xor i1 %124, %125
  %127 = or i1 %117, %118
  %128 = xor i1 %127, true
  %129 = or i1 true, %119
  %130 = and i1 %128, %129
  %131 = or i1 %126, %130
  %132 = or i1 %115, %116
  %133 = select i1 %131, i32 -1370852913, i32 270501075
  store i32 %133, i32* %switchVar
  br label %loopEnd

originalBB25:                                     ; preds = %loopEntry
  %134 = load i32, i32* %length, align 4, !dbg !62
  %135 = load i32, i32* %total, align 4, !dbg !63
  %136 = sub i32 %135, 623899630
  %137 = add i32 %136, %134
  %138 = add i32 %137, 623899630
  %add = add nsw i32 %135, %134, !dbg !63
  store i32 %138, i32* %total, align 4, !dbg !63
  %139 = load i32, i32* @x
  %140 = load i32, i32* @y
  %141 = sub i32 0, 1
  %142 = add i32 %139, %141
  %143 = sub i32 %139, 1
  %144 = mul i32 %139, %142
  %145 = urem i32 %144, 2
  %146 = icmp eq i32 %145, 0
  %147 = icmp slt i32 %140, 10
  %148 = xor i1 %146, true
  %149 = xor i1 %147, true
  %150 = xor i1 false, true
  %151 = and i1 %148, false
  %152 = and i1 %146, %150
  %153 = and i1 %149, false
  %154 = and i1 %147, %150
  %155 = or i1 %151, %152
  %156 = or i1 %153, %154
  %157 = xor i1 %155, %156
  %158 = or i1 %148, %149
  %159 = xor i1 %158, true
  %160 = or i1 false, %150
  %161 = and i1 %159, %160
  %162 = or i1 %157, %161
  %163 = or i1 %146, %147
  %164 = select i1 %162, i32 1382403187, i32 270501075
  store i32 %164, i32* %switchVar
  br label %loopEnd

originalBBpart235:                                ; preds = %loopEntry
  store i32 2116962458, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %165 = load i32, i32* %i, align 4, !dbg !64
  %166 = add i32 %165, 65752868
  %167 = add i32 %166, 1
  %168 = sub i32 %167, 65752868
  %inc9 = add nsw i32 %165, 1, !dbg !64
  store i32 %168, i32* %i, align 4, !dbg !64
  store i32 -1098695474, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %169 = load i32, i32* %total, align 4, !dbg !65
  %170 = add i32 %169, -1375192998
  %171 = add i32 %170, 1
  %172 = sub i32 %171, -1375192998
  %add10 = add nsw i32 %169, 1, !dbg !65
  store i32 %172, i32* %total, align 4, !dbg !65
  %173 = load i32, i32* %total, align 4, !dbg !66
  store i32 %173, i32* @result, align 4, !dbg !67
  %call11 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !68
  store i32 0, i32* %retval, align 4, !dbg !69
  store i32 -286647986, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %174 = load i32, i32* %retval, align 4, !dbg !70
  ret i32 %174, !dbg !70

originalBBalteredBB:                              ; preds = %loopEntry
  %175 = load i32, i32* %argc.addr, align 4, !dbg !29
  %176 = sub i32 0, %175
  %177 = add i32 0, %176
  %_ = sub i32 0, %175
  %178 = sub i32 0, %177
  %179 = sub i32 0, 1
  %180 = add i32 %178, %179
  %181 = sub i32 0, %180
  %gen = add i32 %177, 1
  %182 = add i32 %175, 929297846
  %183 = sub i32 %182, 1
  %184 = sub i32 %183, 929297846
  %subalteredBB = sub nsw i32 %175, 1, !dbg !30
  store i32 %184, i32* %n, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata !4, metadata !71, metadata !DIExpression()), !dbg !32
  store i32 0, i32* %total, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata !4, metadata !77, metadata !DIExpression()), !dbg !34
  store i32 1, i32* %length, align 4, !dbg !34
  call void @llvm.dbg.declare(metadata !4, metadata !78, metadata !DIExpression()), !dbg !37
  store i32 2, i32* %i, align 4, !dbg !37
  store i32 -1842077103, i32* %switchVar
  br label %loopEnd

originalBB12alteredBB:                            ; preds = %loopEntry
  %185 = load i8**, i8*** %argv.addr, align 8, !dbg !45
  %186 = load i32, i32* %i, align 4, !dbg !46
  %_13 = shl i32 %186, 1
  %187 = sub i32 0, -1632278164
  %188 = sub i32 %187, %186
  %189 = add i32 %188, -1632278164
  %_14 = sub i32 0, %186
  %190 = sub i32 %189, -69107740
  %191 = add i32 %190, 1
  %192 = add i32 %191, -69107740
  %gen15 = add i32 %189, 1
  %193 = sub i32 0, %186
  %194 = add i32 0, %193
  %_16 = sub i32 0, %186
  %195 = add i32 %194, 1066683540
  %196 = add i32 %195, 1
  %197 = sub i32 %196, 1066683540
  %gen17 = add i32 %194, 1
  %198 = sub i32 0, 1
  %199 = add i32 %186, %198
  %_18 = sub i32 %186, 1
  %gen19 = mul i32 %199, 1
  %200 = sub i32 0, -617484014
  %201 = sub i32 %200, %186
  %202 = add i32 %201, -617484014
  %_20 = sub i32 0, %186
  %203 = sub i32 0, %202
  %204 = sub i32 0, 1
  %205 = add i32 %203, %204
  %206 = sub i32 0, %205
  %gen21 = add i32 %202, 1
  %207 = add i32 %186, -1710937582
  %208 = sub i32 %207, 1
  %209 = sub i32 %208, -1710937582
  %sub2alteredBB = sub nsw i32 %186, 1, !dbg !47
  %idxpromalteredBB = sext i32 %209 to i64, !dbg !45
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %185, i64 %idxpromalteredBB, !dbg !45
  %210 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !45
  %callalteredBB = call i32 @atoi(i8* %210), !dbg !48
  store i32 %callalteredBB, i32* %prev, align 4, !dbg !44
  call void @llvm.dbg.declare(metadata !4, metadata !80, metadata !DIExpression()), !dbg !50
  %211 = load i8**, i8*** %argv.addr, align 8, !dbg !51
  %212 = load i32, i32* %i, align 4, !dbg !52
  %idxprom3alteredBB = sext i32 %212 to i64, !dbg !51
  %arrayidx4alteredBB = getelementptr inbounds i8*, i8** %211, i64 %idxprom3alteredBB, !dbg !51
  %213 = load i8*, i8** %arrayidx4alteredBB, align 8, !dbg !51
  %call5alteredBB = call i32 @atoi(i8* %213), !dbg !53
  store i32 %call5alteredBB, i32* %curr, align 4, !dbg !50
  %214 = load i32, i32* %curr, align 4, !dbg !54
  %215 = load i32, i32* %prev, align 4, !dbg !56
  %cmp6alteredBB = icmp slt i32 %214, %215, !dbg !57
  store i32 -1582284764, i32* %switchVar
  br label %loopEnd

originalBB25alteredBB:                            ; preds = %loopEntry
  %216 = load i32, i32* %length, align 4, !dbg !62
  %217 = load i32, i32* %total, align 4, !dbg !63
  %218 = add i32 %217, -768352621
  %219 = sub i32 %218, %216
  %220 = sub i32 %219, -768352621
  %_26 = sub i32 %217, %216
  %gen27 = mul i32 %220, %216
  %221 = sub i32 0, %217
  %222 = add i32 0, %221
  %_28 = sub i32 0, %217
  %223 = add i32 %222, 1535315529
  %224 = add i32 %223, %216
  %225 = sub i32 %224, 1535315529
  %gen29 = add i32 %222, %216
  %_30 = shl i32 %217, %216
  %226 = sub i32 0, %216
  %227 = add i32 %217, %226
  %_31 = sub i32 %217, %216
  %gen32 = mul i32 %227, %216
  %_33 = shl i32 %217, %216
  %228 = sub i32 0, %217
  %229 = sub i32 0, %216
  %230 = add i32 %228, %229
  %231 = sub i32 0, %230
  %addalteredBB = add nsw i32 %217, %216, !dbg !63
  store i32 %231, i32* %total, align 4, !dbg !63
  store i32 -1370852913, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB25alteredBB, %originalBB12alteredBB, %originalBBalteredBB, %for.end, %for.inc, %originalBBpart235, %originalBB25, %if.end8, %if.else, %if.then7, %originalBBpart223, %originalBB12, %for.body, %for.cond, %originalBBpart2, %originalBB, %if.end, %if.then, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 23, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/decreasing_subarrays.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/decreasing_subarrays.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 28, type: !13, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 28, type: !7)
!19 = !DILocation(line: 28, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 28, type: !15)
!21 = !DILocation(line: 28, column: 26, scope: !12)
!22 = !DILocation(line: 29, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 29, column: 9)
!24 = !DILocation(line: 29, column: 14, scope: !23)
!25 = !DILocation(line: 30, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 29, column: 20)
!27 = !DILocalVariable(name: "n", scope: !12, file: !6, line: 33, type: !7)
!28 = !DILocation(line: 33, column: 9, scope: !12)
!29 = !DILocation(line: 33, column: 13, scope: !12)
!30 = !DILocation(line: 33, column: 18, scope: !12)
!31 = !DILocalVariable(name: "total", scope: !12, file: !6, line: 34, type: !7)
!32 = !DILocation(line: 34, column: 9, scope: !12)
!33 = !DILocalVariable(name: "length", scope: !12, file: !6, line: 35, type: !7)
!34 = !DILocation(line: 35, column: 9, scope: !12)
!35 = !DILocalVariable(name: "i", scope: !36, file: !6, line: 37, type: !7)
!36 = distinct !DILexicalBlock(scope: !12, file: !6, line: 37, column: 5)
!37 = !DILocation(line: 37, column: 14, scope: !36)
!38 = !DILocation(line: 37, column: 21, scope: !39)
!39 = distinct !DILexicalBlock(scope: !36, file: !6, line: 37, column: 5)
!40 = !DILocation(line: 37, column: 26, scope: !39)
!41 = !DILocation(line: 37, column: 23, scope: !39)
!42 = !DILocalVariable(name: "prev", scope: !43, file: !6, line: 38, type: !7)
!43 = distinct !DILexicalBlock(scope: !39, file: !6, line: 37, column: 34)
!44 = !DILocation(line: 38, column: 13, scope: !43)
!45 = !DILocation(line: 38, column: 25, scope: !43)
!46 = !DILocation(line: 38, column: 30, scope: !43)
!47 = !DILocation(line: 38, column: 32, scope: !43)
!48 = !DILocation(line: 38, column: 20, scope: !43)
!49 = !DILocalVariable(name: "curr", scope: !43, file: !6, line: 39, type: !7)
!50 = !DILocation(line: 39, column: 13, scope: !43)
!51 = !DILocation(line: 39, column: 25, scope: !43)
!52 = !DILocation(line: 39, column: 30, scope: !43)
!53 = !DILocation(line: 39, column: 20, scope: !43)
!54 = !DILocation(line: 40, column: 13, scope: !55)
!55 = distinct !DILexicalBlock(scope: !43, file: !6, line: 40, column: 13)
!56 = !DILocation(line: 40, column: 20, scope: !55)
!57 = !DILocation(line: 40, column: 18, scope: !55)
!58 = !DILocation(line: 41, column: 19, scope: !59)
!59 = distinct !DILexicalBlock(scope: !55, file: !6, line: 40, column: 26)
!60 = !DILocation(line: 43, column: 20, scope: !61)
!61 = distinct !DILexicalBlock(scope: !55, file: !6, line: 42, column: 16)
!62 = !DILocation(line: 45, column: 18, scope: !43)
!63 = !DILocation(line: 45, column: 15, scope: !43)
!64 = !DILocation(line: 37, column: 30, scope: !39)
!65 = !DILocation(line: 49, column: 11, scope: !12)
!66 = !DILocation(line: 52, column: 14, scope: !12)
!67 = !DILocation(line: 52, column: 12, scope: !12)
!68 = !DILocation(line: 54, column: 5, scope: !12)
!69 = !DILocation(line: 56, column: 5, scope: !12)
!70 = !DILocation(line: 57, column: 1, scope: !12)
!71 = !DILocalVariable(name: "total", scope: !72, file: !6, line: 34, type: !7)
!72 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 28, type: !13, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !73, retainedNodes: !4)
!73 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !74, splitDebugInlining: false, nameTableKind: None)
!74 = !{!75}
!75 = !DIGlobalVariableExpression(var: !76, expr: !DIExpression())
!76 = distinct !DIGlobalVariable(name: "result", scope: !73, file: !6, line: 23, type: !7, isLocal: false, isDefinition: true)
!77 = !DILocalVariable(name: "length", scope: !72, file: !6, line: 35, type: !7)
!78 = !DILocalVariable(name: "i", scope: !79, file: !6, line: 37, type: !7)
!79 = distinct !DILexicalBlock(scope: !72, file: !6, line: 37, column: 5)
!80 = !DILocalVariable(name: "curr", scope: !81, file: !6, line: 39, type: !7)
!81 = distinct !DILexicalBlock(scope: !82, file: !6, line: 37, column: 34)
!82 = distinct !DILexicalBlock(scope: !83, file: !6, line: 37, column: 5)
!83 = distinct !DILexicalBlock(scope: !84, file: !6, line: 37, column: 5)
!84 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 28, type: !13, scopeLine: 28, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !85, retainedNodes: !4)
!85 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !86, splitDebugInlining: false, nameTableKind: None)
!86 = !{!87}
!87 = !DIGlobalVariableExpression(var: !88, expr: !DIExpression())
!88 = distinct !DIGlobalVariable(name: "result", scope: !85, file: !6, line: 23, type: !7, isLocal: false, isDefinition: true)
