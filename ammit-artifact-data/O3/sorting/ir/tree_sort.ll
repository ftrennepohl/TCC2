; ModuleID = '/CC-Artifact/ammit/Benchmarks/IntList/sorting/tree_sort.c'
source_filename = "/CC-Artifact/ammit/Benchmarks/IntList/sorting/tree_sort.c"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i64:64-f80:128-n8:16:32:64-S128"
target triple = "x86_64-unknown-linux-gnu"

%struct.Node = type { i32, %struct.Node*, %struct.Node* }

@result = dso_local local_unnamed_addr global i32 0, align 4, !dbg !0
@str = private unnamed_addr constant [16 x i8] c"The test passed\00", align 1

; Function Attrs: nounwind uwtable
define dso_local i32 @main(i32 %argc, i8** nocapture readonly %argv) local_unnamed_addr #0 !dbg !31 {
entry:
  %idx = alloca i32, align 4
  call void @llvm.dbg.value(metadata i32 %argc, metadata !37, metadata !DIExpression()), !dbg !48
  call void @llvm.dbg.value(metadata i8** %argv, metadata !38, metadata !DIExpression()), !dbg !48
  %cmp = icmp slt i32 %argc, 2, !dbg !49
  br i1 %cmp, label %return, label %if.end, !dbg !51

if.end:                                           ; preds = %entry
  %sub = add nsw i32 %argc, -1, !dbg !52
  call void @llvm.dbg.value(metadata i32 %sub, metadata !39, metadata !DIExpression()), !dbg !48
  call void @llvm.dbg.value(metadata %struct.Node* null, metadata !40, metadata !DIExpression()), !dbg !48
  call void @llvm.dbg.value(metadata i32 0, metadata !41, metadata !DIExpression()), !dbg !53
  %wide.trip.count = zext i32 %sub to i64, !dbg !54
  br label %for.cond, !dbg !55

for.cond:                                         ; preds = %for.body, %if.end
  %indvars.iv = phi i64 [ %indvars.iv.next, %for.body ], [ 0, %if.end ], !dbg !53
  %root.0 = phi %struct.Node* [ %call2, %for.body ], [ null, %if.end ], !dbg !48
  call void @llvm.dbg.value(metadata %struct.Node* %root.0, metadata !40, metadata !DIExpression()), !dbg !48
  call void @llvm.dbg.value(metadata i64 %indvars.iv, metadata !41, metadata !DIExpression()), !dbg !53
  %exitcond = icmp eq i64 %indvars.iv, %wide.trip.count, !dbg !54
  br i1 %exitcond, label %for.end, label %for.body, !dbg !56

for.body:                                         ; preds = %for.cond
  %indvars.iv.next = add nuw nsw i64 %indvars.iv, 1, !dbg !57
  %arrayidx = getelementptr inbounds i8*, i8** %argv, i64 %indvars.iv.next, !dbg !58
  %0 = load i8*, i8** %arrayidx, align 8, !dbg !58, !tbaa !59
  %call = tail call i32 @atoi(i8* %0), !dbg !63
  call void @llvm.dbg.value(metadata i32 %call, metadata !43, metadata !DIExpression()), !dbg !64
  %call2 = tail call fastcc %struct.Node* @bst_insert(%struct.Node* %root.0, i32 %call), !dbg !65
  call void @llvm.dbg.value(metadata %struct.Node* %call2, metadata !40, metadata !DIExpression()), !dbg !48
  %tobool = icmp eq %struct.Node* %call2, null, !dbg !66
  br i1 %tobool, label %return, label %for.cond, !llvm.loop !68

for.end:                                          ; preds = %for.cond
  call void @llvm.dbg.value(metadata %struct.Node* %root.0, metadata !40, metadata !DIExpression()), !dbg !48
  call void @llvm.dbg.value(metadata %struct.Node* %root.0, metadata !40, metadata !DIExpression()), !dbg !48
  call void @llvm.dbg.value(metadata %struct.Node* %root.0, metadata !40, metadata !DIExpression()), !dbg !48
  call void @llvm.dbg.value(metadata %struct.Node* %root.0, metadata !40, metadata !DIExpression()), !dbg !48
  call void @llvm.dbg.value(metadata %struct.Node* %root.0, metadata !40, metadata !DIExpression()), !dbg !48
  call void @llvm.dbg.value(metadata %struct.Node* %root.0, metadata !40, metadata !DIExpression()), !dbg !48
  %conv = sext i32 %sub to i64, !dbg !70
  %mul = shl nsw i64 %conv, 2, !dbg !71
  %call7 = tail call i8* @malloc(i64 %mul), !dbg !72
  %1 = bitcast i8* %call7 to i32*, !dbg !73
  call void @llvm.dbg.value(metadata i32* %1, metadata !46, metadata !DIExpression()), !dbg !48
  %tobool8 = icmp eq i8* %call7, null, !dbg !74
  br i1 %tobool8, label %if.then9, label %if.end10, !dbg !76

if.then9:                                         ; preds = %for.end
  tail call fastcc void @bst_free(%struct.Node* %root.0), !dbg !77
  br label %return, !dbg !79

if.end10:                                         ; preds = %for.end
  %2 = bitcast i32* %idx to i8*, !dbg !80
  call void @llvm.lifetime.start.p0i8(i64 4, i8* nonnull %2) #8, !dbg !80
  call void @llvm.dbg.value(metadata i32 0, metadata !47, metadata !DIExpression()), !dbg !48
  store i32 0, i32* %idx, align 4, !dbg !81, !tbaa !82
  call void @llvm.dbg.value(metadata i32* %idx, metadata !47, metadata !DIExpression(DW_OP_deref)), !dbg !48
  call fastcc void @bst_inorder(%struct.Node* %root.0, i32* nonnull %1, i32* nonnull %idx), !dbg !84
  %cmp11 = icmp sgt i32 %argc, 1, !dbg !85
  br i1 %cmp11, label %if.then13, label %if.end15, !dbg !87

if.then13:                                        ; preds = %if.end10
  %3 = load i32, i32* %1, align 4, !dbg !88, !tbaa !82
  store i32 %3, i32* @result, align 4, !dbg !89, !tbaa !82
  br label %if.end15, !dbg !90

if.end15:                                         ; preds = %if.then13, %if.end10
  call fastcc void @bst_free(%struct.Node* %root.0), !dbg !91
  call void @free(i8* nonnull %call7), !dbg !92
  %puts = call i32 @puts(i8* nonnull dereferenceable(1) getelementptr inbounds ([16 x i8], [16 x i8]* @str, i64 0, i64 0)), !dbg !93
  call void @llvm.lifetime.end.p0i8(i64 4, i8* nonnull %2) #8, !dbg !94
  br label %return

return:                                           ; preds = %for.body, %if.end15, %if.then9, %entry
  %retval.5 = phi i32 [ 1, %entry ], [ 0, %if.end15 ], [ 1, %if.then9 ], [ 1, %for.body ], !dbg !48
  ret i32 %retval.5, !dbg !94
}

; Function Attrs: argmemonly nounwind willreturn
declare void @llvm.lifetime.start.p0i8(i64 immarg, i8* nocapture) #1

; Function Attrs: nofree nounwind readonly
declare !dbg !6 dso_local i32 @atoi(i8* nocapture) local_unnamed_addr #2

; Function Attrs: nofree nounwind uwtable
define internal fastcc %struct.Node* @bst_insert(%struct.Node* %root, i32 %key) unnamed_addr #3 !dbg !95 {
entry:
  call void @llvm.dbg.value(metadata %struct.Node* %root, metadata !99, metadata !DIExpression()), !dbg !104
  call void @llvm.dbg.value(metadata i32 %key, metadata !100, metadata !DIExpression()), !dbg !104
  %tobool = icmp eq %struct.Node* %root, null, !dbg !105
  br i1 %tobool, label %if.then, label %if.end4, !dbg !106

if.then:                                          ; preds = %entry
  %call = tail call dereferenceable_or_null(24) i8* @malloc(i64 24), !dbg !107
  call void @llvm.dbg.value(metadata i8* %call, metadata !101, metadata !DIExpression()), !dbg !108
  %tobool1 = icmp eq i8* %call, null, !dbg !109
  br i1 %tobool1, label %return, label %if.end, !dbg !111

if.end:                                           ; preds = %if.then
  %0 = bitcast i8* %call to %struct.Node*, !dbg !112
  call void @llvm.dbg.value(metadata %struct.Node* %0, metadata !101, metadata !DIExpression()), !dbg !108
  %key3 = bitcast i8* %call to i32*, !dbg !113
  store i32 %key, i32* %key3, align 8, !dbg !114, !tbaa !115
  %left = getelementptr inbounds i8, i8* %call, i64 8, !dbg !117
  call void @llvm.memset.p0i8.i64(i8* nonnull align 8 dereferenceable(16) %left, i8 0, i64 16, i1 false), !dbg !118
  br label %return, !dbg !119

if.end4:                                          ; preds = %entry
  %key5 = getelementptr inbounds %struct.Node, %struct.Node* %root, i64 0, i32 0, !dbg !120
  %1 = load i32, i32* %key5, align 8, !dbg !120, !tbaa !115
  %cmp = icmp sgt i32 %1, %key, !dbg !122
  br i1 %cmp, label %if.then6, label %if.else, !dbg !123

if.then6:                                         ; preds = %if.end4
  %left7 = getelementptr inbounds %struct.Node, %struct.Node* %root, i64 0, i32 1, !dbg !124
  %2 = load %struct.Node*, %struct.Node** %left7, align 8, !dbg !124, !tbaa !125
  %call8 = tail call fastcc %struct.Node* @bst_insert(%struct.Node* %2, i32 %key), !dbg !126
  store %struct.Node* %call8, %struct.Node** %left7, align 8, !dbg !127, !tbaa !125
  ret %struct.Node* %root, !dbg !128

if.else:                                          ; preds = %if.end4
  %right10 = getelementptr inbounds %struct.Node, %struct.Node* %root, i64 0, i32 2, !dbg !129
  %3 = load %struct.Node*, %struct.Node** %right10, align 8, !dbg !129, !tbaa !130
  %call11 = tail call fastcc %struct.Node* @bst_insert(%struct.Node* %3, i32 %key), !dbg !131
  store %struct.Node* %call11, %struct.Node** %right10, align 8, !dbg !132, !tbaa !130
  ret %struct.Node* %root, !dbg !128

return:                                           ; preds = %if.end, %if.then
  %retval.1 = phi %struct.Node* [ %0, %if.end ], [ null, %if.then ], !dbg !104
  ret %struct.Node* %retval.1, !dbg !128
}

; Function Attrs: argmemonly nounwind willreturn
declare void @llvm.lifetime.end.p0i8(i64 immarg, i8* nocapture) #1

; Function Attrs: nofree nounwind
declare dso_local noalias i8* @malloc(i64) local_unnamed_addr #4

; Function Attrs: nounwind uwtable
define internal fastcc void @bst_free(%struct.Node* %root) unnamed_addr #0 !dbg !133 {
entry:
  call void @llvm.dbg.value(metadata %struct.Node* %root, metadata !137, metadata !DIExpression()), !dbg !138
  %tobool = icmp eq %struct.Node* %root, null, !dbg !139
  br i1 %tobool, label %return, label %if.end, !dbg !141

if.end:                                           ; preds = %entry
  %left = getelementptr inbounds %struct.Node, %struct.Node* %root, i64 0, i32 1, !dbg !142
  %0 = load %struct.Node*, %struct.Node** %left, align 8, !dbg !142, !tbaa !125
  tail call fastcc void @bst_free(%struct.Node* %0), !dbg !143
  %right = getelementptr inbounds %struct.Node, %struct.Node* %root, i64 0, i32 2, !dbg !144
  %1 = load %struct.Node*, %struct.Node** %right, align 8, !dbg !144, !tbaa !130
  tail call fastcc void @bst_free(%struct.Node* %1), !dbg !145
  %2 = bitcast %struct.Node* %root to i8*, !dbg !146
  tail call void @free(i8* %2), !dbg !147
  ret void, !dbg !148

return:                                           ; preds = %entry
  ret void, !dbg !148
}

; Function Attrs: nofree nounwind uwtable
define internal fastcc void @bst_inorder(%struct.Node* readonly %root, i32* %arr, i32* %idx) unnamed_addr #3 !dbg !149 {
entry:
  call void @llvm.dbg.value(metadata %struct.Node* %root, metadata !153, metadata !DIExpression()), !dbg !156
  call void @llvm.dbg.value(metadata i32* %arr, metadata !154, metadata !DIExpression()), !dbg !156
  call void @llvm.dbg.value(metadata i32* %idx, metadata !155, metadata !DIExpression()), !dbg !156
  %tobool8 = icmp eq %struct.Node* %root, null, !dbg !157
  br i1 %tobool8, label %return, label %if.end, !dbg !159

if.end:                                           ; preds = %entry, %if.end
  %root.tr9 = phi %struct.Node* [ %3, %if.end ], [ %root, %entry ]
  call void @llvm.dbg.value(metadata %struct.Node* %root.tr9, metadata !153, metadata !DIExpression()), !dbg !156
  %left = getelementptr inbounds %struct.Node, %struct.Node* %root.tr9, i64 0, i32 1, !dbg !160
  %0 = load %struct.Node*, %struct.Node** %left, align 8, !dbg !160, !tbaa !125
  tail call fastcc void @bst_inorder(%struct.Node* %0, i32* %arr, i32* %idx), !dbg !161
  %key = getelementptr inbounds %struct.Node, %struct.Node* %root.tr9, i64 0, i32 0, !dbg !162
  %1 = load i32, i32* %key, align 8, !dbg !162, !tbaa !115
  %2 = load i32, i32* %idx, align 4, !dbg !163, !tbaa !82
  %inc = add nsw i32 %2, 1, !dbg !163
  store i32 %inc, i32* %idx, align 4, !dbg !163, !tbaa !82
  %idxprom = sext i32 %2 to i64, !dbg !164
  %arrayidx = getelementptr inbounds i32, i32* %arr, i64 %idxprom, !dbg !164
  store i32 %1, i32* %arrayidx, align 4, !dbg !165, !tbaa !82
  %right = getelementptr inbounds %struct.Node, %struct.Node* %root.tr9, i64 0, i32 2, !dbg !166
  %3 = load %struct.Node*, %struct.Node** %right, align 8, !dbg !166, !tbaa !130
  call void @llvm.dbg.value(metadata %struct.Node* %3, metadata !153, metadata !DIExpression()), !dbg !156
  call void @llvm.dbg.value(metadata i32* %arr, metadata !154, metadata !DIExpression()), !dbg !156
  call void @llvm.dbg.value(metadata i32* %idx, metadata !155, metadata !DIExpression()), !dbg !156
  %tobool = icmp eq %struct.Node* %3, null, !dbg !157
  br i1 %tobool, label %return, label %if.end, !dbg !159

return:                                           ; preds = %if.end, %entry
  ret void, !dbg !167
}

; Function Attrs: nounwind
declare !dbg !16 dso_local void @free(i8* nocapture) local_unnamed_addr #5

; Function Attrs: nounwind readnone speculatable willreturn
declare void @llvm.dbg.value(metadata, metadata, metadata) #6

; Function Attrs: nofree nounwind
declare i32 @puts(i8* nocapture readonly) local_unnamed_addr #7

; Function Attrs: argmemonly nounwind willreturn
declare void @llvm.memset.p0i8.i64(i8* nocapture writeonly, i8, i64, i1 immarg) #1

attributes #0 = { nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #1 = { argmemonly nounwind willreturn }
attributes #2 = { nofree nounwind readonly "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #3 = { nofree nounwind uwtable "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "min-legal-vector-width"="0" "no-infs-fp-math"="false" "no-jump-tables"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #4 = { nofree nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #5 = { nounwind "correctly-rounded-divide-sqrt-fp-math"="false" "disable-tail-calls"="false" "frame-pointer"="none" "less-precise-fpmad"="false" "no-infs-fp-math"="false" "no-nans-fp-math"="false" "no-signed-zeros-fp-math"="false" "no-trapping-math"="false" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "unsafe-fp-math"="false" "use-soft-float"="false" }
attributes #6 = { nounwind readnone speculatable willreturn }
attributes #7 = { nofree nounwind }
attributes #8 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!27, !28, !29}
!llvm.ident = !{!30}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "result", scope: !2, file: !7, line: 15, type: !10, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C99, file: !3, producer: "clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)", isOptimized: true, runtimeVersion: 0, emissionKind: FullDebug, enums: !4, retainedTypes: !5, globals: !26, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/CC-Artifact/ammit/Benchmarks/IntList/sorting/tree_sort.c", directory: "/CC-Artifact/Rouxinol/artifact")
!4 = !{}
!5 = !{!6, !14, !15, !16, !20}
!6 = !DISubprogram(name: "atoi", scope: !7, file: !7, line: 18, type: !8, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!7 = !DIFile(filename: "ammit/Benchmarks/IntList/sorting/tree_sort.c", directory: "/CC-Artifact")
!8 = !DISubroutineType(types: !9)
!9 = !{!10, !11}
!10 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!11 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 64)
!12 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !13)
!13 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!14 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !10, size: 64)
!15 = !DIBasicType(name: "long unsigned int", size: 64, encoding: DW_ATE_unsigned)
!16 = !DISubprogram(name: "free", scope: !7, file: !7, line: 20, type: !17, flags: DIFlagPrototyped, spFlags: DISPFlagOptimized, retainedNodes: !4)
!17 = !DISubroutineType(types: !18)
!18 = !{null, !19}
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!20 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !21, size: 64)
!21 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "Node", file: !7, line: 23, size: 192, elements: !22)
!22 = !{!23, !24, !25}
!23 = !DIDerivedType(tag: DW_TAG_member, name: "key", scope: !21, file: !7, line: 24, baseType: !10, size: 32)
!24 = !DIDerivedType(tag: DW_TAG_member, name: "left", scope: !21, file: !7, line: 25, baseType: !20, size: 64, offset: 64)
!25 = !DIDerivedType(tag: DW_TAG_member, name: "right", scope: !21, file: !7, line: 26, baseType: !20, size: 64, offset: 128)
!26 = !{!0}
!27 = !{i32 7, !"Dwarf Version", i32 4}
!28 = !{i32 2, !"Debug Info Version", i32 3}
!29 = !{i32 1, !"wchar_size", i32 4}
!30 = !{!"clang version 10.0.1 (https://github.com/heroims/obfuscator.git 8bd80eae14099426ed250d77eb54ab51e27ae61a)"}
!31 = distinct !DISubprogram(name: "main", scope: !7, file: !7, line: 65, type: !32, scopeLine: 66, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !36)
!32 = !DISubroutineType(types: !33)
!33 = !{!10, !10, !34}
!34 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !35, size: 64)
!35 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !13, size: 64)
!36 = !{!37, !38, !39, !40, !41, !43, !46, !47}
!37 = !DILocalVariable(name: "argc", arg: 1, scope: !31, file: !7, line: 65, type: !10)
!38 = !DILocalVariable(name: "argv", arg: 2, scope: !31, file: !7, line: 65, type: !34)
!39 = !DILocalVariable(name: "n", scope: !31, file: !7, line: 71, type: !10)
!40 = !DILocalVariable(name: "root", scope: !31, file: !7, line: 74, type: !20)
!41 = !DILocalVariable(name: "i", scope: !42, file: !7, line: 75, type: !10)
!42 = distinct !DILexicalBlock(scope: !31, file: !7, line: 75, column: 5)
!43 = !DILocalVariable(name: "value", scope: !44, file: !7, line: 76, type: !10)
!44 = distinct !DILexicalBlock(scope: !45, file: !7, line: 75, column: 33)
!45 = distinct !DILexicalBlock(scope: !42, file: !7, line: 75, column: 5)
!46 = !DILocalVariable(name: "sorted", scope: !31, file: !7, line: 82, type: !14)
!47 = !DILocalVariable(name: "idx", scope: !31, file: !7, line: 89, type: !10)
!48 = !DILocation(line: 0, scope: !31)
!49 = !DILocation(line: 67, column: 14, scope: !50)
!50 = distinct !DILexicalBlock(scope: !31, file: !7, line: 67, column: 9)
!51 = !DILocation(line: 67, column: 9, scope: !31)
!52 = !DILocation(line: 71, column: 18, scope: !31)
!53 = !DILocation(line: 0, scope: !42)
!54 = !DILocation(line: 75, column: 23, scope: !45)
!55 = !DILocation(line: 75, column: 10, scope: !42)
!56 = !DILocation(line: 75, column: 5, scope: !42)
!57 = !DILocation(line: 76, column: 33, scope: !44)
!58 = !DILocation(line: 76, column: 26, scope: !44)
!59 = !{!60, !60, i64 0}
!60 = !{!"any pointer", !61, i64 0}
!61 = !{!"omnipotent char", !62, i64 0}
!62 = !{!"Simple C/C++ TBAA"}
!63 = !DILocation(line: 76, column: 21, scope: !44)
!64 = !DILocation(line: 0, scope: !44)
!65 = !DILocation(line: 77, column: 16, scope: !44)
!66 = !DILocation(line: 78, column: 14, scope: !67)
!67 = distinct !DILexicalBlock(scope: !44, file: !7, line: 78, column: 13)
!68 = distinct !{!68, !56, !69}
!69 = !DILocation(line: 79, column: 5, scope: !42)
!70 = !DILocation(line: 82, column: 33, scope: !31)
!71 = !DILocation(line: 82, column: 50, scope: !31)
!72 = !DILocation(line: 82, column: 26, scope: !31)
!73 = !DILocation(line: 82, column: 19, scope: !31)
!74 = !DILocation(line: 83, column: 10, scope: !75)
!75 = distinct !DILexicalBlock(scope: !31, file: !7, line: 83, column: 9)
!76 = !DILocation(line: 83, column: 9, scope: !31)
!77 = !DILocation(line: 84, column: 9, scope: !78)
!78 = distinct !DILexicalBlock(scope: !75, file: !7, line: 83, column: 18)
!79 = !DILocation(line: 85, column: 9, scope: !78)
!80 = !DILocation(line: 89, column: 5, scope: !31)
!81 = !DILocation(line: 89, column: 9, scope: !31)
!82 = !{!83, !83, i64 0}
!83 = !{!"int", !61, i64 0}
!84 = !DILocation(line: 90, column: 5, scope: !31)
!85 = !DILocation(line: 93, column: 11, scope: !86)
!86 = distinct !DILexicalBlock(scope: !31, file: !7, line: 93, column: 9)
!87 = !DILocation(line: 93, column: 9, scope: !31)
!88 = !DILocation(line: 93, column: 25, scope: !86)
!89 = !DILocation(line: 93, column: 23, scope: !86)
!90 = !DILocation(line: 93, column: 16, scope: !86)
!91 = !DILocation(line: 96, column: 5, scope: !31)
!92 = !DILocation(line: 97, column: 5, scope: !31)
!93 = !DILocation(line: 99, column: 5, scope: !31)
!94 = !DILocation(line: 101, column: 1, scope: !31)
!95 = distinct !DISubprogram(name: "bst_insert", scope: !7, file: !7, line: 30, type: !96, scopeLine: 31, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !98)
!96 = !DISubroutineType(types: !97)
!97 = !{!20, !20, !10}
!98 = !{!99, !100, !101}
!99 = !DILocalVariable(name: "root", arg: 1, scope: !95, file: !7, line: 30, type: !20)
!100 = !DILocalVariable(name: "key", arg: 2, scope: !95, file: !7, line: 30, type: !10)
!101 = !DILocalVariable(name: "node", scope: !102, file: !7, line: 33, type: !20)
!102 = distinct !DILexicalBlock(scope: !103, file: !7, line: 32, column: 16)
!103 = distinct !DILexicalBlock(scope: !95, file: !7, line: 32, column: 9)
!104 = !DILocation(line: 0, scope: !95)
!105 = !DILocation(line: 32, column: 10, scope: !103)
!106 = !DILocation(line: 32, column: 9, scope: !95)
!107 = !DILocation(line: 33, column: 44, scope: !102)
!108 = !DILocation(line: 0, scope: !102)
!109 = !DILocation(line: 34, column: 14, scope: !110)
!110 = distinct !DILexicalBlock(scope: !102, file: !7, line: 34, column: 13)
!111 = !DILocation(line: 34, column: 13, scope: !102)
!112 = !DILocation(line: 33, column: 29, scope: !102)
!113 = !DILocation(line: 35, column: 15, scope: !102)
!114 = !DILocation(line: 35, column: 19, scope: !102)
!115 = !{!116, !83, i64 0}
!116 = !{!"Node", !83, i64 0, !60, i64 8, !60, i64 16}
!117 = !DILocation(line: 36, column: 15, scope: !102)
!118 = !DILocation(line: 37, column: 21, scope: !102)
!119 = !DILocation(line: 38, column: 9, scope: !102)
!120 = !DILocation(line: 40, column: 21, scope: !121)
!121 = distinct !DILexicalBlock(scope: !95, file: !7, line: 40, column: 9)
!122 = !DILocation(line: 40, column: 13, scope: !121)
!123 = !DILocation(line: 40, column: 9, scope: !95)
!124 = !DILocation(line: 41, column: 40, scope: !121)
!125 = !{!116, !60, i64 8}
!126 = !DILocation(line: 41, column: 23, scope: !121)
!127 = !DILocation(line: 41, column: 21, scope: !121)
!128 = !DILocation(line: 45, column: 1, scope: !95)
!129 = !DILocation(line: 43, column: 40, scope: !121)
!130 = !{!116, !60, i64 16}
!131 = !DILocation(line: 43, column: 23, scope: !121)
!132 = !DILocation(line: 43, column: 21, scope: !121)
!133 = distinct !DISubprogram(name: "bst_free", scope: !7, file: !7, line: 57, type: !134, scopeLine: 58, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !136)
!134 = !DISubroutineType(types: !135)
!135 = !{null, !20}
!136 = !{!137}
!137 = !DILocalVariable(name: "root", arg: 1, scope: !133, file: !7, line: 57, type: !20)
!138 = !DILocation(line: 0, scope: !133)
!139 = !DILocation(line: 59, column: 10, scope: !140)
!140 = distinct !DILexicalBlock(scope: !133, file: !7, line: 59, column: 9)
!141 = !DILocation(line: 59, column: 9, scope: !133)
!142 = !DILocation(line: 60, column: 20, scope: !133)
!143 = !DILocation(line: 60, column: 5, scope: !133)
!144 = !DILocation(line: 61, column: 20, scope: !133)
!145 = !DILocation(line: 61, column: 5, scope: !133)
!146 = !DILocation(line: 62, column: 10, scope: !133)
!147 = !DILocation(line: 62, column: 5, scope: !133)
!148 = !DILocation(line: 63, column: 1, scope: !133)
!149 = distinct !DISubprogram(name: "bst_inorder", scope: !7, file: !7, line: 48, type: !150, scopeLine: 49, flags: DIFlagPrototyped | DIFlagAllCallsDescribed, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition | DISPFlagOptimized, unit: !2, retainedNodes: !152)
!150 = !DISubroutineType(types: !151)
!151 = !{null, !20, !14, !14}
!152 = !{!153, !154, !155}
!153 = !DILocalVariable(name: "root", arg: 1, scope: !149, file: !7, line: 48, type: !20)
!154 = !DILocalVariable(name: "arr", arg: 2, scope: !149, file: !7, line: 48, type: !14)
!155 = !DILocalVariable(name: "idx", arg: 3, scope: !149, file: !7, line: 48, type: !14)
!156 = !DILocation(line: 0, scope: !149)
!157 = !DILocation(line: 50, column: 10, scope: !158)
!158 = distinct !DILexicalBlock(scope: !149, file: !7, line: 50, column: 9)
!159 = !DILocation(line: 50, column: 9, scope: !149)
!160 = !DILocation(line: 51, column: 23, scope: !149)
!161 = !DILocation(line: 51, column: 5, scope: !149)
!162 = !DILocation(line: 52, column: 27, scope: !149)
!163 = !DILocation(line: 52, column: 15, scope: !149)
!164 = !DILocation(line: 52, column: 5, scope: !149)
!165 = !DILocation(line: 52, column: 19, scope: !149)
!166 = !DILocation(line: 53, column: 23, scope: !149)
!167 = !DILocation(line: 54, column: 1, scope: !149)
