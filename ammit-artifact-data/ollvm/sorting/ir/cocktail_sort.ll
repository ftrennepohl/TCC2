; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/cocktail_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/cocktail_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0
@x.1 = common global i32 0
@y.2 = common global i32 0
@x.3 = common global i32 0
@y.4 = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local void @swap(i32* %a, i32* %b) #0 !dbg !15 {
entry:
  %a.addr = alloca i32*, align 8
  %b.addr = alloca i32*, align 8
  %t = alloca i32, align 4
  store i32* %a, i32** %a.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %a.addr, metadata !18, metadata !DIExpression()), !dbg !19
  store i32* %b, i32** %b.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %b.addr, metadata !20, metadata !DIExpression()), !dbg !21
  call void @llvm.dbg.declare(metadata i32* %t, metadata !22, metadata !DIExpression()), !dbg !23
  %0 = load i32*, i32** %a.addr, align 8, !dbg !24
  %1 = load i32, i32* %0, align 4, !dbg !25
  store i32 %1, i32* %t, align 4, !dbg !23
  %2 = load i32*, i32** %b.addr, align 8, !dbg !26
  %3 = load i32, i32* %2, align 4, !dbg !27
  %4 = load i32*, i32** %a.addr, align 8, !dbg !28
  store i32 %3, i32* %4, align 4, !dbg !29
  %5 = load i32, i32* %t, align 4, !dbg !30
  %6 = load i32*, i32** %b.addr, align 8, !dbg !31
  store i32 %5, i32* %6, align 4, !dbg !32
  ret void, !dbg !33
}

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.declare(metadata, metadata, metadata) #1

; Function Attrs: noinline nounwind uwtable
define dso_local void @cocktail_sort(i32* %arr, i32 %n) #0 !dbg !34 {
entry:
  %tobool9.reg2mem = alloca i1
  %tobool.reg2mem = alloca i1
  %arr.addr = alloca i32*, align 8
  %n.addr = alloca i32, align 4
  %start = alloca i32, align 4
  %end = alloca i32, align 4
  %swapped = alloca i32, align 4
  %i = alloca i32, align 4
  %i12 = alloca i32, align 4
  store i32* %arr, i32** %arr.addr, align 8
  call void @llvm.dbg.declare(metadata i32** %arr.addr, metadata !37, metadata !DIExpression()), !dbg !38
  store i32 %n, i32* %n.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %n.addr, metadata !39, metadata !DIExpression()), !dbg !40
  call void @llvm.dbg.declare(metadata i32* %start, metadata !41, metadata !DIExpression()), !dbg !42
  store i32 0, i32* %start, align 4, !dbg !42
  call void @llvm.dbg.declare(metadata i32* %end, metadata !43, metadata !DIExpression()), !dbg !44
  %0 = load i32, i32* %n.addr, align 4, !dbg !45
  %1 = sub i32 0, 1
  %2 = add i32 %0, %1
  %sub = sub nsw i32 %0, 1, !dbg !46
  store i32 %2, i32* %end, align 4, !dbg !44
  call void @llvm.dbg.declare(metadata i32* %swapped, metadata !47, metadata !DIExpression()), !dbg !48
  store i32 1, i32* %swapped, align 4, !dbg !48
  %switchVar = alloca i32
  store i32 -870674225, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar41 = load i32, i32* %switchVar
  switch i32 %switchVar41, label %switchDefault [
    i32 -870674225, label %while.cond
    i32 1878369818, label %originalBB
    i32 -667057665, label %originalBBpart2
    i32 394382514, label %while.body
    i32 940952990, label %for.cond
    i32 -1929755173, label %for.body
    i32 656718393, label %if.then
    i32 569240337, label %if.end
    i32 -233592091, label %for.inc
    i32 -386552318, label %for.end
    i32 625945283, label %originalBB33
    i32 1642567454, label %originalBBpart235
    i32 1896548989, label %if.then10
    i32 286247604, label %if.end11
    i32 1816931436, label %for.cond13
    i32 -73979407, label %for.body15
    i32 253125153, label %if.then22
    i32 -1634188045, label %if.end28
    i32 1382865952, label %for.inc29
    i32 1029050795, label %originalBB37
    i32 -1809110828, label %originalBBpart239
    i32 1623913561, label %for.end31
    i32 -117863008, label %while.end
    i32 298556758, label %originalBBalteredBB
    i32 -1593274759, label %originalBB33alteredBB
    i32 -1868175516, label %originalBB37alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

while.cond:                                       ; preds = %loopEntry
  %3 = load i32, i32* @x.1
  %4 = load i32, i32* @y.2
  %5 = add i32 %3, 732271121
  %6 = sub i32 %5, 1
  %7 = sub i32 %6, 732271121
  %8 = sub i32 %3, 1
  %9 = mul i32 %3, %7
  %10 = urem i32 %9, 2
  %11 = icmp eq i32 %10, 0
  %12 = icmp slt i32 %4, 10
  %13 = and i1 %11, %12
  %14 = xor i1 %11, %12
  %15 = or i1 %13, %14
  %16 = or i1 %11, %12
  %17 = select i1 %15, i32 1878369818, i32 298556758
  store i32 %17, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %18 = load i32, i32* %swapped, align 4, !dbg !49
  %tobool = icmp ne i32 %18, 0, !dbg !50
  store i1 %tobool, i1* %tobool.reg2mem
  %19 = load i32, i32* @x.1
  %20 = load i32, i32* @y.2
  %21 = sub i32 %19, 177695912
  %22 = sub i32 %21, 1
  %23 = add i32 %22, 177695912
  %24 = sub i32 %19, 1
  %25 = mul i32 %19, %23
  %26 = urem i32 %25, 2
  %27 = icmp eq i32 %26, 0
  %28 = icmp slt i32 %20, 10
  %29 = xor i1 %27, true
  %30 = xor i1 %28, true
  %31 = xor i1 true, true
  %32 = and i1 %29, true
  %33 = and i1 %27, %31
  %34 = and i1 %30, true
  %35 = and i1 %28, %31
  %36 = or i1 %32, %33
  %37 = or i1 %34, %35
  %38 = xor i1 %36, %37
  %39 = or i1 %29, %30
  %40 = xor i1 %39, true
  %41 = or i1 true, %31
  %42 = and i1 %40, %41
  %43 = or i1 %38, %42
  %44 = or i1 %27, %28
  %45 = select i1 %43, i32 -667057665, i32 298556758
  store i32 %45, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %tobool.reload = load volatile i1, i1* %tobool.reg2mem
  %46 = select i1 %tobool.reload, i32 394382514, i32 -117863008
  store i32 %46, i32* %switchVar
  br label %loopEnd

while.body:                                       ; preds = %loopEntry
  store i32 0, i32* %swapped, align 4, !dbg !51
  call void @llvm.dbg.declare(metadata i32* %i, metadata !53, metadata !DIExpression()), !dbg !55
  %47 = load i32, i32* %start, align 4, !dbg !56
  store i32 %47, i32* %i, align 4, !dbg !55
  store i32 940952990, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %48 = load i32, i32* %i, align 4, !dbg !57
  %49 = load i32, i32* %end, align 4, !dbg !59
  %cmp = icmp slt i32 %48, %49, !dbg !60
  %50 = select i1 %cmp, i32 -1929755173, i32 -386552318
  store i32 %50, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %51 = load i32*, i32** %arr.addr, align 8, !dbg !61
  %52 = load i32, i32* %i, align 4, !dbg !64
  %idxprom = sext i32 %52 to i64, !dbg !61
  %arrayidx = getelementptr inbounds i32, i32* %51, i64 %idxprom, !dbg !61
  %53 = load i32, i32* %arrayidx, align 4, !dbg !61
  %54 = load i32*, i32** %arr.addr, align 8, !dbg !65
  %55 = load i32, i32* %i, align 4, !dbg !66
  %56 = sub i32 %55, 2052697737
  %57 = add i32 %56, 1
  %58 = add i32 %57, 2052697737
  %add = add nsw i32 %55, 1, !dbg !67
  %idxprom1 = sext i32 %58 to i64, !dbg !65
  %arrayidx2 = getelementptr inbounds i32, i32* %54, i64 %idxprom1, !dbg !65
  %59 = load i32, i32* %arrayidx2, align 4, !dbg !65
  %cmp3 = icmp sgt i32 %53, %59, !dbg !68
  %60 = select i1 %cmp3, i32 656718393, i32 569240337
  store i32 %60, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %61 = load i32*, i32** %arr.addr, align 8, !dbg !69
  %62 = load i32, i32* %i, align 4, !dbg !71
  %idxprom4 = sext i32 %62 to i64, !dbg !69
  %arrayidx5 = getelementptr inbounds i32, i32* %61, i64 %idxprom4, !dbg !69
  %63 = load i32*, i32** %arr.addr, align 8, !dbg !72
  %64 = load i32, i32* %i, align 4, !dbg !73
  %65 = sub i32 0, 1
  %66 = sub i32 %64, %65
  %add6 = add nsw i32 %64, 1, !dbg !74
  %idxprom7 = sext i32 %66 to i64, !dbg !72
  %arrayidx8 = getelementptr inbounds i32, i32* %63, i64 %idxprom7, !dbg !72
  call void @swap(i32* %arrayidx5, i32* %arrayidx8), !dbg !75
  store i32 1, i32* %swapped, align 4, !dbg !76
  store i32 569240337, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  store i32 -233592091, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %67 = load i32, i32* %i, align 4, !dbg !77
  %68 = sub i32 0, %67
  %69 = sub i32 0, 1
  %70 = add i32 %68, %69
  %71 = sub i32 0, %70
  %inc = add nsw i32 %67, 1, !dbg !77
  store i32 %71, i32* %i, align 4, !dbg !77
  store i32 940952990, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %72 = load i32, i32* @x.1
  %73 = load i32, i32* @y.2
  %74 = add i32 %72, -476823900
  %75 = sub i32 %74, 1
  %76 = sub i32 %75, -476823900
  %77 = sub i32 %72, 1
  %78 = mul i32 %72, %76
  %79 = urem i32 %78, 2
  %80 = icmp eq i32 %79, 0
  %81 = icmp slt i32 %73, 10
  %82 = and i1 %80, %81
  %83 = xor i1 %80, %81
  %84 = or i1 %82, %83
  %85 = or i1 %80, %81
  %86 = select i1 %84, i32 625945283, i32 -1593274759
  store i32 %86, i32* %switchVar
  br label %loopEnd

originalBB33:                                     ; preds = %loopEntry
  %87 = load i32, i32* %swapped, align 4, !dbg !78
  %tobool9 = icmp ne i32 %87, 0, !dbg !78
  store i1 %tobool9, i1* %tobool9.reg2mem
  %88 = load i32, i32* @x.1
  %89 = load i32, i32* @y.2
  %90 = sub i32 0, 1
  %91 = add i32 %88, %90
  %92 = sub i32 %88, 1
  %93 = mul i32 %88, %91
  %94 = urem i32 %93, 2
  %95 = icmp eq i32 %94, 0
  %96 = icmp slt i32 %89, 10
  %97 = and i1 %95, %96
  %98 = xor i1 %95, %96
  %99 = or i1 %97, %98
  %100 = or i1 %95, %96
  %101 = select i1 %99, i32 1642567454, i32 -1593274759
  store i32 %101, i32* %switchVar
  br label %loopEnd

originalBBpart235:                                ; preds = %loopEntry
  %tobool9.reload = load volatile i1, i1* %tobool9.reg2mem
  %102 = select i1 %tobool9.reload, i32 286247604, i32 1896548989
  store i32 %102, i32* %switchVar
  br label %loopEnd

if.then10:                                        ; preds = %loopEntry
  store i32 -117863008, i32* %switchVar
  br label %loopEnd

if.end11:                                         ; preds = %loopEntry
  store i32 0, i32* %swapped, align 4, !dbg !80
  %103 = load i32, i32* %end, align 4, !dbg !81
  %104 = sub i32 0, -1
  %105 = sub i32 %103, %104
  %dec = add nsw i32 %103, -1, !dbg !81
  store i32 %105, i32* %end, align 4, !dbg !81
  call void @llvm.dbg.declare(metadata i32* %i12, metadata !82, metadata !DIExpression()), !dbg !84
  %106 = load i32, i32* %end, align 4, !dbg !85
  store i32 %106, i32* %i12, align 4, !dbg !84
  store i32 1816931436, i32* %switchVar
  br label %loopEnd

for.cond13:                                       ; preds = %loopEntry
  %107 = load i32, i32* %i12, align 4, !dbg !86
  %108 = load i32, i32* %start, align 4, !dbg !88
  %cmp14 = icmp sgt i32 %107, %108, !dbg !89
  %109 = select i1 %cmp14, i32 -73979407, i32 1623913561
  store i32 %109, i32* %switchVar
  br label %loopEnd

for.body15:                                       ; preds = %loopEntry
  %110 = load i32*, i32** %arr.addr, align 8, !dbg !90
  %111 = load i32, i32* %i12, align 4, !dbg !93
  %112 = sub i32 %111, 299490996
  %113 = sub i32 %112, 1
  %114 = add i32 %113, 299490996
  %sub16 = sub nsw i32 %111, 1, !dbg !94
  %idxprom17 = sext i32 %114 to i64, !dbg !90
  %arrayidx18 = getelementptr inbounds i32, i32* %110, i64 %idxprom17, !dbg !90
  %115 = load i32, i32* %arrayidx18, align 4, !dbg !90
  %116 = load i32*, i32** %arr.addr, align 8, !dbg !95
  %117 = load i32, i32* %i12, align 4, !dbg !96
  %idxprom19 = sext i32 %117 to i64, !dbg !95
  %arrayidx20 = getelementptr inbounds i32, i32* %116, i64 %idxprom19, !dbg !95
  %118 = load i32, i32* %arrayidx20, align 4, !dbg !95
  %cmp21 = icmp sgt i32 %115, %118, !dbg !97
  %119 = select i1 %cmp21, i32 253125153, i32 -1634188045
  store i32 %119, i32* %switchVar
  br label %loopEnd

if.then22:                                        ; preds = %loopEntry
  %120 = load i32*, i32** %arr.addr, align 8, !dbg !98
  %121 = load i32, i32* %i12, align 4, !dbg !100
  %122 = sub i32 %121, -628596041
  %123 = sub i32 %122, 1
  %124 = add i32 %123, -628596041
  %sub23 = sub nsw i32 %121, 1, !dbg !101
  %idxprom24 = sext i32 %124 to i64, !dbg !98
  %arrayidx25 = getelementptr inbounds i32, i32* %120, i64 %idxprom24, !dbg !98
  %125 = load i32*, i32** %arr.addr, align 8, !dbg !102
  %126 = load i32, i32* %i12, align 4, !dbg !103
  %idxprom26 = sext i32 %126 to i64, !dbg !102
  %arrayidx27 = getelementptr inbounds i32, i32* %125, i64 %idxprom26, !dbg !102
  call void @swap(i32* %arrayidx25, i32* %arrayidx27), !dbg !104
  store i32 1, i32* %swapped, align 4, !dbg !105
  store i32 -1634188045, i32* %switchVar
  br label %loopEnd

if.end28:                                         ; preds = %loopEntry
  store i32 1382865952, i32* %switchVar
  br label %loopEnd

for.inc29:                                        ; preds = %loopEntry
  %127 = load i32, i32* @x.1
  %128 = load i32, i32* @y.2
  %129 = sub i32 %127, -73947072
  %130 = sub i32 %129, 1
  %131 = add i32 %130, -73947072
  %132 = sub i32 %127, 1
  %133 = mul i32 %127, %131
  %134 = urem i32 %133, 2
  %135 = icmp eq i32 %134, 0
  %136 = icmp slt i32 %128, 10
  %137 = and i1 %135, %136
  %138 = xor i1 %135, %136
  %139 = or i1 %137, %138
  %140 = or i1 %135, %136
  %141 = select i1 %139, i32 1029050795, i32 -1868175516
  store i32 %141, i32* %switchVar
  br label %loopEnd

originalBB37:                                     ; preds = %loopEntry
  %142 = load i32, i32* %i12, align 4, !dbg !106
  %143 = sub i32 0, -1
  %144 = sub i32 %142, %143
  %dec30 = add nsw i32 %142, -1, !dbg !106
  store i32 %144, i32* %i12, align 4, !dbg !106
  %145 = load i32, i32* @x.1
  %146 = load i32, i32* @y.2
  %147 = sub i32 0, 1
  %148 = add i32 %145, %147
  %149 = sub i32 %145, 1
  %150 = mul i32 %145, %148
  %151 = urem i32 %150, 2
  %152 = icmp eq i32 %151, 0
  %153 = icmp slt i32 %146, 10
  %154 = xor i1 %152, true
  %155 = xor i1 %153, true
  %156 = xor i1 true, true
  %157 = and i1 %154, true
  %158 = and i1 %152, %156
  %159 = and i1 %155, true
  %160 = and i1 %153, %156
  %161 = or i1 %157, %158
  %162 = or i1 %159, %160
  %163 = xor i1 %161, %162
  %164 = or i1 %154, %155
  %165 = xor i1 %164, true
  %166 = or i1 true, %156
  %167 = and i1 %165, %166
  %168 = or i1 %163, %167
  %169 = or i1 %152, %153
  %170 = select i1 %168, i32 -1809110828, i32 -1868175516
  store i32 %170, i32* %switchVar
  br label %loopEnd

originalBBpart239:                                ; preds = %loopEntry
  store i32 1816931436, i32* %switchVar
  br label %loopEnd

for.end31:                                        ; preds = %loopEntry
  %171 = load i32, i32* %start, align 4, !dbg !107
  %172 = sub i32 0, %171
  %173 = sub i32 0, 1
  %174 = add i32 %172, %173
  %175 = sub i32 0, %174
  %inc32 = add nsw i32 %171, 1, !dbg !107
  store i32 %175, i32* %start, align 4, !dbg !107
  store i32 -870674225, i32* %switchVar
  br label %loopEnd

while.end:                                        ; preds = %loopEntry
  ret void, !dbg !108

originalBBalteredBB:                              ; preds = %loopEntry
  %176 = load i32, i32* %swapped, align 4, !dbg !49
  %toboolalteredBB = icmp ne i32 %176, 0, !dbg !50
  store i32 1878369818, i32* %switchVar
  br label %loopEnd

originalBB33alteredBB:                            ; preds = %loopEntry
  %177 = load i32, i32* %swapped, align 4, !dbg !78
  %tobool9alteredBB = icmp ne i32 %177, 0, !dbg !78
  store i32 625945283, i32* %switchVar
  br label %loopEnd

originalBB37alteredBB:                            ; preds = %loopEntry
  %178 = load i32, i32* %i12, align 4, !dbg !106
  %_ = shl i32 %178, -1
  %179 = sub i32 0, -1
  %180 = sub i32 %178, %179
  %dec30alteredBB = add nsw i32 %178, -1, !dbg !106
  store i32 %180, i32* %i12, align 4, !dbg !106
  store i32 1029050795, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB37alteredBB, %originalBB33alteredBB, %originalBBalteredBB, %for.end31, %originalBBpart239, %originalBB37, %for.inc29, %if.end28, %if.then22, %for.body15, %for.cond13, %if.end11, %if.then10, %originalBBpart235, %originalBB33, %for.end, %for.inc, %if.end, %if.then, %for.body, %for.cond, %while.body, %originalBBpart2, %originalBB, %while.cond, %switchDefault
  br label %loopEntry
}

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !109 {
entry:
  %.reg2mem = alloca i32
  %retval = alloca i32, align 4
  %argc.addr = alloca i32, align 4
  %argv.addr = alloca i8**, align 8
  %n = alloca i32, align 4
  %arr = alloca i32*, align 8
  %i = alloca i32, align 4
  store i32 0, i32* %retval, align 4
  store i32 %argc, i32* %argc.addr, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !115, metadata !DIExpression()), !dbg !116
  store i8** %argv, i8*** %argv.addr, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !117, metadata !DIExpression()), !dbg !118
  %0 = load i32, i32* %argc.addr, align 4, !dbg !119
  store i32 %0, i32* %.reg2mem
  %switchVar = alloca i32
  store i32 -2002909730, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar30 = load i32, i32* %switchVar
  switch i32 %switchVar30, label %switchDefault [
    i32 -2002909730, label %first
    i32 -493198437, label %if.then
    i32 -904749419, label %originalBB
    i32 163827749, label %originalBBpart2
    i32 -421554105, label %if.end
    i32 -477188420, label %if.then1
    i32 1933418920, label %originalBB10
    i32 1840834410, label %originalBBpart212
    i32 -432142083, label %if.end2
    i32 -470180524, label %for.cond
    i32 -1264751725, label %for.body
    i32 -410158086, label %originalBB14
    i32 1170065058, label %originalBBpart218
    i32 -359243798, label %for.inc
    i32 439120272, label %originalBB20
    i32 -1619635452, label %originalBBpart224
    i32 -737828854, label %for.end
    i32 -1721050611, label %originalBB26
    i32 -1795484674, label %originalBBpart228
    i32 733839048, label %return
    i32 1744054740, label %originalBBalteredBB
    i32 653499466, label %originalBB10alteredBB
    i32 -1594618355, label %originalBB14alteredBB
    i32 644638671, label %originalBB20alteredBB
    i32 -1170498868, label %originalBB26alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i32, i32* %.reg2mem
  %cmp = icmp sle i32 %.reload, 1, !dbg !121
  %1 = select i1 %cmp, i32 -493198437, i32 -421554105
  store i32 %1, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %2 = load i32, i32* @x.3
  %3 = load i32, i32* @y.4
  %4 = sub i32 %2, 901105700
  %5 = sub i32 %4, 1
  %6 = add i32 %5, 901105700
  %7 = sub i32 %2, 1
  %8 = mul i32 %2, %6
  %9 = urem i32 %8, 2
  %10 = icmp eq i32 %9, 0
  %11 = icmp slt i32 %3, 10
  %12 = xor i1 %10, true
  %13 = xor i1 %11, true
  %14 = xor i1 false, true
  %15 = and i1 %12, false
  %16 = and i1 %10, %14
  %17 = and i1 %13, false
  %18 = and i1 %11, %14
  %19 = or i1 %15, %16
  %20 = or i1 %17, %18
  %21 = xor i1 %19, %20
  %22 = or i1 %12, %13
  %23 = xor i1 %22, true
  %24 = or i1 false, %14
  %25 = and i1 %23, %24
  %26 = or i1 %21, %25
  %27 = or i1 %10, %11
  %28 = select i1 %26, i32 -904749419, i32 1744054740
  store i32 %28, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !122
  %29 = load i32, i32* @x.3
  %30 = load i32, i32* @y.4
  %31 = add i32 %29, 1477693259
  %32 = sub i32 %31, 1
  %33 = sub i32 %32, 1477693259
  %34 = sub i32 %29, 1
  %35 = mul i32 %29, %33
  %36 = urem i32 %35, 2
  %37 = icmp eq i32 %36, 0
  %38 = icmp slt i32 %30, 10
  %39 = xor i1 %37, true
  %40 = xor i1 %38, true
  %41 = xor i1 false, true
  %42 = and i1 %39, false
  %43 = and i1 %37, %41
  %44 = and i1 %40, false
  %45 = and i1 %38, %41
  %46 = or i1 %42, %43
  %47 = or i1 %44, %45
  %48 = xor i1 %46, %47
  %49 = or i1 %39, %40
  %50 = xor i1 %49, true
  %51 = or i1 false, %41
  %52 = and i1 %50, %51
  %53 = or i1 %48, %52
  %54 = or i1 %37, %38
  %55 = select i1 %53, i32 163827749, i32 1744054740
  store i32 %55, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  store i32 733839048, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !124, metadata !DIExpression()), !dbg !125
  %56 = load i32, i32* %argc.addr, align 4, !dbg !126
  %57 = add i32 %56, -1511756549
  %58 = sub i32 %57, 1
  %59 = sub i32 %58, -1511756549
  %sub = sub nsw i32 %56, 1, !dbg !127
  store i32 %59, i32* %n, align 4, !dbg !125
  call void @llvm.dbg.declare(metadata i32** %arr, metadata !128, metadata !DIExpression()), !dbg !129
  %60 = load i32, i32* %n, align 4, !dbg !130
  %conv = sext i32 %60 to i64, !dbg !131
  %mul = mul i64 %conv, 4, !dbg !132
  %call = call i8* @malloc(i64 %mul), !dbg !133
  %61 = bitcast i8* %call to i32*, !dbg !134
  store i32* %61, i32** %arr, align 8, !dbg !129
  %62 = load i32*, i32** %arr, align 8, !dbg !135
  %tobool = icmp ne i32* %62, null, !dbg !135
  %63 = select i1 %tobool, i32 -432142083, i32 -477188420
  store i32 %63, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  %64 = load i32, i32* @x.3
  %65 = load i32, i32* @y.4
  %66 = sub i32 0, 1
  %67 = add i32 %64, %66
  %68 = sub i32 %64, 1
  %69 = mul i32 %64, %67
  %70 = urem i32 %69, 2
  %71 = icmp eq i32 %70, 0
  %72 = icmp slt i32 %65, 10
  %73 = and i1 %71, %72
  %74 = xor i1 %71, %72
  %75 = or i1 %73, %74
  %76 = or i1 %71, %72
  %77 = select i1 %75, i32 1933418920, i32 653499466
  store i32 %77, i32* %switchVar
  br label %loopEnd

originalBB10:                                     ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !137
  %78 = load i32, i32* @x.3
  %79 = load i32, i32* @y.4
  %80 = sub i32 %78, -534691751
  %81 = sub i32 %80, 1
  %82 = add i32 %81, -534691751
  %83 = sub i32 %78, 1
  %84 = mul i32 %78, %82
  %85 = urem i32 %84, 2
  %86 = icmp eq i32 %85, 0
  %87 = icmp slt i32 %79, 10
  %88 = xor i1 %86, true
  %89 = xor i1 %87, true
  %90 = xor i1 false, true
  %91 = and i1 %88, false
  %92 = and i1 %86, %90
  %93 = and i1 %89, false
  %94 = and i1 %87, %90
  %95 = or i1 %91, %92
  %96 = or i1 %93, %94
  %97 = xor i1 %95, %96
  %98 = or i1 %88, %89
  %99 = xor i1 %98, true
  %100 = or i1 false, %90
  %101 = and i1 %99, %100
  %102 = or i1 %97, %101
  %103 = or i1 %86, %87
  %104 = select i1 %102, i32 1840834410, i32 653499466
  store i32 %104, i32* %switchVar
  br label %loopEnd

originalBBpart212:                                ; preds = %loopEntry
  store i32 733839048, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %i, metadata !138, metadata !DIExpression()), !dbg !140
  store i32 0, i32* %i, align 4, !dbg !140
  store i32 -470180524, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %105 = load i32, i32* %i, align 4, !dbg !141
  %106 = load i32, i32* %n, align 4, !dbg !143
  %cmp3 = icmp slt i32 %105, %106, !dbg !144
  %107 = select i1 %cmp3, i32 -1264751725, i32 -737828854
  store i32 %107, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  %108 = load i32, i32* @x.3
  %109 = load i32, i32* @y.4
  %110 = sub i32 %108, 1247254581
  %111 = sub i32 %110, 1
  %112 = add i32 %111, 1247254581
  %113 = sub i32 %108, 1
  %114 = mul i32 %108, %112
  %115 = urem i32 %114, 2
  %116 = icmp eq i32 %115, 0
  %117 = icmp slt i32 %109, 10
  %118 = and i1 %116, %117
  %119 = xor i1 %116, %117
  %120 = or i1 %118, %119
  %121 = or i1 %116, %117
  %122 = select i1 %120, i32 -410158086, i32 -1594618355
  store i32 %122, i32* %switchVar
  br label %loopEnd

originalBB14:                                     ; preds = %loopEntry
  %123 = load i8**, i8*** %argv.addr, align 8, !dbg !145
  %124 = load i32, i32* %i, align 4, !dbg !147
  %125 = add i32 %124, 1378123355
  %126 = add i32 %125, 1
  %127 = sub i32 %126, 1378123355
  %add = add nsw i32 %124, 1, !dbg !148
  %idxprom = sext i32 %127 to i64, !dbg !145
  %arrayidx = getelementptr inbounds i8*, i8** %123, i64 %idxprom, !dbg !145
  %128 = load i8*, i8** %arrayidx, align 8, !dbg !145
  %call5 = call i32 @atoi(i8* %128), !dbg !149
  %129 = load i32*, i32** %arr, align 8, !dbg !150
  %130 = load i32, i32* %i, align 4, !dbg !151
  %idxprom6 = sext i32 %130 to i64, !dbg !150
  %arrayidx7 = getelementptr inbounds i32, i32* %129, i64 %idxprom6, !dbg !150
  store i32 %call5, i32* %arrayidx7, align 4, !dbg !152
  %131 = load i32, i32* @x.3
  %132 = load i32, i32* @y.4
  %133 = sub i32 0, 1
  %134 = add i32 %131, %133
  %135 = sub i32 %131, 1
  %136 = mul i32 %131, %134
  %137 = urem i32 %136, 2
  %138 = icmp eq i32 %137, 0
  %139 = icmp slt i32 %132, 10
  %140 = xor i1 %138, true
  %141 = xor i1 %139, true
  %142 = xor i1 true, true
  %143 = and i1 %140, true
  %144 = and i1 %138, %142
  %145 = and i1 %141, true
  %146 = and i1 %139, %142
  %147 = or i1 %143, %144
  %148 = or i1 %145, %146
  %149 = xor i1 %147, %148
  %150 = or i1 %140, %141
  %151 = xor i1 %150, true
  %152 = or i1 true, %142
  %153 = and i1 %151, %152
  %154 = or i1 %149, %153
  %155 = or i1 %138, %139
  %156 = select i1 %154, i32 1170065058, i32 -1594618355
  store i32 %156, i32* %switchVar
  br label %loopEnd

originalBBpart218:                                ; preds = %loopEntry
  store i32 -359243798, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %157 = load i32, i32* @x.3
  %158 = load i32, i32* @y.4
  %159 = sub i32 %157, -873959189
  %160 = sub i32 %159, 1
  %161 = add i32 %160, -873959189
  %162 = sub i32 %157, 1
  %163 = mul i32 %157, %161
  %164 = urem i32 %163, 2
  %165 = icmp eq i32 %164, 0
  %166 = icmp slt i32 %158, 10
  %167 = xor i1 %165, true
  %168 = xor i1 %166, true
  %169 = xor i1 false, true
  %170 = and i1 %167, false
  %171 = and i1 %165, %169
  %172 = and i1 %168, false
  %173 = and i1 %166, %169
  %174 = or i1 %170, %171
  %175 = or i1 %172, %173
  %176 = xor i1 %174, %175
  %177 = or i1 %167, %168
  %178 = xor i1 %177, true
  %179 = or i1 false, %169
  %180 = and i1 %178, %179
  %181 = or i1 %176, %180
  %182 = or i1 %165, %166
  %183 = select i1 %181, i32 439120272, i32 644638671
  store i32 %183, i32* %switchVar
  br label %loopEnd

originalBB20:                                     ; preds = %loopEntry
  %184 = load i32, i32* %i, align 4, !dbg !153
  %185 = sub i32 0, 1
  %186 = sub i32 %184, %185
  %inc = add nsw i32 %184, 1, !dbg !153
  store i32 %186, i32* %i, align 4, !dbg !153
  %187 = load i32, i32* @x.3
  %188 = load i32, i32* @y.4
  %189 = sub i32 0, 1
  %190 = add i32 %187, %189
  %191 = sub i32 %187, 1
  %192 = mul i32 %187, %190
  %193 = urem i32 %192, 2
  %194 = icmp eq i32 %193, 0
  %195 = icmp slt i32 %188, 10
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
  %212 = select i1 %210, i32 -1619635452, i32 644638671
  store i32 %212, i32* %switchVar
  br label %loopEnd

originalBBpart224:                                ; preds = %loopEntry
  store i32 -470180524, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %213 = load i32, i32* @x.3
  %214 = load i32, i32* @y.4
  %215 = sub i32 0, 1
  %216 = add i32 %213, %215
  %217 = sub i32 %213, 1
  %218 = mul i32 %213, %216
  %219 = urem i32 %218, 2
  %220 = icmp eq i32 %219, 0
  %221 = icmp slt i32 %214, 10
  %222 = xor i1 %220, true
  %223 = xor i1 %221, true
  %224 = xor i1 false, true
  %225 = and i1 %222, false
  %226 = and i1 %220, %224
  %227 = and i1 %223, false
  %228 = and i1 %221, %224
  %229 = or i1 %225, %226
  %230 = or i1 %227, %228
  %231 = xor i1 %229, %230
  %232 = or i1 %222, %223
  %233 = xor i1 %232, true
  %234 = or i1 false, %224
  %235 = and i1 %233, %234
  %236 = or i1 %231, %235
  %237 = or i1 %220, %221
  %238 = select i1 %236, i32 -1721050611, i32 -1170498868
  store i32 %238, i32* %switchVar
  br label %loopEnd

originalBB26:                                     ; preds = %loopEntry
  %239 = load i32*, i32** %arr, align 8, !dbg !154
  %240 = load i32, i32* %n, align 4, !dbg !155
  call void @cocktail_sort(i32* %239, i32 %240), !dbg !156
  %241 = load i32*, i32** %arr, align 8, !dbg !157
  %arrayidx8 = getelementptr inbounds i32, i32* %241, i64 0, !dbg !157
  %242 = load i32, i32* %arrayidx8, align 4, !dbg !157
  store i32 %242, i32* @result, align 4, !dbg !158
  %243 = load i32*, i32** %arr, align 8, !dbg !159
  %244 = bitcast i32* %243 to i8*, !dbg !159
  call void @free(i8* %244), !dbg !160
  %call9 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !161
  store i32 0, i32* %retval, align 4, !dbg !162
  %245 = load i32, i32* @x.3
  %246 = load i32, i32* @y.4
  %247 = sub i32 0, 1
  %248 = add i32 %245, %247
  %249 = sub i32 %245, 1
  %250 = mul i32 %245, %248
  %251 = urem i32 %250, 2
  %252 = icmp eq i32 %251, 0
  %253 = icmp slt i32 %246, 10
  %254 = and i1 %252, %253
  %255 = xor i1 %252, %253
  %256 = or i1 %254, %255
  %257 = or i1 %252, %253
  %258 = select i1 %256, i32 -1795484674, i32 -1170498868
  store i32 %258, i32* %switchVar
  br label %loopEnd

originalBBpart228:                                ; preds = %loopEntry
  store i32 733839048, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %259 = load i32, i32* %retval, align 4, !dbg !163
  ret i32 %259, !dbg !163

originalBBalteredBB:                              ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !122
  store i32 -904749419, i32* %switchVar
  br label %loopEnd

originalBB10alteredBB:                            ; preds = %loopEntry
  store i32 1, i32* %retval, align 4, !dbg !137
  store i32 1933418920, i32* %switchVar
  br label %loopEnd

originalBB14alteredBB:                            ; preds = %loopEntry
  %260 = load i8**, i8*** %argv.addr, align 8, !dbg !145
  %261 = load i32, i32* %i, align 4, !dbg !147
  %262 = sub i32 0, %261
  %263 = add i32 0, %262
  %_ = sub i32 0, %261
  %264 = sub i32 0, %263
  %265 = sub i32 0, 1
  %266 = add i32 %264, %265
  %267 = sub i32 0, %266
  %gen = add i32 %263, 1
  %_15 = shl i32 %261, 1
  %_16 = shl i32 %261, 1
  %268 = sub i32 0, %261
  %269 = sub i32 0, 1
  %270 = add i32 %268, %269
  %271 = sub i32 0, %270
  %addalteredBB = add nsw i32 %261, 1, !dbg !148
  %idxpromalteredBB = sext i32 %271 to i64, !dbg !145
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %260, i64 %idxpromalteredBB, !dbg !145
  %272 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !145
  %call5alteredBB = call i32 @atoi(i8* %272), !dbg !149
  %273 = load i32*, i32** %arr, align 8, !dbg !150
  %274 = load i32, i32* %i, align 4, !dbg !151
  %idxprom6alteredBB = sext i32 %274 to i64, !dbg !150
  %arrayidx7alteredBB = getelementptr inbounds i32, i32* %273, i64 %idxprom6alteredBB, !dbg !150
  store i32 %call5alteredBB, i32* %arrayidx7alteredBB, align 4, !dbg !152
  store i32 -410158086, i32* %switchVar
  br label %loopEnd

originalBB20alteredBB:                            ; preds = %loopEntry
  %275 = load i32, i32* %i, align 4, !dbg !153
  %_21 = shl i32 %275, 1
  %_22 = shl i32 %275, 1
  %276 = sub i32 0, 1
  %277 = sub i32 %275, %276
  %incalteredBB = add nsw i32 %275, 1, !dbg !153
  store i32 %277, i32* %i, align 4, !dbg !153
  store i32 439120272, i32* %switchVar
  br label %loopEnd

originalBB26alteredBB:                            ; preds = %loopEntry
  %278 = load i32*, i32** %arr, align 8, !dbg !154
  %279 = load i32, i32* %n, align 4, !dbg !155
  call void @cocktail_sort(i32* %278, i32 %279), !dbg !156
  %280 = load i32*, i32** %arr, align 8, !dbg !157
  %arrayidx8alteredBB = getelementptr inbounds i32, i32* %280, i64 0, !dbg !157
  %281 = load i32, i32* %arrayidx8alteredBB, align 4, !dbg !157
  store i32 %281, i32* @result, align 4, !dbg !158
  %282 = load i32*, i32** %arr, align 8, !dbg !159
  %283 = bitcast i32* %282 to i8*, !dbg !159
  call void @free(i8* %283), !dbg !160
  %call9alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !161
  store i32 0, i32* %retval, align 4, !dbg !162
  store i32 -1721050611, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB26alteredBB, %originalBB20alteredBB, %originalBB14alteredBB, %originalBB10alteredBB, %originalBBalteredBB, %originalBBpart228, %originalBB26, %for.end, %originalBBpart224, %originalBB20, %for.inc, %originalBBpart218, %originalBB14, %for.body, %for.cond, %if.end2, %originalBBpart212, %originalBB10, %if.then1, %if.end, %originalBBpart2, %originalBB, %if.then, %first, %switchDefault
  br label %loopEntry
}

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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !10, line: 17, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !9, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/cocktail_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !8}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!9 = !{!0}
!10 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/cocktail_sort.c", directory: "/CC-Artifact")
!11 = !{i32 7, !"Dwarf Version", i32 4}
!12 = !{i32 2, !"Debug Info Version", i32 3}
!13 = !{i32 1, !"wchar_size", i32 4}
!14 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!15 = distinct !DISubprogram(name: "swap", scope: !10, file: !10, line: 24, type: !16, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!16 = !DISubroutineType(types: !17)
!17 = !{null, !6, !6}
!18 = !DILocalVariable(name: "a", arg: 1, scope: !15, file: !10, line: 24, type: !6)
!19 = !DILocation(line: 24, column: 16, scope: !15)
!20 = !DILocalVariable(name: "b", arg: 2, scope: !15, file: !10, line: 24, type: !6)
!21 = !DILocation(line: 24, column: 24, scope: !15)
!22 = !DILocalVariable(name: "t", scope: !15, file: !10, line: 25, type: !7)
!23 = !DILocation(line: 25, column: 9, scope: !15)
!24 = !DILocation(line: 25, column: 14, scope: !15)
!25 = !DILocation(line: 25, column: 13, scope: !15)
!26 = !DILocation(line: 26, column: 11, scope: !15)
!27 = !DILocation(line: 26, column: 10, scope: !15)
!28 = !DILocation(line: 26, column: 6, scope: !15)
!29 = !DILocation(line: 26, column: 8, scope: !15)
!30 = !DILocation(line: 27, column: 10, scope: !15)
!31 = !DILocation(line: 27, column: 6, scope: !15)
!32 = !DILocation(line: 27, column: 8, scope: !15)
!33 = !DILocation(line: 28, column: 1, scope: !15)
!34 = distinct !DISubprogram(name: "cocktail_sort", scope: !10, file: !10, line: 30, type: !35, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!35 = !DISubroutineType(types: !36)
!36 = !{null, !6, !7}
!37 = !DILocalVariable(name: "arr", arg: 1, scope: !34, file: !10, line: 30, type: !6)
!38 = !DILocation(line: 30, column: 25, scope: !34)
!39 = !DILocalVariable(name: "n", arg: 2, scope: !34, file: !10, line: 30, type: !7)
!40 = !DILocation(line: 30, column: 34, scope: !34)
!41 = !DILocalVariable(name: "start", scope: !34, file: !10, line: 31, type: !7)
!42 = !DILocation(line: 31, column: 9, scope: !34)
!43 = !DILocalVariable(name: "end", scope: !34, file: !10, line: 31, type: !7)
!44 = !DILocation(line: 31, column: 20, scope: !34)
!45 = !DILocation(line: 31, column: 26, scope: !34)
!46 = !DILocation(line: 31, column: 28, scope: !34)
!47 = !DILocalVariable(name: "swapped", scope: !34, file: !10, line: 32, type: !7)
!48 = !DILocation(line: 32, column: 9, scope: !34)
!49 = !DILocation(line: 34, column: 12, scope: !34)
!50 = !DILocation(line: 34, column: 5, scope: !34)
!51 = !DILocation(line: 35, column: 17, scope: !52)
!52 = distinct !DILexicalBlock(scope: !34, file: !10, line: 34, column: 21)
!53 = !DILocalVariable(name: "i", scope: !54, file: !10, line: 37, type: !7)
!54 = distinct !DILexicalBlock(scope: !52, file: !10, line: 37, column: 9)
!55 = !DILocation(line: 37, column: 18, scope: !54)
!56 = !DILocation(line: 37, column: 22, scope: !54)
!57 = !DILocation(line: 37, column: 29, scope: !58)
!58 = distinct !DILexicalBlock(scope: !54, file: !10, line: 37, column: 9)
!59 = !DILocation(line: 37, column: 33, scope: !58)
!60 = !DILocation(line: 37, column: 31, scope: !58)
!61 = !DILocation(line: 38, column: 17, scope: !62)
!62 = distinct !DILexicalBlock(scope: !63, file: !10, line: 38, column: 17)
!63 = distinct !DILexicalBlock(scope: !58, file: !10, line: 37, column: 43)
!64 = !DILocation(line: 38, column: 21, scope: !62)
!65 = !DILocation(line: 38, column: 26, scope: !62)
!66 = !DILocation(line: 38, column: 30, scope: !62)
!67 = !DILocation(line: 38, column: 32, scope: !62)
!68 = !DILocation(line: 38, column: 24, scope: !62)
!69 = !DILocation(line: 39, column: 23, scope: !70)
!70 = distinct !DILexicalBlock(scope: !62, file: !10, line: 38, column: 38)
!71 = !DILocation(line: 39, column: 27, scope: !70)
!72 = !DILocation(line: 39, column: 32, scope: !70)
!73 = !DILocation(line: 39, column: 36, scope: !70)
!74 = !DILocation(line: 39, column: 38, scope: !70)
!75 = !DILocation(line: 39, column: 17, scope: !70)
!76 = !DILocation(line: 40, column: 25, scope: !70)
!77 = !DILocation(line: 37, column: 38, scope: !58)
!78 = !DILocation(line: 44, column: 14, scope: !79)
!79 = distinct !DILexicalBlock(scope: !52, file: !10, line: 44, column: 13)
!80 = !DILocation(line: 46, column: 17, scope: !52)
!81 = !DILocation(line: 47, column: 9, scope: !52)
!82 = !DILocalVariable(name: "i", scope: !83, file: !10, line: 49, type: !7)
!83 = distinct !DILexicalBlock(scope: !52, file: !10, line: 49, column: 9)
!84 = !DILocation(line: 49, column: 18, scope: !83)
!85 = !DILocation(line: 49, column: 22, scope: !83)
!86 = !DILocation(line: 49, column: 27, scope: !87)
!87 = distinct !DILexicalBlock(scope: !83, file: !10, line: 49, column: 9)
!88 = !DILocation(line: 49, column: 31, scope: !87)
!89 = !DILocation(line: 49, column: 29, scope: !87)
!90 = !DILocation(line: 50, column: 17, scope: !91)
!91 = distinct !DILexicalBlock(scope: !92, file: !10, line: 50, column: 17)
!92 = distinct !DILexicalBlock(scope: !87, file: !10, line: 49, column: 43)
!93 = !DILocation(line: 50, column: 21, scope: !91)
!94 = !DILocation(line: 50, column: 23, scope: !91)
!95 = !DILocation(line: 50, column: 30, scope: !91)
!96 = !DILocation(line: 50, column: 34, scope: !91)
!97 = !DILocation(line: 50, column: 28, scope: !91)
!98 = !DILocation(line: 51, column: 23, scope: !99)
!99 = distinct !DILexicalBlock(scope: !91, file: !10, line: 50, column: 38)
!100 = !DILocation(line: 51, column: 27, scope: !99)
!101 = !DILocation(line: 51, column: 29, scope: !99)
!102 = !DILocation(line: 51, column: 36, scope: !99)
!103 = !DILocation(line: 51, column: 40, scope: !99)
!104 = !DILocation(line: 51, column: 17, scope: !99)
!105 = !DILocation(line: 52, column: 25, scope: !99)
!106 = !DILocation(line: 49, column: 38, scope: !87)
!107 = !DILocation(line: 56, column: 9, scope: !52)
!108 = !DILocation(line: 58, column: 1, scope: !34)
!109 = distinct !DISubprogram(name: "main", scope: !10, file: !10, line: 60, type: !110, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!110 = !DISubroutineType(types: !111)
!111 = !{!7, !7, !112}
!112 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !113, size: 64)
!113 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !114, size: 64)
!114 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!115 = !DILocalVariable(name: "argc", arg: 1, scope: !109, file: !10, line: 60, type: !7)
!116 = !DILocation(line: 60, column: 14, scope: !109)
!117 = !DILocalVariable(name: "argv", arg: 2, scope: !109, file: !10, line: 60, type: !112)
!118 = !DILocation(line: 60, column: 26, scope: !109)
!119 = !DILocation(line: 61, column: 9, scope: !120)
!120 = distinct !DILexicalBlock(scope: !109, file: !10, line: 61, column: 9)
!121 = !DILocation(line: 61, column: 14, scope: !120)
!122 = !DILocation(line: 62, column: 9, scope: !123)
!123 = distinct !DILexicalBlock(scope: !120, file: !10, line: 61, column: 20)
!124 = !DILocalVariable(name: "n", scope: !109, file: !10, line: 65, type: !7)
!125 = !DILocation(line: 65, column: 9, scope: !109)
!126 = !DILocation(line: 65, column: 13, scope: !109)
!127 = !DILocation(line: 65, column: 18, scope: !109)
!128 = !DILocalVariable(name: "arr", scope: !109, file: !10, line: 66, type: !6)
!129 = !DILocation(line: 66, column: 10, scope: !109)
!130 = !DILocation(line: 66, column: 45, scope: !109)
!131 = !DILocation(line: 66, column: 30, scope: !109)
!132 = !DILocation(line: 66, column: 47, scope: !109)
!133 = !DILocation(line: 66, column: 23, scope: !109)
!134 = !DILocation(line: 66, column: 16, scope: !109)
!135 = !DILocation(line: 67, column: 10, scope: !136)
!136 = distinct !DILexicalBlock(scope: !109, file: !10, line: 67, column: 9)
!137 = !DILocation(line: 67, column: 15, scope: !136)
!138 = !DILocalVariable(name: "i", scope: !139, file: !10, line: 69, type: !7)
!139 = distinct !DILexicalBlock(scope: !109, file: !10, line: 69, column: 5)
!140 = !DILocation(line: 69, column: 14, scope: !139)
!141 = !DILocation(line: 69, column: 21, scope: !142)
!142 = distinct !DILexicalBlock(scope: !139, file: !10, line: 69, column: 5)
!143 = !DILocation(line: 69, column: 25, scope: !142)
!144 = !DILocation(line: 69, column: 23, scope: !142)
!145 = !DILocation(line: 70, column: 23, scope: !146)
!146 = distinct !DILexicalBlock(scope: !142, file: !10, line: 69, column: 33)
!147 = !DILocation(line: 70, column: 28, scope: !146)
!148 = !DILocation(line: 70, column: 30, scope: !146)
!149 = !DILocation(line: 70, column: 18, scope: !146)
!150 = !DILocation(line: 70, column: 9, scope: !146)
!151 = !DILocation(line: 70, column: 13, scope: !146)
!152 = !DILocation(line: 70, column: 16, scope: !146)
!153 = !DILocation(line: 69, column: 28, scope: !142)
!154 = !DILocation(line: 73, column: 19, scope: !109)
!155 = !DILocation(line: 73, column: 24, scope: !109)
!156 = !DILocation(line: 73, column: 5, scope: !109)
!157 = !DILocation(line: 75, column: 14, scope: !109)
!158 = !DILocation(line: 75, column: 12, scope: !109)
!159 = !DILocation(line: 77, column: 10, scope: !109)
!160 = !DILocation(line: 77, column: 5, scope: !109)
!161 = !DILocation(line: 79, column: 5, scope: !109)
!162 = !DILocation(line: 80, column: 5, scope: !109)
!163 = !DILocation(line: 81, column: 1, scope: !109)
