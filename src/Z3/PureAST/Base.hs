{-# LANGUAGE BangPatterns #-}
{-# LANGUAGE GADTs #-}
{-# LANGUAGE TypeFamilies #-}
{-# LANGUAGE RecursiveDo #-}
module Z3.PureAST.Base (
  -- * Types
    Config
  , Context
  , Symbol
  , AST
  , Sort
  , FuncDecl
  , App
  , Pattern
  , Constructor
  , Model
  , FuncInterp
  , FuncEntry
  , Params
  , Solver
  , SortKind(..)
  , ASTKind(..)
  , Tactic
  , ApplyResult
  , Goal
  -- ** Satisfiability result
  , Result(..)

  -- * Create configuration
  , mkConfig
  , delConfig
  , setParamValue
  -- ** Helpers
  , withConfig

  -- * Create context
  , mkContext
  , withContext

  -- * Parameters
  , mkParams
  , paramsSetBool
  , paramsSetUInt
  , paramsSetDouble
  , paramsSetSymbol
  , paramsToString

  -- * Symbols
  , mkIntSymbol
  , mkStringSymbol

  -- * Sorts
  , mkUninterpretedSort
  , mkBoolSort
  , mkIntSort
  , mkRealSort
  , mkBvSort
  , mkFiniteDomainSort
  , mkArraySort
  , mkTupleSort
  , mkConstructor
  , mkDatatype
  , mkDatatypes
  , mkSetSort

  -- * Constants and Applications
  , mkFuncDecl
  , mkApp
  , mkConst
  , mkFreshFuncDecl
  , mkFreshConst
  -- ** Helpers
  , mkVar
  -- , mkBoolVar
  -- , mkRealVar
  -- , mkIntVar
  -- , mkBvVar
  , mkFreshVar
  , mkFreshBoolVar
  , mkFreshRealVar
  , mkFreshIntVar
  , mkFreshBvVar

  -- * Propositional Logic and Equality
  , mkTrue
  , mkFalse
  , mkEq
  , mkNot
  , mkIte
  , mkIff
  , mkImplies
  , mkXor
  , mkAnd
  , mkOr
  , mkDistinct
  , mkDistinct1
  -- ** Helpers
  , mkBool

  -- * Arithmetic: Integers and Reals
  , mkAdd
  , mkMul
  , mkSub
  , mkSub1
  , mkUnaryMinus
  , mkDiv
  , mkMod
  , mkRem
  , mkLt
  , mkLe
  , mkGt
  , mkGe
  , mkInt2Real
  , mkReal2Int
  , mkIsInt

  -- * Bit-vectors
  , mkBvnot
  , mkBvredand
  , mkBvredor
  , mkBvand
  , mkBvor
  , mkBvxor
  , mkBvnand
  , mkBvnor
  , mkBvxnor
  , mkBvneg
  , mkBvadd
  , mkBvsub
  , mkBvmul
  , mkBvudiv
  , mkBvsdiv
  , mkBvurem
  , mkBvsrem
  , mkBvsmod
  , mkBvult
  , mkBvslt
  , mkBvule
  , mkBvsle
  , mkBvuge
  , mkBvsge
  , mkBvugt
  , mkBvsgt
  , mkConcat
  , mkExtract
  , mkSignExt
  , mkZeroExt
  , mkRepeat
  , mkBvshl
  , mkBvlshr
  , mkBvashr
  , mkRotateLeft
  , mkRotateRight
  , mkExtRotateLeft
  , mkExtRotateRight
  , mkInt2bv
  , mkBv2int
  , mkBvnegNoOverflow
  , mkBvaddNoOverflow
  , mkBvaddNoUnderflow
  , mkBvsubNoOverflow
  , mkBvsubNoUnderflow
  , mkBvmulNoOverflow
  , mkBvmulNoUnderflow
  , mkBvsdivNoOverflow

  -- * Arrays
  , mkSelect
  , mkStore
  , mkConstArray
  , mkMap
  , mkArrayDefault

  -- * Sets
  , mkEmptySet
  , mkFullSet
  , mkSetAdd
  , mkSetDel
  , mkSetUnion
  , mkSetIntersect
  , mkSetDifference
  , mkSetComplement
  , mkSetMember
  , mkSetSubset

  -- * Numerals
  , mkNumeral
  , mkReal
  , mkInt
  , mkUnsignedInt
  , mkInt64
  , mkUnsignedInt64
  -- ** Helpers
  , mkIntegral
  , mkRational
  , mkFixed
  , mkRealNum
  , mkInteger
  , mkIntNum
  , mkBitvector
  , mkBvNum

  -- * Sequences and regular expressions
  , mkSeqSort
  , isSeqSort
  , mkReSort
  , isReSort
  , mkStringSort
  , isStringSort
  , mkString
  , isString
  , getString
  , mkSeqEmpty
  , mkSeqUnit
  , mkSeqConcat
  , mkSeqPrefix
  , mkSeqSuffix
  , mkSeqContains
  , mkSeqExtract
  , mkSeqReplace
  , mkSeqAt
  , mkSeqLength
  , mkSeqIndex
  , mkStrToInt
  , mkIntToStr
  , mkSeqToRe
  , mkSeqInRe
  , mkRePlus
  , mkReStar
  , mkReOption
  , mkReUnion
  , mkReConcat
  , mkReRange
  , mkReLoop
  , mkReIntersect
  , mkReComplement
  , mkReEmpty
  , mkReFull

  -- * Quantifiers
  , mkPattern
  , mkBound
  , mkForall
  , mkExists
  , mkForallConst
  , mkExistsConst

  -- * Accessors
  , getSymbolString
  , getSortKind
  , getBvSortSize
  , getDatatypeSortConstructors
  , getDatatypeSortRecognizers
  , getDatatypeSortConstructorAccessors
  , getDeclName
  , getArity
  , getDomain
  , getRange
  , appToAst
  , getAppDecl
  , getAppNumArgs
  , getAppArg
  , getAppArgs
  , getSort
  , getArraySortDomain
  , getArraySortRange
  , getBoolValue
  , getAstKind
  , isApp
  , toApp
  , getNumeralString
  , simplify
  , simplifyEx
  , getIndexValue
  , isQuantifierForall
  , isQuantifierExists
  , getQuantifierWeight
  , getQuantifierNumPatterns
  , getQuantifierPatternAST
  , getQuantifierPatterns
  , getQuantifierNumNoPatterns
  , getQuantifierNoPatternAST
  , getQuantifierNoPatterns
  , getQuantifierNumBound
  , getQuantifierBoundName
  , getQuantifierBoundSort
  , getQuantifierBoundVars
  , getQuantifierBody
  -- ** Helpers
  , getBool
  , getInt
  , getReal
  , getBv

  -- * Modifiers
  , substituteVars
  , substitute

  -- * Models
  , modelEval
  , evalArray
  , getConstInterp
  , getFuncInterp
  , hasInterp
  , numConsts
  , numFuncs
  , getConstDecl
  , getFuncDecl
  , getConsts
  , getFuncs
  , isAsArray
  , isEqAST
  , addFuncInterp
  , addConstInterp
  , getAsArrayFuncDecl
  , funcInterpGetNumEntries
  , funcInterpGetEntry
  , funcInterpGetElse
  , funcInterpGetArity
  , funcEntryGetValue
  , funcEntryGetNumArgs
  , funcEntryGetArg
  , modelToString
  , showModel
  -- ** Helpers
  , EvalAst
  , eval
  , evalBool
  , evalInt
  , evalReal
  , evalBv
  , mapEval
  , evalT
  , FuncModel (..)
  , evalFunc

  -- * Tactics
  , mkTactic
  , andThenTactic
  , orElseTactic
  , skipTactic
  , tryForTactic
  , mkQuantifierEliminationTactic
  , mkAndInverterGraphTactic
  , applyTactic
  , getApplyResultNumSubgoals
  , getApplyResultSubgoal
  , getApplyResultSubgoals
  , mkGoal
  , goalAssert
  , getGoalSize
  , getGoalFormula
  , getGoalFormulas

  -- * String Conversion
  , ASTPrintMode(..)
  , setASTPrintMode
  , astToString
  , patternToString
  , sortToString
  , funcDeclToString
  , benchmarkToSMTLibString

  -- * Parser interface
  , parseSMTLib2String
  , parseSMTLib2File

  -- * Error Handling
  , Z3Error(..)
  , Z3ErrorCode(..)

  -- * Miscellaneous
  , Version(..)
  , getVersion

  -- * Fixedpoint
  , Fixedpoint (..)
  , mkFixedpoint
  , fixedpointAddRule
  , fixedpointSetParams
  , fixedpointRegisterRelation
  , fixedpointQueryRelations
  , fixedpointGetAnswer
  , fixedpointGetAssertions

  -- * Optimization
  , Optimize (..)
  , mkOptimize
  , optimizeAssert
  , optimizeAssertAndTrack
  , optimizeAssertSoft
  , optimizeMaximize
  , optimizeMinimize
  , optimizePush
  , optimizePop
  , optimizeCheck
  , optimizeGetReasonUnknown
  , optimizeGetModel
  , optimizeGetUnsatCore
  , optimizeSetParams
  , optimizeGetLower
  , optimizeGetUpper
  , optimizeGetUpperAsVector
  , optimizeGetLowerAsVector
  , optimizeToString
  , optimizeFromString
  , optimizeFromFile
  , optimizeGetHelp
  , optimizeGetAssertions
  , optimizeGetObjectives

  -- * Solvers
  , Logic(..)
  , mkSolver
  , mkSimpleSolver
  , mkSolverForLogic
  , solverGetHelp
  , solverSetParams
  , solverPush
  , solverPop
  , solverReset
  , solverGetNumScopes
  , solverAssertCnstr
  , solverAssertAndTrack
  , solverCheck
  , solverCheckAssumptions
  , solverGetModel
  , solverGetProof
  , solverGetUnsatCore
  , solverGetReasonUnknown
  , solverToString
  -- ** Helpers
  , solverCheckAndGetModel
  ) where

import Control.Monad
import Data.Fixed
import Data.Foldable
import Data.Functor.Identity
import Data.Int
import Data.Traversable
import Data.IntMap.Lazy (IntMap)
import qualified Data.IntMap.Lazy as IntMap
import Data.Reify
import Data.Word

-- import Z3.Base (App, FuncDecl, Pattern, Sort, Symbol)
import Z3.Base hiding (AST)
import qualified Z3.Base as Base

---------------------------------------------------------------------

data AST where
  Base :: Base.AST -> AST
  -- Propositional Logic and Equality
  Bool :: Bool -> AST
  Eq :: AST -> AST -> AST
  Not :: AST -> AST
  Ite :: AST -> AST -> AST -> AST
  Iff :: AST -> AST -> AST
  Impl:: AST -> AST -> AST
  Xor :: AST -> AST -> AST
  And :: [AST] -> AST
  Or :: [AST] -> AST
  Distinct :: [AST] -> AST
  -- Arithmetic: Integers and Reals
  Add :: [AST] -> AST
  Mul :: [AST] -> AST
  Sub :: [AST] -> AST
  UnaryMinus :: AST -> AST
  Div :: AST -> AST -> AST
  Mod :: AST -> AST -> AST
  Rem :: AST -> AST -> AST
  Lt :: AST -> AST -> AST
  Le :: AST -> AST -> AST
  Gt :: AST -> AST -> AST
  Ge :: AST -> AST -> AST
  Int2Real :: AST -> AST
  Real2Int :: AST -> AST
  IsInt :: AST -> AST
  -- Bit-vectors
  Bvnot :: AST -> AST
  -- ^ Bitwise negation.
  Bvredand :: AST -> AST
  -- ^ Take conjunction of bits in vector, return vector of length 1.
  Bvredor :: AST -> AST
  -- ^ Take disjunction of bits in vector, return vector of length 1.
  Bvand :: AST -> AST -> AST
  -- ^ Bitwise and.
  Bvor :: AST -> AST -> AST
  -- ^ Bitwise or.
  Bvxor :: AST -> AST -> AST
  -- ^ Bitwise exclusive-or.
  Bvnand :: AST -> AST -> AST
  -- ^ Bitwise nand.
  Bvnor :: AST -> AST -> AST
  -- ^ Bitwise nor.
  Bvxnor :: AST -> AST -> AST
  -- ^ Bitwise xnor.
  Bvneg :: AST -> AST
  -- ^ Standard two's complement unary minus.
  Bvadd :: AST -> AST -> AST
  -- ^ Standard two's complement addition.
  Bvsub :: AST -> AST -> AST
  -- ^ Standard two's complement subtraction.
  Bvmul :: AST -> AST -> AST
  -- ^ Standard two's complement multiplication.
  Bvudiv :: AST -> AST -> AST
  -- ^ Unsigned division.
  Bvsdiv :: AST -> AST -> AST
  -- ^ Two's complement signed division.
  Bvurem :: AST -> AST -> AST
  -- ^ Unsigned remainder.
  Bvsrem :: AST -> AST -> AST
  -- ^ Two's complement signed remainder (sign follows dividend).
  Bvsmod :: AST -> AST -> AST
  -- ^ Two's complement signed remainder (sign follows divisor).
  Bvult :: AST -> AST -> AST
  -- ^ Unsigned less than.
  Bvslt :: AST -> AST -> AST
  -- ^ Two's complement signed less than.
  Bvule :: AST -> AST -> AST
  -- ^ Unsigned less than or equal to.
  Bvsle :: AST -> AST -> AST
  -- ^ Two's complement signed less than or equal to.
  Bvuge :: AST -> AST -> AST
  -- ^ Unsigned greater than or equal to.
  Bvsge :: AST -> AST -> AST
  -- ^ Two's complement signed greater than or equal to.
  Bvugt :: AST -> AST -> AST
  -- ^ Unsigned greater than.
  Bvsgt :: AST -> AST -> AST
  -- ^ Two's complement signed greater than.
  Concat :: AST -> AST -> AST
  -- ^ Concatenate the given bit-vectors.
  Extract :: Int -> Int -> AST -> AST
  -- ^ Extract the bits high down to low from a bitvector of size m to yield a new bitvector of size n, where n = high - low + 1.
  SignExt :: Int -> AST -> AST
  -- ^ Sign-extend of the given bit-vector to the (signed) equivalent bitvector of size m+i, where m is the size of the given bit-vector.
  ZeroExt :: Int -> AST -> AST
  -- ^ Extend the given bit-vector with zeros to the (unsigned) equivalent bitvector of size m+i, where m is the size of the given bit-vector.
  Repeat :: Int -> AST -> AST
  -- ^ Repeat the given bit-vector up length i.
  Bvshl :: AST -> AST -> AST
  -- ^ Shift left.
  Bvlshr :: AST -> AST -> AST
  -- ^ Logical shift right.
  Bvashr :: AST -> AST -> AST
  -- ^ Arithmetic shift right.
  RotateLeft :: Int -> AST -> AST
  -- ^ Rotate bits of t1 to the left i times.
  RotateRight :: Int -> AST -> AST
  -- ^ Rotate bits of t1 to the right i times.
  ExtRotateLeft :: AST -> AST -> AST
  -- ^ Rotate bits of t1 to the left t2 times.
  ExtRotateRight :: AST -> AST -> AST
  -- ^ Rotate bits of t1 to the right t2 times.
  Int2bv :: Int -> AST -> AST
  -- ^ Create an n bit bit-vector from the integer argument t1.
  Bv2int :: AST -> Bool -> AST
  -- ^ Create an integer from the bit-vector argument t1.
  --
  -- If is_signed is false, then the bit-vector t1 is treated as unsigned. So the result is non-negative and in the range [0..2^N-1], where N are the number of bits in t1. If is_signed is true, t1 is treated as a signed bit-vector.
  BvnegNoOverflow :: AST -> AST
  -- ^ Check that bit-wise negation does not overflow when t1 is interpreted as a signed bit-vector.
  BvaddNoOverflow :: AST -> AST -> Bool -> AST
  -- ^ Create a predicate that checks that the bit-wise addition of t1 and t2 does not overflow.
  BvaddNoUnderflow :: AST -> AST -> AST
  -- ^ Create a predicate that checks that the bit-wise signed addition of t1 and t2 does not underflow.
  BvsubNoOverflow :: AST -> AST -> AST
  -- ^ Create a predicate that checks that the bit-wise signed subtraction of t1 and t2 does not overflow.
  BvsubNoUnderflow :: AST -> AST -> AST
  -- ^ Create a predicate that checks that the bit-wise subtraction of t1 and t2 does not underflow.
  BvmulNoOverflow :: AST -> AST -> Bool -> AST
  -- ^ Create a predicate that checks that the bit-wise multiplication of t1 and t2 does not overflow.
  BvmulNoUnderflow :: AST -> AST -> AST
  -- ^ Create a predicate that checks that the bit-wise signed multiplication of t1 and t2 does not underflow.
  BvsdivNoOverflow :: AST -> AST -> AST
  -- ^ Create a predicate that checks that the bit-wise signed division of t1 and t2 does not overflow.

  -- Arrays
  Select :: AST -> AST -> AST
  Store :: AST -> AST -> AST -> AST
  ConstArray :: Sort -> AST -> AST
  Map :: FuncDecl -> [AST] -> AST
  ArrayDefault :: AST -> AST

  -- Sets
  EmptySet :: Sort -> AST
  FullSet :: Sort -> AST
  SetAdd :: AST -> AST -> AST
  SetDel :: AST -> AST -> AST
  SetUnion :: [AST] -> AST
  SetIntersect :: [AST] -> AST
  SetDifference :: AST -> AST -> AST
  SetComplement :: AST -> AST
  SetMember :: AST -> AST -> AST
  SetSubset :: AST -> AST -> AST

  -- Numerals
  Numeral :: String -> Sort -> AST
  Real :: Int -> Int -> AST
  Int :: Int -> Sort -> AST
  UnsignedInt :: Word -> Sort -> AST
  Int64 :: Int64 -> Sort -> AST
  UnsignedInt64 :: Word64 -> Sort -> AST

  -- Helpers
  -- Integral :: Integral a => a -> Sort -> AST
  -- Rational :: Rational -> AST
  -- Fixed :: HasResolution a => Fixed a -> AST
  -- RealNum :: Real r => r -> AST
  -- Integer :: Integer -> AST
  -- IntNum :: Integral a => a -> AST
  -- Bitvector :: Int -> Integer -> AST
  -- BvNum :: Integral i => Int -> i -> AST

  -- Sequences and regular expressions
  String :: String -> AST
  SeqEmpty :: Sort -> AST
  SeqUnit  :: AST -> AST
  SeqConcat :: Integral int => int -> [AST] -> AST
  SeqPrefix :: AST -> AST -> AST
  SeqSuffix :: AST -> AST -> AST
  SeqContains :: AST -> AST -> AST
  SeqExtract :: AST -> AST -> AST -> AST
  SeqReplace :: AST -> AST -> AST -> AST
  SeqAt :: AST -> AST -> AST
  SeqLength :: AST -> AST
  SeqIndex :: AST -> AST -> AST -> AST
  StrToInt :: AST -> AST
  IntToStr :: AST -> AST
  SeqToRe :: AST -> AST
  SeqInRe :: AST -> AST -> AST
  RePlus :: AST -> AST
  ReStar :: AST -> AST
  ReOption :: AST -> AST
  ReUnion :: Integral int => int -> [AST] -> AST
  ReConcat :: Integral int => int -> [AST] -> AST
  ReRange :: AST -> AST -> AST
  ReLoop :: Integral int => AST -> int -> int -> AST
  ReIntersect :: Integral int => int -> [AST] -> AST
  ReComplement :: AST -> AST
  ReEmpty :: Sort -> AST
  ReFull :: Sort -> AST

  -- Quantifiers
  Bound :: Int -> Sort -> AST
  Forall :: [Pattern] -> [Symbol] -> [Sort] -> AST -> AST
  Exists :: [Pattern] -> [Symbol] -> [Sort] -> AST -> AST
  ForallConst :: [Pattern] -> [App] -> AST -> AST
  ExistsConst :: [Pattern] -> [App] -> AST -> AST

  -- deriving (Show)
  
data F a
  = BaseF Base.AST
  -- Propositional Logic and Equality
  | BoolF Bool
  | EqF a a
  | NotF a
  | IteF a a a
  | IffF a a
  | ImpliesF a a
  | XorF a a
  | AndF [a]
  | OrF [a]
  | DistinctF [a]
  -- Arithmetic: Integers and Reals
  | AddF [a]
  | MulF [a]
  | SubF [a]
  | UnaryMinusF a
  | DivF a a
  | ModF a a
  | RemF a a
  | LtF a a
  | LeF a a
  | GtF a a
  | GeF a a
  | Int2RealF a
  | Real2IntF a
  | IsIntF a
  -- Bit-vectors
  deriving (Show)

instance MuRef AST where
  type DeRef AST = F

  mapDeRef f x =
    case x of
      Base ast -> pure $ BaseF ast
      Bool b -> pure $ BoolF b
      Eq x1 x2 -> EqF <$> f x1 <*> f x2

makeFromGraph' :: Base.Context -> [(Unique, F Unique)] -> IO (IntMap Base.AST)
makeFromGraph' context g = do
  rec
    m2 <- for (IntMap.fromList g) $ \x -> do
      case x of
        BaseF ast -> pure ast
        BoolF b -> Base.mkBool context b
        EqF u1 u2 -> Base.mkEq context (m2 IntMap.! u1) (m2 IntMap.! u2)
  pure m2

buildN :: Traversable t => Base.Context -> t AST -> IO (t Base.AST)
buildN context asts = do
  gs <- reifyGraphs asts

  let func :: IntMap Base.AST -> (Unique, F Unique) -> IO (IntMap Base.AST)
      func !m (u, children) = do
        ast <- case children of
                 BoolF b -> Base.mkBool context b
                 EqF u1 u2 -> Base.mkEq context (m IntMap.! u1) (m IntMap.! u2)
        pure $ IntMap.insert u ast m
  m <- foldM func IntMap.empty (IntMap.toDescList (IntMap.fromList (concat [g | Graph g _ <- toList gs])))

  pure $ fmap (\(Graph _ u) -> m IntMap.! u) gs

build :: Base.Context -> AST -> IO Base.AST
build context ast = do
  Identity result <- buildN context (Identity ast)
  pure result

test = do
  Base.withConfig $ \config -> do
    context <- Base.mkContext config
    build context $ Eq (Bool True) (Bool False)

---------------------------------------------------------------------
-- * Constants and Applications

-- | Create a constant or function application.
mkApp :: Context -> FuncDecl -> [AST] -> IO AST
mkApp ctx fd args = undefined

-- | Declare and create a constant.
--
-- This is a shorthand for:
-- @do xd <- mkFunDecl c x [] s; mkApp c xd []@
mkConst :: Context -> Symbol -> Sort -> IO AST
mkConst = undefined

-- | Declare and create a fresh constant.
mkFreshConst :: Context -- ^ Logical context.
             -> String  -- ^ Prefix.
             -> Sort    -- ^ Sort of the constant.
             -> IO AST
mkFreshConst = undefined

-------------------------------------------------
-- ** Helpers

