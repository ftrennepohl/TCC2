; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/positional/peaks.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/positional/peaks.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !12 {
entry:
  %.reg2mem80 = alloca i32
  %cmp9.reg2mem = alloca i1
  %cmp.reg2mem = alloca i1
  %right.reg2mem = alloca i32*
  %current.reg2mem = alloca i32*
  %left.reg2mem = alloca i32*
  %i.reg2mem = alloca i32*
  %count.reg2mem = alloca i32*
  %argv.addr.reg2mem = alloca i8***
  %argc.addr.reg2mem = alloca i32*
  %retval.reg2mem = alloca i32*
  %.reg2mem44 = alloca i1
  %.reg2mem = alloca i1
  %0 = load i32, i32* @x
  %1 = load i32, i32* @y
  %2 = sub i32 %0, 207330416
  %3 = sub i32 %2, 1
  %4 = add i32 %3, 207330416
  %5 = sub i32 %0, 1
  %6 = mul i32 %0, %4
  %7 = urem i32 %6, 2
  %8 = icmp eq i32 %7, 0
  store i1 %8, i1* %.reg2mem
  %9 = icmp slt i32 %1, 10
  store i1 %9, i1* %.reg2mem44
  %switchVar = alloca i32
  store i32 219076868, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar43 = load i32, i32* %switchVar
  switch i32 %switchVar43, label %switchDefault [
    i32 219076868, label %first
    i32 -747159485, label %originalBB
    i32 -807628194, label %originalBBpart2
    i32 1484265676, label %if.then
    i32 -2110002161, label %originalBB15
    i32 -886379337, label %originalBBpart217
    i32 1198610351, label %if.end
    i32 -1616235789, label %for.cond
    i32 742590615, label %for.body
    i32 920237033, label %originalBB19
    i32 137859411, label %originalBBpart237
    i32 -5125931, label %land.lhs.true
    i32 -1532813128, label %if.then11
    i32 1926752365, label %if.end12
    i32 478959892, label %for.inc
    i32 1303842789, label %for.end
    i32 346411842, label %return
    i32 -1706284575, label %originalBB39
    i32 1667464792, label %originalBBpart241
    i32 -1002290640, label %originalBBalteredBB
    i32 910981514, label %originalBB15alteredBB
    i32 -1580936795, label %originalBB19alteredBB
    i32 845642622, label %originalBB39alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload45 = load volatile i1, i1* %.reg2mem44
  %10 = and i1 %.reload, %.reload45
  %11 = xor i1 %.reload, %.reload45
  %12 = or i1 %10, %11
  %13 = or i1 %.reload, %.reload45
  %14 = select i1 %12, i32 -747159485, i32 -1002290640
  store i32 %14, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %retval = alloca i32, align 4
  store i32* %retval, i32** %retval.reg2mem
  %argc.addr = alloca i32, align 4
  store i32* %argc.addr, i32** %argc.addr.reg2mem
  %argv.addr = alloca i8**, align 8
  store i8*** %argv.addr, i8**** %argv.addr.reg2mem
  %count = alloca i32, align 4
  store i32* %count, i32** %count.reg2mem
  %i = alloca i32, align 4
  store i32* %i, i32** %i.reg2mem
  %left = alloca i32, align 4
  store i32* %left, i32** %left.reg2mem
  %current = alloca i32, align 4
  store i32* %current, i32** %current.reg2mem
  %right = alloca i32, align 4
  store i32* %right, i32** %right.reg2mem
  %retval.reload50 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload50, align 4
  %argc.addr.reload52 = load volatile i32*, i32** %argc.addr.reg2mem
  store i32 %argc, i32* %argc.addr.reload52, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  %argv.addr.reload58 = load volatile i8***, i8**** %argv.addr.reg2mem
  store i8** %argv, i8*** %argv.addr.reload58, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %argc.addr.reload51 = load volatile i32*, i32** %argc.addr.reg2mem
  %15 = load i32, i32* %argc.addr.reload51, align 4, !dbg !22
  %cmp = icmp sle i32 %15, 3, !dbg !24
  store i1 %cmp, i1* %cmp.reg2mem
  %16 = load i32, i32* @x
  %17 = load i32, i32* @y
  %18 = sub i32 %16, 1044652180
  %19 = sub i32 %18, 1
  %20 = add i32 %19, 1044652180
  %21 = sub i32 %16, 1
  %22 = mul i32 %16, %20
  %23 = urem i32 %22, 2
  %24 = icmp eq i32 %23, 0
  %25 = icmp slt i32 %17, 10
  %26 = xor i1 %24, true
  %27 = xor i1 %25, true
  %28 = xor i1 false, true
  %29 = and i1 %26, false
  %30 = and i1 %24, %28
  %31 = and i1 %27, false
  %32 = and i1 %25, %28
  %33 = or i1 %29, %30
  %34 = or i1 %31, %32
  %35 = xor i1 %33, %34
  %36 = or i1 %26, %27
  %37 = xor i1 %36, true
  %38 = or i1 false, %28
  %39 = and i1 %37, %38
  %40 = or i1 %35, %39
  %41 = or i1 %24, %25
  %42 = select i1 %40, i32 -807628194, i32 -1002290640
  store i32 %42, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %43 = select i1 %cmp.reload, i32 1484265676, i32 1198610351
  store i32 %43, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %44 = load i32, i32* @x
  %45 = load i32, i32* @y
  %46 = sub i32 0, 1
  %47 = add i32 %44, %46
  %48 = sub i32 %44, 1
  %49 = mul i32 %44, %47
  %50 = urem i32 %49, 2
  %51 = icmp eq i32 %50, 0
  %52 = icmp slt i32 %45, 10
  %53 = xor i1 %51, true
  %54 = xor i1 %52, true
  %55 = xor i1 true, true
  %56 = and i1 %53, true
  %57 = and i1 %51, %55
  %58 = and i1 %54, true
  %59 = and i1 %52, %55
  %60 = or i1 %56, %57
  %61 = or i1 %58, %59
  %62 = xor i1 %60, %61
  %63 = or i1 %53, %54
  %64 = xor i1 %63, true
  %65 = or i1 true, %55
  %66 = and i1 %64, %65
  %67 = or i1 %62, %66
  %68 = or i1 %51, %52
  %69 = select i1 %67, i32 -2110002161, i32 910981514
  store i32 %69, i32* %switchVar
  br label %loopEnd

originalBB15:                                     ; preds = %loopEntry
  %retval.reload49 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload49, align 4, !dbg !25
  %70 = load i32, i32* @x
  %71 = load i32, i32* @y
  %72 = add i32 %70, 1065760341
  %73 = sub i32 %72, 1
  %74 = sub i32 %73, 1065760341
  %75 = sub i32 %70, 1
  %76 = mul i32 %70, %74
  %77 = urem i32 %76, 2
  %78 = icmp eq i32 %77, 0
  %79 = icmp slt i32 %71, 10
  %80 = and i1 %78, %79
  %81 = xor i1 %78, %79
  %82 = or i1 %80, %81
  %83 = or i1 %78, %79
  %84 = select i1 %82, i32 -886379337, i32 910981514
  store i32 %84, i32* %switchVar
  br label %loopEnd

originalBBpart217:                                ; preds = %loopEntry
  store i32 346411842, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %count, metadata !27, metadata !DIExpression()), !dbg !28
  %count.reload61 = load volatile i32*, i32** %count.reg2mem
  store i32 0, i32* %count.reload61, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %i, metadata !29, metadata !DIExpression()), !dbg !31
  %i.reload70 = load volatile i32*, i32** %i.reg2mem
  store i32 2, i32* %i.reload70, align 4, !dbg !31
  store i32 -1616235789, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %i.reload69 = load volatile i32*, i32** %i.reg2mem
  %85 = load i32, i32* %i.reload69, align 4, !dbg !32
  %argc.addr.reload = load volatile i32*, i32** %argc.addr.reg2mem
  %86 = load i32, i32* %argc.addr.reload, align 4, !dbg !34
  %87 = add i32 %86, -1279556418
  %88 = sub i32 %87, 1
  %89 = sub i32 %88, -1279556418
  %sub = sub nsw i32 %86, 1, !dbg !35
  %cmp1 = icmp slt i32 %85, %89, !dbg !36
  %90 = select i1 %cmp1, i32 742590615, i32 1303842789
  store i32 %90, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %left, metadata !37, metadata !DIExpression()), !dbg !39
  %91 = load i32, i32* @x
  %92 = load i32, i32* @y
  %93 = sub i32 %91, -661607152
  %94 = sub i32 %93, 1
  %95 = add i32 %94, -661607152
  %96 = sub i32 %91, 1
  %97 = mul i32 %91, %95
  %98 = urem i32 %97, 2
  %99 = icmp eq i32 %98, 0
  %100 = icmp slt i32 %92, 10
  %101 = and i1 %99, %100
  %102 = xor i1 %99, %100
  %103 = or i1 %101, %102
  %104 = or i1 %99, %100
  %105 = select i1 %103, i32 920237033, i32 -1580936795
  store i32 %105, i32* %switchVar
  br label %loopEnd

originalBB19:                                     ; preds = %loopEntry
  %argv.addr.reload57 = load volatile i8***, i8**** %argv.addr.reg2mem
  %106 = load i8**, i8*** %argv.addr.reload57, align 8, !dbg !40
  %i.reload68 = load volatile i32*, i32** %i.reg2mem
  %107 = load i32, i32* %i.reload68, align 4, !dbg !41
  %108 = sub i32 0, 1
  %109 = add i32 %107, %108
  %sub2 = sub nsw i32 %107, 1, !dbg !42
  %idxprom = sext i32 %109 to i64, !dbg !40
  %arrayidx = getelementptr inbounds i8*, i8** %106, i64 %idxprom, !dbg !40
  %110 = load i8*, i8** %arrayidx, align 8, !dbg !40
  %call = call i32 @atoi(i8* %110), !dbg !43
  %left.reload73 = load volatile i32*, i32** %left.reg2mem
  store i32 %call, i32* %left.reload73, align 4, !dbg !39
  call void @llvm.dbg.declare(metadata i32* %current, metadata !44, metadata !DIExpression()), !dbg !45
  %argv.addr.reload56 = load volatile i8***, i8**** %argv.addr.reg2mem
  %111 = load i8**, i8*** %argv.addr.reload56, align 8, !dbg !46
  %i.reload67 = load volatile i32*, i32** %i.reg2mem
  %112 = load i32, i32* %i.reload67, align 4, !dbg !47
  %idxprom3 = sext i32 %112 to i64, !dbg !46
  %arrayidx4 = getelementptr inbounds i8*, i8** %111, i64 %idxprom3, !dbg !46
  %113 = load i8*, i8** %arrayidx4, align 8, !dbg !46
  %call5 = call i32 @atoi(i8* %113), !dbg !48
  %current.reload77 = load volatile i32*, i32** %current.reg2mem
  store i32 %call5, i32* %current.reload77, align 4, !dbg !45
  call void @llvm.dbg.declare(metadata i32* %right, metadata !49, metadata !DIExpression()), !dbg !50
  %argv.addr.reload55 = load volatile i8***, i8**** %argv.addr.reg2mem
  %114 = load i8**, i8*** %argv.addr.reload55, align 8, !dbg !51
  %i.reload66 = load volatile i32*, i32** %i.reg2mem
  %115 = load i32, i32* %i.reload66, align 4, !dbg !52
  %116 = sub i32 0, 1
  %117 = sub i32 %115, %116
  %add = add nsw i32 %115, 1, !dbg !53
  %idxprom6 = sext i32 %117 to i64, !dbg !51
  %arrayidx7 = getelementptr inbounds i8*, i8** %114, i64 %idxprom6, !dbg !51
  %118 = load i8*, i8** %arrayidx7, align 8, !dbg !51
  %call8 = call i32 @atoi(i8* %118), !dbg !54
  %right.reload79 = load volatile i32*, i32** %right.reg2mem
  store i32 %call8, i32* %right.reload79, align 4, !dbg !50
  %current.reload76 = load volatile i32*, i32** %current.reg2mem
  %119 = load i32, i32* %current.reload76, align 4, !dbg !55
  %left.reload72 = load volatile i32*, i32** %left.reg2mem
  %120 = load i32, i32* %left.reload72, align 4, !dbg !57
  %cmp9 = icmp sgt i32 %119, %120, !dbg !58
  store i1 %cmp9, i1* %cmp9.reg2mem
  %121 = load i32, i32* @x
  %122 = load i32, i32* @y
  %123 = add i32 %121, 1542711374
  %124 = sub i32 %123, 1
  %125 = sub i32 %124, 1542711374
  %126 = sub i32 %121, 1
  %127 = mul i32 %121, %125
  %128 = urem i32 %127, 2
  %129 = icmp eq i32 %128, 0
  %130 = icmp slt i32 %122, 10
  %131 = and i1 %129, %130
  %132 = xor i1 %129, %130
  %133 = or i1 %131, %132
  %134 = or i1 %129, %130
  %135 = select i1 %133, i32 137859411, i32 -1580936795
  store i32 %135, i32* %switchVar
  br label %loopEnd

originalBBpart237:                                ; preds = %loopEntry
  %cmp9.reload = load volatile i1, i1* %cmp9.reg2mem
  %136 = select i1 %cmp9.reload, i32 -5125931, i32 1926752365
  store i32 %136, i32* %switchVar
  br label %loopEnd

land.lhs.true:                                    ; preds = %loopEntry
  %current.reload75 = load volatile i32*, i32** %current.reg2mem
  %137 = load i32, i32* %current.reload75, align 4, !dbg !59
  %right.reload78 = load volatile i32*, i32** %right.reg2mem
  %138 = load i32, i32* %right.reload78, align 4, !dbg !60
  %cmp10 = icmp sgt i32 %137, %138, !dbg !61
  %139 = select i1 %cmp10, i32 -1532813128, i32 1926752365
  store i32 %139, i32* %switchVar
  br label %loopEnd

if.then11:                                        ; preds = %loopEntry
  %count.reload60 = load volatile i32*, i32** %count.reg2mem
  %140 = load i32, i32* %count.reload60, align 4, !dbg !62
  %141 = add i32 %140, -293562693
  %142 = add i32 %141, 1
  %143 = sub i32 %142, -293562693
  %inc = add nsw i32 %140, 1, !dbg !62
  %count.reload59 = load volatile i32*, i32** %count.reg2mem
  store i32 %143, i32* %count.reload59, align 4, !dbg !62
  store i32 1926752365, i32* %switchVar
  br label %loopEnd

if.end12:                                         ; preds = %loopEntry
  store i32 478959892, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %i.reload65 = load volatile i32*, i32** %i.reg2mem
  %144 = load i32, i32* %i.reload65, align 4, !dbg !64
  %145 = sub i32 %144, 515859154
  %146 = add i32 %145, 1
  %147 = add i32 %146, 515859154
  %inc13 = add nsw i32 %144, 1, !dbg !64
  %i.reload64 = load volatile i32*, i32** %i.reg2mem
  store i32 %147, i32* %i.reload64, align 4, !dbg !64
  store i32 -1616235789, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %count.reload = load volatile i32*, i32** %count.reg2mem
  %148 = load i32, i32* %count.reload, align 4, !dbg !65
  store i32 %148, i32* @result, align 4, !dbg !66
  %call14 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !67
  %retval.reload48 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload48, align 4, !dbg !68
  store i32 346411842, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %149 = load i32, i32* @x
  %150 = load i32, i32* @y
  %151 = sub i32 %149, 1050449698
  %152 = sub i32 %151, 1
  %153 = add i32 %152, 1050449698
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
  %175 = select i1 %173, i32 -1706284575, i32 845642622
  store i32 %175, i32* %switchVar
  br label %loopEnd

originalBB39:                                     ; preds = %loopEntry
  %retval.reload47 = load volatile i32*, i32** %retval.reg2mem
  %176 = load i32, i32* %retval.reload47, align 4, !dbg !69
  store i32 %176, i32* %.reg2mem80
  %177 = load i32, i32* @x
  %178 = load i32, i32* @y
  %179 = add i32 %177, 1426901947
  %180 = sub i32 %179, 1
  %181 = sub i32 %180, 1426901947
  %182 = sub i32 %177, 1
  %183 = mul i32 %177, %181
  %184 = urem i32 %183, 2
  %185 = icmp eq i32 %184, 0
  %186 = icmp slt i32 %178, 10
  %187 = xor i1 %185, true
  %188 = xor i1 %186, true
  %189 = xor i1 false, true
  %190 = and i1 %187, false
  %191 = and i1 %185, %189
  %192 = and i1 %188, false
  %193 = and i1 %186, %189
  %194 = or i1 %190, %191
  %195 = or i1 %192, %193
  %196 = xor i1 %194, %195
  %197 = or i1 %187, %188
  %198 = xor i1 %197, true
  %199 = or i1 false, %189
  %200 = and i1 %198, %199
  %201 = or i1 %196, %200
  %202 = or i1 %185, %186
  %203 = select i1 %201, i32 1667464792, i32 845642622
  store i32 %203, i32* %switchVar
  br label %loopEnd

originalBBpart241:                                ; preds = %loopEntry
  %.reload81 = load volatile i32, i32* %.reg2mem80
  ret i32 %.reload81, !dbg !69

originalBBalteredBB:                              ; preds = %loopEntry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %countalteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %leftalteredBB = alloca i32, align 4
  %currentalteredBB = alloca i32, align 4
  %rightalteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !70, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !76, metadata !DIExpression()), !dbg !21
  %204 = load i32, i32* %argc.addralteredBB, align 4, !dbg !22
  %cmpalteredBB = icmp sle i32 %204, 3, !dbg !24
  store i32 -747159485, i32* %switchVar
  br label %loopEnd

originalBB15alteredBB:                            ; preds = %loopEntry
  %retval.reload46 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload46, align 4, !dbg !25
  store i32 -2110002161, i32* %switchVar
  br label %loopEnd

originalBB19alteredBB:                            ; preds = %loopEntry
  %argv.addr.reload54 = load volatile i8***, i8**** %argv.addr.reg2mem
  %205 = load i8**, i8*** %argv.addr.reload54, align 8, !dbg !40
  %i.reload63 = load volatile i32*, i32** %i.reg2mem
  %206 = load i32, i32* %i.reload63, align 4, !dbg !41
  %207 = add i32 0, -742434156
  %208 = sub i32 %207, %206
  %209 = sub i32 %208, -742434156
  %_ = sub i32 0, %206
  %210 = sub i32 0, 1
  %211 = sub i32 %209, %210
  %gen = add i32 %209, 1
  %_20 = shl i32 %206, 1
  %_21 = shl i32 %206, 1
  %_22 = shl i32 %206, 1
  %212 = sub i32 %206, 1431463545
  %213 = sub i32 %212, 1
  %214 = add i32 %213, 1431463545
  %sub2alteredBB = sub nsw i32 %206, 1, !dbg !42
  %idxpromalteredBB = sext i32 %214 to i64, !dbg !40
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %205, i64 %idxpromalteredBB, !dbg !40
  %215 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !40
  %callalteredBB = call i32 @atoi(i8* %215), !dbg !43
  %left.reload71 = load volatile i32*, i32** %left.reg2mem
  store i32 %callalteredBB, i32* %left.reload71, align 4, !dbg !39
  call void @llvm.dbg.declare(metadata !4, metadata !77, metadata !DIExpression()), !dbg !45
  %argv.addr.reload53 = load volatile i8***, i8**** %argv.addr.reg2mem
  %216 = load i8**, i8*** %argv.addr.reload53, align 8, !dbg !46
  %i.reload62 = load volatile i32*, i32** %i.reg2mem
  %217 = load i32, i32* %i.reload62, align 4, !dbg !47
  %idxprom3alteredBB = sext i32 %217 to i64, !dbg !46
  %arrayidx4alteredBB = getelementptr inbounds i8*, i8** %216, i64 %idxprom3alteredBB, !dbg !46
  %218 = load i8*, i8** %arrayidx4alteredBB, align 8, !dbg !46
  %call5alteredBB = call i32 @atoi(i8* %218), !dbg !48
  %current.reload74 = load volatile i32*, i32** %current.reg2mem
  store i32 %call5alteredBB, i32* %current.reload74, align 4, !dbg !45
  call void @llvm.dbg.declare(metadata !4, metadata !86, metadata !DIExpression()), !dbg !50
  %argv.addr.reload = load volatile i8***, i8**** %argv.addr.reg2mem
  %219 = load i8**, i8*** %argv.addr.reload, align 8, !dbg !51
  %i.reload = load volatile i32*, i32** %i.reg2mem
  %220 = load i32, i32* %i.reload, align 4, !dbg !52
  %221 = add i32 %220, -1253246195
  %222 = sub i32 %221, 1
  %223 = sub i32 %222, -1253246195
  %_23 = sub i32 %220, 1
  %gen24 = mul i32 %223, 1
  %_25 = shl i32 %220, 1
  %224 = sub i32 0, 1
  %225 = add i32 %220, %224
  %_26 = sub i32 %220, 1
  %gen27 = mul i32 %225, 1
  %226 = sub i32 0, 1174569513
  %227 = sub i32 %226, %220
  %228 = add i32 %227, 1174569513
  %_28 = sub i32 0, %220
  %229 = add i32 %228, -2304189
  %230 = add i32 %229, 1
  %231 = sub i32 %230, -2304189
  %gen29 = add i32 %228, 1
  %_30 = shl i32 %220, 1
  %_31 = shl i32 %220, 1
  %232 = sub i32 %220, -1513958947
  %233 = sub i32 %232, 1
  %234 = add i32 %233, -1513958947
  %_32 = sub i32 %220, 1
  %gen33 = mul i32 %234, 1
  %235 = sub i32 %220, -1078811853
  %236 = sub i32 %235, 1
  %237 = add i32 %236, -1078811853
  %_34 = sub i32 %220, 1
  %gen35 = mul i32 %237, 1
  %238 = sub i32 0, %220
  %239 = sub i32 0, 1
  %240 = add i32 %238, %239
  %241 = sub i32 0, %240
  %addalteredBB = add nsw i32 %220, 1, !dbg !53
  %idxprom6alteredBB = sext i32 %241 to i64, !dbg !51
  %arrayidx7alteredBB = getelementptr inbounds i8*, i8** %219, i64 %idxprom6alteredBB, !dbg !51
  %242 = load i8*, i8** %arrayidx7alteredBB, align 8, !dbg !51
  %call8alteredBB = call i32 @atoi(i8* %242), !dbg !54
  %right.reload = load volatile i32*, i32** %right.reg2mem
  store i32 %call8alteredBB, i32* %right.reload, align 4, !dbg !50
  %current.reload = load volatile i32*, i32** %current.reg2mem
  %243 = load i32, i32* %current.reload, align 4, !dbg !55
  %left.reload = load volatile i32*, i32** %left.reg2mem
  %244 = load i32, i32* %left.reload, align 4, !dbg !57
  %cmp9alteredBB = icmp sgt i32 %243, %244, !dbg !58
  store i32 920237033, i32* %switchVar
  br label %loopEnd

originalBB39alteredBB:                            ; preds = %loopEntry
  %retval.reload = load volatile i32*, i32** %retval.reg2mem
  %245 = load i32, i32* %retval.reload, align 4, !dbg !69
  store i32 -1706284575, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB39alteredBB, %originalBB19alteredBB, %originalBB15alteredBB, %originalBBalteredBB, %originalBB39, %return, %for.end, %for.inc, %if.end12, %if.then11, %land.lhs.true, %originalBBpart237, %originalBB19, %for.body, %for.cond, %if.end, %originalBBpart217, %originalBB15, %if.then, %originalBBpart2, %originalBB, %first, %switchDefault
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/positional/peaks.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/positional/peaks.c", directory: "/CC-Artifact")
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
!27 = !DILocalVariable(name: "count", scope: !12, file: !6, line: 31, type: !7)
!28 = !DILocation(line: 31, column: 9, scope: !12)
!29 = !DILocalVariable(name: "i", scope: !30, file: !6, line: 33, type: !7)
!30 = distinct !DILexicalBlock(scope: !12, file: !6, line: 33, column: 5)
!31 = !DILocation(line: 33, column: 14, scope: !30)
!32 = !DILocation(line: 33, column: 21, scope: !33)
!33 = distinct !DILexicalBlock(scope: !30, file: !6, line: 33, column: 5)
!34 = !DILocation(line: 33, column: 25, scope: !33)
!35 = !DILocation(line: 33, column: 30, scope: !33)
!36 = !DILocation(line: 33, column: 23, scope: !33)
!37 = !DILocalVariable(name: "left", scope: !38, file: !6, line: 34, type: !7)
!38 = distinct !DILexicalBlock(scope: !33, file: !6, line: 33, column: 40)
!39 = !DILocation(line: 34, column: 13, scope: !38)
!40 = !DILocation(line: 34, column: 25, scope: !38)
!41 = !DILocation(line: 34, column: 30, scope: !38)
!42 = !DILocation(line: 34, column: 32, scope: !38)
!43 = !DILocation(line: 34, column: 20, scope: !38)
!44 = !DILocalVariable(name: "current", scope: !38, file: !6, line: 35, type: !7)
!45 = !DILocation(line: 35, column: 13, scope: !38)
!46 = !DILocation(line: 35, column: 28, scope: !38)
!47 = !DILocation(line: 35, column: 33, scope: !38)
!48 = !DILocation(line: 35, column: 23, scope: !38)
!49 = !DILocalVariable(name: "right", scope: !38, file: !6, line: 36, type: !7)
!50 = !DILocation(line: 36, column: 13, scope: !38)
!51 = !DILocation(line: 36, column: 26, scope: !38)
!52 = !DILocation(line: 36, column: 31, scope: !38)
!53 = !DILocation(line: 36, column: 33, scope: !38)
!54 = !DILocation(line: 36, column: 21, scope: !38)
!55 = !DILocation(line: 38, column: 13, scope: !56)
!56 = distinct !DILexicalBlock(scope: !38, file: !6, line: 38, column: 13)
!57 = !DILocation(line: 38, column: 23, scope: !56)
!58 = !DILocation(line: 38, column: 21, scope: !56)
!59 = !DILocation(line: 38, column: 31, scope: !56)
!60 = !DILocation(line: 38, column: 41, scope: !56)
!61 = !DILocation(line: 38, column: 39, scope: !56)
!62 = !DILocation(line: 39, column: 18, scope: !63)
!63 = distinct !DILexicalBlock(scope: !56, file: !6, line: 38, column: 48)
!64 = !DILocation(line: 33, column: 35, scope: !33)
!65 = !DILocation(line: 43, column: 14, scope: !12)
!66 = !DILocation(line: 43, column: 12, scope: !12)
!67 = !DILocation(line: 45, column: 5, scope: !12)
!68 = !DILocation(line: 47, column: 5, scope: !12)
!69 = !DILocation(line: 48, column: 1, scope: !12)
!70 = !DILocalVariable(name: "argc", arg: 1, scope: !71, file: !6, line: 26, type: !7)
!71 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 26, type: !13, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !72, retainedNodes: !4)
!72 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !73, splitDebugInlining: false, nameTableKind: None)
!73 = !{!74}
!74 = !DIGlobalVariableExpression(var: !75, expr: !DIExpression())
!75 = distinct !DIGlobalVariable(name: "result", scope: !72, file: !6, line: 21, type: !7, isLocal: false, isDefinition: true)
!76 = !DILocalVariable(name: "argv", arg: 2, scope: !71, file: !6, line: 26, type: !15)
!77 = !DILocalVariable(name: "current", scope: !78, file: !6, line: 35, type: !7)
!78 = distinct !DILexicalBlock(scope: !79, file: !6, line: 33, column: 40)
!79 = distinct !DILexicalBlock(scope: !80, file: !6, line: 33, column: 5)
!80 = distinct !DILexicalBlock(scope: !81, file: !6, line: 33, column: 5)
!81 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 26, type: !13, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !82, retainedNodes: !4)
!82 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !83, splitDebugInlining: false, nameTableKind: None)
!83 = !{!84}
!84 = !DIGlobalVariableExpression(var: !85, expr: !DIExpression())
!85 = distinct !DIGlobalVariable(name: "result", scope: !82, file: !6, line: 21, type: !7, isLocal: false, isDefinition: true)
!86 = !DILocalVariable(name: "right", scope: !78, file: !6, line: 36, type: !7)
