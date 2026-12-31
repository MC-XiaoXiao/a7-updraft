// A7 kalloc_type layout, as defined by osfmk/kern/kalloc.h in XNU 8020 and
// later. Included by Clang's Sema::BuildTypeTrait translation unit.
#include "clang/AST/Attr.h"
#include "clang/AST/RecordLayout.h"

namespace {
class XNUTypeLayout {
  enum { Pointer = 1, Data = 2, Dual = 4 };
  ASTContext &Ctx;
  std::string Signature;

  // Offsets and widths are in bits. Packed fields can span two granules,
  // and overlapping union members contribute to the same granule.
  void mark(uint64_t Offset, uint64_t Width, unsigned Kind) {
    for (uint64_t I = Offset / 64; I * 64 < Offset + Width; ++I)
      Signature[I] = '0' + ((Signature[I] - '0') | Kind);
  }

  void visit(QualType Ty, uint64_t Offset, const FieldDecl *Field = nullptr,
             bool InRecordArray = false, bool IsBase = false) {
    if (const auto *Array = Ctx.getAsConstantArrayType(Ty)) {
      QualType Elem = Array->getElementType();
      uint64_t Stride = Ctx.getTypeSize(Elem);
      for (uint64_t I = 0, N = Array->getSize().getZExtValue(); I < N; ++I)
        visit(Elem, Offset + I * Stride, Field,
              InRecordArray || Elem->isRecordType());
      return;
    }
    if (const auto *Record = Ty->getAsRecordDecl()) {
      const auto &Layout = Ctx.getASTRecordLayout(Record);
      if (const auto *Class = dyn_cast<CXXRecordDecl>(Record)) {
        if (Layout.hasOwnVFPtr())
          mark(Offset, 64, Pointer);
        auto VisitBase = [&](const CXXBaseSpecifier &Base) {
          const auto *Decl = Base.getType()->getAsCXXRecordDecl();
          auto Start = Base.isVirtual() ? Layout.getVBaseClassOffset(Decl)
                                        : Layout.getBaseClassOffset(Decl);
          visit(Base.getType(), Offset + 8 * Start.getQuantity(), nullptr,
                InRecordArray, /*IsBase=*/true);
        };
        for (const auto &Base : Class->bases())
          if (!Base.isVirtual())
            VisitBase(Base);
        // Only the most-derived object determines shared virtual base offsets.
        if (!IsBase)
          for (const auto &Base : Class->vbases())
            VisitBase(Base);
      }
      for (const auto *F : Record->fields()) {
        if (!F->getType()->isIncompleteArrayType() && !F->isZeroSize(Ctx))
          visit(F->getType(),
                Offset + Layout.getFieldOffset(F->getFieldIndex()), F,
                InRecordArray);
      }
      return;
    }

    // Record arrays use the element types' semantics, including typedefs.
    // Per-field overrides apply to standalone records and scalar arrays.
    const auto *Usage = Field && !InRecordArray
                            ? Field->getAttr<XNUUsageSemanticsAttr>()
                            : nullptr;
    if (!Usage)
      if (const auto *Alias = Ty->getAs<TypedefType>())
        Usage = Alias->getDecl()->getAttr<XNUUsageSemanticsAttr>();
    uint64_t Width =
        Field && Field->isBitField()
            ? Field->getBitWidth()->EvaluateKnownConstInt(Ctx).getZExtValue()
            : Ctx.getTypeSize(Ty);
    if (const auto *Atomic = Ty->getAs<AtomicType>())
      Ty = Atomic->getValueType();
    unsigned Kind;
    if (Usage)
      Kind = !Usage->getOther().empty()       ? Dual
             : Usage->getUsage() == "pointer" ? Pointer
                                              : Data;
    else
      Kind = Ty->isAnyPointerType() || Ty->isBlockPointerType() ||
                     Ty->isReferenceType()
                 ? Pointer
                 : Data;
    mark(Offset, Width, Kind);
  }

public:
  XNUTypeLayout(ASTContext &Ctx, QualType Ty) : Ctx(Ctx) {
    Signature.assign((Ctx.getTypeSize(Ty) + 63) / 64, '0');
    visit(Ty, 0);
    if (Signature.find_first_not_of('0') == std::string::npos)
      Signature.clear();
  }

  StringRef signature() const { return Signature; }

  unsigned summary() const {
    unsigned Mask = 0;
    for (char Grain : Signature)
      Mask |= 1u << (Grain - '0');
    return Mask;
  }
};
} // namespace

static ExprResult buildXNUTypeTrait(Sema &S, TypeTrait Kind, SourceLocation Loc,
                                    ArrayRef<TypeSourceInfo *> Args,
                                    SourceLocation RParen) {
  ASTContext &Ctx = S.Context;
  QualType Result =
      Kind == UTT_XNUTypeSignature ? Ctx.getPointerType(Ctx.CharTy.withConst())
      : Kind == UTT_XNUTypeSummary ? Ctx.getSizeType()
                                   : Ctx.getLogicalOperationType();
  // Let Clang substitute template arguments before asking for a record layout.
  for (auto *Arg : Args)
    if (Arg->getType()->isDependentType())
      return TypeTraitExpr::Create(Ctx, Result, Loc, Kind, Args, RParen, false);

  QualType T = Args[0]->getType();
  if (Kind == BTT_XNUTypesCompatible) {
    QualType U = Args[1]->getType();
    bool Same = Ctx.hasSameUnqualifiedType(T, U);
    if (!Same && !T->isVoidType() && !U->isVoidType()) {
      if (S.RequireCompleteType(
              Loc, T, diag::err_incomplete_type_used_in_type_trait_expr) ||
          S.RequireCompleteType(
              Loc, U, diag::err_incomplete_type_used_in_type_trait_expr))
        return ExprError();
      Same = XNUTypeLayout(Ctx, T).signature() ==
             XNUTypeLayout(Ctx, U).signature();
    }
    return TypeTraitExpr::Create(Ctx, Result, Loc, Kind, Args, RParen, Same);
  }

  if (S.RequireCompleteType(Loc, T,
                            diag::err_incomplete_type_used_in_type_trait_expr))
    return ExprError();
  XNUTypeLayout Layout(Ctx, T);
  if (Kind == UTT_XNUTypeSummary)
    return IntegerLiteral::Create(
        Ctx, llvm::APInt(Ctx.getTypeSize(Result), Layout.summary()), Result,
        Loc);
  StringRef Text = Layout.signature();
  auto *Literal = StringLiteral::Create(
      Ctx, Text, StringLiteralKind::Ordinary, false,
      Ctx.getStringLiteralArrayType(Ctx.CharTy.withConst(), Text.size()), Loc);
  return S.ImpCastExprToType(Literal, Result, CK_ArrayToPointerDecay);
}
