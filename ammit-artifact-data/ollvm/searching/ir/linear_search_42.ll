; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/searching/linear_search_42.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/searching/linear_search_42.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !15 {
entry:
  %cmp10.reg2mem = alloca i1
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %count = alloca i32, align 4
  %arr = alloca i32*, align 8
  %i = alloca i32, align 4
  %target = alloca i32, align 4
  %found_index = alloca i32, align 4
  %i8 = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !21, metadata !DIExpression()), !dbg !22
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !23, metadata !DIExpression()), !dbg !24
  %0 = load i32, i32* %argc.addr, align 4, !dbg !25
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -18091254, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar38 = load i32, i32* %switchVar
  switch i32 %switchVar38, label %switchDefault [
    i32 -18091254, label %first
    i32 -226297607, label %if.then
    i32 -2013693450, label %originalBB
    i32 -1201374327, label %originalBBpart2
    i32 -393144120, label %if.end
    i32 -251804612, label %if.then1
    i32 -1002449256, label %originalBB23
    i32 855472200, label %originalBBpart225
    i32 -2056044542, label %if.end2
    i32 687285134, label %for.cond
    i32 -174896184, label %for.body
    i32 -414599880, label %for.inc
    i32 -1566152475, label %originalBB27
    i32 -1974342747, label %originalBBpart232
    i32 556150699, label %for.end
    i32 1025312991, label %for.cond9
    i32 -2137552789, label %originalBB34
    i32 1118784935, label %originalBBpart236
    i32 -1264112947, label %for.body12
    i32 -542267570, label %if.then17
    i32 -2011780209, label %if.end18
    i32 -1345557046, label %for.inc19
    i32 -1585954261, label %for.end21
    i32 -1198951376, label %return
    i32 -1381200835, label %originalBBalteredBB
    i32 1670859485, label %originalBB23alteredBB
    i32 259104797, label %originalBB27alteredBB
    i32 851511427, label %originalBB34alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !27
  %1 = select i1 %cmp, i32 -226297607, i32 -393144120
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
  %27 = select i1 %25, i32 -2013693450, i32 -1381200835
  store i32 %27, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !28
  %28 = load i32, i32* @x
  %29 = load i32, i32* @y
  %30 = sub i32 0, 1
  %31 = add i32 %28, %30
  %32 = sub i32 %28, 1
  %33 = mul i32 %28, %31
  %34 = urem i32 %33, 2
  %35 = icmp eq i32 %34, 0
  %36 = icmp slt i32 %29, 10
  %37 = and i1 %35, %36
  %38 = xor i1 %35, %36
  %39 = or i1 %37, %38
  %40 = or i1 %35, %36
  %41 = select i1 %39, i32 -1201374327, i32 -1381200835
  store i32 %41, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 -1198951376, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %count, metadata !30, metadata !DIExpression()), !dbg !31
  %42 = load i32, i32* %argc.addr, align 4, !dbg !32
  %43 = add i32 %42, -1634759516
  %44 = sub i32 %43, 1
  %45 = sub i32 %44, -1634759516
  %sub = sub nsw i32 %42, 1, !dbg !33
  store i32 %45, i32* %count, align 4, !dbg !31
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !34, metadata !DIExpression()), !dbg !35
  %46 = load i32, i32* %count, align 4, !dbg !36
  %conv = sext i32 %46 to i64, !dbg !36
  %mul = mul i64 %conv, 4, !dbg !37
  %call = call i8* @malloc(i64 %mul), !dbg !38
  %47 = bitcast i8* %call to i32*, !dbg !39
  store i32* %47, i32** %arr, align 8, !dbg !35
  %48 = load i32*, i32** %arr, align 8, !dbg !40
  %tobool = icmp ne i32* %48, null, !dbg !40
  %49 = select i1 %tobool, i32 -2056044542, i32 -251804612
  store i32 %49, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  %50 = load i32, i32* @x
  %51 = load i32, i32* @y
  %52 = sub i32 %50, 1216405646
  %53 = sub i32 %52, 1
  %54 = add i32 %53, 1216405646
  %55 = sub i32 %50, 1
  %56 = mul i32 %50, %54
  %57 = urem i32 %56, 2
  %58 = icmp eq i32 %57, 0
  %59 = icmp slt i32 %51, 10
  %60 = xor i1 %58, true
  %61 = xor i1 %59, true
  %62 = xor i1 false, true
  %63 = and i1 %60, false
  %64 = and i1 %58, %62
  %65 = and i1 %61, false
  %66 = and i1 %59, %62
  %67 = or i1 %63, %64
  %68 = or i1 %65, %66
  %69 = xor i1 %67, %68
  %70 = or i1 %60, %61
  %71 = xor i1 %70, true
  %72 = or i1 false, %62
  %73 = and i1 %71, %72
  %74 = or i1 %69, %73
  %75 = or i1 %58, %59
  %76 = select i1 %74, i32 -1002449256, i32 1670859485
  store i32 %76, i32* %switchVar
  br label %loopEnd

originalBB23:                                     ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !42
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
  %102 = select i1 %100, i32 855472200, i32 1670859485
  store i32 %102, i32* %switchVar
  br label %loopEnd

originalBBpart225:                                ; preds = %loopEntry
  store i32 -1198951376, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !44, metadata !DIExpression()), !dbg !46
  store i32 0, i32* %i, align 4, !dbg !46
  store i32 687285134, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %103 = load i32, i32* %i, align 4, !dbg !47
  %104 = load i32, i32* %count, align 4, !dbg !49
  %cmp3 = icmp slt i32 %103, %104, !dbg !50
  %105 = select i1 %cmp3, i32 -174896184, i32 556150699
  store i32 %105, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %106 = load i8**, i8*** %argv.addr, align 8, !dbg !51
  %107 = load i32, i32* %i, align 4, !dbg !53
  %108 = sub i32 0, %107
  %109 = sub i32 0, 1
  %110 = add i32 %108, %109
  %111 = sub i32 0, %110
  %add = add nsw i32 %107, 1, !dbg !54
  %idxprom = sext i32 %111 to i64, !dbg !51
  %arrayidx = getelementptr inbounds i8*, i8** %106, i64 %idxprom, !dbg !51
  %112 = load i8*, i8** %arrayidx, align 8, !dbg !51
  %call5 = call i32 @atoi(i8* %112), !dbg !55
  %113 = load i32*, i32** %arr, align 8, !dbg !56
  %114 = load i32, i32* %i, align 4, !dbg !57
  %idxprom6 = sext i32 %114 to i64, !dbg !56
  %arrayidx7 = getelementptr inbounds i32, i32* %113, i64 %idxprom6, !dbg !56
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !58
  store i32 -414599880, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %115 = load i32, i32* @x
  %116 = load i32, i32* @y
  %117 = sub i32 0, 1
  %118 = add i32 %115, %117
  %119 = sub i32 %115, 1
  %120 = mul i32 %115, %118
  %121 = urem i32 %120, 2
  %122 = icmp eq i32 %121, 0
  %123 = icmp slt i32 %116, 10
  %124 = xor i1 %122, true
  %125 = xor i1 %123, true
  %126 = xor i1 false, true
  %127 = and i1 %124, false
  %128 = and i1 %122, %126
  %129 = and i1 %125, false
  %130 = and i1 %123, %126
  %131 = or i1 %127, %128
  %132 = or i1 %129, %130
  %133 = xor i1 %131, %132
  %134 = or i1 %124, %125
  %135 = xor i1 %134, true
  %136 = or i1 false, %126
  %137 = and i1 %135, %136
  %138 = or i1 %133, %137
  %139 = or i1 %122, %123
  %140 = select i1 %138, i32 -1566152475, i32 259104797
  store i32 %140, i32* %switchVar
  br label %loopEnd

originalBB27:                                     ; preds = %loopEntry
  %141 = load i32, i32* %i, align 4, !dbg !59
  %142 = sub i32 %141, 39696118
  %143 = add i32 %142, 1
  %144 = add i32 %143, 39696118
  %inc = add nsw i32 %141, 1, !dbg !59
  store i32 %144, i32* %i, align 4, !dbg !59
  %145 = load i32, i32* @x
  %146 = load i32, i32* @y
  %147 = sub i32 0, 1
  %148 = add i32 %145, %147
  %149 = sub i32 %145, 1
  %150 = mul i32 %145, %148
  %151 = urem i32 %150, 2
  %152 = icmp eq i32 %151, 0
  %153 = icmp slt i32 %146, 10
  %154 = and i1 %152, %153
  %155 = xor i1 %152, %153
  %156 = or i1 %154, %155
  %157 = or i1 %152, %153
  %158 = select i1 %156, i32 -1974342747, i32 259104797
  store i32 %158, i32* %switchVar
  br label %loopEnd

originalBBpart232:                                ; preds = %loopEntry
  store i32 687285134, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %target, metadata !60, metadata !DIExpression()), !dbg !61
  store i32 42, i32* %target, align 4, !dbg !61
  call void @llvm.dbg.declare(metadata i32* %found_index, metadata !62, metadata !DIExpression()), !dbg !63
  store i32 -1, i32* %found_index, align 4, !dbg !63
  call void @llvm.dbg.declare(metadata i32* %i8, metadata !64, metadata !DIExpression()), !dbg !66
  store i32 0, i32* %i8, align 4, !dbg !66
  store i32 1025312991, i32* %switchVar
  br label %loopEnd

for.cond9:                                        ; preds = %loopEntry
  %159 = load i32, i32* @x
  %160 = load i32, i32* @y
  %161 = sub i32 0, 1
  %162 = add i32 %159, %161
  %163 = sub i32 %159, 1
  %164 = mul i32 %159, %162
  %165 = urem i32 %164, 2
  %166 = icmp eq i32 %165, 0
  %167 = icmp slt i32 %160, 10
  %168 = and i1 %166, %167
  %169 = xor i1 %166, %167
  %170 = or i1 %168, %169
  %171 = or i1 %166, %167
  %172 = select i1 %170, i32 -2137552789, i32 851511427
  store i32 %172, i32* %switchVar
  br label %loopEnd

originalBB34:                                     ; preds = %loopEntry
  %173 = load i32, i32* %i8, align 4, !dbg !67
  %174 = load i32, i32* %count, align 4, !dbg !69
  %cmp10 = icmp slt i32 %173, %174, !dbg !70
  store i1 %cmp10, i1* %cmp10.reg2mem
  %175 = load i32, i32* @x
  %176 = load i32, i32* @y
  %177 = sub i32 0, 1
  %178 = add i32 %175, %177
  %179 = sub i32 %175, 1
  %180 = mul i32 %175, %178
  %181 = urem i32 %180, 2
  %182 = icmp eq i32 %181, 0
  %183 = icmp slt i32 %176, 10
  %184 = xor i1 %182, true
  %185 = xor i1 %183, true
  %186 = xor i1 true, true
  %187 = and i1 %184, true
  %188 = and i1 %182, %186
  %189 = and i1 %185, true
  %190 = and i1 %183, %186
  %191 = or i1 %187, %188
  %192 = or i1 %189, %190
  %193 = xor i1 %191, %192
  %194 = or i1 %184, %185
  %195 = xor i1 %194, true
  %196 = or i1 true, %186
  %197 = and i1 %195, %196
  %198 = or i1 %193, %197
  %199 = or i1 %182, %183
  %200 = select i1 %198, i32 1118784935, i32 851511427
  store i32 %200, i32* %switchVar
  br label %loopEnd

originalBBpart236:                                ; preds = %loopEntry
  %cmp10.reload = load volatile i1, i1* %cmp10.reg2mem
  %201 = select i1 %cmp10.reload, i32 -1264112947, i32 -1585954261
  store i32 %201, i32* %switchVar
  br label %loopEnd

for.body12:                                       ; preds = %loopEntry
  %202 = load i32*, i32** %arr, align 8, !dbg !71
  %203 = load i32, i32* %i8, align 4, !dbg !74
  %idxprom13 = sext i32 %203 to i64, !dbg !71
  %arrayidx14 = getelementptr inbounds i32, i32* %202, i64 %idxprom13, !dbg !71
  %204 = load i32, i32* %arrayidx14, align 4, !dbg !71
  %205 = load i32, i32* %target, align 4, !dbg !75
  %cmp15 = icmp eq i32 %204, %205, !dbg !76
  %206 = select i1 %cmp15, i32 -542267570, i32 -2011780209
  store i32 %206, i32* %switchVar
  br label %loopEnd

if.then17:                                        ; preds = %loopEntry
  %207 = load i32, i32* %i8, align 4, !dbg !77
  store i32 %207, i32* %found_index, align 4, !dbg !79
  store i32 -1585954261, i32* %switchVar
  br label %loopEnd

if.end18:                                         ; preds = %loopEntry
  store i32 -1345557046, i32* %switchVar
  br label %loopEnd

for.inc19:                                        ; preds = %loopEntry
  %208 = load i32, i32* %i8, align 4, !dbg !80
  %209 = sub i32 0, %208
  %210 = sub i32 0, 1
  %211 = add i32 %209, %210
  %212 = sub i32 0, %211
  %inc20 = add nsw i32 %208, 1, !dbg !80
  store i32 %212, i32* %i8, align 4, !dbg !80
  store i32 1025312991, i32* %switchVar
  br label %loopEnd

for.end21:                                        ; preds = %loopEntry
  %213 = load i32, i32* %found_index, align 4, !dbg !81
  store i32 %213, i32* @result, align 4, !dbg !82
  %214 = load i32*, i32** %arr, align 8, !dbg !83
  %215 = bitcast i32* %214 to i8*, !dbg !83
  call void @free(i8* %215), !dbg !84
  %call22 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !85
  store i32 0, i32* %retval, align 4, !dbg !86
  store i32 -1198951376, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %216 = load i32, i32* %retval, align 4, !dbg !87
  ret i32 %216, !dbg !87

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !28
  store i32 -2013693450, i32* %switchVar
  br label %loopEnd

originalBB23alteredBB:                            ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !42
  store i32 -1002449256, i32* %switchVar
  br label %loopEnd

originalBB27alteredBB:                            ; preds = %loopEntry
  %217 = load i32, i32* %i, align 4, !dbg !59
  %218 = sub i32 0, 1
  %219 = add i32 %217, %218
  %_ = sub i32 %217, 1
  %gen = mul i32 %219, 1
  %_28 = shl i32 %217, 1
  %220 = sub i32 0, -729713267
  %221 = sub i32 %220, %217
  %222 = add i32 %221, -729713267
  %_29 = sub i32 0, %217
  %223 = add i32 %222, 873171068
  %224 = add i32 %223, 1
  %225 = sub i32 %224, 873171068
  %gen30 = add i32 %222, 1
  %226 = sub i32 %217, 732573032
  %227 = add i32 %226, 1
  %228 = add i32 %227, 732573032
  %incalteredBB = add nsw i32 %217, 1, !dbg !59
  store i32 %228, i32* %i, align 4, !dbg !59
  store i32 -1566152475, i32* %switchVar
  br label %loopEnd

originalBB34alteredBB:                            ; preds = %loopEntry
  %229 = load i32, i32* %i8, align 4, !dbg !67
  %230 = load i32, i32* %count, align 4, !dbg !69
  %cmp10alteredBB = icmp slt i32 %229, %230, !dbg !70
  store i32 -2137552789, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB34alteredBB, %originalBB27alteredBB, %originalBB23alteredBB, %originalBBalteredBB, %for.end21, %for.inc19, %if.end18, %if.then17, %for.body12, %originalBBpart236, %originalBB34, %for.cond9, %for.end, %originalBBpart232, %originalBB27, %for.inc, %for.body, %for.cond, %if.end2, %originalBBpart225, %originalBB23, %if.then1, %if.end, %originalBBpart2, %originalBB, %if.then, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 22, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !9, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/searching/linear_search_42.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !{!0}
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/searching/linear_search_42.c", directory: "/CC-Artifact")
!11 = !{i32 7, !"Dwarf Version", i32 4}
!12 = !{i32 2, !"Debug Info Version", i32 3}
!13 = !{i32 1, !"wchar_size", i32 4}
!14 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!15 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 29, type: !16, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{!7, !7, !18}
!18 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !19, size: 64)
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 64)
!20 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!21 = !DILocalVariable(name: "argc", arg: 1, scope: !15, file: !10, line: 29, type: !7)
!22 = !DILocation(line: 29, column: 14, scope: !15)
!23 = !DILocalVariable(name: "argv", arg: 2, scope: !15, file: !10, line: 29, type: !18)
!24 = !DILocation(line: 29, column: 26, scope: !15)
!25 = !DILocation(line: 30, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !15, file: !10, line: 30, column: 9)
!27 = !DILocation(line: 30, column: 14, scope: !26)
!28 = !DILocation(line: 31, column: 9, scope: !29)
!29 = distinct !DILexicalBlock(scope: !26, file: !10, line: 30, column: 20)
!30 = !DILocalVariable(name: "count", scope: !15, file: !10, line: 34, type: !7)
!31 = !DILocation(line: 34, column: 9, scope: !15)
!32 = !DILocation(line: 34, column: 17, scope: !15)
!33 = !DILocation(line: 34, column: 22, scope: !15)
!34 = !DILocalVariable(name: "arr", scope: !15, file: !10, line: 36, type: !6)
!35 = !DILocation(line: 36, column: 10, scope: !15)
!36 = !DILocation(line: 36, column: 48, scope: !15)
!37 = !DILocation(line: 36, column: 54, scope: !15)
!38 = !DILocation(line: 36, column: 24, scope: !15)
!39 = !DILocation(line: 36, column: 16, scope: !15)
!40 = !DILocation(line: 37, column: 10, scope: !41)
!41 = distinct !DILexicalBlock(scope: !15, file: !10, line: 37, column: 9)
!42 = !DILocation(line: 38, column: 9, scope: !43)
!43 = distinct !DILexicalBlock(scope: !41, file: !10, line: 37, column: 15)
!44 = !DILocalVariable(name: "i", scope: !45, file: !10, line: 42, type: !7)
!45 = distinct !DILexicalBlock(scope: !15, file: !10, line: 42, column: 5)
!46 = !DILocation(line: 42, column: 14, scope: !45)
!47 = !DILocation(line: 42, column: 21, scope: !48)
!48 = distinct !DILexicalBlock(scope: !45, file: !10, line: 42, column: 5)
!49 = !DILocation(line: 42, column: 25, scope: !48)
!50 = !DILocation(line: 42, column: 23, scope: !48)
!51 = !DILocation(line: 43, column: 23, scope: !52)
!52 = distinct !DILexicalBlock(scope: !48, file: !10, line: 42, column: 37)
!53 = !DILocation(line: 43, column: 28, scope: !52)
!54 = !DILocation(line: 43, column: 30, scope: !52)
!55 = !DILocation(line: 43, column: 18, scope: !52)
!56 = !DILocation(line: 43, column: 9, scope: !52)
!57 = !DILocation(line: 43, column: 13, scope: !52)
!58 = !DILocation(line: 43, column: 16, scope: !52)
!59 = !DILocation(line: 42, column: 32, scope: !48)
!60 = !DILocalVariable(name: "target", scope: !15, file: !10, line: 47, type: !7)
!61 = !DILocation(line: 47, column: 9, scope: !15)
!62 = !DILocalVariable(name: "found_index", scope: !15, file: !10, line: 48, type: !7)
!63 = !DILocation(line: 48, column: 9, scope: !15)
!64 = !DILocalVariable(name: "i", scope: !65, file: !10, line: 49, type: !7)
!65 = distinct !DILexicalBlock(scope: !15, file: !10, line: 49, column: 5)
!66 = !DILocation(line: 49, column: 14, scope: !65)
!67 = !DILocation(line: 49, column: 21, scope: !68)
!68 = distinct !DILexicalBlock(scope: !65, file: !10, line: 49, column: 5)
!69 = !DILocation(line: 49, column: 25, scope: !68)
!70 = !DILocation(line: 49, column: 23, scope: !68)
!71 = !DILocation(line: 50, column: 13, scope: !72)
!72 = distinct !DILexicalBlock(scope: !73, file: !10, line: 50, column: 13)
!73 = distinct !DILexicalBlock(scope: !68, file: !10, line: 49, column: 37)
!74 = !DILocation(line: 50, column: 17, scope: !72)
!75 = !DILocation(line: 50, column: 23, scope: !72)
!76 = !DILocation(line: 50, column: 20, scope: !72)
!77 = !DILocation(line: 51, column: 27, scope: !78)
!78 = distinct !DILexicalBlock(scope: !72, file: !10, line: 50, column: 31)
!79 = !DILocation(line: 51, column: 25, scope: !78)
!80 = !DILocation(line: 49, column: 32, scope: !68)
!81 = !DILocation(line: 57, column: 14, scope: !15)
!82 = !DILocation(line: 57, column: 12, scope: !15)
!83 = !DILocation(line: 59, column: 10, scope: !15)
!84 = !DILocation(line: 59, column: 5, scope: !15)
!85 = !DILocation(line: 61, column: 5, scope: !15)
!86 = !DILocation(line: 63, column: 5, scope: !15)
!87 = !DILocation(line: 64, column: 1, scope: !15)
