; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/metrics/divisible_by_7_count.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/metrics/divisible_by_7_count.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !12 {
entry:
  %.reg2mem47 = alloca i32
  %cmp.reg2mem = alloca i1
  %value.reg2mem = alloca i32*
  %i.reg2mem = alloca i32*
  %div7_count.reg2mem = alloca i32*
  %argv.addr.reg2mem = alloca i8***
  %argc.addr.reg2mem = alloca i32*
  %retval.reg2mem = alloca i32*
  %.reg2mem26 = alloca i1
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
  store i1 %8, i1* %.reg2mem26
  %switchVar = alloca i32
  store i32 67294012, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar25 = load i32, i32* %switchVar
  switch i32 %switchVar25, label %switchDefault [
    i32 67294012, label %first
    i32 73307210, label %originalBB
    i32 287523614, label %originalBBpart2
    i32 924496198, label %if.then
    i32 -417800961, label %if.end
    i32 -1595413391, label %for.cond
    i32 -1497449637, label %for.body
    i32 -1358204484, label %if.then3
    i32 1881042477, label %originalBB7
    i32 626940331, label %originalBBpart215
    i32 247375796, label %if.end4
    i32 570745910, label %for.inc
    i32 -1542468703, label %for.end
    i32 191078069, label %originalBB17
    i32 -393241220, label %originalBBpart219
    i32 -2005250303, label %return
    i32 1714832439, label %originalBB21
    i32 -57730571, label %originalBBpart223
    i32 -290373927, label %originalBBalteredBB
    i32 -1586528752, label %originalBB7alteredBB
    i32 1065878911, label %originalBB17alteredBB
    i32 212418166, label %originalBB21alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload27 = load volatile i1, i1* %.reg2mem26
  %9 = xor i1 %.reload, true
  %10 = xor i1 %.reload27, true
  %11 = xor i1 false, true
  %12 = and i1 %9, false
  %13 = and i1 %.reload, %11
  %14 = and i1 %10, false
  %15 = and i1 %.reload27, %11
  %16 = or i1 %12, %13
  %17 = or i1 %14, %15
  %18 = xor i1 %16, %17
  %19 = or i1 %9, %10
  %20 = xor i1 %19, true
  %21 = or i1 false, %11
  %22 = and i1 %20, %21
  %23 = or i1 %18, %22
  %24 = or i1 %.reload, %.reload27
  %25 = select i1 %23, i32 73307210, i32 -290373927
  store i32 %25, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %retval = alloca i32, align 4
  store i32* %retval, i32** %retval.reg2mem
  %argc.addr = alloca i32, align 4
  store i32* %argc.addr, i32** %argc.addr.reg2mem
  %argv.addr = alloca i8**, align 8
  store i8*** %argv.addr, i8**** %argv.addr.reg2mem
  %div7_count = alloca i32, align 4
  store i32* %div7_count, i32** %div7_count.reg2mem
  %i = alloca i32, align 4
  store i32* %i, i32** %i.reg2mem
  %value = alloca i32, align 4
  store i32* %value, i32** %value.reg2mem
  %retval.reload32 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload32, align 4
  %argc.addr.reload34 = load volatile i32*, i32** %argc.addr.reg2mem
  store i32 %argc, i32* %argc.addr.reload34, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  %argv.addr.reload35 = load volatile i8***, i8**** %argv.addr.reg2mem
  store i8** %argv, i8*** %argv.addr.reload35, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %argc.addr.reload33 = load volatile i32*, i32** %argc.addr.reg2mem
  %26 = load i32, i32* %argc.addr.reload33, align 4, !dbg !22
  %cmp = icmp sle i32 %26, 1, !dbg !24
  store i1 %cmp, i1* %cmp.reg2mem
  %27 = load i32, i32* @x
  %28 = load i32, i32* @y
  %29 = add i32 %27, -595084169
  %30 = sub i32 %29, 1
  %31 = sub i32 %30, -595084169
  %32 = sub i32 %27, 1
  %33 = mul i32 %27, %31
  %34 = urem i32 %33, 2
  %35 = icmp eq i32 %34, 0
  %36 = icmp slt i32 %28, 10
  %37 = and i1 %35, %36
  %38 = xor i1 %35, %36
  %39 = or i1 %37, %38
  %40 = or i1 %35, %36
  %41 = select i1 %39, i32 287523614, i32 -290373927
  store i32 %41, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %42 = select i1 %cmp.reload, i32 924496198, i32 -417800961
  store i32 %42, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %retval.reload31 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload31, align 4, !dbg !25
  store i32 -2005250303, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %div7_count, metadata !27, metadata !DIExpression()), !dbg !28
  %div7_count.reload41 = load volatile i32*, i32** %div7_count.reg2mem
  store i32 0, i32* %div7_count.reload41, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %i, metadata !29, metadata !DIExpression()), !dbg !31
  %i.reload45 = load volatile i32*, i32** %i.reg2mem
  store i32 1, i32* %i.reload45, align 4, !dbg !31
  store i32 -1595413391, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %i.reload44 = load volatile i32*, i32** %i.reg2mem
  %43 = load i32, i32* %i.reload44, align 4, !dbg !32
  %argc.addr.reload = load volatile i32*, i32** %argc.addr.reg2mem
  %44 = load i32, i32* %argc.addr.reload, align 4, !dbg !34
  %cmp1 = icmp slt i32 %43, %44, !dbg !35
  %45 = select i1 %cmp1, i32 -1497449637, i32 -1542468703
  store i32 %45, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !36, metadata !DIExpression()), !dbg !38
  %argv.addr.reload = load volatile i8***, i8**** %argv.addr.reg2mem
  %46 = load i8**, i8*** %argv.addr.reload, align 8, !dbg !39
  %i.reload43 = load volatile i32*, i32** %i.reg2mem
  %47 = load i32, i32* %i.reload43, align 4, !dbg !40
  %idxprom = sext i32 %47 to i64, !dbg !39
  %arrayidx = getelementptr inbounds i8*, i8** %46, i64 %idxprom, !dbg !39
  %48 = load i8*, i8** %arrayidx, align 8, !dbg !39
  %call = call i32 @atoi(i8* %48), !dbg !41
  %value.reload46 = load volatile i32*, i32** %value.reg2mem
  store i32 %call, i32* %value.reload46, align 4, !dbg !38
  %value.reload = load volatile i32*, i32** %value.reg2mem
  %49 = load i32, i32* %value.reload, align 4, !dbg !42
  %rem = srem i32 %49, 7, !dbg !44
  %cmp2 = icmp eq i32 %rem, 0, !dbg !45
  %50 = select i1 %cmp2, i32 -1358204484, i32 247375796
  store i32 %50, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  %51 = load i32, i32* @x
  %52 = load i32, i32* @y
  %53 = sub i32 0, 1
  %54 = add i32 %51, %53
  %55 = sub i32 %51, 1
  %56 = mul i32 %51, %54
  %57 = urem i32 %56, 2
  %58 = icmp eq i32 %57, 0
  %59 = icmp slt i32 %52, 10
  %60 = xor i1 %58, true
  %61 = xor i1 %59, true
  %62 = xor i1 true, true
  %63 = and i1 %60, true
  %64 = and i1 %58, %62
  %65 = and i1 %61, true
  %66 = and i1 %59, %62
  %67 = or i1 %63, %64
  %68 = or i1 %65, %66
  %69 = xor i1 %67, %68
  %70 = or i1 %60, %61
  %71 = xor i1 %70, true
  %72 = or i1 true, %62
  %73 = and i1 %71, %72
  %74 = or i1 %69, %73
  %75 = or i1 %58, %59
  %76 = select i1 %74, i32 1881042477, i32 -1586528752
  store i32 %76, i32* %switchVar
  br label %loopEnd

originalBB7:                                      ; preds = %loopEntry
  %div7_count.reload40 = load volatile i32*, i32** %div7_count.reg2mem
  %77 = load i32, i32* %div7_count.reload40, align 4, !dbg !46
  %78 = sub i32 0, %77
  %79 = sub i32 0, 1
  %80 = add i32 %78, %79
  %81 = sub i32 0, %80
  %inc = add nsw i32 %77, 1, !dbg !46
  %div7_count.reload39 = load volatile i32*, i32** %div7_count.reg2mem
  store i32 %81, i32* %div7_count.reload39, align 4, !dbg !46
  %82 = load i32, i32* @x
  %83 = load i32, i32* @y
  %84 = sub i32 0, 1
  %85 = add i32 %82, %84
  %86 = sub i32 %82, 1
  %87 = mul i32 %82, %85
  %88 = urem i32 %87, 2
  %89 = icmp eq i32 %88, 0
  %90 = icmp slt i32 %83, 10
  %91 = xor i1 %89, true
  %92 = xor i1 %90, true
  %93 = xor i1 false, true
  %94 = and i1 %91, false
  %95 = and i1 %89, %93
  %96 = and i1 %92, false
  %97 = and i1 %90, %93
  %98 = or i1 %94, %95
  %99 = or i1 %96, %97
  %100 = xor i1 %98, %99
  %101 = or i1 %91, %92
  %102 = xor i1 %101, true
  %103 = or i1 false, %93
  %104 = and i1 %102, %103
  %105 = or i1 %100, %104
  %106 = or i1 %89, %90
  %107 = select i1 %105, i32 626940331, i32 -1586528752
  store i32 %107, i32* %switchVar
  br label %loopEnd

originalBBpart215:                                ; preds = %loopEntry
  store i32 247375796, i32* %switchVar
  br label %loopEnd

if.end4:                                          ; preds = %loopEntry
  store i32 570745910, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %i.reload42 = load volatile i32*, i32** %i.reg2mem
  %108 = load i32, i32* %i.reload42, align 4, !dbg !48
  %109 = sub i32 0, %108
  %110 = sub i32 0, 1
  %111 = add i32 %109, %110
  %112 = sub i32 0, %111
  %inc5 = add nsw i32 %108, 1, !dbg !48
  %i.reload = load volatile i32*, i32** %i.reg2mem
  store i32 %112, i32* %i.reload, align 4, !dbg !48
  store i32 -1595413391, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %113 = load i32, i32* @x
  %114 = load i32, i32* @y
  %115 = sub i32 0, 1
  %116 = add i32 %113, %115
  %117 = sub i32 %113, 1
  %118 = mul i32 %113, %116
  %119 = urem i32 %118, 2
  %120 = icmp eq i32 %119, 0
  %121 = icmp slt i32 %114, 10
  %122 = and i1 %120, %121
  %123 = xor i1 %120, %121
  %124 = or i1 %122, %123
  %125 = or i1 %120, %121
  %126 = select i1 %124, i32 191078069, i32 1065878911
  store i32 %126, i32* %switchVar
  br label %loopEnd

originalBB17:                                     ; preds = %loopEntry
  %div7_count.reload38 = load volatile i32*, i32** %div7_count.reg2mem
  %127 = load i32, i32* %div7_count.reload38, align 4, !dbg !49
  store i32 %127, i32* @result, align 4, !dbg !50
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !51
  %retval.reload30 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload30, align 4, !dbg !52
  %128 = load i32, i32* @x
  %129 = load i32, i32* @y
  %130 = sub i32 0, 1
  %131 = add i32 %128, %130
  %132 = sub i32 %128, 1
  %133 = mul i32 %128, %131
  %134 = urem i32 %133, 2
  %135 = icmp eq i32 %134, 0
  %136 = icmp slt i32 %129, 10
  %137 = xor i1 %135, true
  %138 = xor i1 %136, true
  %139 = xor i1 false, true
  %140 = and i1 %137, false
  %141 = and i1 %135, %139
  %142 = and i1 %138, false
  %143 = and i1 %136, %139
  %144 = or i1 %140, %141
  %145 = or i1 %142, %143
  %146 = xor i1 %144, %145
  %147 = or i1 %137, %138
  %148 = xor i1 %147, true
  %149 = or i1 false, %139
  %150 = and i1 %148, %149
  %151 = or i1 %146, %150
  %152 = or i1 %135, %136
  %153 = select i1 %151, i32 -393241220, i32 1065878911
  store i32 %153, i32* %switchVar
  br label %loopEnd

originalBBpart219:                                ; preds = %loopEntry
  store i32 -2005250303, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %154 = load i32, i32* @x
  %155 = load i32, i32* @y
  %156 = sub i32 %154, -1804524373
  %157 = sub i32 %156, 1
  %158 = add i32 %157, -1804524373
  %159 = sub i32 %154, 1
  %160 = mul i32 %154, %158
  %161 = urem i32 %160, 2
  %162 = icmp eq i32 %161, 0
  %163 = icmp slt i32 %155, 10
  %164 = xor i1 %162, true
  %165 = xor i1 %163, true
  %166 = xor i1 true, true
  %167 = and i1 %164, true
  %168 = and i1 %162, %166
  %169 = and i1 %165, true
  %170 = and i1 %163, %166
  %171 = or i1 %167, %168
  %172 = or i1 %169, %170
  %173 = xor i1 %171, %172
  %174 = or i1 %164, %165
  %175 = xor i1 %174, true
  %176 = or i1 true, %166
  %177 = and i1 %175, %176
  %178 = or i1 %173, %177
  %179 = or i1 %162, %163
  %180 = select i1 %178, i32 1714832439, i32 212418166
  store i32 %180, i32* %switchVar
  br label %loopEnd

originalBB21:                                     ; preds = %loopEntry
  %retval.reload29 = load volatile i32*, i32** %retval.reg2mem
  %181 = load i32, i32* %retval.reload29, align 4, !dbg !53
  store i32 %181, i32* %.reg2mem47
  %182 = load i32, i32* @x
  %183 = load i32, i32* @y
  %184 = sub i32 0, 1
  %185 = add i32 %182, %184
  %186 = sub i32 %182, 1
  %187 = mul i32 %182, %185
  %188 = urem i32 %187, 2
  %189 = icmp eq i32 %188, 0
  %190 = icmp slt i32 %183, 10
  %191 = xor i1 %189, true
  %192 = xor i1 %190, true
  %193 = xor i1 true, true
  %194 = and i1 %191, true
  %195 = and i1 %189, %193
  %196 = and i1 %192, true
  %197 = and i1 %190, %193
  %198 = or i1 %194, %195
  %199 = or i1 %196, %197
  %200 = xor i1 %198, %199
  %201 = or i1 %191, %192
  %202 = xor i1 %201, true
  %203 = or i1 true, %193
  %204 = and i1 %202, %203
  %205 = or i1 %200, %204
  %206 = or i1 %189, %190
  %207 = select i1 %205, i32 -57730571, i32 212418166
  store i32 %207, i32* %switchVar
  br label %loopEnd

originalBBpart223:                                ; preds = %loopEntry
  %.reload48 = load volatile i32, i32* %.reg2mem47
  ret i32 %.reload48, !dbg !53

originalBBalteredBB:                              ; preds = %loopEntry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %div7_countalteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %valuealteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !54, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !60, metadata !DIExpression()), !dbg !21
  %208 = load i32, i32* %argc.addralteredBB, align 4, !dbg !22
  %cmpalteredBB = icmp sle i32 %208, 1, !dbg !24
  store i32 73307210, i32* %switchVar
  br label %loopEnd

originalBB7alteredBB:                             ; preds = %loopEntry
  %div7_count.reload37 = load volatile i32*, i32** %div7_count.reg2mem
  %209 = load i32, i32* %div7_count.reload37, align 4, !dbg !46
  %_ = shl i32 %209, 1
  %210 = sub i32 0, -1188079698
  %211 = sub i32 %210, %209
  %212 = add i32 %211, -1188079698
  %_8 = sub i32 0, %209
  %213 = sub i32 0, 1
  %214 = sub i32 %212, %213
  %gen = add i32 %212, 1
  %215 = sub i32 0, 1
  %216 = add i32 %209, %215
  %_9 = sub i32 %209, 1
  %gen10 = mul i32 %216, 1
  %_11 = shl i32 %209, 1
  %217 = add i32 0, -686632661
  %218 = sub i32 %217, %209
  %219 = sub i32 %218, -686632661
  %_12 = sub i32 0, %209
  %220 = sub i32 0, 1
  %221 = sub i32 %219, %220
  %gen13 = add i32 %219, 1
  %222 = sub i32 %209, -287755021
  %223 = add i32 %222, 1
  %224 = add i32 %223, -287755021
  %incalteredBB = add nsw i32 %209, 1, !dbg !46
  %div7_count.reload36 = load volatile i32*, i32** %div7_count.reg2mem
  store i32 %224, i32* %div7_count.reload36, align 4, !dbg !46
  store i32 1881042477, i32* %switchVar
  br label %loopEnd

originalBB17alteredBB:                            ; preds = %loopEntry
  %div7_count.reload = load volatile i32*, i32** %div7_count.reg2mem
  %225 = load i32, i32* %div7_count.reload, align 4, !dbg !49
  store i32 %225, i32* @result, align 4, !dbg !50
  %call6alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !51
  %retval.reload28 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload28, align 4, !dbg !52
  store i32 191078069, i32* %switchVar
  br label %loopEnd

originalBB21alteredBB:                            ; preds = %loopEntry
  %retval.reload = load volatile i32*, i32** %retval.reg2mem
  %226 = load i32, i32* %retval.reload, align 4, !dbg !53
  store i32 1714832439, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB21alteredBB, %originalBB17alteredBB, %originalBB7alteredBB, %originalBBalteredBB, %originalBB21, %return, %originalBBpart219, %originalBB17, %for.end, %for.inc, %if.end4, %originalBBpart215, %originalBB7, %if.then3, %for.body, %for.cond, %if.end, %if.then, %originalBBpart2, %originalBB, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 17, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/metrics/divisible_by_7_count.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/metrics/divisible_by_7_count.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 22, type: !13, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 22, type: !7)
!19 = !DILocation(line: 22, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 22, type: !15)
!21 = !DILocation(line: 22, column: 26, scope: !12)
!22 = !DILocation(line: 23, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 23, column: 9)
!24 = !DILocation(line: 23, column: 14, scope: !23)
!25 = !DILocation(line: 24, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 23, column: 20)
!27 = !DILocalVariable(name: "div7_count", scope: !12, file: !6, line: 27, type: !7)
!28 = !DILocation(line: 27, column: 9, scope: !12)
!29 = !DILocalVariable(name: "i", scope: !30, file: !6, line: 29, type: !7)
!30 = distinct !DILexicalBlock(scope: !12, file: !6, line: 29, column: 5)
!31 = !DILocation(line: 29, column: 14, scope: !30)
!32 = !DILocation(line: 29, column: 21, scope: !33)
!33 = distinct !DILexicalBlock(scope: !30, file: !6, line: 29, column: 5)
!34 = !DILocation(line: 29, column: 25, scope: !33)
!35 = !DILocation(line: 29, column: 23, scope: !33)
!36 = !DILocalVariable(name: "value", scope: !37, file: !6, line: 30, type: !7)
!37 = distinct !DILexicalBlock(scope: !33, file: !6, line: 29, column: 36)
!38 = !DILocation(line: 30, column: 13, scope: !37)
!39 = !DILocation(line: 30, column: 26, scope: !37)
!40 = !DILocation(line: 30, column: 31, scope: !37)
!41 = !DILocation(line: 30, column: 21, scope: !37)
!42 = !DILocation(line: 31, column: 13, scope: !43)
!43 = distinct !DILexicalBlock(scope: !37, file: !6, line: 31, column: 13)
!44 = !DILocation(line: 31, column: 19, scope: !43)
!45 = !DILocation(line: 31, column: 23, scope: !43)
!46 = !DILocation(line: 32, column: 23, scope: !47)
!47 = distinct !DILexicalBlock(scope: !43, file: !6, line: 31, column: 29)
!48 = !DILocation(line: 29, column: 31, scope: !33)
!49 = !DILocation(line: 37, column: 14, scope: !12)
!50 = !DILocation(line: 37, column: 12, scope: !12)
!51 = !DILocation(line: 39, column: 5, scope: !12)
!52 = !DILocation(line: 41, column: 5, scope: !12)
!53 = !DILocation(line: 42, column: 1, scope: !12)
!54 = !DILocalVariable(name: "argc", arg: 1, scope: !55, file: !6, line: 22, type: !7)
!55 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 22, type: !13, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !56, retainedNodes: !4)
!56 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !57, splitDebugInlining: false, nameTableKind: None)
!57 = !{!58}
!58 = !DIGlobalVariableExpression(var: !59, expr: !DIExpression())
!59 = distinct !DIGlobalVariable(name: "result", scope: !56, file: !6, line: 17, type: !7, isLocal: false, isDefinition: true)
!60 = !DILocalVariable(name: "argv", arg: 2, scope: !55, file: !6, line: 22, type: !15)
