; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/statistical/mean.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/statistical/mean.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

@result = dso_local global i32 0, align 4, !dbg !0
@.str = private unnamed_addr constant [17 x i8] c"The test passed\0A\00", align 1
@x = common global i32 0
@y = common global i32 0

; Function Attrs: noinline nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** %argv) #0 !dbg !12 {
entry:
  %cmp.reg2mem = alloca i1
  %mean.reg2mem = alloca i32*
  %value.reg2mem = alloca i32*
  %arg.reg2mem = alloca i8**
  %i.reg2mem = alloca i32*
  %count.reg2mem = alloca i32*
  %sum.reg2mem = alloca i32*
  %argv.addr.reg2mem = alloca i8***
  %argc.addr.reg2mem = alloca i32*
  %retval.reg2mem = alloca i32*
  %.reg2mem37 = alloca i1
  %.reg2mem = alloca i1
  %0 = load i32, i32* @x
  %1 = load i32, i32* @y
  %2 = add i32 %0, -2091948117
  %3 = sub i32 %2, 1
  %4 = sub i32 %3, -2091948117
  %5 = sub i32 %0, 1
  %6 = mul i32 %0, %4
  %7 = urem i32 %6, 2
  %8 = icmp eq i32 %7, 0
  store i1 %8, i1* %.reg2mem
  %9 = icmp slt i32 %1, 10
  store i1 %9, i1* %.reg2mem37
  %switchVar = alloca i32
  store i32 938283173, i32* %switchVar
  br label %loopEntry

loopEntry:                                        ; preds = %entry, %loopEnd
  %switchVar36 = load i32, i32* %switchVar
  switch i32 %switchVar36, label %switchDefault [
    i32 938283173, label %first
    i32 -334727768, label %originalBB
    i32 1628587161, label %originalBBpart2
    i32 1484560471, label %if.then
    i32 381885590, label %if.end
    i32 1113145429, label %for.cond
    i32 1083171799, label %for.body
    i32 -193365822, label %originalBB7
    i32 1200815961, label %originalBBpart222
    i32 1331028753, label %for.inc
    i32 -1888622838, label %for.end
    i32 824920791, label %if.then4
    i32 -1338193745, label %originalBB24
    i32 446223297, label %originalBBpart226
    i32 -1397825072, label %if.end5
    i32 89357913, label %originalBB28
    i32 -2056652887, label %originalBBpart234
    i32 -1727782249, label %return
    i32 381425581, label %originalBBalteredBB
    i32 -487418840, label %originalBB7alteredBB
    i32 -1085492892, label %originalBB24alteredBB
    i32 1004405053, label %originalBB28alteredBB
  ]

switchDefault:                                    ; preds = %loopEntry
  br label %loopEnd

first:                                            ; preds = %loopEntry
  %.reload = load volatile i1, i1* %.reg2mem
  %.reload38 = load volatile i1, i1* %.reg2mem37
  %10 = and i1 %.reload, %.reload38
  %11 = xor i1 %.reload, %.reload38
  %12 = or i1 %10, %11
  %13 = or i1 %.reload, %.reload38
  %14 = select i1 %12, i32 -334727768, i32 381425581
  store i32 %14, i32* %switchVar
  br label %loopEnd

originalBB:                                       ; preds = %loopEntry
  %retval = alloca i32, align 4
  store i32* %retval, i32** %retval.reg2mem
  %argc.addr = alloca i32, align 4
  store i32* %argc.addr, i32** %argc.addr.reg2mem
  %argv.addr = alloca i8**, align 8
  store i8*** %argv.addr, i8**** %argv.addr.reg2mem
  %sum = alloca i32, align 4
  store i32* %sum, i32** %sum.reg2mem
  %count = alloca i32, align 4
  store i32* %count, i32** %count.reg2mem
  %i = alloca i32, align 4
  store i32* %i, i32** %i.reg2mem
  %arg = alloca i8*, align 8
  store i8** %arg, i8*** %arg.reg2mem
  %value = alloca i32, align 4
  store i32* %value, i32** %value.reg2mem
  %mean = alloca i32, align 4
  store i32* %mean, i32** %mean.reg2mem
  %retval.reload44 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload44, align 4
  %argc.addr.reload46 = load volatile i32*, i32** %argc.addr.reg2mem
  store i32 %argc, i32* %argc.addr.reload46, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addr, metadata !18, metadata !DIExpression()), !dbg !19
  %argv.addr.reload48 = load volatile i8***, i8**** %argv.addr.reg2mem
  store i8** %argv, i8*** %argv.addr.reload48, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addr, metadata !20, metadata !DIExpression()), !dbg !21
  %argc.addr.reload45 = load volatile i32*, i32** %argc.addr.reg2mem
  %15 = load i32, i32* %argc.addr.reload45, align 4, !dbg !22
  %cmp = icmp sle i32 %15, 1, !dbg !24
  store i1 %cmp, i1* %cmp.reg2mem
  %16 = load i32, i32* @x
  %17 = load i32, i32* @y
  %18 = sub i32 %16, -119781939
  %19 = sub i32 %18, 1
  %20 = add i32 %19, -119781939
  %21 = sub i32 %16, 1
  %22 = mul i32 %16, %20
  %23 = urem i32 %22, 2
  %24 = icmp eq i32 %23, 0
  %25 = icmp slt i32 %17, 10
  %26 = and i1 %24, %25
  %27 = xor i1 %24, %25
  %28 = or i1 %26, %27
  %29 = or i1 %24, %25
  %30 = select i1 %28, i32 1628587161, i32 381425581
  store i32 %30, i32* %switchVar
  br label %loopEnd

originalBBpart2:                                  ; preds = %loopEntry
  %cmp.reload = load volatile i1, i1* %cmp.reg2mem
  %31 = select i1 %cmp.reload, i32 1484560471, i32 381885590
  store i32 %31, i32* %switchVar
  br label %loopEnd

if.then:                                          ; preds = %loopEntry
  %retval.reload43 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload43, align 4, !dbg !25
  store i32 -1727782249, i32* %switchVar
  br label %loopEnd

if.end:                                           ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %sum, metadata !27, metadata !DIExpression()), !dbg !28
  %sum.reload54 = load volatile i32*, i32** %sum.reg2mem
  store i32 0, i32* %sum.reload54, align 4, !dbg !28
  call void @llvm.dbg.declare(metadata i32* %count, metadata !29, metadata !DIExpression()), !dbg !30
  %count.reload61 = load volatile i32*, i32** %count.reg2mem
  store i32 0, i32* %count.reload61, align 4, !dbg !30
  call void @llvm.dbg.declare(metadata i32* %i, metadata !31, metadata !DIExpression()), !dbg !33
  %i.reload66 = load volatile i32*, i32** %i.reg2mem
  store i32 1, i32* %i.reload66, align 4, !dbg !33
  store i32 1113145429, i32* %switchVar
  br label %loopEnd

for.cond:                                         ; preds = %loopEntry
  %i.reload65 = load volatile i32*, i32** %i.reg2mem
  %32 = load i32, i32* %i.reload65, align 4, !dbg !34
  %argc.addr.reload = load volatile i32*, i32** %argc.addr.reg2mem
  %33 = load i32, i32* %argc.addr.reload, align 4, !dbg !36
  %cmp1 = icmp slt i32 %32, %33, !dbg !37
  %34 = select i1 %cmp1, i32 1083171799, i32 -1888622838
  store i32 %34, i32* %switchVar
  br label %loopEnd

for.body:                                         ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i8** %arg, metadata !38, metadata !DIExpression()), !dbg !42
  %35 = load i32, i32* @x
  %36 = load i32, i32* @y
  %37 = add i32 %35, 1670899864
  %38 = sub i32 %37, 1
  %39 = sub i32 %38, 1670899864
  %40 = sub i32 %35, 1
  %41 = mul i32 %35, %39
  %42 = urem i32 %41, 2
  %43 = icmp eq i32 %42, 0
  %44 = icmp slt i32 %36, 10
  %45 = xor i1 %43, true
  %46 = xor i1 %44, true
  %47 = xor i1 true, true
  %48 = and i1 %45, true
  %49 = and i1 %43, %47
  %50 = and i1 %46, true
  %51 = and i1 %44, %47
  %52 = or i1 %48, %49
  %53 = or i1 %50, %51
  %54 = xor i1 %52, %53
  %55 = or i1 %45, %46
  %56 = xor i1 %55, true
  %57 = or i1 true, %47
  %58 = and i1 %56, %57
  %59 = or i1 %54, %58
  %60 = or i1 %43, %44
  %61 = select i1 %59, i32 -193365822, i32 -487418840
  store i32 %61, i32* %switchVar
  br label %loopEnd

originalBB7:                                      ; preds = %loopEntry
  %argv.addr.reload47 = load volatile i8***, i8**** %argv.addr.reg2mem
  %62 = load i8**, i8*** %argv.addr.reload47, align 8, !dbg !43
  %i.reload64 = load volatile i32*, i32** %i.reg2mem
  %63 = load i32, i32* %i.reload64, align 4, !dbg !44
  %idxprom = sext i32 %63 to i64, !dbg !43
  %arrayidx = getelementptr inbounds i8*, i8** %62, i64 %idxprom, !dbg !43
  %64 = load i8*, i8** %arrayidx, align 8, !dbg !43
  %arg.reload69 = load volatile i8**, i8*** %arg.reg2mem
  store i8* %64, i8** %arg.reload69, align 8, !dbg !42
  call void @llvm.dbg.declare(metadata i32* %value, metadata !45, metadata !DIExpression()), !dbg !46
  %arg.reload68 = load volatile i8**, i8*** %arg.reg2mem
  %65 = load i8*, i8** %arg.reload68, align 8, !dbg !47
  %call = call i32 @atoi(i8* %65), !dbg !48
  %value.reload72 = load volatile i32*, i32** %value.reg2mem
  store i32 %call, i32* %value.reload72, align 4, !dbg !46
  %value.reload71 = load volatile i32*, i32** %value.reg2mem
  %66 = load i32, i32* %value.reload71, align 4, !dbg !49
  %sum.reload53 = load volatile i32*, i32** %sum.reg2mem
  %67 = load i32, i32* %sum.reload53, align 4, !dbg !50
  %68 = sub i32 0, %66
  %69 = sub i32 %67, %68
  %add = add nsw i32 %67, %66, !dbg !50
  %sum.reload52 = load volatile i32*, i32** %sum.reg2mem
  store i32 %69, i32* %sum.reload52, align 4, !dbg !50
  %count.reload60 = load volatile i32*, i32** %count.reg2mem
  %70 = load i32, i32* %count.reload60, align 4, !dbg !51
  %71 = sub i32 0, 1
  %72 = sub i32 %70, %71
  %inc = add nsw i32 %70, 1, !dbg !51
  %count.reload59 = load volatile i32*, i32** %count.reg2mem
  store i32 %72, i32* %count.reload59, align 4, !dbg !51
  %73 = load i32, i32* @x
  %74 = load i32, i32* @y
  %75 = sub i32 %73, 1249340664
  %76 = sub i32 %75, 1
  %77 = add i32 %76, 1249340664
  %78 = sub i32 %73, 1
  %79 = mul i32 %73, %77
  %80 = urem i32 %79, 2
  %81 = icmp eq i32 %80, 0
  %82 = icmp slt i32 %74, 10
  %83 = xor i1 %81, true
  %84 = xor i1 %82, true
  %85 = xor i1 true, true
  %86 = and i1 %83, true
  %87 = and i1 %81, %85
  %88 = and i1 %84, true
  %89 = and i1 %82, %85
  %90 = or i1 %86, %87
  %91 = or i1 %88, %89
  %92 = xor i1 %90, %91
  %93 = or i1 %83, %84
  %94 = xor i1 %93, true
  %95 = or i1 true, %85
  %96 = and i1 %94, %95
  %97 = or i1 %92, %96
  %98 = or i1 %81, %82
  %99 = select i1 %97, i32 1200815961, i32 -487418840
  store i32 %99, i32* %switchVar
  br label %loopEnd

originalBBpart222:                                ; preds = %loopEntry
  store i32 1331028753, i32* %switchVar
  br label %loopEnd

for.inc:                                          ; preds = %loopEntry
  %i.reload63 = load volatile i32*, i32** %i.reg2mem
  %100 = load i32, i32* %i.reload63, align 4, !dbg !52
  %101 = add i32 %100, 686825334
  %102 = add i32 %101, 1
  %103 = sub i32 %102, 686825334
  %inc2 = add nsw i32 %100, 1, !dbg !52
  %i.reload62 = load volatile i32*, i32** %i.reg2mem
  store i32 %103, i32* %i.reload62, align 4, !dbg !52
  store i32 1113145429, i32* %switchVar
  br label %loopEnd

for.end:                                          ; preds = %loopEntry
  %count.reload58 = load volatile i32*, i32** %count.reg2mem
  %104 = load i32, i32* %count.reload58, align 4, !dbg !53
  %cmp3 = icmp eq i32 %104, 0, !dbg !55
  %105 = select i1 %cmp3, i32 824920791, i32 -1397825072
  store i32 %105, i32* %switchVar
  br label %loopEnd

if.then4:                                         ; preds = %loopEntry
  %106 = load i32, i32* @x
  %107 = load i32, i32* @y
  %108 = add i32 %106, 1951623009
  %109 = sub i32 %108, 1
  %110 = sub i32 %109, 1951623009
  %111 = sub i32 %106, 1
  %112 = mul i32 %106, %110
  %113 = urem i32 %112, 2
  %114 = icmp eq i32 %113, 0
  %115 = icmp slt i32 %107, 10
  %116 = xor i1 %114, true
  %117 = xor i1 %115, true
  %118 = xor i1 true, true
  %119 = and i1 %116, true
  %120 = and i1 %114, %118
  %121 = and i1 %117, true
  %122 = and i1 %115, %118
  %123 = or i1 %119, %120
  %124 = or i1 %121, %122
  %125 = xor i1 %123, %124
  %126 = or i1 %116, %117
  %127 = xor i1 %126, true
  %128 = or i1 true, %118
  %129 = and i1 %127, %128
  %130 = or i1 %125, %129
  %131 = or i1 %114, %115
  %132 = select i1 %130, i32 -1338193745, i32 -1085492892
  store i32 %132, i32* %switchVar
  br label %loopEnd

originalBB24:                                     ; preds = %loopEntry
  %retval.reload42 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload42, align 4, !dbg !56
  %133 = load i32, i32* @x
  %134 = load i32, i32* @y
  %135 = sub i32 0, 1
  %136 = add i32 %133, %135
  %137 = sub i32 %133, 1
  %138 = mul i32 %133, %136
  %139 = urem i32 %138, 2
  %140 = icmp eq i32 %139, 0
  %141 = icmp slt i32 %134, 10
  %142 = and i1 %140, %141
  %143 = xor i1 %140, %141
  %144 = or i1 %142, %143
  %145 = or i1 %140, %141
  %146 = select i1 %144, i32 446223297, i32 -1085492892
  store i32 %146, i32* %switchVar
  br label %loopEnd

originalBBpart226:                                ; preds = %loopEntry
  store i32 -1727782249, i32* %switchVar
  br label %loopEnd

if.end5:                                          ; preds = %loopEntry
  call void @llvm.dbg.declare(metadata i32* %mean, metadata !58, metadata !DIExpression()), !dbg !59
  %147 = load i32, i32* @x
  %148 = load i32, i32* @y
  %149 = sub i32 %147, 218294617
  %150 = sub i32 %149, 1
  %151 = add i32 %150, 218294617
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
  %173 = select i1 %171, i32 89357913, i32 1004405053
  store i32 %173, i32* %switchVar
  br label %loopEnd

originalBB28:                                     ; preds = %loopEntry
  %sum.reload51 = load volatile i32*, i32** %sum.reg2mem
  %174 = load i32, i32* %sum.reload51, align 4, !dbg !60
  %count.reload57 = load volatile i32*, i32** %count.reg2mem
  %175 = load i32, i32* %count.reload57, align 4, !dbg !61
  %div = sdiv i32 %174, %175, !dbg !62
  %mean.reload75 = load volatile i32*, i32** %mean.reg2mem
  store i32 %div, i32* %mean.reload75, align 4, !dbg !59
  %mean.reload74 = load volatile i32*, i32** %mean.reg2mem
  %176 = load i32, i32* %mean.reload74, align 4, !dbg !63
  store i32 %176, i32* @result, align 4, !dbg !64
  %call6 = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !65
  %retval.reload41 = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload41, align 4, !dbg !66
  %177 = load i32, i32* @x
  %178 = load i32, i32* @y
  %179 = sub i32 %177, 88220630
  %180 = sub i32 %179, 1
  %181 = add i32 %180, 88220630
  %182 = sub i32 %177, 1
  %183 = mul i32 %177, %181
  %184 = urem i32 %183, 2
  %185 = icmp eq i32 %184, 0
  %186 = icmp slt i32 %178, 10
  %187 = xor i1 %185, true
  %188 = xor i1 %186, true
  %189 = xor i1 true, true
  %190 = and i1 %187, true
  %191 = and i1 %185, %189
  %192 = and i1 %188, true
  %193 = and i1 %186, %189
  %194 = or i1 %190, %191
  %195 = or i1 %192, %193
  %196 = xor i1 %194, %195
  %197 = or i1 %187, %188
  %198 = xor i1 %197, true
  %199 = or i1 true, %189
  %200 = and i1 %198, %199
  %201 = or i1 %196, %200
  %202 = or i1 %185, %186
  %203 = select i1 %201, i32 -2056652887, i32 1004405053
  store i32 %203, i32* %switchVar
  br label %loopEnd

originalBBpart234:                                ; preds = %loopEntry
  store i32 -1727782249, i32* %switchVar
  br label %loopEnd

return:                                           ; preds = %loopEntry
  %retval.reload40 = load volatile i32*, i32** %retval.reg2mem
  %204 = load i32, i32* %retval.reload40, align 4, !dbg !67
  ret i32 %204, !dbg !67

originalBBalteredBB:                              ; preds = %loopEntry
  %retvalalteredBB = alloca i32, align 4
  %argc.addralteredBB = alloca i32, align 4
  %argv.addralteredBB = alloca i8**, align 8
  %sumalteredBB = alloca i32, align 4
  %countalteredBB = alloca i32, align 4
  %ialteredBB = alloca i32, align 4
  %argalteredBB = alloca i8*, align 8
  %valuealteredBB = alloca i32, align 4
  %meanalteredBB = alloca i32, align 4
  store i32 0, i32* %retvalalteredBB, align 4
  store i32 %argc, i32* %argc.addralteredBB, align 4
  call void @llvm.dbg.declare(metadata i32* %argc.addralteredBB, metadata !68, metadata !DIExpression()), !dbg !19
  store i8** %argv, i8*** %argv.addralteredBB, align 8
  call void @llvm.dbg.declare(metadata i8*** %argv.addralteredBB, metadata !74, metadata !DIExpression()), !dbg !21
  %205 = load i32, i32* %argc.addralteredBB, align 4, !dbg !22
  %cmpalteredBB = icmp sle i32 %205, 1, !dbg !24
  store i32 -334727768, i32* %switchVar
  br label %loopEnd

originalBB7alteredBB:                             ; preds = %loopEntry
  %argv.addr.reload = load volatile i8***, i8**** %argv.addr.reg2mem
  %206 = load i8**, i8*** %argv.addr.reload, align 8, !dbg !43
  %i.reload = load volatile i32*, i32** %i.reg2mem
  %207 = load i32, i32* %i.reload, align 4, !dbg !44
  %idxpromalteredBB = sext i32 %207 to i64, !dbg !43
  %arrayidxalteredBB = getelementptr inbounds i8*, i8** %206, i64 %idxpromalteredBB, !dbg !43
  %208 = load i8*, i8** %arrayidxalteredBB, align 8, !dbg !43
  %arg.reload67 = load volatile i8**, i8*** %arg.reg2mem
  store i8* %208, i8** %arg.reload67, align 8, !dbg !42
  call void @llvm.dbg.declare(metadata !4, metadata !75, metadata !DIExpression()), !dbg !46
  %arg.reload = load volatile i8**, i8*** %arg.reg2mem
  %209 = load i8*, i8** %arg.reload, align 8, !dbg !47
  %callalteredBB = call i32 @atoi(i8* %209), !dbg !48
  %value.reload70 = load volatile i32*, i32** %value.reg2mem
  store i32 %callalteredBB, i32* %value.reload70, align 4, !dbg !46
  %value.reload = load volatile i32*, i32** %value.reg2mem
  %210 = load i32, i32* %value.reload, align 4, !dbg !49
  %sum.reload50 = load volatile i32*, i32** %sum.reg2mem
  %211 = load i32, i32* %sum.reload50, align 4, !dbg !50
  %212 = sub i32 0, -1813728019
  %213 = sub i32 %212, %211
  %214 = add i32 %213, -1813728019
  %_ = sub i32 0, %211
  %215 = add i32 %214, -612208656
  %216 = add i32 %215, %210
  %217 = sub i32 %216, -612208656
  %gen = add i32 %214, %210
  %218 = sub i32 0, -1744448853
  %219 = sub i32 %218, %211
  %220 = add i32 %219, -1744448853
  %_8 = sub i32 0, %211
  %221 = sub i32 0, %210
  %222 = sub i32 %220, %221
  %gen9 = add i32 %220, %210
  %223 = add i32 %211, -432339264
  %224 = add i32 %223, %210
  %225 = sub i32 %224, -432339264
  %addalteredBB = add nsw i32 %211, %210, !dbg !50
  %sum.reload49 = load volatile i32*, i32** %sum.reg2mem
  store i32 %225, i32* %sum.reload49, align 4, !dbg !50
  %count.reload56 = load volatile i32*, i32** %count.reg2mem
  %226 = load i32, i32* %count.reload56, align 4, !dbg !51
  %227 = sub i32 0, -835831430
  %228 = sub i32 %227, %226
  %229 = add i32 %228, -835831430
  %_10 = sub i32 0, %226
  %230 = sub i32 0, %229
  %231 = sub i32 0, 1
  %232 = add i32 %230, %231
  %233 = sub i32 0, %232
  %gen11 = add i32 %229, 1
  %_12 = shl i32 %226, 1
  %234 = sub i32 %226, 593709697
  %235 = sub i32 %234, 1
  %236 = add i32 %235, 593709697
  %_13 = sub i32 %226, 1
  %gen14 = mul i32 %236, 1
  %237 = sub i32 %226, 893827435
  %238 = sub i32 %237, 1
  %239 = add i32 %238, 893827435
  %_15 = sub i32 %226, 1
  %gen16 = mul i32 %239, 1
  %240 = sub i32 0, 1
  %241 = add i32 %226, %240
  %_17 = sub i32 %226, 1
  %gen18 = mul i32 %241, 1
  %_19 = shl i32 %226, 1
  %_20 = shl i32 %226, 1
  %242 = add i32 %226, -632017707
  %243 = add i32 %242, 1
  %244 = sub i32 %243, -632017707
  %incalteredBB = add nsw i32 %226, 1, !dbg !51
  %count.reload55 = load volatile i32*, i32** %count.reg2mem
  store i32 %244, i32* %count.reload55, align 4, !dbg !51
  store i32 -193365822, i32* %switchVar
  br label %loopEnd

originalBB24alteredBB:                            ; preds = %loopEntry
  %retval.reload39 = load volatile i32*, i32** %retval.reg2mem
  store i32 1, i32* %retval.reload39, align 4, !dbg !56
  store i32 -1338193745, i32* %switchVar
  br label %loopEnd

originalBB28alteredBB:                            ; preds = %loopEntry
  %sum.reload = load volatile i32*, i32** %sum.reg2mem
  %245 = load i32, i32* %sum.reload, align 4, !dbg !60
  %count.reload = load volatile i32*, i32** %count.reg2mem
  %246 = load i32, i32* %count.reload, align 4, !dbg !61
  %247 = add i32 %245, -481143160
  %248 = sub i32 %247, %246
  %249 = sub i32 %248, -481143160
  %_29 = sub i32 %245, %246
  %gen30 = mul i32 %249, %246
  %_31 = shl i32 %245, %246
  %_32 = shl i32 %245, %246
  %divalteredBB = sdiv i32 %245, %246, !dbg !62
  %mean.reload73 = load volatile i32*, i32** %mean.reg2mem
  store i32 %divalteredBB, i32* %mean.reload73, align 4, !dbg !59
  %mean.reload = load volatile i32*, i32** %mean.reg2mem
  %250 = load i32, i32* %mean.reload, align 4, !dbg !63
  store i32 %250, i32* @result, align 4, !dbg !64
  %call6alteredBB = call i32 (i8*, ...) @printf(i8* getelementptr inbounds ([17 x i8], [17 x i8]* @.str, i64 0, i64 0)), !dbg !65
  %retval.reload = load volatile i32*, i32** %retval.reg2mem
  store i32 0, i32* %retval.reload, align 4, !dbg !66
  store i32 89357913, i32* %switchVar
  br label %loopEnd

loopEnd:                                          ; preds = %originalBB28alteredBB, %originalBB24alteredBB, %originalBB7alteredBB, %originalBBalteredBB, %originalBBpart234, %originalBB28, %if.end5, %originalBBpart226, %originalBB24, %if.then4, %for.end, %for.inc, %originalBBpart222, %originalBB7, %for.body, %for.cond, %if.end, %if.then, %originalBBpart2, %originalBB, %first, %switchDefault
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
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !6, line: 16, type: !7, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !5, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/statistical/mean.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!0}
!6 = !DIFile(filename: "ammit/Benchmarks/IntList/statistical/mean.c", directory: "/CC-Artifact")
!7 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!8 = !{i32 7, !"Dwarf Version", i32 4}
!9 = !{i32 2, !"Debug Info Version", i32 3}
!10 = !{i32 1, !"wchar_size", i32 4}
!11 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!12 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 21, type: !13, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !4)
!13 = !DISubroutineType(types: !14)
!14 = !{!7, !7, !15}
!15 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !16, size: 64)
!16 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 64)
!17 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!18 = !DILocalVariable(name: "argc", arg: 1, scope: !12, file: !6, line: 21, type: !7)
!19 = !DILocation(line: 21, column: 14, scope: !12)
!20 = !DILocalVariable(name: "argv", arg: 2, scope: !12, file: !6, line: 21, type: !15)
!21 = !DILocation(line: 21, column: 26, scope: !12)
!22 = !DILocation(line: 22, column: 9, scope: !23)
!23 = distinct !DILexicalBlock(scope: !12, file: !6, line: 22, column: 9)
!24 = !DILocation(line: 22, column: 14, scope: !23)
!25 = !DILocation(line: 23, column: 9, scope: !26)
!26 = distinct !DILexicalBlock(scope: !23, file: !6, line: 22, column: 20)
!27 = !DILocalVariable(name: "sum", scope: !12, file: !6, line: 26, type: !7)
!28 = !DILocation(line: 26, column: 9, scope: !12)
!29 = !DILocalVariable(name: "count", scope: !12, file: !6, line: 27, type: !7)
!30 = !DILocation(line: 27, column: 9, scope: !12)
!31 = !DILocalVariable(name: "i", scope: !32, file: !6, line: 29, type: !7)
!32 = distinct !DILexicalBlock(scope: !12, file: !6, line: 29, column: 5)
!33 = !DILocation(line: 29, column: 14, scope: !32)
!34 = !DILocation(line: 29, column: 21, scope: !35)
!35 = distinct !DILexicalBlock(scope: !32, file: !6, line: 29, column: 5)
!36 = !DILocation(line: 29, column: 25, scope: !35)
!37 = !DILocation(line: 29, column: 23, scope: !35)
!38 = !DILocalVariable(name: "arg", scope: !39, file: !6, line: 30, type: !40)
!39 = distinct !DILexicalBlock(scope: !35, file: !6, line: 29, column: 36)
!40 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !41, size: 64)
!41 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !17)
!42 = !DILocation(line: 30, column: 21, scope: !39)
!43 = !DILocation(line: 30, column: 27, scope: !39)
!44 = !DILocation(line: 30, column: 32, scope: !39)
!45 = !DILocalVariable(name: "value", scope: !39, file: !6, line: 31, type: !7)
!46 = !DILocation(line: 31, column: 13, scope: !39)
!47 = !DILocation(line: 31, column: 26, scope: !39)
!48 = !DILocation(line: 31, column: 21, scope: !39)
!49 = !DILocation(line: 32, column: 16, scope: !39)
!50 = !DILocation(line: 32, column: 13, scope: !39)
!51 = !DILocation(line: 33, column: 14, scope: !39)
!52 = !DILocation(line: 29, column: 31, scope: !35)
!53 = !DILocation(line: 36, column: 9, scope: !54)
!54 = distinct !DILexicalBlock(scope: !12, file: !6, line: 36, column: 9)
!55 = !DILocation(line: 36, column: 15, scope: !54)
!56 = !DILocation(line: 37, column: 9, scope: !57)
!57 = distinct !DILexicalBlock(scope: !54, file: !6, line: 36, column: 21)
!58 = !DILocalVariable(name: "mean", scope: !12, file: !6, line: 40, type: !7)
!59 = !DILocation(line: 40, column: 9, scope: !12)
!60 = !DILocation(line: 40, column: 16, scope: !12)
!61 = !DILocation(line: 40, column: 22, scope: !12)
!62 = !DILocation(line: 40, column: 20, scope: !12)
!63 = !DILocation(line: 43, column: 14, scope: !12)
!64 = !DILocation(line: 43, column: 12, scope: !12)
!65 = !DILocation(line: 45, column: 5, scope: !12)
!66 = !DILocation(line: 47, column: 5, scope: !12)
!67 = !DILocation(line: 48, column: 1, scope: !12)
!68 = !DILocalVariable(name: "argc", arg: 1, scope: !69, file: !6, line: 21, type: !7)
!69 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 21, type: !13, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !70, retainedNodes: !4)
!70 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !71, splitDebugInlining: false, nameTableKind: None)
!71 = !{!72}
!72 = !DIGlobalVariableExpression(var: !73, expr: !DIExpression())
!73 = distinct !DIGlobalVariable(name: "result", scope: !70, file: !6, line: 16, type: !7, isLocal: false, isDefinition: true)
!74 = !DILocalVariable(name: "argv", arg: 2, scope: !69, file: !6, line: 21, type: !15)
!75 = !DILocalVariable(name: "value", scope: !76, file: !6, line: 31, type: !7)
!76 = distinct !DILexicalBlock(scope: !77, file: !6, line: 29, column: 36)
!77 = distinct !DILexicalBlock(scope: !78, file: !6, line: 29, column: 5)
!78 = distinct !DILexicalBlock(scope: !79, file: !6, line: 29, column: 5)
!79 = distinct !DISubprogram(name: "main", scope: !6, file: !6, line: 21, type: !13, scopeLine: 21, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !80, retainedNodes: !4)
!80 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, globals: !81, splitDebugInlining: false, nameTableKind: None)
!81 = !{!82}
!82 = !DIGlobalVariableExpression(var: !83, expr: !DIExpression())
!83 = distinct !DIGlobalVariable(name: "result", scope: !80, file: !6, line: 16, type: !7, isLocal: false, isDefinition: true)
