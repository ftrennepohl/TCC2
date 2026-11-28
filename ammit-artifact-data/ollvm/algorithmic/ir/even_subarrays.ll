; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/even_subarrays.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/even_subarrays.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !12 {
entry:
  %.reg2mem45 = alloca i32
  %cmp1.reg2mem = alloca i1
  %cmp.reg2mem = alloca i1
  %value.reg2mem = alloca i32*
  %i.reg2mem = alloca i32*
  %length.reg2mem = alloca i32*
  %total.reg2mem = alloca i32*
  %n.reg2mem = alloca i32*
  %argv.addr.reg2mem = alloca i8***
  %argc.addr.reg2mem = alloca i32*
  %retval.reg2mem = alloca i32*
  %.reg2mem20 = alloca i1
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
  store i1 %8, i1* %.reg2mem20
  %switchVar = alloca i32
  store i32 663546065, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar19 = load i32, i32* %switchVar
  switch i32 %switchVar19, label %switchDefault [
    i32 663546065, label %first
    i32 -2074273380, label %originalBB
    i32 -491992079, label %originalBBpart2
    i32 1823299396, label %if.then
    i32 1330838945, label %originalBB7
    i32 -2143200028, label %originalBBpart29
    i32 -1888113466, label %if.end
    i32 1456709191, label %for.cond
    i32 2140092414, label %originalBB11
    i32 -775514863, label %originalBBpart213
    i32 1512943345, label %for.body
    i32 -1139772815, label %if.then3
    i32 1641024949, label %if.else
    i32 2135510032, label %if.end4
    i32 1525273575, label %for.inc
    i32 2045622533, label %for.end
    i32 1402675797, label %return
    i32 1011834266, label %originalBB15
    i32 1099564229, label %originalBBpart217
    i32 -1206574856, label %originalBBalteredBB
    i32 -1845418918, label %originalBB7alteredBB
    i32 1639499310, label %originalBB11alteredBB
    i32 -1146480749, label %originalBB15alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload21 = load volatile i1, i1* %.reg2mem20
  %9 = and i1 %.reload, %.reload21
  %10 = xor i1 %.reload, %.reload21
  %11 = or i1 %9, %10
  %12 = or i1 %.reload, %.reload21
  %13 = select i1 %11, i32 -2074273380, i32 -1206574856
  store i32 %13, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %retval = alloca i32, align 4
  store i32* %retval, i32** %retval.reg2mem
  %argc.addr = alloca i32, align 4
  store i32* %argc.addr, i32** %argc.addr.reg2mem
  %argv.addr = alloca i8**, align 8
  store i8*** %argv.addr, i8**** %argv.addr.reg2mem
  %n = alloca i32, align 4
  store i32* %n, i32** %n.reg2mem
  %total = alloca i32, align 4
  store i32* %total, i32** %total.reg2mem
  %length = alloca i32, align 4
  store i32* %length, i32** %length.reg2mem
  %i = alloca i32, align 4
  store i32* %i, i32** %i.reg2mem
  %value = alloca i32, align 4
  store i32* %value, i32** %value.reg2mem
  %retval.reload26 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload26, align 4
  %argc.addr.reload28 = load volatile i32*, i32** %argc.addr.reg2mem
  store i32 %argc, i32* %argc.addr.reload28, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  %argv.addr.reload29 = load volatile i8***, i8**** %argv.addr.reg2mem
  store i8** %argv, i8*** %argv.addr.reload29, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %argc.addr.reload27 = load volatile i32*, i32** %argc.addr.reg2mem
  %14 = load i32, i32* %argc.addr.reload27, align 4, !dbg !22
  %cmp = icmp sle i32 %14, 1, !dbg !24
  store i1 %cmp, i1* %cmp.reg2mem
  %15 = load i32, i32* @x
  %16 = load i32, i32* @y
  %17 = sub i32 %15, -2030931891
  %18 = sub i32 %17, 1
  %19 = add i32 %18, -2030931891
  %20 = sub i32 %15, 1
  %21 = mul i32 %15, %19
  %22 = urem i32 %21, 2
  %23 = icmp eq i32 %22, 0
  %24 = icmp slt i32 %16, 10
  %25 = xor i1 %23, true
  %26 = xor i1 %24, true
  %27 = xor i1 false, true
  %28 = and i1 %25, false
  %29 = and i1 %23, %27
  %30 = and i1 %26, false
  %31 = and i1 %24, %27
  %32 = or i1 %28, %29
  %33 = or i1 %30, %31
  %34 = xor i1 %32, %33
  %35 = or i1 %25, %26
  %36 = xor i1 %35, true
  %37 = or i1 false, %27
  %38 = and i1 %36, %37
  %39 = or i1 %34, %38
  %40 = or i1 %23, %24
  %41 = select i1 %39, i32 -491992079, i32 -1206574856
  store i32 %41, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %42 = select i1 %cmp.reload, i32 1823299396, i32 -1888113466
  store i32 %42, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %43 = load i32, i32* @x
  %44 = load i32, i32* @y
  %45 = sub i32 %43, -112643586
  %46 = sub i32 %45, 1
  %47 = add i32 %46, -112643586
  %48 = sub i32 %43, 1
  %49 = mul i32 %43, %47
  %50 = urem i32 %49, 2
  %51 = icmp eq i32 %50, 0
  %52 = icmp slt i32 %44, 10
  %53 = xor i1 %51, true
  %54 = xor i1 %52, true
  %55 = xor i1 false, true
  %56 = and i1 %53, false
  %57 = and i1 %51, %55
  %58 = and i1 %54, false
  %59 = and i1 %52, %55
  %60 = or i1 %56, %57
  %61 = or i1 %58, %59
  %62 = xor i1 %60, %61
  %63 = or i1 %53, %54
  %64 = xor i1 %63, true
  %65 = or i1 false, %55
  %66 = and i1 %64, %65
  %67 = or i1 %62, %66
  %68 = or i1 %51, %52
  %69 = select i1 %67, i32 1330838945, i32 -1845418918
  store i32 %69, i32* %switchVar
  br label %loopEnd

originalBB7:                                      ; preds = %loopEntry
  %retval.reload25 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload25, align 4, !dbg !25
  %70 = load i32, i32* @x
  %71 = load i32, i32* @y
  %72 = add i32 %70, -1969261796
  %73 = sub i32 %72, 1
  %74 = sub i32 %73, -1969261796
  %75 = sub i32 %70, 1
  %76 = mul i32 %70, %74
  %77 = urem i32 %76, 2
  %78 = icmp eq i32 %77, 0
  %79 = icmp slt i32 %71, 10
  %80 = xor i1 %78, true
  %81 = xor i1 %79, true
  %82 = xor i1 true, true
  %83 = and i1 %80, true
  %84 = and i1 %78, %82
  %85 = and i1 %81, true
  %86 = and i1 %79, %82
  %87 = or i1 %83, %84
  %88 = or i1 %85, %86
  %89 = xor i1 %87, %88
  %90 = or i1 %80, %81
  %91 = xor i1 %90, true
  %92 = or i1 true, %82
  %93 = and i1 %91, %92
  %94 = or i1 %89, %93
  %95 = or i1 %78, %79
  %96 = select i1 %94, i32 -2143200028, i32 -1845418918
  store i32 %96, i32* %switchVar
  br label %loopEnd

originalBBpart29:                                 ; preds = %loopEntry
  store i32 1402675797, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !27, metadata !DIExpression()), !dbg !28
  %argc.addr.reload = load volatile i32*, i32** %argc.addr.reg2mem
  %97 = load i32, i32* %argc.addr.reload, align 4, !dbg !29
  %98 = add i32 %97, 1588894407
  %99 = sub i32 %98, 1
  %100 = sub i32 %99, 1588894407
  %sub = sub nsw i32 %97, 1, !dbg !30
  %n.reload31 = load volatile i32*, i32** %n.reg2mem
  store i32 %100, i32* %n.reload31, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %total, metadata !31, metadata !DIExpression()), !dbg !32
  %total.reload34 = load volatile i32*, i32** %total.reg2mem
  store i32 0, i32* %total.reload34, align 4, !dbg !32
  call void @llvm.dbg.declare(metadata i32* %length, metadata !33, metadata !DIExpression()), !dbg !34
  %length.reload38 = load volatile i32*, i32** %length.reg2mem
  store i32 0, i32* %length.reload38, align 4, !dbg !34
  call void @llvm.dbg.declare(metadata i32* %i, metadata !35, metadata !DIExpression()), !dbg !37
  %i.reload43 = load volatile i32*, i32** %i.reg2mem
  store i32 1, i32* %i.reload43, align 4, !dbg !37
  store i32 1456709191, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %101 = load i32, i32* @x
  %102 = load i32, i32* @y
  %103 = sub i32 %101, -104485742
  %104 = sub i32 %103, 1
  %105 = add i32 %104, -104485742
  %106 = sub i32 %101, 1
  %107 = mul i32 %101, %105
  %108 = urem i32 %107, 2
  %109 = icmp eq i32 %108, 0
  %110 = icmp slt i32 %102, 10
  %111 = xor i1 %109, true
  %112 = xor i1 %110, true
  %113 = xor i1 true, true
  %114 = and i1 %111, true
  %115 = and i1 %109, %113
  %116 = and i1 %112, true
  %117 = and i1 %110, %113
  %118 = or i1 %114, %115
  %119 = or i1 %116, %117
  %120 = xor i1 %118, %119
  %121 = or i1 %111, %112
  %122 = xor i1 %121, true
  %123 = or i1 true, %113
  %124 = and i1 %122, %123
  %125 = or i1 %120, %124
  %126 = or i1 %109, %110
  %127 = select i1 %125, i32 2140092414, i32 1639499310
  store i32 %127, i32* %switchVar
  br label %loopEnd

originalBB11:                                     ; preds = %loopEntry
  %i.reload42 = load volatile i32*, i32** %i.reg2mem
  %128 = load i32, i32* %i.reload42, align 4, !dbg !38
  %n.reload30 = load volatile i32*, i32** %n.reg2mem
  %129 = load i32, i32* %n.reload30, align 4, !dbg !40
  %cmp1 = icmp sle i32 %128, %129, !dbg !41
  store i1 %cmp1, i1* %cmp1.reg2mem
  %130 = load i32, i32* @x
  %131 = load i32, i32* @y
  %132 = sub i32 0, 1
  %133 = add i32 %130, %132
  %134 = sub i32 %130, 1
  %135 = mul i32 %130, %133
  %136 = urem i32 %135, 2
  %137 = icmp eq i32 %136, 0
  %138 = icmp slt i32 %131, 10
  %139 = and i1 %137, %138
  %140 = xor i1 %137, %138
  %141 = or i1 %139, %140
  %142 = or i1 %137, %138
  %143 = select i1 %141, i32 -775514863, i32 1639499310
  store i32 %143, i32* %switchVar
  br label %loopEnd

originalBBpart213:                                ; preds = %loopEntry
  %cmp1.reload = load volatile i1, i1* %cmp1.reg2mem
  %144 = select i1 %cmp1.reload, i32 1512943345, i32 2045622533
  store i32 %144, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !42, metadata !DIExpression()), !dbg !44
  %argv.addr.reload = load volatile i8***, i8**** %argv.addr.reg2mem
  %145 = load i8**, i8*** %argv.addr.reload, align 8, !dbg !45
  %i.reload41 = load volatile i32*, i32** %i.reg2mem
  %146 = load i32, i32* %i.reload41, align 4, !dbg !46
  %idxprom = sext i32 %146 to i64, !dbg !45
  %arrayidx = getelementptr inbounds i8*, i8** %145, i64 %idxprom, !dbg !45
  %147 = load i8*, i8** %arrayidx, align 8, !dbg !45
  %call = call i32 @atoi(i8* %147), !dbg !47
  %value.reload44 = load volatile i32*, i32** %value.reg2mem
  store i32 %call, i32* %value.reload44, align 4, !dbg !44
  %value.reload = load volatile i32*, i32** %value.reg2mem
  %148 = load i32, i32* %value.reload, align 4, !dbg !48
  %149 = xor i32 1, -1
  %150 = xor i32 %148, %149
  %151 = and i32 %150, %148
  %and = and i32 %148, 1, !dbg !50
  %cmp2 = icmp eq i32 %151, 0, !dbg !51
  %152 = select i1 %cmp2, i32 -1139772815, i32 1641024949
  store i32 %152, i32* %switchVar
  br label %loopEnd

if.then3:                                         ; preds = %loopEntry
  %length.reload37 = load volatile i32*, i32** %length.reg2mem
  %153 = load i32, i32* %length.reload37, align 4, !dbg !52
  %154 = sub i32 0, 1
  %155 = sub i32 %153, %154
  %inc = add nsw i32 %153, 1, !dbg !52
  %length.reload36 = load volatile i32*, i32** %length.reg2mem
  store i32 %155, i32* %length.reload36, align 4, !dbg !52
  %length.reload35 = load volatile i32*, i32** %length.reg2mem
  %156 = load i32, i32* %length.reload35, align 4, !dbg !54
  %total.reload33 = load volatile i32*, i32** %total.reg2mem
  %157 = load i32, i32* %total.reload33, align 4, !dbg !55
  %158 = sub i32 0, %157
  %159 = sub i32 0, %156
  %160 = add i32 %158, %159
  %161 = sub i32 0, %160
  %add = add nsw i32 %157, %156, !dbg !55
  %total.reload32 = load volatile i32*, i32** %total.reg2mem
  store i32 %161, i32* %total.reload32, align 4, !dbg !55
  store i32 2135510032, i32* %switchVar
  br label %loopEnd

if.else:                                          ; preds = %loopEntry
  %length.reload = load volatile i32*, i32** %length.reg2mem
  store i32 0, i32* %length.reload, align 4, !dbg !56
  store i32 2135510032, i32* %switchVar
  br label %loopEnd

if.end4:                                          ; preds = %loopEntry
  store i32 1525273575, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %i.reload40 = load volatile i32*, i32** %i.reg2mem
  %162 = load i32, i32* %i.reload40, align 4, !dbg !58
  %163 = add i32 %162, 233702366
  %164 = add i32 %163, 1
  %165 = sub i32 %164, 233702366
  %inc5 = add nsw i32 %162, 1, !dbg !58
  %i.reload39 = load volatile i32*, i32** %i.reg2mem
  store i32 %165, i32* %i.reload39, align 4, !dbg !58
  store i32 1456709191, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %total.reload = load volatile i32*, i32** %total.reg2mem
  %166 = load i32, i32* %total.reload, align 4, !dbg !59
  store i32 %166, i32* @result, align 4, !dbg !60
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !61
  %retval.reload24 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload24, align 4, !dbg !62
  store i32 1402675797, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %167 = load i32, i32* @x
  %168 = load i32, i32* @y
  %169 = add i32 %167, -293285149
  %170 = sub i32 %169, 1
  %171 = sub i32 %170, -293285149
  %172 = sub i32 %167, 1
  %173 = mul i32 %167, %171
  %174 = urem i32 %173, 2
  %175 = icmp eq i32 %174, 0
  %176 = icmp slt i32 %168, 10
  %177 = and i1 %175, %176
  %178 = xor i1 %175, %176
  %179 = or i1 %177, %178
  %180 = or i1 %175, %176
  %181 = select i1 %179, i32 1011834266, i32 -1146480749
  store i32 %181, i32* %switchVar
  br label %loopEnd

originalBB15:                                     ; preds = %loopEntry
  %retval.reload23 = load volatile i32*, i32** %retval.reg2mem
  %182 = load i32, i32* %retval.reload23, align 4, !dbg !63
  store i32 %182, i32* %.reg2mem45
  %183 = load i32, i32* @x
  %184 = load i32, i32* @y
  %185 = sub i32 %183, 791998784
  %186 = sub i32 %185, 1
  %187 = add i32 %186, 791998784
  %188 = sub i32 %183, 1
  %189 = mul i32 %183, %187
  %190 = urem i32 %189, 2
  %191 = icmp eq i32 %190, 0
  %192 = icmp slt i32 %184, 10
  %193 = and i1 %191, %192
  %194 = xor i1 %191, %192
  %195 = or i1 %193, %194
  %196 = or i1 %191, %192
  %197 = select i1 %195, i32 1099564229, i32 -1146480749
  store i32 %197, i32* %switchVar
  br label %loopEnd

originalBBpart217:                                ; preds = %loopEntry
  %.reload46 = load volatile i32, i32* %.reg2mem45
  ret i32 %.reload46, !dbg !63

originalBBalteredBB:                              ; preds = %loopEntry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %nalteredBB = alloca i32, align 4
  %totalalteredBB = alloca i32, align 4
  %lengthalteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %valuealteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !64, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !70, metadata !DIExpression()), !dbg !21
  %198 = load i32, i32* %argc.addralteredBB, align 4, !dbg !22
  %cmpalteredBB = icmp sle i32 %198, 1, !dbg !24
  store i32 -2074273380, i32* %switchVar
  br label %loopEnd

originalBB7alteredBB:                             ; preds = %loopEntry
  %retval.reload22 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload22, align 4, !dbg !25
  store i32 1330838945, i32* %switchVar
  br label %loopEnd

originalBB11alteredBB:                            ; preds = %loopEntry
  %i.reload = load volatile i32*, i32** %i.reg2mem
  %199 = load i32, i32* %i.reload, align 4, !dbg !38
  %n.reload = load volatile i32*, i32** %n.reg2mem
  %200 = load i32, i32* %n.reload, align 4, !dbg !40
  %cmp1alteredBB = icmp sle i32 %199, %200, !dbg !41
  store i32 2140092414, i32* %switchVar
  br label %loopEnd

originalBB15alteredBB:                            ; preds = %loopEntry
  %retval.reload = load volatile i32*, i32** %retval.reg2mem
  %201 = load i32, i32* %retval.reload, align 4, !dbg !63
  store i32 1011834266, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB15alteredBB, %originalBB11alteredBB, %originalBB7alteredBB, %originalBBalteredBB, %originalBB15, %return, %for.end, %for.inc, %if.end4, %if.else, %if.then3, %for.body, %originalBBpart213, %originalBB11, %for.cond, %if.end, %originalBBpart29, %originalBB7, %if.then, %originalBBpart2, %originalBB, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 21, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/algorithmic/even_subarrays.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/algorithmic/even_subarrays.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 26, type: !13, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 26, type: !7)
!19 = !DILocation(line: 26, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 26, type: !15)
!21 = !DILocation(line: 26, column: 26, scope: !12)
!22 = !DILocation(line: 27, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 27, column: 9)
!24 = !DILocation(line: 27, column: 14, scope: !23)
!25 = !DILocation(line: 28, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 27, column: 20)
!27 = !DILocalVariable(name: "n", scope: !12, file: !6, line: 31, type: !7)
!28 = !DILocation(line: 31, column: 9, scope: !12)
!29 = !DILocation(line: 31, column: 13, scope: !12)
!30 = !DILocation(line: 31, column: 18, scope: !12)
!31 = !DILocalVariable(name: "total", scope: !12, file: !6, line: 32, type: !7)
!32 = !DILocation(line: 32, column: 9, scope: !12)
!33 = !DILocalVariable(name: "length", scope: !12, file: !6, line: 33, type: !7)
!34 = !DILocation(line: 33, column: 9, scope: !12)
!35 = !DILocalVariable(name: "i", scope: !36, file: !6, line: 35, type: !7)
!36 = distinct !DILexicalBlock(scope: !12, file: !6, line: 35, column: 5)
!37 = !DILocation(line: 35, column: 14, scope: !36)
!38 = !DILocation(line: 35, column: 21, scope: !39)
!39 = distinct !DILexicalBlock(scope: !36, file: !6, line: 35, column: 5)
!40 = !DILocation(line: 35, column: 26, scope: !39)
!41 = !DILocation(line: 35, column: 23, scope: !39)
!42 = !DILocalVariable(name: "value", scope: !43, file: !6, line: 36, type: !7)
!43 = distinct !DILexicalBlock(scope: !39, file: !6, line: 35, column: 34)
!44 = !DILocation(line: 36, column: 13, scope: !43)
!45 = !DILocation(line: 36, column: 26, scope: !43)
!46 = !DILocation(line: 36, column: 31, scope: !43)
!47 = !DILocation(line: 36, column: 21, scope: !43)
!48 = !DILocation(line: 37, column: 14, scope: !49)
!49 = distinct !DILexicalBlock(scope: !43, file: !6, line: 37, column: 13)
!50 = !DILocation(line: 37, column: 20, scope: !49)
!51 = !DILocation(line: 37, column: 25, scope: !49)
!52 = !DILocation(line: 39, column: 19, scope: !53)
!53 = distinct !DILexicalBlock(scope: !49, file: !6, line: 37, column: 31)
!54 = !DILocation(line: 40, column: 22, scope: !53)
!55 = !DILocation(line: 40, column: 19, scope: !53)
!56 = !DILocation(line: 43, column: 20, scope: !57)
!57 = distinct !DILexicalBlock(scope: !49, file: !6, line: 41, column: 16)
!58 = !DILocation(line: 35, column: 30, scope: !39)
!59 = !DILocation(line: 48, column: 14, scope: !12)
!60 = !DILocation(line: 48, column: 12, scope: !12)
!61 = !DILocation(line: 50, column: 5, scope: !12)
!62 = !DILocation(line: 52, column: 5, scope: !12)
!63 = !DILocation(line: 53, column: 1, scope: !12)
!64 = !DILocalVariable(name: "argc", arg: 1, scope: !65, file: !6, line: 26, type: !7)
!65 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 26, type: !13, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !66, retainedNodes: !4)
!66 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !67, splitDebugInlining: false, nameTableKind: None)
!67 = !{!68}
!68 = !DIGlobalVariableExpression(var: !69, expr: !DIExpression())
!69 = distinct !DIGlobalVariable(name: "result", scope: !66, file: !6, line: 21, type: !7, isLocal: false, isDefinition: true)
!70 = !DILocalVariable(name: "argv", arg: 2, scope: !65, file: !6, line: 26, type: !15)
