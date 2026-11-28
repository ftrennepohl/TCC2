; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/longest_arith_subseq.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/longest_arith_subseq.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !12 {
entry:
  %.reg2mem31 = alloca i32
  %cmp3.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %max_len = alloca i32, align 4
  %current_len = alloca i32, align 4
  %prev1 = alloca i32, align 4
  %prev2 = alloca i32, align 4
  %diff = alloca i32, align 4
  %i = alloca i32, align 4
  %value = alloca i32, align 4
  %new_diff = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %0 = load i32, i32* %argc.addr, align 4, !dbg !22
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 1906147026, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar30 = load i32, i32* %switchVar
  switch i32 %switchVar30, label %switchDefault [
    i32 1906147026, label %first
    i32 -889374523, label %if.then
    i32 -2037325102, label %if.end
    i32 -416577038, label %for.cond
    i32 1926854818, label %originalBB
    i32 -1982241860, label %originalBBpart2
    i32 813937305, label %for.body
    i32 -1951844805, label %if.then8
    i32 2109468469, label %if.else
    i32 -880614985, label %if.then10
    i32 2083838228, label %originalBB18
    i32 -779464031, label %originalBBpart220
    i32 1259313178, label %if.end11
    i32 224073206, label %if.end12
    i32 1326150245, label %for.inc
    i32 -1021977073, label %for.end
    i32 -689167970, label %if.then15
    i32 -637255248, label %originalBB22
    i32 107086928, label %originalBBpart224
    i32 840137814, label %if.end16
    i32 -1732237777, label %return
    i32 -1907942423, label %originalBB26
    i32 -450917428, label %originalBBpart228
    i32 -1279812382, label %originalBBalteredBB
    i32 -120893190, label %originalBB18alteredBB
    i32 1520543272, label %originalBB22alteredBB
    i32 2053298750, label %originalBB26alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 2, !dbg !24
  %1 = select i1 %cmp, i32 -889374523, i32 -2037325102
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !25
  store i32 -1732237777, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %max_len, metadata !27, metadata !DIExpression()), !dbg !28
  store i32 2, i32* %max_len, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %current_len, metadata !29, metadata !DIExpression()), !dbg !30
  store i32 2, i32* %current_len, align 4, !dbg !30
  call void @llvm.dbg.declare(metadata i32* %prev1, metadata !31, metadata !DIExpression()), !dbg !32
  %2 = load i8**, i8*** %argv.addr, align 8, !dbg !33
  %arrayidx = getelementptr inbounds i8*, i8** %2, i64 1, !dbg !33
  %3 = load i8*, i8** %arrayidx, align 8, !dbg !33
  %call = call i32 @atoi(i8* %3), !dbg !34
  store i32 %call, i32* %prev1, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata i32* %prev2, metadata !35, metadata !DIExpression()), !dbg !36
  %4 = load i8**, i8*** %argv.addr, align 8, !dbg !37
  %arrayidx1 = getelementptr inbounds i8*, i8** %4, i64 2, !dbg !37
  %5 = load i8*, i8** %arrayidx1, align 8, !dbg !37
  %call2 = call i32 @atoi(i8* %5), !dbg !38
  store i32 %call2, i32* %prev2, align 4, !dbg !36
  call void @llvm.dbg.declare(metadata i32* %diff, metadata !39, metadata !DIExpression()), !dbg !40
  %6 = load i32, i32* %prev2, align 4, !dbg !41
  %7 = load i32, i32* %prev1, align 4, !dbg !42
  %8 = sub i32 0, %7
  %9 = add i32 %6, %8
  %sub = sub nsw i32 %6, %7, !dbg !43
  store i32 %9, i32* %diff, align 4, !dbg !40
  call void @llvm.dbg.declare(metadata i32* %i, metadata !44, metadata !DIExpression()), !dbg !46
  store i32 3, i32* %i, align 4, !dbg !46
  store i32 -416577038, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %10 = load i32, i32* @x
  %11 = load i32, i32* @y
  %12 = sub i32 %10, 1756420191
  %13 = sub i32 %12, 1
  %14 = add i32 %13, 1756420191
  %15 = sub i32 %10, 1
  %16 = mul i32 %10, %14
  %17 = urem i32 %16, 2
  %18 = icmp eq i32 %17, 0
  %19 = icmp slt i32 %11, 10
  %20 = xor i1 %18, true
  %21 = xor i1 %19, true
  %22 = xor i1 false, true
  %23 = and i1 %20, false
  %24 = and i1 %18, %22
  %25 = and i1 %21, false
  %26 = and i1 %19, %22
  %27 = or i1 %23, %24
  %28 = or i1 %25, %26
  %29 = xor i1 %27, %28
  %30 = or i1 %20, %21
  %31 = xor i1 %30, true
  %32 = or i1 false, %22
  %33 = and i1 %31, %32
  %34 = or i1 %29, %33
  %35 = or i1 %18, %19
  %36 = select i1 %34, i32 1926854818, i32 -1279812382
  store i32 %36, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %37 = load i32, i32* %i, align 4, !dbg !47
  %38 = load i32, i32* %argc.addr, align 4, !dbg !49
  %cmp3 = icmp slt i32 %37, %38, !dbg !50
  store i1 %cmp3, i1* %cmp3.reg2mem
  %39 = load i32, i32* @x
  %40 = load i32, i32* @y
  %41 = sub i32 %39, -46543854
  %42 = sub i32 %41, 1
  %43 = add i32 %42, -46543854
  %44 = sub i32 %39, 1
  %45 = mul i32 %39, %43
  %46 = urem i32 %45, 2
  %47 = icmp eq i32 %46, 0
  %48 = icmp slt i32 %40, 10
  %49 = xor i1 %47, true
  %50 = xor i1 %48, true
  %51 = xor i1 true, true
  %52 = and i1 %49, true
  %53 = and i1 %47, %51
  %54 = and i1 %50, true
  %55 = and i1 %48, %51
  %56 = or i1 %52, %53
  %57 = or i1 %54, %55
  %58 = xor i1 %56, %57
  %59 = or i1 %49, %50
  %60 = xor i1 %59, true
  %61 = or i1 true, %51
  %62 = and i1 %60, %61
  %63 = or i1 %58, %62
  %64 = or i1 %47, %48
  %65 = select i1 %63, i32 -1982241860, i32 -1279812382
  store i32 %65, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp3.reload = load volatile i1, i1* %cmp3.reg2mem
  %66 = select i1 %cmp3.reload, i32 813937305, i32 -1021977073
  store i32 %66, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !51, metadata !DIExpression()), !dbg !53
  %67 = load i8**, i8*** %argv.addr, align 8, !dbg !54
  %68 = load i32, i32* %i, align 4, !dbg !55
  %idxprom = sext i32 %68 to i64, !dbg !54
  %arrayidx4 = getelementptr inbounds i8*, i8** %67, i64 %idxprom, !dbg !54
  %69 = load i8*, i8** %arrayidx4, align 8, !dbg !54
  %call5 = call i32 @atoi(i8* %69), !dbg !56
  store i32 %call5, i32* %value, align 4, !dbg !53
  call void @llvm.dbg.declare(metadata i32* %new_diff, metadata !57, metadata !DIExpression()), !dbg !58
  %70 = load i32, i32* %value, align 4, !dbg !59
  %71 = load i32, i32* %prev2, align 4, !dbg !60
  %72 = sub i32 0, %71
  %73 = add i32 %70, %72
  %sub6 = sub nsw i32 %70, %71, !dbg !61
  store i32 %73, i32* %new_diff, align 4, !dbg !58
  %74 = load i32, i32* %new_diff, align 4, !dbg !62
  %75 = load i32, i32* %diff, align 4, !dbg !64
  %cmp7 = icmp eq i32 %74, %75, !dbg !65
  %76 = select i1 %cmp7, i32 -1951844805, i32 2109468469
  store i32 %76, i32* %switchVar
  br label %loopEnd

if.then8:                                         ; preds = %loopEntry
  %77 = load i32, i32* %current_len, align 4, !dbg !66
  %78 = sub i32 0, %77
  %79 = sub i32 0, 1
  %80 = add i32 %78, %79
  %81 = sub i32 0, %80
  %inc = add nsw i32 %77, 1, !dbg !66
  store i32 %81, i32* %current_len, align 4, !dbg !66
  store i32 224073206, i32* %switchVar
  br label %loopEnd

if.else:                                          ; preds = %loopEntry
  %82 = load i32, i32* %current_len, align 4, !dbg !68
  %83 = load i32, i32* %max_len, align 4, !dbg !71
  %cmp9 = icmp sgt i32 %82, %83, !dbg !72
  %84 = select i1 %cmp9, i32 -880614985, i32 1259313178
  store i32 %84, i32* %switchVar
  br label %loopEnd

if.then10:                                        ; preds = %loopEntry
  %85 = load i32, i32* @x
  %86 = load i32, i32* @y
  %87 = sub i32 %85, -183578939
  %88 = sub i32 %87, 1
  %89 = add i32 %88, -183578939
  %90 = sub i32 %85, 1
  %91 = mul i32 %85, %89
  %92 = urem i32 %91, 2
  %93 = icmp eq i32 %92, 0
  %94 = icmp slt i32 %86, 10
  %95 = and i1 %93, %94
  %96 = xor i1 %93, %94
  %97 = or i1 %95, %96
  %98 = or i1 %93, %94
  %99 = select i1 %97, i32 2083838228, i32 -120893190
  store i32 %99, i32* %switchVar
  br label %loopEnd

originalBB18:                                     ; preds = %loopEntry
  %100 = load i32, i32* %current_len, align 4, !dbg !73
  store i32 %100, i32* %max_len, align 4, !dbg !75
  %101 = load i32, i32* @x
  %102 = load i32, i32* @y
  %103 = add i32 %101, 1960481294
  %104 = sub i32 %103, 1
  %105 = sub i32 %104, 1960481294
  %106 = sub i32 %101, 1
  %107 = mul i32 %101, %105
  %108 = urem i32 %107, 2
  %109 = icmp eq i32 %108, 0
  %110 = icmp slt i32 %102, 10
  %111 = and i1 %109, %110
  %112 = xor i1 %109, %110
  %113 = or i1 %111, %112
  %114 = or i1 %109, %110
  %115 = select i1 %113, i32 -779464031, i32 -120893190
  store i32 %115, i32* %switchVar
  br label %loopEnd

originalBBpart220:                                ; preds = %loopEntry
  store i32 1259313178, i32* %switchVar
  br label %loopEnd

if.end11:                                         ; preds = %loopEntry
  store i32 2, i32* %current_len, align 4, !dbg !76
  %116 = load i32, i32* %new_diff, align 4, !dbg !77
  store i32 %116, i32* %diff, align 4, !dbg !78
  store i32 224073206, i32* %switchVar
  br label %loopEnd

if.end12:                                         ; preds = %loopEntry
  %117 = load i32, i32* %prev2, align 4, !dbg !79
  store i32 %117, i32* %prev1, align 4, !dbg !80
  %118 = load i32, i32* %value, align 4, !dbg !81
  store i32 %118, i32* %prev2, align 4, !dbg !82
  store i32 1326150245, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %119 = load i32, i32* %i, align 4, !dbg !83
  %120 = sub i32 %119, 1989387887
  %121 = add i32 %120, 1
  %122 = add i32 %121, 1989387887
  %inc13 = add nsw i32 %119, 1, !dbg !83
  store i32 %122, i32* %i, align 4, !dbg !83
  store i32 -416577038, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %123 = load i32, i32* %current_len, align 4, !dbg !84
  %124 = load i32, i32* %max_len, align 4, !dbg !86
  %cmp14 = icmp sgt i32 %123, %124, !dbg !87
  %125 = select i1 %cmp14, i32 -689167970, i32 840137814
  store i32 %125, i32* %switchVar
  br label %loopEnd

if.then15:                                        ; preds = %loopEntry
  %126 = load i32, i32* @x
  %127 = load i32, i32* @y
  %128 = sub i32 %126, -818924802
  %129 = sub i32 %128, 1
  %130 = add i32 %129, -818924802
  %131 = sub i32 %126, 1
  %132 = mul i32 %126, %130
  %133 = urem i32 %132, 2
  %134 = icmp eq i32 %133, 0
  %135 = icmp slt i32 %127, 10
  %136 = xor i1 %134, true
  %137 = xor i1 %135, true
  %138 = xor i1 false, true
  %139 = and i1 %136, false
  %140 = and i1 %134, %138
  %141 = and i1 %137, false
  %142 = and i1 %135, %138
  %143 = or i1 %139, %140
  %144 = or i1 %141, %142
  %145 = xor i1 %143, %144
  %146 = or i1 %136, %137
  %147 = xor i1 %146, true
  %148 = or i1 false, %138
  %149 = and i1 %147, %148
  %150 = or i1 %145, %149
  %151 = or i1 %134, %135
  %152 = select i1 %150, i32 -637255248, i32 1520543272
  store i32 %152, i32* %switchVar
  br label %loopEnd

originalBB22:                                     ; preds = %loopEntry
  %153 = load i32, i32* %current_len, align 4, !dbg !88
  store i32 %153, i32* %max_len, align 4, !dbg !90
  %154 = load i32, i32* @x
  %155 = load i32, i32* @y
  %156 = add i32 %154, 1211484871
  %157 = sub i32 %156, 1
  %158 = sub i32 %157, 1211484871
  %159 = sub i32 %154, 1
  %160 = mul i32 %154, %158
  %161 = urem i32 %160, 2
  %162 = icmp eq i32 %161, 0
  %163 = icmp slt i32 %155, 10
  %164 = and i1 %162, %163
  %165 = xor i1 %162, %163
  %166 = or i1 %164, %165
  %167 = or i1 %162, %163
  %168 = select i1 %166, i32 107086928, i32 1520543272
  store i32 %168, i32* %switchVar
  br label %loopEnd

originalBBpart224:                                ; preds = %loopEntry
  store i32 840137814, i32* %switchVar
  br label %loopEnd

if.end16:                                         ; preds = %loopEntry
  %169 = load i32, i32* %max_len, align 4, !dbg !91
  store i32 %169, i32* @result, align 4, !dbg !92
  %call17 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !93
  store i32 0, i32* %retval, align 4, !dbg !94
  store i32 -1732237777, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %170 = load i32, i32* @x
  %171 = load i32, i32* @y
  %172 = add i32 %170, 1812998794
  %173 = sub i32 %172, 1
  %174 = sub i32 %173, 1812998794
  %175 = sub i32 %170, 1
  %176 = mul i32 %170, %174
  %177 = urem i32 %176, 2
  %178 = icmp eq i32 %177, 0
  %179 = icmp slt i32 %171, 10
  %180 = and i1 %178, %179
  %181 = xor i1 %178, %179
  %182 = or i1 %180, %181
  %183 = or i1 %178, %179
  %184 = select i1 %182, i32 -1907942423, i32 2053298750
  store i32 %184, i32* %switchVar
  br label %loopEnd

originalBB26:                                     ; preds = %loopEntry
  %185 = load i32, i32* %retval, align 4, !dbg !95
  store i32 %185, i32* %.reg2mem31
  %186 = load i32, i32* @x
  %187 = load i32, i32* @y
  %188 = add i32 %186, -156611115
  %189 = sub i32 %188, 1
  %190 = sub i32 %189, -156611115
  %191 = sub i32 %186, 1
  %192 = mul i32 %186, %190
  %193 = urem i32 %192, 2
  %194 = icmp eq i32 %193, 0
  %195 = icmp slt i32 %187, 10
  %196 = xor i1 %194, true
  %197 = xor i1 %195, true
  %198 = xor i1 false, true
  %199 = and i1 %196, false
  %200 = and i1 %194, %198
  %201 = and i1 %197, false
  %202 = and i1 %195, %198
  %203 = or i1 %199, %200
  %204 = or i1 %201, %202
  %205 = xor i1 %203, %204
  %206 = or i1 %196, %197
  %207 = xor i1 %206, true
  %208 = or i1 false, %198
  %209 = and i1 %207, %208
  %210 = or i1 %205, %209
  %211 = or i1 %194, %195
  %212 = select i1 %210, i32 -450917428, i32 2053298750
  store i32 %212, i32* %switchVar
  br label %loopEnd

originalBBpart228:                                ; preds = %loopEntry
  %.reload32 = load volatile i32, i32* %.reg2mem31
  ret i32 %.reload32, !dbg !95

originalBBalteredBB:                              ; preds = %loopEntry
  %213 = load i32, i32* %i, align 4, !dbg !47
  %214 = load i32, i32* %argc.addr, align 4, !dbg !49
  %cmp3alteredBB = icmp slt i32 %213, %214, !dbg !50
  store i32 1926854818, i32* %switchVar
  br label %loopEnd

originalBB18alteredBB:                            ; preds = %loopEntry
  %215 = load i32, i32* %current_len, align 4, !dbg !73
  store i32 %215, i32* %max_len, align 4, !dbg !75
  store i32 2083838228, i32* %switchVar
  br label %loopEnd

originalBB22alteredBB:                            ; preds = %loopEntry
  %216 = load i32, i32* %current_len, align 4, !dbg !88
  store i32 %216, i32* %max_len, align 4, !dbg !90
  store i32 -637255248, i32* %switchVar
  br label %loopEnd

originalBB26alteredBB:                            ; preds = %loopEntry
  %217 = load i32, i32* %retval, align 4, !dbg !95
  store i32 -1907942423, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB26alteredBB, %originalBB22alteredBB, %originalBB18alteredBB, %originalBBalteredBB, %originalBB26, %return, %if.end16, %originalBBpart224, %originalBB22, %if.then15, %for.end, %for.inc, %if.end12, %if.end11, %originalBBpart220, %originalBB18, %if.then10, %if.else, %if.then8, %for.body, %originalBBpart2, %originalBB, %for.cond, %if.end, %if.then, %first, %switchDefault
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/longest_arith_subseq.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/longest_arith_subseq.c", directory: "/CC-Artifact")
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
!31 = !DILocalVariable(name: "prev1", scope: !12, file: !6, line: 32, type: !7)
!32 = !DILocation(line: 32, column: 9, scope: !12)
!33 = !DILocation(line: 32, column: 22, scope: !12)
!34 = !DILocation(line: 32, column: 17, scope: !12)
!35 = !DILocalVariable(name: "prev2", scope: !12, file: !6, line: 33, type: !7)
!36 = !DILocation(line: 33, column: 9, scope: !12)
!37 = !DILocation(line: 33, column: 22, scope: !12)
!38 = !DILocation(line: 33, column: 17, scope: !12)
!39 = !DILocalVariable(name: "diff", scope: !12, file: !6, line: 34, type: !7)
!40 = !DILocation(line: 34, column: 9, scope: !12)
!41 = !DILocation(line: 34, column: 16, scope: !12)
!42 = !DILocation(line: 34, column: 24, scope: !12)
!43 = !DILocation(line: 34, column: 22, scope: !12)
!44 = !DILocalVariable(name: "i", scope: !45, file: !6, line: 36, type: !7)
!45 = distinct !DILexicalBlock(scope: !12, file: !6, line: 36, column: 5)
!46 = !DILocation(line: 36, column: 14, scope: !45)
!47 = !DILocation(line: 36, column: 21, scope: !48)
!48 = distinct !DILexicalBlock(scope: !45, file: !6, line: 36, column: 5)
!49 = !DILocation(line: 36, column: 25, scope: !48)
!50 = !DILocation(line: 36, column: 23, scope: !48)
!51 = !DILocalVariable(name: "value", scope: !52, file: !6, line: 37, type: !7)
!52 = distinct !DILexicalBlock(scope: !48, file: !6, line: 36, column: 36)
!53 = !DILocation(line: 37, column: 13, scope: !52)
!54 = !DILocation(line: 37, column: 26, scope: !52)
!55 = !DILocation(line: 37, column: 31, scope: !52)
!56 = !DILocation(line: 37, column: 21, scope: !52)
!57 = !DILocalVariable(name: "new_diff", scope: !52, file: !6, line: 38, type: !7)
!58 = !DILocation(line: 38, column: 13, scope: !52)
!59 = !DILocation(line: 38, column: 24, scope: !52)
!60 = !DILocation(line: 38, column: 32, scope: !52)
!61 = !DILocation(line: 38, column: 30, scope: !52)
!62 = !DILocation(line: 40, column: 13, scope: !63)
!63 = distinct !DILexicalBlock(scope: !52, file: !6, line: 40, column: 13)
!64 = !DILocation(line: 40, column: 25, scope: !63)
!65 = !DILocation(line: 40, column: 22, scope: !63)
!66 = !DILocation(line: 41, column: 24, scope: !67)
!67 = distinct !DILexicalBlock(scope: !63, file: !6, line: 40, column: 31)
!68 = !DILocation(line: 43, column: 17, scope: !69)
!69 = distinct !DILexicalBlock(scope: !70, file: !6, line: 43, column: 17)
!70 = distinct !DILexicalBlock(scope: !63, file: !6, line: 42, column: 16)
!71 = !DILocation(line: 43, column: 31, scope: !69)
!72 = !DILocation(line: 43, column: 29, scope: !69)
!73 = !DILocation(line: 44, column: 27, scope: !74)
!74 = distinct !DILexicalBlock(scope: !69, file: !6, line: 43, column: 40)
!75 = !DILocation(line: 44, column: 25, scope: !74)
!76 = !DILocation(line: 46, column: 25, scope: !70)
!77 = !DILocation(line: 47, column: 20, scope: !70)
!78 = !DILocation(line: 47, column: 18, scope: !70)
!79 = !DILocation(line: 50, column: 17, scope: !52)
!80 = !DILocation(line: 50, column: 15, scope: !52)
!81 = !DILocation(line: 51, column: 17, scope: !52)
!82 = !DILocation(line: 51, column: 15, scope: !52)
!83 = !DILocation(line: 36, column: 31, scope: !48)
!84 = !DILocation(line: 54, column: 9, scope: !85)
!85 = distinct !DILexicalBlock(scope: !12, file: !6, line: 54, column: 9)
!86 = !DILocation(line: 54, column: 23, scope: !85)
!87 = !DILocation(line: 54, column: 21, scope: !85)
!88 = !DILocation(line: 55, column: 19, scope: !89)
!89 = distinct !DILexicalBlock(scope: !85, file: !6, line: 54, column: 32)
!90 = !DILocation(line: 55, column: 17, scope: !89)
!91 = !DILocation(line: 58, column: 14, scope: !12)
!92 = !DILocation(line: 58, column: 12, scope: !12)
!93 = !DILocation(line: 60, column: 5, scope: !12)
!94 = !DILocation(line: 62, column: 5, scope: !12)
!95 = !DILocation(line: 63, column: 1, scope: !12)
