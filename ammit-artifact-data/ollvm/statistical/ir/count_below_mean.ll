; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/statistical/count_below_mean.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/statistical/count_below_mean.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !14 {
entry:
  %.reg2mem103 = alloca i32
  %cmp16.reg2mem = alloca i1
  %cmp11.reg2mem = alloca i1
  %cmp.reg2mem = alloca i1
  %i9.reg2mem = alloca i32*
  %count_below.reg2mem = alloca i32*
  %mean.reg2mem = alloca i32*
  %value.reg2mem = alloca i32*
  %i.reg2mem = alloca i32*
  %sum.reg2mem = alloca i32*
  %values.reg2mem = alloca i32**
  %n.reg2mem = alloca i32*
  %argv.addr.reg2mem = alloca i8***
  %argc.addr.reg2mem = alloca i32*
  %retval.reg2mem = alloca i32*
  %.reg2mem55 = alloca i1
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
  store i1 %8, i1* %.reg2mem55
  %switchVar = alloca i32
  store i32 346749498, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar54 = load i32, i32* %switchVar
  switch i32 %switchVar54, label %switchDefault [
    i32 346749498, label %first
    i32 -570238708, label %originalBB
    i32 1715404923, label %originalBBpart2
    i32 -2036448052, label %if.then
    i32 -1974382735, label %if.end
    i32 -865224885, label %if.then1
    i32 -830602688, label %if.end2
    i32 651635671, label %originalBB25
    i32 -1142542933, label %originalBBpart227
    i32 1684757822, label %for.cond
    i32 -1159165367, label %for.body
    i32 413887252, label %for.inc
    i32 -2080490531, label %for.end
    i32 197104106, label %for.cond10
    i32 647768155, label %originalBB29
    i32 -1932815561, label %originalBBpart231
    i32 1358820092, label %for.body13
    i32 1655319360, label %originalBB33
    i32 -1461360031, label %originalBBpart235
    i32 474253214, label %if.then18
    i32 -1172030461, label %if.end20
    i32 -2121284056, label %originalBB37
    i32 402771586, label %originalBBpart239
    i32 -150424105, label %for.inc21
    i32 236285635, label %originalBB41
    i32 1660768301, label %originalBBpart244
    i32 1976943955, label %for.end23
    i32 231307632, label %originalBB46
    i32 -1293936723, label %originalBBpart248
    i32 40909634, label %return
    i32 -317717945, label %originalBB50
    i32 -2015898122, label %originalBBpart252
    i32 -1077510423, label %originalBBalteredBB
    i32 267081039, label %originalBB25alteredBB
    i32 805915985, label %originalBB29alteredBB
    i32 661027432, label %originalBB33alteredBB
    i32 1227303931, label %originalBB37alteredBB
    i32 840934240, label %originalBB41alteredBB
    i32 1593120354, label %originalBB46alteredBB
    i32 930385675, label %originalBB50alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload56 = load volatile i1, i1* %.reg2mem55
  %9 = and i1 %.reload, %.reload56
  %10 = xor i1 %.reload, %.reload56
  %11 = or i1 %9, %10
  %12 = or i1 %.reload, %.reload56
  %13 = select i1 %11, i32 -570238708, i32 -1077510423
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
  %values = alloca i32*, align 8
  store i32** %values, i32*** %values.reg2mem
  %sum = alloca i32, align 4
  store i32* %sum, i32** %sum.reg2mem
  %i = alloca i32, align 4
  store i32* %i, i32** %i.reg2mem
  %value = alloca i32, align 4
  store i32* %value, i32** %value.reg2mem
  %mean = alloca i32, align 4
  store i32* %mean, i32** %mean.reg2mem
  %count_below = alloca i32, align 4
  store i32* %count_below, i32** %count_below.reg2mem
  %i9 = alloca i32, align 4
  store i32* %i9, i32** %i9.reg2mem
  %retval.reload62 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload62, align 4
  %argc.addr.reload64 = load volatile i32*, i32** %argc.addr.reg2mem
  store i32 %argc, i32* %argc.addr.reload64, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %argv.addr.reload65 = load volatile i8***, i8**** %argv.addr.reg2mem
  store i8** %argv, i8*** %argv.addr.reload65, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !22, metadata !DIExpression()), !dbg !23
  %argc.addr.reload63 = load volatile i32*, i32** %argc.addr.reg2mem
  %14 = load i32, i32* %argc.addr.reload63, align 4, !dbg !24
  %cmp = icmp sle i32 %14, 1, !dbg !26
  store i1 %cmp, i1* %cmp.reg2mem
  %15 = load i32, i32* @x
  %16 = load i32, i32* @y
  %17 = sub i32 %15, -1054308220
  %18 = sub i32 %17, 1
  %19 = add i32 %18, -1054308220
  %20 = sub i32 %15, 1
  %21 = mul i32 %15, %19
  %22 = urem i32 %21, 2
  %23 = icmp eq i32 %22, 0
  %24 = icmp slt i32 %16, 10
  %25 = and i1 %23, %24
  %26 = xor i1 %23, %24
  %27 = or i1 %25, %26
  %28 = or i1 %23, %24
  %29 = select i1 %27, i32 1715404923, i32 -1077510423
  store i32 %29, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %30 = select i1 %cmp.reload, i32 -2036448052, i32 -1974382735
  store i32 %30, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %retval.reload61 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload61, align 4, !dbg !27
  store i32 40909634, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %n, metadata !29, metadata !DIExpression()), !dbg !30
  %argc.addr.reload = load volatile i32*, i32** %argc.addr.reg2mem
  %31 = load i32, i32* %argc.addr.reload, align 4, !dbg !31
  %32 = add i32 %31, 1407486382
  %33 = sub i32 %32, 1
  %34 = sub i32 %33, 1407486382
  %sub = sub nsw i32 %31, 1, !dbg !32
  %n.reload70 = load volatile i32*, i32** %n.reg2mem
  store i32 %34, i32* %n.reload70, align 4, !dbg !30
  call void @llvm.dbg.declare(metadata i32** %values, metadata !33, metadata !DIExpression()), !dbg !34
  %n.reload69 = load volatile i32*, i32** %n.reg2mem
  %35 = load i32, i32* %n.reload69, align 4, !dbg !35
  %conv = sext i32 %35 to i64, !dbg !35
  %mul = mul i64 %conv, 4, !dbg !36
  %call = call i8* @malloc(i64 %mul), !dbg !37
  %36 = bitcast i8* %call to i32*, !dbg !38
  %values.reload76 = load volatile i32**, i32*** %values.reg2mem
  store i32* %36, i32** %values.reload76, align 8, !dbg !34
  %values.reload75 = load volatile i32**, i32*** %values.reg2mem
  %37 = load i32*, i32** %values.reload75, align 8, !dbg !39
  %tobool = icmp ne i32* %37, null, !dbg !39
  %38 = select i1 %tobool, i32 -830602688, i32 -865224885
  store i32 %38, i32* %switchVar
  br label %loopEnd

if.then1:                                         ; preds = %loopEntry
  %retval.reload60 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload60, align 4, !dbg !41
  store i32 40909634, i32* %switchVar
  br label %loopEnd

if.end2:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %sum, metadata !43, metadata !DIExpression()), !dbg !44
  %39 = load i32, i32* @x
  %40 = load i32, i32* @y
  %41 = sub i32 0, 1
  %42 = add i32 %39, %41
  %43 = sub i32 %39, 1
  %44 = mul i32 %39, %42
  %45 = urem i32 %44, 2
  %46 = icmp eq i32 %45, 0
  %47 = icmp slt i32 %40, 10
  %48 = and i1 %46, %47
  %49 = xor i1 %46, %47
  %50 = or i1 %48, %49
  %51 = or i1 %46, %47
  %52 = select i1 %50, i32 651635671, i32 267081039
  store i32 %52, i32* %switchVar
  br label %loopEnd

originalBB25:                                     ; preds = %loopEntry
  %sum.reload80 = load volatile i32*, i32** %sum.reg2mem
  store i32 0, i32* %sum.reload80, align 4, !dbg !44
  call void @llvm.dbg.declare(metadata i32* %i, metadata !45, metadata !DIExpression()), !dbg !47
  %i.reload86 = load volatile i32*, i32** %i.reg2mem
  store i32 0, i32* %i.reload86, align 4, !dbg !47
  %53 = load i32, i32* @x
  %54 = load i32, i32* @y
  %55 = add i32 %53, -1062626318
  %56 = sub i32 %55, 1
  %57 = sub i32 %56, -1062626318
  %58 = sub i32 %53, 1
  %59 = mul i32 %53, %57
  %60 = urem i32 %59, 2
  %61 = icmp eq i32 %60, 0
  %62 = icmp slt i32 %54, 10
  %63 = xor i1 %61, true
  %64 = xor i1 %62, true
  %65 = xor i1 false, true
  %66 = and i1 %63, false
  %67 = and i1 %61, %65
  %68 = and i1 %64, false
  %69 = and i1 %62, %65
  %70 = or i1 %66, %67
  %71 = or i1 %68, %69
  %72 = xor i1 %70, %71
  %73 = or i1 %63, %64
  %74 = xor i1 %73, true
  %75 = or i1 false, %65
  %76 = and i1 %74, %75
  %77 = or i1 %72, %76
  %78 = or i1 %61, %62
  %79 = select i1 %77, i32 -1142542933, i32 267081039
  store i32 %79, i32* %switchVar
  br label %loopEnd

originalBBpart227:                                ; preds = %loopEntry
  store i32 1684757822, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %i.reload85 = load volatile i32*, i32** %i.reg2mem
  %80 = load i32, i32* %i.reload85, align 4, !dbg !48
  %n.reload68 = load volatile i32*, i32** %n.reg2mem
  %81 = load i32, i32* %n.reload68, align 4, !dbg !50
  %cmp3 = icmp slt i32 %80, %81, !dbg !51
  %82 = select i1 %cmp3, i32 -1159165367, i32 -2080490531
  store i32 %82, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %value, metadata !52, metadata !DIExpression()), !dbg !54
  %argv.addr.reload = load volatile i8***, i8**** %argv.addr.reg2mem
  %83 = load i8**, i8*** %argv.addr.reload, align 8, !dbg !55
  %i.reload84 = load volatile i32*, i32** %i.reg2mem
  %84 = load i32, i32* %i.reload84, align 4, !dbg !56
  %85 = sub i32 0, 1
  %86 = sub i32 %84, %85
  %add = add nsw i32 %84, 1, !dbg !57
  %idxprom = sext i32 %86 to i64, !dbg !55
  %arrayidx = getelementptr inbounds i8*, i8** %83, i64 %idxprom, !dbg !55
  %87 = load i8*, i8** %arrayidx, align 8, !dbg !55
  %call5 = call i32 @atoi(i8* %87), !dbg !58
  %value.reload88 = load volatile i32*, i32** %value.reg2mem
  store i32 %call5, i32* %value.reload88, align 4, !dbg !54
  %value.reload87 = load volatile i32*, i32** %value.reg2mem
  %88 = load i32, i32* %value.reload87, align 4, !dbg !59
  %values.reload74 = load volatile i32**, i32*** %values.reg2mem
  %89 = load i32*, i32** %values.reload74, align 8, !dbg !60
  %i.reload83 = load volatile i32*, i32** %i.reg2mem
  %90 = load i32, i32* %i.reload83, align 4, !dbg !61
  %idxprom6 = sext i32 %90 to i64, !dbg !60
  %arrayidx7 = getelementptr inbounds i32, i32* %89, i64 %idxprom6, !dbg !60
  store i32 %88, i32* %arrayidx7, align 4, !dbg !62
  %value.reload = load volatile i32*, i32** %value.reg2mem
  %91 = load i32, i32* %value.reload, align 4, !dbg !63
  %sum.reload79 = load volatile i32*, i32** %sum.reg2mem
  %92 = load i32, i32* %sum.reload79, align 4, !dbg !64
  %93 = add i32 %92, 1539915311
  %94 = add i32 %93, %91
  %95 = sub i32 %94, 1539915311
  %add8 = add nsw i32 %92, %91, !dbg !64
  %sum.reload78 = load volatile i32*, i32** %sum.reg2mem
  store i32 %95, i32* %sum.reload78, align 4, !dbg !64
  store i32 413887252, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %i.reload82 = load volatile i32*, i32** %i.reg2mem
  %96 = load i32, i32* %i.reload82, align 4, !dbg !65
  %97 = sub i32 %96, -877963040
  %98 = add i32 %97, 1
  %99 = add i32 %98, -877963040
  %inc = add nsw i32 %96, 1, !dbg !65
  %i.reload81 = load volatile i32*, i32** %i.reg2mem
  store i32 %99, i32* %i.reload81, align 4, !dbg !65
  store i32 1684757822, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %mean, metadata !66, metadata !DIExpression()), !dbg !67
  %sum.reload77 = load volatile i32*, i32** %sum.reg2mem
  %100 = load i32, i32* %sum.reload77, align 4, !dbg !68
  %n.reload67 = load volatile i32*, i32** %n.reg2mem
  %101 = load i32, i32* %n.reload67, align 4, !dbg !69
  %div = sdiv i32 %100, %101, !dbg !70
  %mean.reload90 = load volatile i32*, i32** %mean.reg2mem
  store i32 %div, i32* %mean.reload90, align 4, !dbg !67
  call void @llvm.dbg.declare(metadata i32* %count_below, metadata !71, metadata !DIExpression()), !dbg !72
  %count_below.reload94 = load volatile i32*, i32** %count_below.reg2mem
  store i32 0, i32* %count_below.reload94, align 4, !dbg !72
  call void @llvm.dbg.declare(metadata i32* %i9, metadata !73, metadata !DIExpression()), !dbg !75
  %i9.reload102 = load volatile i32*, i32** %i9.reg2mem
  store i32 0, i32* %i9.reload102, align 4, !dbg !75
  store i32 197104106, i32* %switchVar
  br label %loopEnd

for.cond10:                                       ; preds = %loopEntry
  %102 = load i32, i32* @x
  %103 = load i32, i32* @y
  %104 = sub i32 %102, -872625950
  %105 = sub i32 %104, 1
  %106 = add i32 %105, -872625950
  %107 = sub i32 %102, 1
  %108 = mul i32 %102, %106
  %109 = urem i32 %108, 2
  %110 = icmp eq i32 %109, 0
  %111 = icmp slt i32 %103, 10
  %112 = and i1 %110, %111
  %113 = xor i1 %110, %111
  %114 = or i1 %112, %113
  %115 = or i1 %110, %111
  %116 = select i1 %114, i32 647768155, i32 805915985
  store i32 %116, i32* %switchVar
  br label %loopEnd

originalBB29:                                     ; preds = %loopEntry
  %i9.reload101 = load volatile i32*, i32** %i9.reg2mem
  %117 = load i32, i32* %i9.reload101, align 4, !dbg !76
  %n.reload66 = load volatile i32*, i32** %n.reg2mem
  %118 = load i32, i32* %n.reload66, align 4, !dbg !78
  %cmp11 = icmp slt i32 %117, %118, !dbg !79
  store i1 %cmp11, i1* %cmp11.reg2mem
  %119 = load i32, i32* @x
  %120 = load i32, i32* @y
  %121 = add i32 %119, 412710162
  %122 = sub i32 %121, 1
  %123 = sub i32 %122, 412710162
  %124 = sub i32 %119, 1
  %125 = mul i32 %119, %123
  %126 = urem i32 %125, 2
  %127 = icmp eq i32 %126, 0
  %128 = icmp slt i32 %120, 10
  %129 = xor i1 %127, true
  %130 = xor i1 %128, true
  %131 = xor i1 true, true
  %132 = and i1 %129, true
  %133 = and i1 %127, %131
  %134 = and i1 %130, true
  %135 = and i1 %128, %131
  %136 = or i1 %132, %133
  %137 = or i1 %134, %135
  %138 = xor i1 %136, %137
  %139 = or i1 %129, %130
  %140 = xor i1 %139, true
  %141 = or i1 true, %131
  %142 = and i1 %140, %141
  %143 = or i1 %138, %142
  %144 = or i1 %127, %128
  %145 = select i1 %143, i32 -1932815561, i32 805915985
  store i32 %145, i32* %switchVar
  br label %loopEnd

originalBBpart231:                                ; preds = %loopEntry
  %cmp11.reload = load volatile i1, i1* %cmp11.reg2mem
  %146 = select i1 %cmp11.reload, i32 1358820092, i32 1976943955
  store i32 %146, i32* %switchVar
  br label %loopEnd

for.body13:                                       ; preds = %loopEntry
  %147 = load i32, i32* @x
  %148 = load i32, i32* @y
  %149 = add i32 %147, -1497305362
  %150 = sub i32 %149, 1
  %151 = sub i32 %150, -1497305362
  %152 = sub i32 %147, 1
  %153 = mul i32 %147, %151
  %154 = urem i32 %153, 2
  %155 = icmp eq i32 %154, 0
  %156 = icmp slt i32 %148, 10
  %157 = xor i1 %155, true
  %158 = xor i1 %156, true
  %159 = xor i1 true, true
  %160 = and i1 %157, true
  %161 = and i1 %155, %159
  %162 = and i1 %158, true
  %163 = and i1 %156, %159
  %164 = or i1 %160, %161
  %165 = or i1 %162, %163
  %166 = xor i1 %164, %165
  %167 = or i1 %157, %158
  %168 = xor i1 %167, true
  %169 = or i1 true, %159
  %170 = and i1 %168, %169
  %171 = or i1 %166, %170
  %172 = or i1 %155, %156
  %173 = select i1 %171, i32 1655319360, i32 661027432
  store i32 %173, i32* %switchVar
  br label %loopEnd

originalBB33:                                     ; preds = %loopEntry
  %values.reload73 = load volatile i32**, i32*** %values.reg2mem
  %174 = load i32*, i32** %values.reload73, align 8, !dbg !80
  %i9.reload100 = load volatile i32*, i32** %i9.reg2mem
  %175 = load i32, i32* %i9.reload100, align 4, !dbg !83
  %idxprom14 = sext i32 %175 to i64, !dbg !80
  %arrayidx15 = getelementptr inbounds i32, i32* %174, i64 %idxprom14, !dbg !80
  %176 = load i32, i32* %arrayidx15, align 4, !dbg !80
  %mean.reload89 = load volatile i32*, i32** %mean.reg2mem
  %177 = load i32, i32* %mean.reload89, align 4, !dbg !84
  %cmp16 = icmp slt i32 %176, %177, !dbg !85
  store i1 %cmp16, i1* %cmp16.reg2mem
  %178 = load i32, i32* @x
  %179 = load i32, i32* @y
  %180 = sub i32 %178, 1492083292
  %181 = sub i32 %180, 1
  %182 = add i32 %181, 1492083292
  %183 = sub i32 %178, 1
  %184 = mul i32 %178, %182
  %185 = urem i32 %184, 2
  %186 = icmp eq i32 %185, 0
  %187 = icmp slt i32 %179, 10
  %188 = xor i1 %186, true
  %189 = xor i1 %187, true
  %190 = xor i1 true, true
  %191 = and i1 %188, true
  %192 = and i1 %186, %190
  %193 = and i1 %189, true
  %194 = and i1 %187, %190
  %195 = or i1 %191, %192
  %196 = or i1 %193, %194
  %197 = xor i1 %195, %196
  %198 = or i1 %188, %189
  %199 = xor i1 %198, true
  %200 = or i1 true, %190
  %201 = and i1 %199, %200
  %202 = or i1 %197, %201
  %203 = or i1 %186, %187
  %204 = select i1 %202, i32 -1461360031, i32 661027432
  store i32 %204, i32* %switchVar
  br label %loopEnd

originalBBpart235:                                ; preds = %loopEntry
  %cmp16.reload = load volatile i1, i1* %cmp16.reg2mem
  %205 = select i1 %cmp16.reload, i32 474253214, i32 -1172030461
  store i32 %205, i32* %switchVar
  br label %loopEnd

if.then18:                                        ; preds = %loopEntry
  %count_below.reload93 = load volatile i32*, i32** %count_below.reg2mem
  %206 = load i32, i32* %count_below.reload93, align 4, !dbg !86
  %207 = sub i32 0, 1
  %208 = sub i32 %206, %207
  %inc19 = add nsw i32 %206, 1, !dbg !86
  %count_below.reload92 = load volatile i32*, i32** %count_below.reg2mem
  store i32 %208, i32* %count_below.reload92, align 4, !dbg !86
  store i32 -1172030461, i32* %switchVar
  br label %loopEnd

if.end20:                                         ; preds = %loopEntry
  %209 = load i32, i32* @x
  %210 = load i32, i32* @y
  %211 = add i32 %209, 1295912534
  %212 = sub i32 %211, 1
  %213 = sub i32 %212, 1295912534
  %214 = sub i32 %209, 1
  %215 = mul i32 %209, %213
  %216 = urem i32 %215, 2
  %217 = icmp eq i32 %216, 0
  %218 = icmp slt i32 %210, 10
  %219 = and i1 %217, %218
  %220 = xor i1 %217, %218
  %221 = or i1 %219, %220
  %222 = or i1 %217, %218
  %223 = select i1 %221, i32 -2121284056, i32 1227303931
  store i32 %223, i32* %switchVar
  br label %loopEnd

originalBB37:                                     ; preds = %loopEntry
  %224 = load i32, i32* @x
  %225 = load i32, i32* @y
  %226 = add i32 %224, -1823799286
  %227 = sub i32 %226, 1
  %228 = sub i32 %227, -1823799286
  %229 = sub i32 %224, 1
  %230 = mul i32 %224, %228
  %231 = urem i32 %230, 2
  %232 = icmp eq i32 %231, 0
  %233 = icmp slt i32 %225, 10
  %234 = xor i1 %232, true
  %235 = xor i1 %233, true
  %236 = xor i1 true, true
  %237 = and i1 %234, true
  %238 = and i1 %232, %236
  %239 = and i1 %235, true
  %240 = and i1 %233, %236
  %241 = or i1 %237, %238
  %242 = or i1 %239, %240
  %243 = xor i1 %241, %242
  %244 = or i1 %234, %235
  %245 = xor i1 %244, true
  %246 = or i1 true, %236
  %247 = and i1 %245, %246
  %248 = or i1 %243, %247
  %249 = or i1 %232, %233
  %250 = select i1 %248, i32 402771586, i32 1227303931
  store i32 %250, i32* %switchVar
  br label %loopEnd

originalBBpart239:                                ; preds = %loopEntry
  store i32 -150424105, i32* %switchVar
  br label %loopEnd

for.inc21:                                        ; preds = %loopEntry
  %251 = load i32, i32* @x
  %252 = load i32, i32* @y
  %253 = sub i32 0, 1
  %254 = add i32 %251, %253
  %255 = sub i32 %251, 1
  %256 = mul i32 %251, %254
  %257 = urem i32 %256, 2
  %258 = icmp eq i32 %257, 0
  %259 = icmp slt i32 %252, 10
  %260 = xor i1 %258, true
  %261 = xor i1 %259, true
  %262 = xor i1 true, true
  %263 = and i1 %260, true
  %264 = and i1 %258, %262
  %265 = and i1 %261, true
  %266 = and i1 %259, %262
  %267 = or i1 %263, %264
  %268 = or i1 %265, %266
  %269 = xor i1 %267, %268
  %270 = or i1 %260, %261
  %271 = xor i1 %270, true
  %272 = or i1 true, %262
  %273 = and i1 %271, %272
  %274 = or i1 %269, %273
  %275 = or i1 %258, %259
  %276 = select i1 %274, i32 236285635, i32 840934240
  store i32 %276, i32* %switchVar
  br label %loopEnd

originalBB41:                                     ; preds = %loopEntry
  %i9.reload99 = load volatile i32*, i32** %i9.reg2mem
  %277 = load i32, i32* %i9.reload99, align 4, !dbg !88
  %278 = sub i32 %277, 589759596
  %279 = add i32 %278, 1
  %280 = add i32 %279, 589759596
  %inc22 = add nsw i32 %277, 1, !dbg !88
  %i9.reload98 = load volatile i32*, i32** %i9.reg2mem
  store i32 %280, i32* %i9.reload98, align 4, !dbg !88
  %281 = load i32, i32* @x
  %282 = load i32, i32* @y
  %283 = sub i32 0, 1
  %284 = add i32 %281, %283
  %285 = sub i32 %281, 1
  %286 = mul i32 %281, %284
  %287 = urem i32 %286, 2
  %288 = icmp eq i32 %287, 0
  %289 = icmp slt i32 %282, 10
  %290 = and i1 %288, %289
  %291 = xor i1 %288, %289
  %292 = or i1 %290, %291
  %293 = or i1 %288, %289
  %294 = select i1 %292, i32 1660768301, i32 840934240
  store i32 %294, i32* %switchVar
  br label %loopEnd

originalBBpart244:                                ; preds = %loopEntry
  store i32 197104106, i32* %switchVar
  br label %loopEnd

for.end23:                                        ; preds = %loopEntry
  %295 = load i32, i32* @x
  %296 = load i32, i32* @y
  %297 = add i32 %295, 407257417
  %298 = sub i32 %297, 1
  %299 = sub i32 %298, 407257417
  %300 = sub i32 %295, 1
  %301 = mul i32 %295, %299
  %302 = urem i32 %301, 2
  %303 = icmp eq i32 %302, 0
  %304 = icmp slt i32 %296, 10
  %305 = and i1 %303, %304
  %306 = xor i1 %303, %304
  %307 = or i1 %305, %306
  %308 = or i1 %303, %304
  %309 = select i1 %307, i32 231307632, i32 1593120354
  store i32 %309, i32* %switchVar
  br label %loopEnd

originalBB46:                                     ; preds = %loopEntry
  %count_below.reload91 = load volatile i32*, i32** %count_below.reg2mem
  %310 = load i32, i32* %count_below.reload91, align 4, !dbg !89
  store i32 %310, i32* @result, align 4, !dbg !90
  %values.reload72 = load volatile i32**, i32*** %values.reg2mem
  %311 = load i32*, i32** %values.reload72, align 8, !dbg !91
  %312 = bitcast i32* %311 to i8*, !dbg !91
  call void @free(i8* %312), !dbg !92
  %call24 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !93
  %retval.reload59 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload59, align 4, !dbg !94
  %313 = load i32, i32* @x
  %314 = load i32, i32* @y
  %315 = add i32 %313, 1444727530
  %316 = sub i32 %315, 1
  %317 = sub i32 %316, 1444727530
  %318 = sub i32 %313, 1
  %319 = mul i32 %313, %317
  %320 = urem i32 %319, 2
  %321 = icmp eq i32 %320, 0
  %322 = icmp slt i32 %314, 10
  %323 = and i1 %321, %322
  %324 = xor i1 %321, %322
  %325 = or i1 %323, %324
  %326 = or i1 %321, %322
  %327 = select i1 %325, i32 -1293936723, i32 1593120354
  store i32 %327, i32* %switchVar
  br label %loopEnd

originalBBpart248:                                ; preds = %loopEntry
  store i32 40909634, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %328 = load i32, i32* @x
  %329 = load i32, i32* @y
  %330 = add i32 %328, -1109373733
  %331 = sub i32 %330, 1
  %332 = sub i32 %331, -1109373733
  %333 = sub i32 %328, 1
  %334 = mul i32 %328, %332
  %335 = urem i32 %334, 2
  %336 = icmp eq i32 %335, 0
  %337 = icmp slt i32 %329, 10
  %338 = and i1 %336, %337
  %339 = xor i1 %336, %337
  %340 = or i1 %338, %339
  %341 = or i1 %336, %337
  %342 = select i1 %340, i32 -317717945, i32 930385675
  store i32 %342, i32* %switchVar
  br label %loopEnd

originalBB50:                                     ; preds = %loopEntry
  %retval.reload58 = load volatile i32*, i32** %retval.reg2mem
  %343 = load i32, i32* %retval.reload58, align 4, !dbg !95
  store i32 %343, i32* %.reg2mem103
  %344 = load i32, i32* @x
  %345 = load i32, i32* @y
  %346 = add i32 %344, -1047816526
  %347 = sub i32 %346, 1
  %348 = sub i32 %347, -1047816526
  %349 = sub i32 %344, 1
  %350 = mul i32 %344, %348
  %351 = urem i32 %350, 2
  %352 = icmp eq i32 %351, 0
  %353 = icmp slt i32 %345, 10
  %354 = xor i1 %352, true
  %355 = xor i1 %353, true
  %356 = xor i1 false, true
  %357 = and i1 %354, false
  %358 = and i1 %352, %356
  %359 = and i1 %355, false
  %360 = and i1 %353, %356
  %361 = or i1 %357, %358
  %362 = or i1 %359, %360
  %363 = xor i1 %361, %362
  %364 = or i1 %354, %355
  %365 = xor i1 %364, true
  %366 = or i1 false, %356
  %367 = and i1 %365, %366
  %368 = or i1 %363, %367
  %369 = or i1 %352, %353
  %370 = select i1 %368, i32 -2015898122, i32 930385675
  store i32 %370, i32* %switchVar
  br label %loopEnd

originalBBpart252:                                ; preds = %loopEntry
  %.reload104 = load volatile i32, i32* %.reg2mem103
  ret i32 %.reload104, !dbg !95

originalBBalteredBB:                              ; preds = %loopEntry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %nalteredBB = alloca i32, align 4
  %valuesalteredBB = alloca i32*, align 8
  %sumalteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %valuealteredBB = alloca i32, align 4
  %meanalteredBB = alloca i32, align 4
  %count_belowalteredBB = alloca i32, align 4
  %i9alteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !96, metadata !DIExpression()), !dbg !21
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !102, metadata !DIExpression()), !dbg !23
  %371 = load i32, i32* %argc.addralteredBB, align 4, !dbg !24
  %cmpalteredBB = icmp sle i32 %371, 1, !dbg !26
  store i32 -570238708, i32* %switchVar
  br label %loopEnd

originalBB25alteredBB:                            ; preds = %loopEntry
  %sum.reload = load volatile i32*, i32** %sum.reg2mem
  store i32 0, i32* %sum.reload, align 4, !dbg !44
  call void @llvm.dbg.declare(metadata !4, metadata !103, metadata !DIExpression()), !dbg !47
  %i.reload = load volatile i32*, i32** %i.reg2mem
  store i32 0, i32* %i.reload, align 4, !dbg !47
  store i32 651635671, i32* %switchVar
  br label %loopEnd

originalBB29alteredBB:                            ; preds = %loopEntry
  %i9.reload97 = load volatile i32*, i32** %i9.reg2mem
  %372 = load i32, i32* %i9.reload97, align 4, !dbg !76
  %n.reload = load volatile i32*, i32** %n.reg2mem
  %373 = load i32, i32* %n.reload, align 4, !dbg !78
  %cmp11alteredBB = icmp slt i32 %372, %373, !dbg !79
  store i32 647768155, i32* %switchVar
  br label %loopEnd

originalBB33alteredBB:                            ; preds = %loopEntry
  %values.reload71 = load volatile i32**, i32*** %values.reg2mem
  %374 = load i32*, i32** %values.reload71, align 8, !dbg !80
  %i9.reload96 = load volatile i32*, i32** %i9.reg2mem
  %375 = load i32, i32* %i9.reload96, align 4, !dbg !83
  %idxprom14alteredBB = sext i32 %375 to i64, !dbg !80
  %arrayidx15alteredBB = getelementptr inbounds i32, i32* %374, i64 %idxprom14alteredBB, !dbg !80
  %376 = load i32, i32* %arrayidx15alteredBB, align 4, !dbg !80
  %mean.reload = load volatile i32*, i32** %mean.reg2mem
  %377 = load i32, i32* %mean.reload, align 4, !dbg !84
  %cmp16alteredBB = icmp slt i32 %376, %377, !dbg !85
  store i32 1655319360, i32* %switchVar
  br label %loopEnd

originalBB37alteredBB:                            ; preds = %loopEntry
  store i32 -2121284056, i32* %switchVar
  br label %loopEnd

originalBB41alteredBB:                            ; preds = %loopEntry
  %i9.reload95 = load volatile i32*, i32** %i9.reg2mem
  %378 = load i32, i32* %i9.reload95, align 4, !dbg !88
  %_ = shl i32 %378, 1
  %_42 = shl i32 %378, 1
  %379 = add i32 %378, 633413658
  %380 = add i32 %379, 1
  %381 = sub i32 %380, 633413658
  %inc22alteredBB = add nsw i32 %378, 1, !dbg !88
  %i9.reload = load volatile i32*, i32** %i9.reg2mem
  store i32 %381, i32* %i9.reload, align 4, !dbg !88
  store i32 236285635, i32* %switchVar
  br label %loopEnd

originalBB46alteredBB:                            ; preds = %loopEntry
  %count_below.reload = load volatile i32*, i32** %count_below.reg2mem
  %382 = load i32, i32* %count_below.reload, align 4, !dbg !89
  store i32 %382, i32* @result, align 4, !dbg !90
  %values.reload = load volatile i32**, i32*** %values.reg2mem
  %383 = load i32*, i32** %values.reload, align 8, !dbg !91
  %384 = bitcast i32* %383 to i8*, !dbg !91
  call void @free(i8* %384), !dbg !92
  %call24alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !93
  %retval.reload57 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload57, align 4, !dbg !94
  store i32 231307632, i32* %switchVar
  br label %loopEnd

originalBB50alteredBB:                            ; preds = %loopEntry
  %retval.reload = load volatile i32*, i32** %retval.reg2mem
  %385 = load i32, i32* %retval.reload, align 4, !dbg !95
  store i32 -317717945, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB50alteredBB, %originalBB46alteredBB, %originalBB41alteredBB, %originalBB37alteredBB, %originalBB33alteredBB, %originalBB29alteredBB, %originalBB25alteredBB, %originalBBalteredBB, %originalBB50, %return, %originalBBpart248, %originalBB46, %for.end23, %originalBBpart244, %originalBB41, %for.inc21, %originalBBpart239, %originalBB37, %if.end20, %if.then18, %originalBBpart235, %originalBB33, %for.body13, %originalBBpart231, %originalBB29, %for.cond10, %for.end, %for.inc, %for.body, %for.cond, %originalBBpart227, %originalBB25, %if.end2, %if.then1, %if.end, %if.then, %originalBBpart2, %originalBB, %first, %switchDefault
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
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/statistical/count_below_mean.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6}
!6 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !7, size: 64)
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{!0}
!9 = !DIFile(filename: "ammit/Benchmarks/IntList/statistical/count_below_mean.c", directory: "/CC-Artifact")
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
!71 = !DILocalVariable(name: "count_below", scope: !14, file: !9, line: 45, type: !7)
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
!96 = !DILocalVariable(name: "argc", arg: 1, scope: !97, file: !9, line: 25, type: !7)
!97 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 25, type: !15, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !98, retainedNodes: !4)
!98 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !99, splitDebugInlining: false, nameTableKind: None)
!99 = !{!100}
!100 = !DIGlobalVariableExpression(var: !101, expr: !DIExpression())
!101 = distinct !DIGlobalVariable(name: "result", scope: !98, file: !9, line: 23, type: !7, isLocal: false, isDefinition: true)
!102 = !DILocalVariable(name: "argv", arg: 2, scope: !97, file: !9, line: 25, type: !17)
!103 = !DILocalVariable(name: "i", scope: !104, file: !9, line: 37, type: !7)
!104 = distinct !DILexicalBlock(scope: !105, file: !9, line: 37, column: 5)
!105 = distinct !DISubprogram(name: "main", scope: !9, file: !9, line: 25, type: !15, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !106, retainedNodes: !4)
!106 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !107, splitDebugInlining: false, nameTableKind: None)
!107 = !{!108}
!108 = !DIGlobalVariableExpression(var: !109, expr: !DIExpression())
!109 = distinct !DIGlobalVariable(name: "result", scope: !106, file: !9, line: 23, type: !7, isLocal: false, isDefinition: true)
