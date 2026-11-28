; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/statistical/count_above_mean.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/statistical/count_above_mean.c"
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
  %value = alloca i32, align 4
  %mean = alloca i32, align 4
  %count_above = alloca i32, align 4
  %i9 = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !20, metadata !DIExpression()), !dbg !21
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !22, metadata !DIExpression()), !dbg !23
  %0 = load i32, i32* %argc.addr, align 4, !dbg !24
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -1289288601, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar37 = load i32, i32* %switchVar
  switch i32 %switchVar37, label %switchDefault [
    i32 -1289288601, label %first
    i32 1976053224, label %if.then
    i32 1424917173, label %originalBB
    i32 -1382851173, label %originalBBpart2
    i32 -127709547, label %if.end
    i32 1917859302, label %if.then1
    i32 2011319563, label %originalBB25
    i32 -1988989798, label %originalBBpart227
    i32 -989492886, label %if.end2
    i32 1471363434, label %originalBB29
    i32 1081240838, label %originalBBpart231
    i32 -724250869, label %for.cond
    i32 -368963209, label %for.body
    i32 -400515629, label %for.inc
    i32 -279475619, label %for.end
    i32 -1753151436, label %for.cond10
    i32 1689652501, label %for.body13
    i32 1429403200, label %if.then18
    i32 -130513441, label %if.end20
    i32 26499192, label %for.inc21
    i32 -1436270533, label %for.end23
    i32 -1701819273, label %originalBB33
    i32 -1596220027, label %originalBBpart235
    i32 785632778, label %return
    i32 -2108230867, label %originalBBalteredBB
    i32 -567773488, label %originalBB25alteredBB
    i32 -980205862, label %originalBB29alteredBB
    i32 433092012, label %originalBB33alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !26
  %1 = select i1 %cmp, i32 1976053224, i32 -127709547
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %2 = load i32, i32* @x
  %3 = load i32, i32* @y
  %4 = add i32 %2, 1919626501
  %5 = sub i32 %4, 1
  %6 = sub i32 %5, 1919626501
  %7 = sub i32 %2, 1
  %8 = mul i32 %2, %6
  %9 = urem i32 %8, 2
  %10 = icmp eq i32 %9, 0
  %11 = icmp slt i32 %3, 10
  %12 = and i1 %10, %11
  %13 = xor i1 %10, %11
  %14 = or i1 %12, %13
  %15 = or i1 %10, %11
  %16 = select i1 %14, i32 1424917173, i32 -2108230867
  store i32 %16, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !27
  %17 = load i32, i32* @x
  %18 = load i32, i32* @y
  %19 = sub i32 0, 1
  %20 = add i32 %17, %19
  %21 = sub i32 %17, 1
  %22 = mul i32 %17, %20
  %23 = urem i32 %22, 2
  %24 = icmp eq i32 %23, 0
  %25 = icmp slt i32 %18, 10
  %26 = and i1 %24, %25
  %27 = xor i1 %24, %25
  %28 = or i1 %26, %27
  %29 = or i1 %24, %25
  %30 = select i1 %28, i32 -1382851173, i32 -2108230867
  store i32 %30, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 785632778, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !29, metadata !DIExpression()), !dbg !30
  %31 = load i32, i32* %argc.addr, align 4, !dbg !31
  %32 = sub i32 %31, -961196722
  %33 = sub i32 %32, 1
  %34 = add i32 %33, -961196722
  %sub = sub nsw i32 %31, 1, !dbg !32
  store i32 %34, i32* %n, align 4, !dbg !30
  call void @llvm.dbg.declare(metadata i32** %values, metadata !33, metadata !DIExpression()), !dbg !34
  %35 = load i32, i32* %n, align 4, !dbg !35
  %conv = sext i32 %35 to i64, !dbg !35
  %mul = mul i64 %conv, 4, !dbg !36
  %call = call i8* @malloc(i64 %mul), !dbg !37
  %36 = bitcast i8* %call to i32*, !dbg !38
  store i32* %36, i32** %values, align 8, !dbg !34
  %37 = load i32*, i32** %values, align 8, !dbg !39
  %tobool = icmp ne i32* %37, null, !dbg !39
  %38 = select i1 %tobool, i32 -989492886, i32 1917859302
  store i32 %38, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  %39 = load i32, i32* @x
  %40 = load i32, i32* @y
  %41 = add i32 %39, 148955211
  %42 = sub i32 %41, 1
  %43 = sub i32 %42, 148955211
  %44 = sub i32 %39, 1
  %45 = mul i32 %39, %43
  %46 = urem i32 %45, 2
  %47 = icmp eq i32 %46, 0
  %48 = icmp slt i32 %40, 10
  %49 = and i1 %47, %48
  %50 = xor i1 %47, %48
  %51 = or i1 %49, %50
  %52 = or i1 %47, %48
  %53 = select i1 %51, i32 2011319563, i32 -567773488
  store i32 %53, i32* %switchVar
  br label %loopEnd

originalBB25:                                     ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !41
  %54 = load i32, i32* @x
  %55 = load i32, i32* @y
  %56 = add i32 %54, -907228471
  %57 = sub i32 %56, 1
  %58 = sub i32 %57, -907228471
  %59 = sub i32 %54, 1
  %60 = mul i32 %54, %58
  %61 = urem i32 %60, 2
  %62 = icmp eq i32 %61, 0
  %63 = icmp slt i32 %55, 10
  %64 = xor i1 %62, true
  %65 = xor i1 %63, true
  %66 = xor i1 false, true
  %67 = and i1 %64, false
  %68 = and i1 %62, %66
  %69 = and i1 %65, false
  %70 = and i1 %63, %66
  %71 = or i1 %67, %68
  %72 = or i1 %69, %70
  %73 = xor i1 %71, %72
  %74 = or i1 %64, %65
  %75 = xor i1 %74, true
  %76 = or i1 false, %66
  %77 = and i1 %75, %76
  %78 = or i1 %73, %77
  %79 = or i1 %62, %63
  %80 = select i1 %78, i32 -1988989798, i32 -567773488
  store i32 %80, i32* %switchVar
  br label %loopEnd

originalBBpart227:                                ; preds = %loopEntry
  store i32 785632778, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %sum, metadata !43, metadata !DIExpression()), !dbg !44
  %81 = load i32, i32* @x
  %82 = load i32, i32* @y
  %83 = sub i32 %81, 2098734786
  %84 = sub i32 %83, 1
  %85 = add i32 %84, 2098734786
  %86 = sub i32 %81, 1
  %87 = mul i32 %81, %85
  %88 = urem i32 %87, 2
  %89 = icmp eq i32 %88, 0
  %90 = icmp slt i32 %82, 10
  %91 = and i1 %89, %90
  %92 = xor i1 %89, %90
  %93 = or i1 %91, %92
  %94 = or i1 %89, %90
  %95 = select i1 %93, i32 1471363434, i32 -980205862
  store i32 %95, i32* %switchVar
  br label %loopEnd

originalBB29:                                     ; preds = %loopEntry
  store i32 0, i32* %sum, align 4, !dbg !44
  call void @llvm.dbg.declare(metadata i32* %i, metadata !45, metadata !DIExpression()), !dbg !47
  store i32 0, i32* %i, align 4, !dbg !47
  %96 = load i32, i32* @x
  %97 = load i32, i32* @y
  %98 = add i32 %96, 1921973205
  %99 = sub i32 %98, 1
  %100 = sub i32 %99, 1921973205
  %101 = sub i32 %96, 1
  %102 = mul i32 %96, %100
  %103 = urem i32 %102, 2
  %104 = icmp eq i32 %103, 0
  %105 = icmp slt i32 %97, 10
  %106 = and i1 %104, %105
  %107 = xor i1 %104, %105
  %108 = or i1 %106, %107
  %109 = or i1 %104, %105
  %110 = select i1 %108, i32 1081240838, i32 -980205862
  store i32 %110, i32* %switchVar
  br label %loopEnd

originalBBpart231:                                ; preds = %loopEntry
  store i32 -724250869, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %111 = load i32, i32* %i, align 4, !dbg !48
  %112 = load i32, i32* %n, align 4, !dbg !50
  %cmp3 = icmp slt i32 %111, %112, !dbg !51
  %113 = select i1 %cmp3, i32 -368963209, i32 -279475619
  store i32 %113, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !52, metadata !DIExpression()), !dbg !54
  %114 = load i8**, i8*** %argv.addr, align 8, !dbg !55
  %115 = load i32, i32* %i, align 4, !dbg !56
  %116 = add i32 %115, 1978482901
  %117 = add i32 %116, 1
  %118 = sub i32 %117, 1978482901
  %add = add nsw i32 %115, 1, !dbg !57
  %idxprom = sext i32 %118 to i64, !dbg !55
  %arrayidx = getelementptr inbounds i8*, i8** %114, i64 %idxprom, !dbg !55
  %119 = load i8*, i8** %arrayidx, align 8, !dbg !55
  %call5 = call i32 @atoi(i8* %119), !dbg !58
  store i32 %call5, i32* %value, align 4, !dbg !54
  %120 = load i32, i32* %value, align 4, !dbg !59
  %121 = load i32*, i32** %values, align 8, !dbg !60
  %122 = load i32, i32* %i, align 4, !dbg !61
  %idxprom6 = sext i32 %122 to i64, !dbg !60
  %arrayidx7 = getelementptr inbounds i32, i32* %121, i64 %idxprom6, !dbg !60
  store i32 %120, i32* %arrayidx7, align 4, !dbg !62
  %123 = load i32, i32* %value, align 4, !dbg !63
  %124 = load i32, i32* %sum, align 4, !dbg !64
  %125 = add i32 %124, -1424580464
  %126 = add i32 %125, %123
  %127 = sub i32 %126, -1424580464
  %add8 = add nsw i32 %124, %123, !dbg !64
  store i32 %127, i32* %sum, align 4, !dbg !64
  store i32 -400515629, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %128 = load i32, i32* %i, align 4, !dbg !65
  %129 = sub i32 0, 1
  %130 = sub i32 %128, %129
  %inc = add nsw i32 %128, 1, !dbg !65
  store i32 %130, i32* %i, align 4, !dbg !65
  store i32 -724250869, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %mean, metadata !66, metadata !DIExpression()), !dbg !67
  %131 = load i32, i32* %sum, align 4, !dbg !68
  %132 = load i32, i32* %n, align 4, !dbg !69
  %div = sdiv i32 %131, %132, !dbg !70
  store i32 %div, i32* %mean, align 4, !dbg !67
  call void @llvm.dbg.declare(metadata i32* %count_above, metadata !71, metadata !DIExpression()), !dbg !72
  store i32 0, i32* %count_above, align 4, !dbg !72
  call void @llvm.dbg.declare(metadata i32* %i9, metadata !73, metadata !DIExpression()), !dbg !75
  store i32 0, i32* %i9, align 4, !dbg !75
  store i32 -1753151436, i32* %switchVar
  br label %loopEnd

for.cond10:                                       ; preds = %loopEntry
  %133 = load i32, i32* %i9, align 4, !dbg !76
  %134 = load i32, i32* %n, align 4, !dbg !78
  %cmp11 = icmp slt i32 %133, %134, !dbg !79
  %135 = select i1 %cmp11, i32 1689652501, i32 -1436270533
  store i32 %135, i32* %switchVar
  br label %loopEnd

for.body13:                                       ; preds = %loopEntry
  %136 = load i32*, i32** %values, align 8, !dbg !80
  %137 = load i32, i32* %i9, align 4, !dbg !83
  %idxprom14 = sext i32 %137 to i64, !dbg !80
  %arrayidx15 = getelementptr inbounds i32, i32* %136, i64 %idxprom14, !dbg !80
  %138 = load i32, i32* %arrayidx15, align 4, !dbg !80
  %139 = load i32, i32* %mean, align 4, !dbg !84
  %cmp16 = icmp sgt i32 %138, %139, !dbg !85
  %140 = select i1 %cmp16, i32 1429403200, i32 -130513441
  store i32 %140, i32* %switchVar
  br label %loopEnd

if.then18:                                        ; preds = %loopEntry
  %141 = load i32, i32* %count_above, align 4, !dbg !86
  %142 = sub i32 0, %141
  %143 = sub i32 0, 1
  %144 = add i32 %142, %143
  %145 = sub i32 0, %144
  %inc19 = add nsw i32 %141, 1, !dbg !86
  store i32 %145, i32* %count_above, align 4, !dbg !86
  store i32 -130513441, i32* %switchVar
  br label %loopEnd

if.end20:                                         ; preds = %loopEntry
  store i32 26499192, i32* %switchVar
  br label %loopEnd

for.inc21:                                        ; preds = %loopEntry
  %146 = load i32, i32* %i9, align 4, !dbg !88
  %147 = sub i32 0, %146
  %148 = sub i32 0, 1
  %149 = add i32 %147, %148
  %150 = sub i32 0, %149
  %inc22 = add nsw i32 %146, 1, !dbg !88
  store i32 %150, i32* %i9, align 4, !dbg !88
  store i32 -1753151436, i32* %switchVar
  br label %loopEnd

for.end23:                                        ; preds = %loopEntry
  %151 = load i32, i32* @x
  %152 = load i32, i32* @y
  %153 = sub i32 0, 1
  %154 = add i32 %151, %153
  %155 = sub i32 %151, 1
  %156 = mul i32 %151, %154
  %157 = urem i32 %156, 2
  %158 = icmp eq i32 %157, 0
  %159 = icmp slt i32 %152, 10
  %160 = and i1 %158, %159
  %161 = xor i1 %158, %159
  %162 = or i1 %160, %161
  %163 = or i1 %158, %159
  %164 = select i1 %162, i32 -1701819273, i32 433092012
  store i32 %164, i32* %switchVar
  br label %loopEnd

originalBB33:                                     ; preds = %loopEntry
  %165 = load i32, i32* %count_above, align 4, !dbg !89
  store i32 %165, i32* @result, align 4, !dbg !90
  %166 = load i32*, i32** %values, align 8, !dbg !91
  %167 = bitcast i32* %166 to i8*, !dbg !91
  call void @free(i8* %167), !dbg !92
  %call24 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !93
  store i32 0, i32* %retval, align 4, !dbg !94
  %168 = load i32, i32* @x
  %169 = load i32, i32* @y
  %170 = sub i32 %168, 738088920
  %171 = sub i32 %170, 1
  %172 = add i32 %171, 738088920
  %173 = sub i32 %168, 1
  %174 = mul i32 %168, %172
  %175 = urem i32 %174, 2
  %176 = icmp eq i32 %175, 0
  %177 = icmp slt i32 %169, 10
  %178 = xor i1 %176, true
  %179 = xor i1 %177, true
  %180 = xor i1 true, true
  %181 = and i1 %178, true
  %182 = and i1 %176, %180
  %183 = and i1 %179, true
  %184 = and i1 %177, %180
  %185 = or i1 %181, %182
  %186 = or i1 %183, %184
  %187 = xor i1 %185, %186
  %188 = or i1 %178, %179
  %189 = xor i1 %188, true
  %190 = or i1 true, %180
  %191 = and i1 %189, %190
  %192 = or i1 %187, %191
  %193 = or i1 %176, %177
  %194 = select i1 %192, i32 -1596220027, i32 433092012
  store i32 %194, i32* %switchVar
  br label %loopEnd

originalBBpart235:                                ; preds = %loopEntry
  store i32 785632778, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %195 = load i32, i32* %retval, align 4, !dbg !95
  ret i32 %195, !dbg !95

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !27
  store i32 1424917173, i32* %switchVar
  br label %loopEnd

originalBB25alteredBB:                            ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !41
  store i32 2011319563, i32* %switchVar
  br label %loopEnd

originalBB29alteredBB:                            ; preds = %loopEntry
  store i32 0, i32* %sum, align 4, !dbg !44
  call void @llvm.dbg.declare(metadata !4, metadata !96, metadata !DIExpression()), !dbg !47
  store i32 0, i32* %i, align 4, !dbg !47
  store i32 1471363434, i32* %switchVar
  br label %loopEnd

originalBB33alteredBB:                            ; preds = %loopEntry
  %196 = load i32, i32* %count_above, align 4, !dbg !89
  store i32 %196, i32* @result, align 4, !dbg !90
  %197 = load i32*, i32** %values, align 8, !dbg !91
  %198 = bitcast i32* %197 to i8*, !dbg !91
  call void @free(i8* %198), !dbg !92
  %call24alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !93
  store i32 0, i32* %retval, align 4, !dbg !94
  store i32 -1701819273, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB33alteredBB, %originalBB29alteredBB, %originalBB25alteredBB, %originalBBalteredBB, %originalBBpart235, %originalBB33, %for.end23, %for.inc21, %if.end20, %if.then18, %for.body13, %for.cond10, %for.end, %for.inc, %for.body, %for.cond, %originalBBpart231, %originalBB29, %if.end2, %originalBBpart227, %originalBB25, %if.then1, %if.end, %originalBBpart2, %originalBB, %if.then, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !9, line: 23, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !8, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/statistical/count_above_mean.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/statistical/count_above_mean.c", directory: "/CC-Artifact")
!10 = !{i32 7, !"Dwarf Version", i32 4}
!11 = !{i32 2, !"Debug Info Version", i32 3}
!12 = !{i32 1, !"wchar_size", i32 4}
!13 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!14 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 25, type: !15, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!15 = !DISubroutineType(types: !16)
!16 = !{!7, !7, !17}
!17 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !18, size: 64)
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!20 = !DILocalVariable(name: "argc", arg: 1, scope: !14, file: !9, line: 25, type: !7)
!21 = !DILocation(line: 25, column: 14, scope: !14)
!22 = !DILocalVariable(name: "argv", arg: 2, scope: !14, file: !9, line: 25, type: !17)
!23 = !DILocation(line: 25, column: 26, scope: !14)
!24 = !DILocation(line: 26, column: 9, scope: !25)
!25 = distinct !DILexicalBlock(scope: !14, file: !9, line: 26, column: 9)
!26 = !DILocation(line: 26, column: 14, scope: !25)
!27 = !DILocation(line: 27, column: 9, scope: !28)
!28 = distinct !DILexicalBlock(scope: !25, file: !9, line: 26, column: 20)
!29 = !DILocalVariable(name: "n", scope: !14, file: !9, line: 30, type: !7)
!30 = !DILocation(line: 30, column: 9, scope: !14)
!31 = !DILocation(line: 30, column: 13, scope: !14)
!32 = !DILocation(line: 30, column: 18, scope: !14)
!33 = !DILocalVariable(name: "values", scope: !14, file: !9, line: 31, type: !6)
!34 = !DILocation(line: 31, column: 10, scope: !14)
!35 = !DILocation(line: 31, column: 33, scope: !14)
!36 = !DILocation(line: 31, column: 35, scope: !14)
!37 = !DILocation(line: 31, column: 26, scope: !14)
!38 = !DILocation(line: 31, column: 19, scope: !14)
!39 = !DILocation(line: 32, column: 10, scope: !40)
!40 = distinct !DILexicalBlock(scope: !14, file: !9, line: 32, column: 9)
!41 = !DILocation(line: 33, column: 9, scope: !42)
!42 = distinct !DILexicalBlock(scope: !40, file: !9, line: 32, column: 18)
!43 = !DILocalVariable(name: "sum", scope: !14, file: !9, line: 36, type: !7)
!44 = !DILocation(line: 36, column: 9, scope: !14)
!45 = !DILocalVariable(name: "i", scope: !46, file: !9, line: 37, type: !7)
!46 = distinct !DILexicalBlock(scope: !14, file: !9, line: 37, column: 5)
!47 = !DILocation(line: 37, column: 14, scope: !46)
!48 = !DILocation(line: 37, column: 21, scope: !49)
!49 = distinct !DILexicalBlock(scope: !46, file: !9, line: 37, column: 5)
!50 = !DILocation(line: 37, column: 25, scope: !49)
!51 = !DILocation(line: 37, column: 23, scope: !49)
!52 = !DILocalVariable(name: "value", scope: !53, file: !9, line: 38, type: !7)
!53 = distinct !DILexicalBlock(scope: !49, file: !9, line: 37, column: 33)
!54 = !DILocation(line: 38, column: 13, scope: !53)
!55 = !DILocation(line: 38, column: 26, scope: !53)
!56 = !DILocation(line: 38, column: 31, scope: !53)
!57 = !DILocation(line: 38, column: 33, scope: !53)
!58 = !DILocation(line: 38, column: 21, scope: !53)
!59 = !DILocation(line: 39, column: 21, scope: !53)
!60 = !DILocation(line: 39, column: 9, scope: !53)
!61 = !DILocation(line: 39, column: 16, scope: !53)
!62 = !DILocation(line: 39, column: 19, scope: !53)
!63 = !DILocation(line: 40, column: 16, scope: !53)
!64 = !DILocation(line: 40, column: 13, scope: !53)
!65 = !DILocation(line: 37, column: 28, scope: !49)
!66 = !DILocalVariable(name: "mean", scope: !14, file: !9, line: 43, type: !7)
!67 = !DILocation(line: 43, column: 9, scope: !14)
!68 = !DILocation(line: 43, column: 16, scope: !14)
!69 = !DILocation(line: 43, column: 22, scope: !14)
!70 = !DILocation(line: 43, column: 20, scope: !14)
!71 = !DILocalVariable(name: "count_above", scope: !14, file: !9, line: 45, type: !7)
!72 = !DILocation(line: 45, column: 9, scope: !14)
!73 = !DILocalVariable(name: "i", scope: !74, file: !9, line: 46, type: !7)
!74 = distinct !DILexicalBlock(scope: !14, file: !9, line: 46, column: 5)
!75 = !DILocation(line: 46, column: 14, scope: !74)
!76 = !DILocation(line: 46, column: 21, scope: !77)
!77 = distinct !DILexicalBlock(scope: !74, file: !9, line: 46, column: 5)
!78 = !DILocation(line: 46, column: 25, scope: !77)
!79 = !DILocation(line: 46, column: 23, scope: !77)
!80 = !DILocation(line: 47, column: 13, scope: !81)
!81 = distinct !DILexicalBlock(scope: !82, file: !9, line: 47, column: 13)
!82 = distinct !DILexicalBlock(scope: !77, file: !9, line: 46, column: 33)
!83 = !DILocation(line: 47, column: 20, scope: !81)
!84 = !DILocation(line: 47, column: 25, scope: !81)
!85 = !DILocation(line: 47, column: 23, scope: !81)
!86 = !DILocation(line: 48, column: 24, scope: !87)
!87 = distinct !DILexicalBlock(scope: !81, file: !9, line: 47, column: 31)
!88 = !DILocation(line: 46, column: 28, scope: !77)
!89 = !DILocation(line: 52, column: 14, scope: !14)
!90 = !DILocation(line: 52, column: 12, scope: !14)
!91 = !DILocation(line: 54, column: 10, scope: !14)
!92 = !DILocation(line: 54, column: 5, scope: !14)
!93 = !DILocation(line: 56, column: 5, scope: !14)
!94 = !DILocation(line: 58, column: 5, scope: !14)
!95 = !DILocation(line: 59, column: 1, scope: !14)
!96 = !DILocalVariable(name: "i", scope: !97, file: !9, line: 37, type: !7)
!97 = distinct !DILexicalBlock(scope: !98, file: !9, line: 37, column: 5)
!98 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 25, type: !15, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !99, retainedNodes: !4)
!99 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !100, splitDebugInlining: false, nameTableKind: None)
!100 = !{!101}
!101 = !DIGlobalVariableExpression(var: !102, expr: !DIExpression())
!102 = distinct !DIGlobalVariable(name: "result", scope: !99, file: !9, line: 23, type: !7, isLocal: false, isDefinition: true)
