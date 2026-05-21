// A Bison parser, made by GNU Bison 3.0.4.

// Skeleton implementation for Bison LALR(1) parsers in C++

// Copyright (C) 2002-2015 Free Software Foundation, Inc.

// This program is free software: you can redistribute it and/or modify
// it under the terms of the GNU General Public License as published by
// the Free Software Foundation, either version 3 of the License, or
// (at your option) any later version.

// This program is distributed in the hope that it will be useful,
// but WITHOUT ANY WARRANTY; without even the implied warranty of
// MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
// GNU General Public License for more details.

// You should have received a copy of the GNU General Public License
// along with this program.  If not, see <http://www.gnu.org/licenses/>.

// As a special exception, you may create a larger work that contains
// part or all of the Bison parser skeleton and distribute that work
// under terms of your choice, so long as that work isn't itself a
// parser generator using the skeleton or a modified version thereof
// as a parser skeleton.  Alternatively, if you modify or redistribute
// the parser skeleton itself, you may (at your option) remove this
// special exception, which will cause the skeleton and the resulting
// Bison output files to be licensed under the GNU General Public
// License without this special exception.

// This special exception was added by the Free Software Foundation in
// version 2.2 of Bison.


// First part of user declarations.

#line 37 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:404

# ifndef YY_NULLPTR
#  if defined __cplusplus && 201103L <= __cplusplus
#   define YY_NULLPTR nullptr
#  else
#   define YY_NULLPTR 0
#  endif
# endif

#include "VerilogParser.hpp"

// User implementation prologue.

#line 51 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:412
// Unqualified %code blocks.
#line 41 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:413


#include <iostream>
#include <cstdlib>
#include <fstream>
#include <sstream>

#include "VerilogException.h"

/* include for all driver functions */ 
#include "VerilogConstructor.h"
#include "VerilogScanner.h"


#undef yylex
#define yylex scanner.yylex

size_t portIndex = 0;

static naja::verilog::Number generateNumber(
  bool hasSize,
  const std::string& size,
  const std::string& base,
  const std::string& digits,
  int beginLine,
  int beginColumn,
  int endLine,
  int endColumn) {
  if (base.size() == 2) {
    //LCOV_EXCL_START
    if (not (base[0] == 's' || base[0] == 'S')) {
      //Following should not happen as long as lexer is correct
      //should this be replaced by an assertion ?
      std::ostringstream reason;
      reason << "Parser error: ";
      if (hasSize) {
        reason << "\'" << size << base << digits;
      } else {
        reason << "\'" << base << digits; 
      }
      reason << " is not a valid number: wrong signed character.\n"
        << "  begin at line " << beginLine <<  " col " << beginColumn  << '\n' 
        << "  end   at line " << endLine <<  " col " << endColumn << "\n";
      throw naja::verilog::VerilogException(reason.str());
    }
    //LCOV_EXCL_STOP
    if (hasSize) {
      return naja::verilog::Number(size, true, base[1], digits);
    } else {
      return naja::verilog::Number(true, base[1], digits);
    }
  } else if (base.size() == 1) {
    if (hasSize) {
      return naja::verilog::Number(size, false, base[0], digits);
    } else {
      return naja::verilog::Number(false, base[0], digits);
    }
  } else {
    //LCOV_EXCL_START
    //Same as previously: should not be accessible, as this is filtered by lexer.
    std::ostringstream reason;
    reason << "Parser error: ";
    if (hasSize) {
        reason << "\'" << size << base << digits;
    } else {
        reason << "\'" << base << digits; 
    }
    reason << " is not a valid number\n"
      << "  begin at line " << beginLine <<  " col " << beginColumn  << '\n' 
      << "  end   at line " << endLine <<  " col " << endColumn << "\n";
    throw naja::verilog::VerilogException(reason.str());
    //LCOV_EXCL_STOP
  }
}


#line 130 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:413


#ifndef YY_
# if defined YYENABLE_NLS && YYENABLE_NLS
#  if ENABLE_NLS
#   include <libintl.h> // FIXME: INFRINGES ON USER NAME SPACE.
#   define YY_(msgid) dgettext ("bison-runtime", msgid)
#  endif
# endif
# ifndef YY_
#  define YY_(msgid) msgid
# endif
#endif

#define YYRHSLOC(Rhs, K) ((Rhs)[K].location)
/* YYLLOC_DEFAULT -- Set CURRENT to span from RHS[1] to RHS[N].
   If N is 0, then set CURRENT to the empty location which ends
   the previous symbol: RHS[0] (always defined).  */

# ifndef YYLLOC_DEFAULT
#  define YYLLOC_DEFAULT(Current, Rhs, N)                               \
    do                                                                  \
      if (N)                                                            \
        {                                                               \
          (Current).begin  = YYRHSLOC (Rhs, 1).begin;                   \
          (Current).end    = YYRHSLOC (Rhs, N).end;                     \
        }                                                               \
      else                                                              \
        {                                                               \
          (Current).begin = (Current).end = YYRHSLOC (Rhs, 0).end;      \
        }                                                               \
    while (/*CONSTCOND*/ false)
# endif


// Suppress unused-variable warnings by "using" E.
#define YYUSE(E) ((void) (E))

// Enable debugging if requested.
#if YYDEBUG

// A pseudo ostream that takes yydebug_ into account.
# define YYCDEBUG if (yydebug_) (*yycdebug_)

# define YY_SYMBOL_PRINT(Title, Symbol)         \
  do {                                          \
    if (yydebug_)                               \
    {                                           \
      *yycdebug_ << Title << ' ';               \
      yy_print_ (*yycdebug_, Symbol);           \
      *yycdebug_ << std::endl;                  \
    }                                           \
  } while (false)

# define YY_REDUCE_PRINT(Rule)          \
  do {                                  \
    if (yydebug_)                       \
      yy_reduce_print_ (Rule);          \
  } while (false)

# define YY_STACK_PRINT()               \
  do {                                  \
    if (yydebug_)                       \
      yystack_print_ ();                \
  } while (false)

#else // !YYDEBUG

# define YYCDEBUG if (false) std::cerr
# define YY_SYMBOL_PRINT(Title, Symbol)  YYUSE(Symbol)
# define YY_REDUCE_PRINT(Rule)           static_cast<void>(0)
# define YY_STACK_PRINT()                static_cast<void>(0)

#endif // !YYDEBUG

#define yyerrok         (yyerrstatus_ = 0)
#define yyclearin       (yyla.clear ())

#define YYACCEPT        goto yyacceptlab
#define YYABORT         goto yyabortlab
#define YYERROR         goto yyerrorlab
#define YYRECOVERING()  (!!yyerrstatus_)

#line 9 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:479
namespace naja { namespace verilog {
#line 216 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:479

  /* Return YYSTR after stripping away unnecessary quotes and
     backslashes, so that it's suitable for yyerror.  The heuristic is
     that double-quoting is unnecessary unless the string contains an
     apostrophe, a comma, or backslash (other than backslash-backslash).
     YYSTR is taken from yytname.  */
  std::string
  VerilogParser::yytnamerr_ (const char *yystr)
  {
    if (*yystr == '"')
      {
        std::string yyr = "";
        char const *yyp = yystr;

        for (;;)
          switch (*++yyp)
            {
            case '\'':
            case ',':
              goto do_not_strip_quotes;

            case '\\':
              if (*++yyp != '\\')
                goto do_not_strip_quotes;
              // Fall through.
            default:
              yyr += *yyp;
              break;

            case '"':
              return yyr;
            }
      do_not_strip_quotes: ;
      }

    return yystr;
  }


  /// Build a parser object.
  VerilogParser::VerilogParser (VerilogScanner& scanner_yyarg, VerilogConstructor* constructor_yyarg)
    :
#if YYDEBUG
      yydebug_ (false),
      yycdebug_ (&std::cerr),
#endif
      scanner (scanner_yyarg),
      constructor (constructor_yyarg)
  {}

  VerilogParser::~VerilogParser ()
  {}


  /*---------------.
  | Symbol types.  |
  `---------------*/

  inline
  VerilogParser::syntax_error::syntax_error (const location_type& l, const std::string& m)
    : std::runtime_error (m)
    , location (l)
  {}

  // basic_symbol.
  template <typename Base>
  inline
  VerilogParser::basic_symbol<Base>::basic_symbol ()
    : value ()
  {}

  template <typename Base>
  inline
  VerilogParser::basic_symbol<Base>::basic_symbol (const basic_symbol& other)
    : Base (other)
    , value ()
    , location (other.location)
  {
      switch (other.type_get ())
    {
      case 113: // attr_spec
        value.copy< naja::verilog::Attribute > (other.value);
        break;

      case 77: // list_of_expressions
      case 78: // concatenation
        value.copy< naja::verilog::Concatenation::Expressions > (other.value);
        break;

      case 47: // constant_primary
      case 49: // constant_expression
      case 57: // constant_mintypmax_expression
      case 112: // attr_spec_value
        value.copy< naja::verilog::ConstantExpression > (other.value);
        break;

      case 46: // primary
      case 79: // expression
      case 80: // expression.opt
      case 93: // mintypmax_expression
      case 94: // mintypmax_expression.opt
        value.copy< naja::verilog::Expression > (other.value);
        break;

      case 128: // n_input_gatetype
      case 129: // n_output_gatetype
        value.copy< naja::verilog::GateType > (other.value);
        break;

      case 45: // identifier
      case 61: // hierarchical_net_identifier
      case 71: // net_identifier
      case 83: // port_identifier
      case 89: // name_of_module_instance
      case 90: // module_instance
      case 92: // parameter_identifier
      case 101: // module_identifier
      case 118: // name_of_gate_instance.opt
        value.copy< naja::verilog::Identifier > (other.value);
        break;

      case 56: // hierarchical_parameter_identifier
      case 70: // list_of_identifiers
      case 75: // hierarchical_identifier
        value.copy< naja::verilog::Identifiers > (other.value);
        break;

      case 72: // net_type
        value.copy< naja::verilog::Net::Type > (other.value);
        break;

      case 74: // number
        value.copy< naja::verilog::Number > (other.value);
        break;

      case 52: // port_declaration
        value.copy< naja::verilog::Port > (other.value);
        break;

      case 54: // port_type_io
        value.copy< naja::verilog::Port::Direction > (other.value);
        break;

      case 53: // internal_ports_declaration
        value.copy< naja::verilog::Ports > (other.value);
        break;

      case 50: // range
      case 51: // range.opt
      case 76: // constant_range_expression.opt
        value.copy< naja::verilog::Range > (other.value);
        break;

      case 62: // net_lvalue
      case 63: // list_of_net_lvalues
        value.copy< naja::verilog::RangeIdentifiers > (other.value);
        break;

      case 21: // IDENTIFIER_TK
      case 22: // ESCAPED_IDENTIFIER_TK
      case 23: // STRING_TK
      case 24: // CONSTVAL_TK
      case 25: // BASE_TK
      case 26: // BASED_CONSTVAL_TK
      case 27: // SIGN_TK
      case 48: // unary_operator
        value.copy< std::string > (other.value);
        break;

      default:
        break;
    }

  }


  template <typename Base>
  inline
  VerilogParser::basic_symbol<Base>::basic_symbol (typename Base::kind_type t, const semantic_type& v, const location_type& l)
    : Base (t)
    , value ()
    , location (l)
  {
    (void) v;
      switch (this->type_get ())
    {
      case 113: // attr_spec
        value.copy< naja::verilog::Attribute > (v);
        break;

      case 77: // list_of_expressions
      case 78: // concatenation
        value.copy< naja::verilog::Concatenation::Expressions > (v);
        break;

      case 47: // constant_primary
      case 49: // constant_expression
      case 57: // constant_mintypmax_expression
      case 112: // attr_spec_value
        value.copy< naja::verilog::ConstantExpression > (v);
        break;

      case 46: // primary
      case 79: // expression
      case 80: // expression.opt
      case 93: // mintypmax_expression
      case 94: // mintypmax_expression.opt
        value.copy< naja::verilog::Expression > (v);
        break;

      case 128: // n_input_gatetype
      case 129: // n_output_gatetype
        value.copy< naja::verilog::GateType > (v);
        break;

      case 45: // identifier
      case 61: // hierarchical_net_identifier
      case 71: // net_identifier
      case 83: // port_identifier
      case 89: // name_of_module_instance
      case 90: // module_instance
      case 92: // parameter_identifier
      case 101: // module_identifier
      case 118: // name_of_gate_instance.opt
        value.copy< naja::verilog::Identifier > (v);
        break;

      case 56: // hierarchical_parameter_identifier
      case 70: // list_of_identifiers
      case 75: // hierarchical_identifier
        value.copy< naja::verilog::Identifiers > (v);
        break;

      case 72: // net_type
        value.copy< naja::verilog::Net::Type > (v);
        break;

      case 74: // number
        value.copy< naja::verilog::Number > (v);
        break;

      case 52: // port_declaration
        value.copy< naja::verilog::Port > (v);
        break;

      case 54: // port_type_io
        value.copy< naja::verilog::Port::Direction > (v);
        break;

      case 53: // internal_ports_declaration
        value.copy< naja::verilog::Ports > (v);
        break;

      case 50: // range
      case 51: // range.opt
      case 76: // constant_range_expression.opt
        value.copy< naja::verilog::Range > (v);
        break;

      case 62: // net_lvalue
      case 63: // list_of_net_lvalues
        value.copy< naja::verilog::RangeIdentifiers > (v);
        break;

      case 21: // IDENTIFIER_TK
      case 22: // ESCAPED_IDENTIFIER_TK
      case 23: // STRING_TK
      case 24: // CONSTVAL_TK
      case 25: // BASE_TK
      case 26: // BASED_CONSTVAL_TK
      case 27: // SIGN_TK
      case 48: // unary_operator
        value.copy< std::string > (v);
        break;

      default:
        break;
    }
}


  // Implementation of basic_symbol constructor for each type.

  template <typename Base>
  VerilogParser::basic_symbol<Base>::basic_symbol (typename Base::kind_type t, const location_type& l)
    : Base (t)
    , value ()
    , location (l)
  {}

  template <typename Base>
  VerilogParser::basic_symbol<Base>::basic_symbol (typename Base::kind_type t, const naja::verilog::Attribute v, const location_type& l)
    : Base (t)
    , value (v)
    , location (l)
  {}

  template <typename Base>
  VerilogParser::basic_symbol<Base>::basic_symbol (typename Base::kind_type t, const naja::verilog::Concatenation::Expressions v, const location_type& l)
    : Base (t)
    , value (v)
    , location (l)
  {}

  template <typename Base>
  VerilogParser::basic_symbol<Base>::basic_symbol (typename Base::kind_type t, const naja::verilog::ConstantExpression v, const location_type& l)
    : Base (t)
    , value (v)
    , location (l)
  {}

  template <typename Base>
  VerilogParser::basic_symbol<Base>::basic_symbol (typename Base::kind_type t, const naja::verilog::Expression v, const location_type& l)
    : Base (t)
    , value (v)
    , location (l)
  {}

  template <typename Base>
  VerilogParser::basic_symbol<Base>::basic_symbol (typename Base::kind_type t, const naja::verilog::GateType v, const location_type& l)
    : Base (t)
    , value (v)
    , location (l)
  {}

  template <typename Base>
  VerilogParser::basic_symbol<Base>::basic_symbol (typename Base::kind_type t, const naja::verilog::Identifier v, const location_type& l)
    : Base (t)
    , value (v)
    , location (l)
  {}

  template <typename Base>
  VerilogParser::basic_symbol<Base>::basic_symbol (typename Base::kind_type t, const naja::verilog::Identifiers v, const location_type& l)
    : Base (t)
    , value (v)
    , location (l)
  {}

  template <typename Base>
  VerilogParser::basic_symbol<Base>::basic_symbol (typename Base::kind_type t, const naja::verilog::Net::Type v, const location_type& l)
    : Base (t)
    , value (v)
    , location (l)
  {}

  template <typename Base>
  VerilogParser::basic_symbol<Base>::basic_symbol (typename Base::kind_type t, const naja::verilog::Number v, const location_type& l)
    : Base (t)
    , value (v)
    , location (l)
  {}

  template <typename Base>
  VerilogParser::basic_symbol<Base>::basic_symbol (typename Base::kind_type t, const naja::verilog::Port v, const location_type& l)
    : Base (t)
    , value (v)
    , location (l)
  {}

  template <typename Base>
  VerilogParser::basic_symbol<Base>::basic_symbol (typename Base::kind_type t, const naja::verilog::Port::Direction v, const location_type& l)
    : Base (t)
    , value (v)
    , location (l)
  {}

  template <typename Base>
  VerilogParser::basic_symbol<Base>::basic_symbol (typename Base::kind_type t, const naja::verilog::Ports v, const location_type& l)
    : Base (t)
    , value (v)
    , location (l)
  {}

  template <typename Base>
  VerilogParser::basic_symbol<Base>::basic_symbol (typename Base::kind_type t, const naja::verilog::Range v, const location_type& l)
    : Base (t)
    , value (v)
    , location (l)
  {}

  template <typename Base>
  VerilogParser::basic_symbol<Base>::basic_symbol (typename Base::kind_type t, const naja::verilog::RangeIdentifiers v, const location_type& l)
    : Base (t)
    , value (v)
    , location (l)
  {}

  template <typename Base>
  VerilogParser::basic_symbol<Base>::basic_symbol (typename Base::kind_type t, const std::string v, const location_type& l)
    : Base (t)
    , value (v)
    , location (l)
  {}


  template <typename Base>
  inline
  VerilogParser::basic_symbol<Base>::~basic_symbol ()
  {
    clear ();
  }

  template <typename Base>
  inline
  void
  VerilogParser::basic_symbol<Base>::clear ()
  {
    // User destructor.
    symbol_number_type yytype = this->type_get ();
    basic_symbol<Base>& yysym = *this;
    (void) yysym;
    switch (yytype)
    {
   default:
      break;
    }

    // Type destructor.
    switch (yytype)
    {
      case 113: // attr_spec
        value.template destroy< naja::verilog::Attribute > ();
        break;

      case 77: // list_of_expressions
      case 78: // concatenation
        value.template destroy< naja::verilog::Concatenation::Expressions > ();
        break;

      case 47: // constant_primary
      case 49: // constant_expression
      case 57: // constant_mintypmax_expression
      case 112: // attr_spec_value
        value.template destroy< naja::verilog::ConstantExpression > ();
        break;

      case 46: // primary
      case 79: // expression
      case 80: // expression.opt
      case 93: // mintypmax_expression
      case 94: // mintypmax_expression.opt
        value.template destroy< naja::verilog::Expression > ();
        break;

      case 128: // n_input_gatetype
      case 129: // n_output_gatetype
        value.template destroy< naja::verilog::GateType > ();
        break;

      case 45: // identifier
      case 61: // hierarchical_net_identifier
      case 71: // net_identifier
      case 83: // port_identifier
      case 89: // name_of_module_instance
      case 90: // module_instance
      case 92: // parameter_identifier
      case 101: // module_identifier
      case 118: // name_of_gate_instance.opt
        value.template destroy< naja::verilog::Identifier > ();
        break;

      case 56: // hierarchical_parameter_identifier
      case 70: // list_of_identifiers
      case 75: // hierarchical_identifier
        value.template destroy< naja::verilog::Identifiers > ();
        break;

      case 72: // net_type
        value.template destroy< naja::verilog::Net::Type > ();
        break;

      case 74: // number
        value.template destroy< naja::verilog::Number > ();
        break;

      case 52: // port_declaration
        value.template destroy< naja::verilog::Port > ();
        break;

      case 54: // port_type_io
        value.template destroy< naja::verilog::Port::Direction > ();
        break;

      case 53: // internal_ports_declaration
        value.template destroy< naja::verilog::Ports > ();
        break;

      case 50: // range
      case 51: // range.opt
      case 76: // constant_range_expression.opt
        value.template destroy< naja::verilog::Range > ();
        break;

      case 62: // net_lvalue
      case 63: // list_of_net_lvalues
        value.template destroy< naja::verilog::RangeIdentifiers > ();
        break;

      case 21: // IDENTIFIER_TK
      case 22: // ESCAPED_IDENTIFIER_TK
      case 23: // STRING_TK
      case 24: // CONSTVAL_TK
      case 25: // BASE_TK
      case 26: // BASED_CONSTVAL_TK
      case 27: // SIGN_TK
      case 48: // unary_operator
        value.template destroy< std::string > ();
        break;

      default:
        break;
    }

    Base::clear ();
  }

  template <typename Base>
  inline
  bool
  VerilogParser::basic_symbol<Base>::empty () const
  {
    return Base::type_get () == empty_symbol;
  }

  template <typename Base>
  inline
  void
  VerilogParser::basic_symbol<Base>::move (basic_symbol& s)
  {
    super_type::move(s);
      switch (this->type_get ())
    {
      case 113: // attr_spec
        value.move< naja::verilog::Attribute > (s.value);
        break;

      case 77: // list_of_expressions
      case 78: // concatenation
        value.move< naja::verilog::Concatenation::Expressions > (s.value);
        break;

      case 47: // constant_primary
      case 49: // constant_expression
      case 57: // constant_mintypmax_expression
      case 112: // attr_spec_value
        value.move< naja::verilog::ConstantExpression > (s.value);
        break;

      case 46: // primary
      case 79: // expression
      case 80: // expression.opt
      case 93: // mintypmax_expression
      case 94: // mintypmax_expression.opt
        value.move< naja::verilog::Expression > (s.value);
        break;

      case 128: // n_input_gatetype
      case 129: // n_output_gatetype
        value.move< naja::verilog::GateType > (s.value);
        break;

      case 45: // identifier
      case 61: // hierarchical_net_identifier
      case 71: // net_identifier
      case 83: // port_identifier
      case 89: // name_of_module_instance
      case 90: // module_instance
      case 92: // parameter_identifier
      case 101: // module_identifier
      case 118: // name_of_gate_instance.opt
        value.move< naja::verilog::Identifier > (s.value);
        break;

      case 56: // hierarchical_parameter_identifier
      case 70: // list_of_identifiers
      case 75: // hierarchical_identifier
        value.move< naja::verilog::Identifiers > (s.value);
        break;

      case 72: // net_type
        value.move< naja::verilog::Net::Type > (s.value);
        break;

      case 74: // number
        value.move< naja::verilog::Number > (s.value);
        break;

      case 52: // port_declaration
        value.move< naja::verilog::Port > (s.value);
        break;

      case 54: // port_type_io
        value.move< naja::verilog::Port::Direction > (s.value);
        break;

      case 53: // internal_ports_declaration
        value.move< naja::verilog::Ports > (s.value);
        break;

      case 50: // range
      case 51: // range.opt
      case 76: // constant_range_expression.opt
        value.move< naja::verilog::Range > (s.value);
        break;

      case 62: // net_lvalue
      case 63: // list_of_net_lvalues
        value.move< naja::verilog::RangeIdentifiers > (s.value);
        break;

      case 21: // IDENTIFIER_TK
      case 22: // ESCAPED_IDENTIFIER_TK
      case 23: // STRING_TK
      case 24: // CONSTVAL_TK
      case 25: // BASE_TK
      case 26: // BASED_CONSTVAL_TK
      case 27: // SIGN_TK
      case 48: // unary_operator
        value.move< std::string > (s.value);
        break;

      default:
        break;
    }

    location = s.location;
  }

  // by_type.
  inline
  VerilogParser::by_type::by_type ()
    : type (empty_symbol)
  {}

  inline
  VerilogParser::by_type::by_type (const by_type& other)
    : type (other.type)
  {}

  inline
  VerilogParser::by_type::by_type (token_type t)
    : type (yytranslate_ (t))
  {}

  inline
  void
  VerilogParser::by_type::clear ()
  {
    type = empty_symbol;
  }

  inline
  void
  VerilogParser::by_type::move (by_type& that)
  {
    type = that.type;
    that.clear ();
  }

  inline
  int
  VerilogParser::by_type::type_get () const
  {
    return type;
  }
  // Implementation of make_symbol for each symbol type.
  VerilogParser::symbol_type
  VerilogParser::make_END (const location_type& l)
  {
    return symbol_type (token::END, l);
  }

  VerilogParser::symbol_type
  VerilogParser::make_MODULE_KW (const location_type& l)
  {
    return symbol_type (token::MODULE_KW, l);
  }

  VerilogParser::symbol_type
  VerilogParser::make_ENDMODULE_KW (const location_type& l)
  {
    return symbol_type (token::ENDMODULE_KW, l);
  }

  VerilogParser::symbol_type
  VerilogParser::make_INOUT_KW (const location_type& l)
  {
    return symbol_type (token::INOUT_KW, l);
  }

  VerilogParser::symbol_type
  VerilogParser::make_INPUT_KW (const location_type& l)
  {
    return symbol_type (token::INPUT_KW, l);
  }

  VerilogParser::symbol_type
  VerilogParser::make_OUTPUT_KW (const location_type& l)
  {
    return symbol_type (token::OUTPUT_KW, l);
  }

  VerilogParser::symbol_type
  VerilogParser::make_SUPPLY0_KW (const location_type& l)
  {
    return symbol_type (token::SUPPLY0_KW, l);
  }

  VerilogParser::symbol_type
  VerilogParser::make_SUPPLY1_KW (const location_type& l)
  {
    return symbol_type (token::SUPPLY1_KW, l);
  }

  VerilogParser::symbol_type
  VerilogParser::make_WIRE_KW (const location_type& l)
  {
    return symbol_type (token::WIRE_KW, l);
  }

  VerilogParser::symbol_type
  VerilogParser::make_ASSIGN_KW (const location_type& l)
  {
    return symbol_type (token::ASSIGN_KW, l);
  }

  VerilogParser::symbol_type
  VerilogParser::make_DEFPARAM_KW (const location_type& l)
  {
    return symbol_type (token::DEFPARAM_KW, l);
  }

  VerilogParser::symbol_type
  VerilogParser::make_AND_KW (const location_type& l)
  {
    return symbol_type (token::AND_KW, l);
  }

  VerilogParser::symbol_type
  VerilogParser::make_NAND_KW (const location_type& l)
  {
    return symbol_type (token::NAND_KW, l);
  }

  VerilogParser::symbol_type
  VerilogParser::make_OR_KW (const location_type& l)
  {
    return symbol_type (token::OR_KW, l);
  }

  VerilogParser::symbol_type
  VerilogParser::make_NOR_KW (const location_type& l)
  {
    return symbol_type (token::NOR_KW, l);
  }

  VerilogParser::symbol_type
  VerilogParser::make_XOR_KW (const location_type& l)
  {
    return symbol_type (token::XOR_KW, l);
  }

  VerilogParser::symbol_type
  VerilogParser::make_XNOR_KW (const location_type& l)
  {
    return symbol_type (token::XNOR_KW, l);
  }

  VerilogParser::symbol_type
  VerilogParser::make_BUF_KW (const location_type& l)
  {
    return symbol_type (token::BUF_KW, l);
  }

  VerilogParser::symbol_type
  VerilogParser::make_NOT_KW (const location_type& l)
  {
    return symbol_type (token::NOT_KW, l);
  }

  VerilogParser::symbol_type
  VerilogParser::make_IDENTIFIER_TK (const std::string& v, const location_type& l)
  {
    return symbol_type (token::IDENTIFIER_TK, v, l);
  }

  VerilogParser::symbol_type
  VerilogParser::make_ESCAPED_IDENTIFIER_TK (const std::string& v, const location_type& l)
  {
    return symbol_type (token::ESCAPED_IDENTIFIER_TK, v, l);
  }

  VerilogParser::symbol_type
  VerilogParser::make_STRING_TK (const std::string& v, const location_type& l)
  {
    return symbol_type (token::STRING_TK, v, l);
  }

  VerilogParser::symbol_type
  VerilogParser::make_CONSTVAL_TK (const std::string& v, const location_type& l)
  {
    return symbol_type (token::CONSTVAL_TK, v, l);
  }

  VerilogParser::symbol_type
  VerilogParser::make_BASE_TK (const std::string& v, const location_type& l)
  {
    return symbol_type (token::BASE_TK, v, l);
  }

  VerilogParser::symbol_type
  VerilogParser::make_BASED_CONSTVAL_TK (const std::string& v, const location_type& l)
  {
    return symbol_type (token::BASED_CONSTVAL_TK, v, l);
  }

  VerilogParser::symbol_type
  VerilogParser::make_SIGN_TK (const std::string& v, const location_type& l)
  {
    return symbol_type (token::SIGN_TK, v, l);
  }



  // by_state.
  inline
  VerilogParser::by_state::by_state ()
    : state (empty_state)
  {}

  inline
  VerilogParser::by_state::by_state (const by_state& other)
    : state (other.state)
  {}

  inline
  void
  VerilogParser::by_state::clear ()
  {
    state = empty_state;
  }

  inline
  void
  VerilogParser::by_state::move (by_state& that)
  {
    state = that.state;
    that.clear ();
  }

  inline
  VerilogParser::by_state::by_state (state_type s)
    : state (s)
  {}

  inline
  VerilogParser::symbol_number_type
  VerilogParser::by_state::type_get () const
  {
    if (state == empty_state)
      return empty_symbol;
    else
      return yystos_[state];
  }

  inline
  VerilogParser::stack_symbol_type::stack_symbol_type ()
  {}


  inline
  VerilogParser::stack_symbol_type::stack_symbol_type (state_type s, symbol_type& that)
    : super_type (s, that.location)
  {
      switch (that.type_get ())
    {
      case 113: // attr_spec
        value.move< naja::verilog::Attribute > (that.value);
        break;

      case 77: // list_of_expressions
      case 78: // concatenation
        value.move< naja::verilog::Concatenation::Expressions > (that.value);
        break;

      case 47: // constant_primary
      case 49: // constant_expression
      case 57: // constant_mintypmax_expression
      case 112: // attr_spec_value
        value.move< naja::verilog::ConstantExpression > (that.value);
        break;

      case 46: // primary
      case 79: // expression
      case 80: // expression.opt
      case 93: // mintypmax_expression
      case 94: // mintypmax_expression.opt
        value.move< naja::verilog::Expression > (that.value);
        break;

      case 128: // n_input_gatetype
      case 129: // n_output_gatetype
        value.move< naja::verilog::GateType > (that.value);
        break;

      case 45: // identifier
      case 61: // hierarchical_net_identifier
      case 71: // net_identifier
      case 83: // port_identifier
      case 89: // name_of_module_instance
      case 90: // module_instance
      case 92: // parameter_identifier
      case 101: // module_identifier
      case 118: // name_of_gate_instance.opt
        value.move< naja::verilog::Identifier > (that.value);
        break;

      case 56: // hierarchical_parameter_identifier
      case 70: // list_of_identifiers
      case 75: // hierarchical_identifier
        value.move< naja::verilog::Identifiers > (that.value);
        break;

      case 72: // net_type
        value.move< naja::verilog::Net::Type > (that.value);
        break;

      case 74: // number
        value.move< naja::verilog::Number > (that.value);
        break;

      case 52: // port_declaration
        value.move< naja::verilog::Port > (that.value);
        break;

      case 54: // port_type_io
        value.move< naja::verilog::Port::Direction > (that.value);
        break;

      case 53: // internal_ports_declaration
        value.move< naja::verilog::Ports > (that.value);
        break;

      case 50: // range
      case 51: // range.opt
      case 76: // constant_range_expression.opt
        value.move< naja::verilog::Range > (that.value);
        break;

      case 62: // net_lvalue
      case 63: // list_of_net_lvalues
        value.move< naja::verilog::RangeIdentifiers > (that.value);
        break;

      case 21: // IDENTIFIER_TK
      case 22: // ESCAPED_IDENTIFIER_TK
      case 23: // STRING_TK
      case 24: // CONSTVAL_TK
      case 25: // BASE_TK
      case 26: // BASED_CONSTVAL_TK
      case 27: // SIGN_TK
      case 48: // unary_operator
        value.move< std::string > (that.value);
        break;

      default:
        break;
    }

    // that is emptied.
    that.type = empty_symbol;
  }

  inline
  VerilogParser::stack_symbol_type&
  VerilogParser::stack_symbol_type::operator= (const stack_symbol_type& that)
  {
    state = that.state;
      switch (that.type_get ())
    {
      case 113: // attr_spec
        value.copy< naja::verilog::Attribute > (that.value);
        break;

      case 77: // list_of_expressions
      case 78: // concatenation
        value.copy< naja::verilog::Concatenation::Expressions > (that.value);
        break;

      case 47: // constant_primary
      case 49: // constant_expression
      case 57: // constant_mintypmax_expression
      case 112: // attr_spec_value
        value.copy< naja::verilog::ConstantExpression > (that.value);
        break;

      case 46: // primary
      case 79: // expression
      case 80: // expression.opt
      case 93: // mintypmax_expression
      case 94: // mintypmax_expression.opt
        value.copy< naja::verilog::Expression > (that.value);
        break;

      case 128: // n_input_gatetype
      case 129: // n_output_gatetype
        value.copy< naja::verilog::GateType > (that.value);
        break;

      case 45: // identifier
      case 61: // hierarchical_net_identifier
      case 71: // net_identifier
      case 83: // port_identifier
      case 89: // name_of_module_instance
      case 90: // module_instance
      case 92: // parameter_identifier
      case 101: // module_identifier
      case 118: // name_of_gate_instance.opt
        value.copy< naja::verilog::Identifier > (that.value);
        break;

      case 56: // hierarchical_parameter_identifier
      case 70: // list_of_identifiers
      case 75: // hierarchical_identifier
        value.copy< naja::verilog::Identifiers > (that.value);
        break;

      case 72: // net_type
        value.copy< naja::verilog::Net::Type > (that.value);
        break;

      case 74: // number
        value.copy< naja::verilog::Number > (that.value);
        break;

      case 52: // port_declaration
        value.copy< naja::verilog::Port > (that.value);
        break;

      case 54: // port_type_io
        value.copy< naja::verilog::Port::Direction > (that.value);
        break;

      case 53: // internal_ports_declaration
        value.copy< naja::verilog::Ports > (that.value);
        break;

      case 50: // range
      case 51: // range.opt
      case 76: // constant_range_expression.opt
        value.copy< naja::verilog::Range > (that.value);
        break;

      case 62: // net_lvalue
      case 63: // list_of_net_lvalues
        value.copy< naja::verilog::RangeIdentifiers > (that.value);
        break;

      case 21: // IDENTIFIER_TK
      case 22: // ESCAPED_IDENTIFIER_TK
      case 23: // STRING_TK
      case 24: // CONSTVAL_TK
      case 25: // BASE_TK
      case 26: // BASED_CONSTVAL_TK
      case 27: // SIGN_TK
      case 48: // unary_operator
        value.copy< std::string > (that.value);
        break;

      default:
        break;
    }

    location = that.location;
    return *this;
  }


  template <typename Base>
  inline
  void
  VerilogParser::yy_destroy_ (const char* yymsg, basic_symbol<Base>& yysym) const
  {
    if (yymsg)
      YY_SYMBOL_PRINT (yymsg, yysym);
  }

#if YYDEBUG
  template <typename Base>
  void
  VerilogParser::yy_print_ (std::ostream& yyo,
                                     const basic_symbol<Base>& yysym) const
  {
    std::ostream& yyoutput = yyo;
    YYUSE (yyoutput);
    symbol_number_type yytype = yysym.type_get ();
    // Avoid a (spurious) G++ 4.8 warning about "array subscript is
    // below array bounds".
    if (yysym.empty ())
      std::abort ();
    yyo << (yytype < yyntokens_ ? "token" : "nterm")
        << ' ' << yytname_[yytype] << " ("
        << yysym.location << ": ";
    YYUSE (yytype);
    yyo << ')';
  }
#endif

  inline
  void
  VerilogParser::yypush_ (const char* m, state_type s, symbol_type& sym)
  {
    stack_symbol_type t (s, sym);
    yypush_ (m, t);
  }

  inline
  void
  VerilogParser::yypush_ (const char* m, stack_symbol_type& s)
  {
    if (m)
      YY_SYMBOL_PRINT (m, s);
    yystack_.push (s);
  }

  inline
  void
  VerilogParser::yypop_ (unsigned int n)
  {
    yystack_.pop (n);
  }

#if YYDEBUG
  std::ostream&
  VerilogParser::debug_stream () const
  {
    return *yycdebug_;
  }

  void
  VerilogParser::set_debug_stream (std::ostream& o)
  {
    yycdebug_ = &o;
  }


  VerilogParser::debug_level_type
  VerilogParser::debug_level () const
  {
    return yydebug_;
  }

  void
  VerilogParser::set_debug_level (debug_level_type l)
  {
    yydebug_ = l;
  }
#endif // YYDEBUG

  inline VerilogParser::state_type
  VerilogParser::yy_lr_goto_state_ (state_type yystate, int yysym)
  {
    int yyr = yypgoto_[yysym - yyntokens_] + yystate;
    if (0 <= yyr && yyr <= yylast_ && yycheck_[yyr] == yystate)
      return yytable_[yyr];
    else
      return yydefgoto_[yysym - yyntokens_];
  }

  inline bool
  VerilogParser::yy_pact_value_is_default_ (int yyvalue)
  {
    return yyvalue == yypact_ninf_;
  }

  inline bool
  VerilogParser::yy_table_value_is_error_ (int yyvalue)
  {
    return yyvalue == yytable_ninf_;
  }

  int
  VerilogParser::parse ()
  {
    // State.
    int yyn;
    /// Length of the RHS of the rule being reduced.
    int yylen = 0;

    // Error handling.
    int yynerrs_ = 0;
    int yyerrstatus_ = 0;

    /// The lookahead symbol.
    symbol_type yyla;

    /// The locations where the error started and ended.
    stack_symbol_type yyerror_range[3];

    /// The return value of parse ().
    int yyresult;

    // FIXME: This shoud be completely indented.  It is not yet to
    // avoid gratuitous conflicts when merging into the master branch.
    try
      {
    YYCDEBUG << "Starting parse" << std::endl;


    /* Initialize the stack.  The initial state will be set in
       yynewstate, since the latter expects the semantical and the
       location values to have been already stored, initialize these
       stacks with a primary value.  */
    yystack_.clear ();
    yypush_ (YY_NULLPTR, 0, yyla);

    // A new symbol was pushed on the stack.
  yynewstate:
    YYCDEBUG << "Entering state " << yystack_[0].state << std::endl;

    // Accept?
    if (yystack_[0].state == yyfinal_)
      goto yyacceptlab;

    goto yybackup;

    // Backup.
  yybackup:

    // Try to take a decision without lookahead.
    yyn = yypact_[yystack_[0].state];
    if (yy_pact_value_is_default_ (yyn))
      goto yydefault;

    // Read a lookahead token.
    if (yyla.empty ())
      {
        YYCDEBUG << "Reading a token: ";
        try
          {
            yyla.type = yytranslate_ (yylex (&yyla.value, &yyla.location));
          }
        catch (const syntax_error& yyexc)
          {
            error (yyexc);
            goto yyerrlab1;
          }
      }
    YY_SYMBOL_PRINT ("Next token is", yyla);

    /* If the proper action on seeing token YYLA.TYPE is to reduce or
       to detect an error, take that action.  */
    yyn += yyla.type_get ();
    if (yyn < 0 || yylast_ < yyn || yycheck_[yyn] != yyla.type_get ())
      goto yydefault;

    // Reduce or error.
    yyn = yytable_[yyn];
    if (yyn <= 0)
      {
        if (yy_table_value_is_error_ (yyn))
          goto yyerrlab;
        yyn = -yyn;
        goto yyreduce;
      }

    // Count tokens shifted since error; after three, turn off error status.
    if (yyerrstatus_)
      --yyerrstatus_;

    // Shift the lookahead token.
    yypush_ ("Shifting", yyn, yyla);
    goto yynewstate;

  /*-----------------------------------------------------------.
  | yydefault -- do the default action for the current state.  |
  `-----------------------------------------------------------*/
  yydefault:
    yyn = yydefact_[yystack_[0].state];
    if (yyn == 0)
      goto yyerrlab;
    goto yyreduce;

  /*-----------------------------.
  | yyreduce -- Do a reduction.  |
  `-----------------------------*/
  yyreduce:
    yylen = yyr2_[yyn];
    {
      stack_symbol_type yylhs;
      yylhs.state = yy_lr_goto_state_(yystack_[yylen].state, yyr1_[yyn]);
      /* Variants are always initialized to an empty instance of the
         correct type. The default '$$ = $1' action is NOT applied
         when using variants.  */
        switch (yyr1_[yyn])
    {
      case 113: // attr_spec
        yylhs.value.build< naja::verilog::Attribute > ();
        break;

      case 77: // list_of_expressions
      case 78: // concatenation
        yylhs.value.build< naja::verilog::Concatenation::Expressions > ();
        break;

      case 47: // constant_primary
      case 49: // constant_expression
      case 57: // constant_mintypmax_expression
      case 112: // attr_spec_value
        yylhs.value.build< naja::verilog::ConstantExpression > ();
        break;

      case 46: // primary
      case 79: // expression
      case 80: // expression.opt
      case 93: // mintypmax_expression
      case 94: // mintypmax_expression.opt
        yylhs.value.build< naja::verilog::Expression > ();
        break;

      case 128: // n_input_gatetype
      case 129: // n_output_gatetype
        yylhs.value.build< naja::verilog::GateType > ();
        break;

      case 45: // identifier
      case 61: // hierarchical_net_identifier
      case 71: // net_identifier
      case 83: // port_identifier
      case 89: // name_of_module_instance
      case 90: // module_instance
      case 92: // parameter_identifier
      case 101: // module_identifier
      case 118: // name_of_gate_instance.opt
        yylhs.value.build< naja::verilog::Identifier > ();
        break;

      case 56: // hierarchical_parameter_identifier
      case 70: // list_of_identifiers
      case 75: // hierarchical_identifier
        yylhs.value.build< naja::verilog::Identifiers > ();
        break;

      case 72: // net_type
        yylhs.value.build< naja::verilog::Net::Type > ();
        break;

      case 74: // number
        yylhs.value.build< naja::verilog::Number > ();
        break;

      case 52: // port_declaration
        yylhs.value.build< naja::verilog::Port > ();
        break;

      case 54: // port_type_io
        yylhs.value.build< naja::verilog::Port::Direction > ();
        break;

      case 53: // internal_ports_declaration
        yylhs.value.build< naja::verilog::Ports > ();
        break;

      case 50: // range
      case 51: // range.opt
      case 76: // constant_range_expression.opt
        yylhs.value.build< naja::verilog::Range > ();
        break;

      case 62: // net_lvalue
      case 63: // list_of_net_lvalues
        yylhs.value.build< naja::verilog::RangeIdentifiers > ();
        break;

      case 21: // IDENTIFIER_TK
      case 22: // ESCAPED_IDENTIFIER_TK
      case 23: // STRING_TK
      case 24: // CONSTVAL_TK
      case 25: // BASE_TK
      case 26: // BASED_CONSTVAL_TK
      case 27: // SIGN_TK
      case 48: // unary_operator
        yylhs.value.build< std::string > ();
        break;

      default:
        break;
    }


      // Compute the default @$.
      {
        slice<stack_symbol_type, stack_type> slice (yystack_, yylen);
        YYLLOC_DEFAULT (yylhs.location, slice, yylen);
      }

      // Perform the reduction.
      YY_REDUCE_PRINT (yyn);
      try
        {
          switch (yyn)
            {
  case 6:
#line 205 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    { 
    // std::cerr << "IDENTIFIER nonterminal: [" << $1 << "]\n"; 
    yylhs.value.as< naja::verilog::Identifier > () = naja::verilog::Identifier(yystack_[0].value.as< std::string > ()); 
    // std::cerr << "IDENTIFIER nonterminal: [" << $$.getString() << "]\n"; 
    }
#line 1627 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 7:
#line 210 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
    // $$ = naja::verilog::Identifier($1);

    // $$ = naja::verilog::Identifier($1.substr(1, $1.size()-2));
    
    // std::cout << $$.getString() << std::endl;
    std::string escaped = yystack_[0].value.as< std::string > ().substr(1, yystack_[0].value.as< std::string > ().size()-2);

    // std::cerr << "IDENTIFIER nonterminal (escaped): [" << escaped << "]\n";
    yylhs.value.as< naja::verilog::Identifier > () = naja::verilog::Identifier(escaped, true);
  }
#line 1643 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 8:
#line 223 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  yylhs.value.as< naja::verilog::Expression > ().valid_ = true; yylhs.value.as< naja::verilog::Expression > ().value_ = yystack_[0].value.as< naja::verilog::Number > (); }
#line 1650 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 9:
#line 226 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    { 
  yylhs.value.as< naja::verilog::Expression > ().valid_ = true; yylhs.value.as< naja::verilog::Expression > ().value_ = naja::verilog::RangeIdentifier(yystack_[1].value.as< naja::verilog::Identifier > (), yystack_[0].value.as< naja::verilog::Range > ()); }
#line 1657 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 10:
#line 228 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    { yylhs.value.as< naja::verilog::Expression > ().valid_ = true; yylhs.value.as< naja::verilog::Expression > ().value_ = yystack_[0].value.as< std::string > ().substr(1, yystack_[0].value.as< std::string > ().size()-2); }
#line 1663 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 11:
#line 229 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    { yylhs.value.as< naja::verilog::Expression > ().valid_ = true; yylhs.value.as< naja::verilog::Expression > ().value_ = naja::verilog::Concatenation(yystack_[0].value.as< naja::verilog::Concatenation::Expressions > ()); }
#line 1669 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 12:
#line 233 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  yylhs.value.as< naja::verilog::ConstantExpression > ().valid_ = true; yylhs.value.as< naja::verilog::ConstantExpression > ().value_ = yystack_[0].value.as< naja::verilog::Number > (); }
#line 1676 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 13:
#line 235 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    { yylhs.value.as< naja::verilog::ConstantExpression > ().valid_ = true; yylhs.value.as< naja::verilog::ConstantExpression > ().value_ = yystack_[0].value.as< std::string > ().substr(1, yystack_[0].value.as< std::string > ().size()-2); }
#line 1682 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 15:
#line 240 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    { 
  yylhs.value.as< naja::verilog::ConstantExpression > () = yystack_[0].value.as< naja::verilog::ConstantExpression > ();
}
#line 1690 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 16:
#line 243 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  auto expression = yystack_[0].value.as< naja::verilog::ConstantExpression > ();
  if (expression.value_.index() == naja::verilog::ConstantExpression::NUMBER) {
    auto number = std::get<naja::verilog::Number>(expression.value_);
    if (yystack_[1].value.as< std::string > () == "-") { number.sign_ = false; }
    yylhs.value.as< naja::verilog::ConstantExpression > ().valid_ = true;
    yylhs.value.as< naja::verilog::ConstantExpression > ().value_ = number;
  } else {
    throw VerilogException("Only constant number expression are supported"); //LCOV_EXCL_LINE
  }
}
#line 1706 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 17:
#line 255 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  if (yystack_[3].value.as< naja::verilog::ConstantExpression > ().value_.index() == naja::verilog::ConstantExpression::NUMBER and
      yystack_[1].value.as< naja::verilog::ConstantExpression > ().value_.index() == naja::verilog::ConstantExpression::NUMBER) {
    auto number1 = std::get<naja::verilog::Number>(yystack_[3].value.as< naja::verilog::ConstantExpression > ().value_);
    auto number2 = std::get<naja::verilog::Number>(yystack_[1].value.as< naja::verilog::ConstantExpression > ().value_);
    yylhs.value.as< naja::verilog::Range > () = Range(number1.getInt(), number2.getInt());
  } else {
    throw VerilogException("Only constant number expression are supported"); //LCOV_EXCL_LINE
  }
}
#line 1721 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 18:
#line 266 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    { yylhs.value.as< naja::verilog::Range > ().valid_ = false; }
#line 1727 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 19:
#line 266 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    { yylhs.value.as< naja::verilog::Range > () = yystack_[0].value.as< naja::verilog::Range > (); }
#line 1733 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 20:
#line 268 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  yylhs.value.as< naja::verilog::Port > () = Port(yystack_[0].value.as< naja::verilog::Identifier > (), yystack_[2].value.as< naja::verilog::Port::Direction > (), yystack_[1].value.as< naja::verilog::Range > ());
}
#line 1741 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 21:
#line 272 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  constructor->setCurrentLocation(yylhs.location.begin.line, yylhs.location.begin.column);
  for (auto portIdentifier: yystack_[0].value.as< naja::verilog::Identifiers > ()) {
    constructor->internalModuleImplementationPort(Port(portIdentifier, yystack_[2].value.as< naja::verilog::Port::Direction > (), yystack_[1].value.as< naja::verilog::Range > ()));
  }
}
#line 1752 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 22:
#line 280 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    { yylhs.value.as< naja::verilog::Port::Direction > () = naja::verilog::Port::Direction::InOut; }
#line 1758 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 23:
#line 281 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    { yylhs.value.as< naja::verilog::Port::Direction > () = naja::verilog::Port::Direction::Input; }
#line 1764 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 24:
#line 282 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    { yylhs.value.as< naja::verilog::Port::Direction > () = naja::verilog::Port::Direction::Output; }
#line 1770 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 28:
#line 291 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  constructor->setCurrentLocation(yylhs.location.begin.line, yylhs.location.begin.column);
  constructor->addDefParameterAssignment(yystack_[2].value.as< naja::verilog::Identifiers > (), yystack_[0].value.as< naja::verilog::ConstantExpression > ());
}
#line 1779 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 33:
#line 302 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  yylhs.value.as< naja::verilog::RangeIdentifiers > () = { naja::verilog::RangeIdentifier(yystack_[1].value.as< naja::verilog::Identifier > (), yystack_[0].value.as< naja::verilog::Range > ()) };
}
#line 1787 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 34:
#line 305 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  yylhs.value.as< naja::verilog::RangeIdentifiers > () = yystack_[1].value.as< naja::verilog::RangeIdentifiers > ();
}
#line 1795 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 35:
#line 310 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  yylhs.value.as< naja::verilog::RangeIdentifiers > () = { naja::verilog::RangeIdentifier(yystack_[1].value.as< naja::verilog::Identifier > (), yystack_[0].value.as< naja::verilog::Range > ()) };
}
#line 1803 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 36:
#line 313 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  yystack_[3].value.as< naja::verilog::RangeIdentifiers > ().push_back(naja::verilog::RangeIdentifier(yystack_[1].value.as< naja::verilog::Identifier > (), yystack_[0].value.as< naja::verilog::Range > ()));
  // $$ = $1;
  yylhs.value.as< naja::verilog::RangeIdentifiers > () = std::move(yystack_[3].value.as< naja::verilog::RangeIdentifiers > ());
}
#line 1813 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 37:
#line 319 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  constructor->setCurrentLocation(yylhs.location.begin.line, yylhs.location.begin.column);
  constructor->addAssign(yystack_[2].value.as< naja::verilog::RangeIdentifiers > (), yystack_[0].value.as< naja::verilog::Expression > ());
}
#line 1822 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 47:
#line 338 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  for (auto netIdentifier: yystack_[1].value.as< naja::verilog::Identifiers > ()) {
    constructor->setCurrentLocation(yylhs.location.begin.line, yylhs.location.begin.column);
    // std::cout << $1.getString() << std::endl;
    constructor->addNet(Net(netIdentifier, yystack_[2].value.as< naja::verilog::Range > (), yystack_[3].value.as< naja::verilog::Net::Type > ()));
  }
}
#line 1834 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 48:
#line 347 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  yylhs.value.as< naja::verilog::Identifiers > () = { yystack_[0].value.as< naja::verilog::Identifier > () };
}
#line 1842 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 49:
#line 350 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  yystack_[2].value.as< naja::verilog::Identifiers > ().push_back(yystack_[0].value.as< naja::verilog::Identifier > ());
  // $$ = $1;
  yylhs.value.as< naja::verilog::Identifiers > () = std::move(yystack_[2].value.as< naja::verilog::Identifiers > ());
}
#line 1852 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 50:
#line 356 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    { yylhs.value.as< naja::verilog::Identifier > () = naja::verilog::Identifier(yystack_[0].value.as< naja::verilog::Identifier > ()); }
#line 1858 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 51:
#line 359 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    { yylhs.value.as< naja::verilog::Net::Type > () = naja::verilog::Net::Type::Supply0; }
#line 1864 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 52:
#line 360 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    { yylhs.value.as< naja::verilog::Net::Type > () = naja::verilog::Net::Type::Supply1; }
#line 1870 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 53:
#line 361 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    { yylhs.value.as< naja::verilog::Net::Type > () = naja::verilog::Net::Type::Wire; }
#line 1876 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 56:
#line 370 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  yylhs.value.as< naja::verilog::Number > () = generateNumber(false, "", yystack_[1].value.as< std::string > (), yystack_[0].value.as< std::string > (), yylhs.location.begin.line, yylhs.location.end.line, yylhs.location.begin.column, yylhs.location.end.column);
}
#line 1884 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 57:
#line 373 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  yylhs.value.as< naja::verilog::Number > () = generateNumber(true, yystack_[2].value.as< std::string > (), yystack_[1].value.as< std::string > (), yystack_[0].value.as< std::string > (), yylhs.location.begin.line, yylhs.location.end.line, yylhs.location.begin.column, yylhs.location.end.column);
}
#line 1892 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 58:
#line 376 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  yylhs.value.as< naja::verilog::Number > () = Number(yystack_[0].value.as< std::string > ());
}
#line 1900 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 59:
#line 383 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  yylhs.value.as< naja::verilog::Identifiers > () = { yystack_[0].value.as< naja::verilog::Identifier > () };
}
#line 1908 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 60:
#line 386 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  yystack_[2].value.as< naja::verilog::Identifiers > ().push_back(yystack_[0].value.as< naja::verilog::Identifier > ());
  yylhs.value.as< naja::verilog::Identifiers > () = yystack_[2].value.as< naja::verilog::Identifiers > ();
}
#line 1917 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 61:
#line 392 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    { yylhs.value.as< naja::verilog::Range > ().valid_ = false; }
#line 1923 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 62:
#line 393 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  if (yystack_[1].value.as< naja::verilog::ConstantExpression > ().value_.index() == naja::verilog::ConstantExpression::NUMBER) {
    auto number = std::get<naja::verilog::Number>(yystack_[1].value.as< naja::verilog::ConstantExpression > ().value_);
    yylhs.value.as< naja::verilog::Range > () = Range(number.getInt());
  } else {
    throw VerilogException("Only constant number expression are supported"); //LCOV_EXCL_LINE
  }
}
#line 1936 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 63:
#line 401 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  yylhs.value.as< naja::verilog::Range > () = yystack_[0].value.as< naja::verilog::Range > ();
}
#line 1944 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 64:
#line 406 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  yylhs.value.as< naja::verilog::Concatenation::Expressions > () = { yystack_[0].value.as< naja::verilog::Expression > () };
}
#line 1952 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 65:
#line 409 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  yystack_[2].value.as< naja::verilog::Concatenation::Expressions > ().push_back(yystack_[0].value.as< naja::verilog::Expression > ());
  yylhs.value.as< naja::verilog::Concatenation::Expressions > () = yystack_[2].value.as< naja::verilog::Concatenation::Expressions > ();
}
#line 1961 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 66:
#line 414 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    { yylhs.value.as< naja::verilog::Concatenation::Expressions > () = yystack_[1].value.as< naja::verilog::Concatenation::Expressions > (); }
#line 1967 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 67:
#line 416 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    { yylhs.value.as< naja::verilog::Expression > () = yystack_[0].value.as< naja::verilog::Expression > (); }
#line 1973 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 68:
#line 418 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    { yylhs.value.as< naja::verilog::Expression > ().valid_ = false; }
#line 1979 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 69:
#line 418 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    { yylhs.value.as< naja::verilog::Expression > () = yystack_[0].value.as< naja::verilog::Expression > (); }
#line 1985 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 70:
#line 420 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  constructor->setCurrentLocation(yylhs.location.begin.line, yylhs.location.begin.column);
  constructor->addOrderedInstanceConnection(portIndex++, yystack_[0].value.as< naja::verilog::Expression > ());
}
#line 1994 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 73:
#line 430 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    { yylhs.value.as< naja::verilog::Identifier > () = yystack_[0].value.as< naja::verilog::Identifier > (); }
#line 2000 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 74:
#line 432 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  constructor->setCurrentLocation(yylhs.location.begin.line, yylhs.location.begin.column);
  constructor->addInstanceConnection(yystack_[3].value.as< naja::verilog::Identifier > (), yystack_[1].value.as< naja::verilog::Expression > ());
}
#line 2009 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 77:
#line 440 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    { portIndex = 0; }
#line 2015 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 82:
#line 446 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    { yylhs.value.as< naja::verilog::Identifier > () = yystack_[0].value.as< naja::verilog::Identifier > (); }
#line 2021 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 83:
#line 448 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  constructor->setCurrentLocation(yylhs.location.begin.line, yylhs.location.begin.column);
  constructor->addInstance(std::move(yystack_[0].value.as< naja::verilog::Identifier > ()));
}
#line 2030 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 87:
#line 457 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    { yylhs.value.as< naja::verilog::Expression > ().valid_ = false; }
#line 2036 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 88:
#line 457 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    { yylhs.value.as< naja::verilog::Expression > () = yystack_[0].value.as< naja::verilog::Expression > (); }
#line 2042 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 89:
#line 459 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  constructor->setCurrentLocation(yylhs.location.begin.line, yylhs.location.begin.column);
  constructor->addParameterAssignment(yystack_[3].value.as< naja::verilog::Identifier > (), yystack_[1].value.as< naja::verilog::Expression > ());
}
#line 2051 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 95:
#line 474 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  constructor->setCurrentLocation(yylhs.location.begin.line, yylhs.location.begin.column);
  constructor->startInstantiation(std::move(yystack_[0].value.as< naja::verilog::Identifier > ()));
}
#line 2060 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 96:
#line 477 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  constructor->setCurrentLocation(yylhs.location.begin.line, yylhs.location.begin.column);
  constructor->endInstantiation();
}
#line 2069 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 97:
#line 482 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    { yylhs.value.as< naja::verilog::Identifier > () = yystack_[0].value.as< naja::verilog::Identifier > (); }
#line 2075 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 98:
#line 484 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  constructor->setCurrentLocation(yylhs.location.begin.line, yylhs.location.begin.column);
  constructor->internalModuleInterfaceSimplePort(yystack_[0].value.as< naja::verilog::Identifier > ());
}
#line 2084 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 105:
#line 497 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  constructor->setCurrentLocation(yylhs.location.begin.line, yylhs.location.begin.column);
  constructor->internalModuleInterfaceCompletePort(yystack_[0].value.as< naja::verilog::Port > ());
}
#line 2093 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 112:
#line 507 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
}
#line 2100 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 113:
#line 508 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  std::cout << "PARSER module_instance: [" << yystack_[0].value.as< naja::verilog::Identifier > ().getString() << "]" << std::endl;
  constructor->setCurrentLocation(yylhs.location.begin.line, yylhs.location.begin.column);
  constructor->internalStartModule(std::move(yystack_[0].value.as< naja::verilog::Identifier > ()));
}
#line 2110 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 114:
#line 512 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  constructor->setCurrentLocation(yylhs.location.begin.line, yylhs.location.begin.column);
  constructor->internalEndModule();
}
#line 2119 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 115:
#line 518 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  yylhs.value.as< naja::verilog::ConstantExpression > ().valid_ = false;
}
#line 2127 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 116:
#line 521 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  yylhs.value.as< naja::verilog::ConstantExpression > () = yystack_[0].value.as< naja::verilog::ConstantExpression > ();
}
#line 2135 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 117:
#line 525 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  constructor->setCurrentLocation(yylhs.location.begin.line, yylhs.location.begin.column);
  constructor->addAttribute(yystack_[1].value.as< naja::verilog::Identifier > (), yystack_[0].value.as< naja::verilog::ConstantExpression > ());
}
#line 2144 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 125:
#line 539 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    { yylhs.value.as< naja::verilog::Identifier > () = naja::verilog::Identifier(); }
#line 2150 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 126:
#line 539 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    { yylhs.value.as< naja::verilog::Identifier > () = yystack_[0].value.as< naja::verilog::Identifier > (); }
#line 2156 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 127:
#line 541 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  constructor->setCurrentLocation(yylhs.location.begin.line, yylhs.location.begin.column);
  constructor->addGateInputInstanceConnection(portIndex++, yystack_[0].value.as< naja::verilog::Expression > ());
}
#line 2165 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 128:
#line 546 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  constructor->setCurrentLocation(yylhs.location.begin.line, yylhs.location.begin.column);
  constructor->addGateOutputInstanceConnection(portIndex++, yystack_[0].value.as< naja::verilog::RangeIdentifiers > ());
}
#line 2174 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 131:
#line 555 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  constructor->setCurrentLocation(yylhs.location.begin.line, yylhs.location.begin.column);
  constructor->addGateInstance(std::move(yystack_[0].value.as< naja::verilog::Identifier > ()));
  portIndex = 0;
}
#line 2184 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 133:
#line 561 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  constructor->setCurrentLocation(yylhs.location.begin.line, yylhs.location.begin.column);
  constructor->addGateInstance(std::move(yystack_[0].value.as< naja::verilog::Identifier > ()));
  portIndex = 0;
}
#line 2194 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 139:
#line 575 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    { yylhs.value.as< naja::verilog::GateType > () = naja::verilog::GateType::And; }
#line 2200 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 140:
#line 576 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    { yylhs.value.as< naja::verilog::GateType > () = naja::verilog::GateType::Nand; }
#line 2206 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 141:
#line 577 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    { yylhs.value.as< naja::verilog::GateType > () = naja::verilog::GateType::Or; }
#line 2212 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 142:
#line 578 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    { yylhs.value.as< naja::verilog::GateType > () = naja::verilog::GateType::Nor; }
#line 2218 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 143:
#line 579 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    { yylhs.value.as< naja::verilog::GateType > () = naja::verilog::GateType::Xor; }
#line 2224 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 144:
#line 580 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    { yylhs.value.as< naja::verilog::GateType > () = naja::verilog::GateType::Xnor; }
#line 2230 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 145:
#line 583 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    { yylhs.value.as< naja::verilog::GateType > () = naja::verilog::GateType::Buf; }
#line 2236 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 146:
#line 584 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    { yylhs.value.as< naja::verilog::GateType > () = naja::verilog::GateType::Not; }
#line 2242 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 147:
#line 588 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
    constructor->setCurrentLocation(yylhs.location.begin.line, yylhs.location.begin.column);
    constructor->startGateInstantiation(yystack_[0].value.as< naja::verilog::GateType > ());
  }
#line 2251 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 148:
#line 591 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
    constructor->setCurrentLocation(yylhs.location.begin.line, yylhs.location.begin.column);
    constructor->endGateInstantiation();
  }
#line 2260 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 150:
#line 596 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  constructor->setCurrentLocation(yylhs.location.begin.line, yylhs.location.begin.column);
  constructor->startGateInstantiation(yystack_[0].value.as< naja::verilog::GateType > ());
}
#line 2269 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;

  case 151:
#line 599 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:859
    {
  constructor->setCurrentLocation(yylhs.location.begin.line, yylhs.location.begin.column);
  constructor->endGateInstantiation();
}
#line 2278 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
    break;


#line 2282 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:859
            default:
              break;
            }
        }
      catch (const syntax_error& yyexc)
        {
          error (yyexc);
          YYERROR;
        }
      YY_SYMBOL_PRINT ("-> $$ =", yylhs);
      yypop_ (yylen);
      yylen = 0;
      YY_STACK_PRINT ();

      // Shift the result of the reduction.
      yypush_ (YY_NULLPTR, yylhs);
    }
    goto yynewstate;

  /*--------------------------------------.
  | yyerrlab -- here on detecting error.  |
  `--------------------------------------*/
  yyerrlab:
    // If not already recovering from an error, report this error.
    if (!yyerrstatus_)
      {
        ++yynerrs_;
        error (yyla.location, yysyntax_error_ (yystack_[0].state, yyla));
      }


    yyerror_range[1].location = yyla.location;
    if (yyerrstatus_ == 3)
      {
        /* If just tried and failed to reuse lookahead token after an
           error, discard it.  */

        // Return failure if at end of input.
        if (yyla.type_get () == yyeof_)
          YYABORT;
        else if (!yyla.empty ())
          {
            yy_destroy_ ("Error: discarding", yyla);
            yyla.clear ();
          }
      }

    // Else will try to reuse lookahead token after shifting the error token.
    goto yyerrlab1;


  /*---------------------------------------------------.
  | yyerrorlab -- error raised explicitly by YYERROR.  |
  `---------------------------------------------------*/
  yyerrorlab:

    /* Pacify compilers like GCC when the user code never invokes
       YYERROR and the label yyerrorlab therefore never appears in user
       code.  */
    if (false)
      goto yyerrorlab;
    yyerror_range[1].location = yystack_[yylen - 1].location;
    /* Do not reclaim the symbols of the rule whose action triggered
       this YYERROR.  */
    yypop_ (yylen);
    yylen = 0;
    goto yyerrlab1;

  /*-------------------------------------------------------------.
  | yyerrlab1 -- common code for both syntax error and YYERROR.  |
  `-------------------------------------------------------------*/
  yyerrlab1:
    yyerrstatus_ = 3;   // Each real token shifted decrements this.
    {
      stack_symbol_type error_token;
      for (;;)
        {
          yyn = yypact_[yystack_[0].state];
          if (!yy_pact_value_is_default_ (yyn))
            {
              yyn += yyterror_;
              if (0 <= yyn && yyn <= yylast_ && yycheck_[yyn] == yyterror_)
                {
                  yyn = yytable_[yyn];
                  if (0 < yyn)
                    break;
                }
            }

          // Pop the current state because it cannot handle the error token.
          if (yystack_.size () == 1)
            YYABORT;

          yyerror_range[1].location = yystack_[0].location;
          yy_destroy_ ("Error: popping", yystack_[0]);
          yypop_ ();
          YY_STACK_PRINT ();
        }

      yyerror_range[2].location = yyla.location;
      YYLLOC_DEFAULT (error_token.location, yyerror_range, 2);

      // Shift the error token.
      error_token.state = yyn;
      yypush_ ("Shifting", error_token);
    }
    goto yynewstate;

    // Accept.
  yyacceptlab:
    yyresult = 0;
    goto yyreturn;

    // Abort.
  yyabortlab:
    yyresult = 1;
    goto yyreturn;

  yyreturn:
    if (!yyla.empty ())
      yy_destroy_ ("Cleanup: discarding lookahead", yyla);

    /* Do not reclaim the symbols of the rule whose action triggered
       this YYABORT or YYACCEPT.  */
    yypop_ (yylen);
    while (1 < yystack_.size ())
      {
        yy_destroy_ ("Cleanup: popping", yystack_[0]);
        yypop_ ();
      }

    return yyresult;
  }
    catch (...)
      {
        YYCDEBUG << "Exception caught: cleaning lookahead and stack"
                 << std::endl;
        // Do not try to display the values of the reclaimed symbols,
        // as their printer might throw an exception.
        if (!yyla.empty ())
          yy_destroy_ (YY_NULLPTR, yyla);

        while (1 < yystack_.size ())
          {
            yy_destroy_ (YY_NULLPTR, yystack_[0]);
            yypop_ ();
          }
        throw;
      }
  }

  void
  VerilogParser::error (const syntax_error& yyexc)
  {
    error (yyexc.location, yyexc.what());
  }

  // Generate an error message.
  std::string
  VerilogParser::yysyntax_error_ (state_type yystate, const symbol_type& yyla) const
  {
    // Number of reported tokens (one for the "unexpected", one per
    // "expected").
    size_t yycount = 0;
    // Its maximum.
    enum { YYERROR_VERBOSE_ARGS_MAXIMUM = 5 };
    // Arguments of yyformat.
    char const *yyarg[YYERROR_VERBOSE_ARGS_MAXIMUM];

    /* There are many possibilities here to consider:
       - If this state is a consistent state with a default action, then
         the only way this function was invoked is if the default action
         is an error action.  In that case, don't check for expected
         tokens because there are none.
       - The only way there can be no lookahead present (in yyla) is
         if this state is a consistent state with a default action.
         Thus, detecting the absence of a lookahead is sufficient to
         determine that there is no unexpected or expected token to
         report.  In that case, just report a simple "syntax error".
       - Don't assume there isn't a lookahead just because this state is
         a consistent state with a default action.  There might have
         been a previous inconsistent state, consistent state with a
         non-default action, or user semantic action that manipulated
         yyla.  (However, yyla is currently not documented for users.)
       - Of course, the expected token list depends on states to have
         correct lookahead information, and it depends on the parser not
         to perform extra reductions after fetching a lookahead from the
         scanner and before detecting a syntax error.  Thus, state
         merging (from LALR or IELR) and default reductions corrupt the
         expected token list.  However, the list is correct for
         canonical LR with one exception: it will still contain any
         token that will not be accepted due to an error action in a
         later state.
    */
    if (!yyla.empty ())
      {
        int yytoken = yyla.type_get ();
        yyarg[yycount++] = yytname_[yytoken];
        int yyn = yypact_[yystate];
        if (!yy_pact_value_is_default_ (yyn))
          {
            /* Start YYX at -YYN if negative to avoid negative indexes in
               YYCHECK.  In other words, skip the first -YYN actions for
               this state because they are default actions.  */
            int yyxbegin = yyn < 0 ? -yyn : 0;
            // Stay within bounds of both yycheck and yytname.
            int yychecklim = yylast_ - yyn + 1;
            int yyxend = yychecklim < yyntokens_ ? yychecklim : yyntokens_;
            for (int yyx = yyxbegin; yyx < yyxend; ++yyx)
              if (yycheck_[yyx + yyn] == yyx && yyx != yyterror_
                  && !yy_table_value_is_error_ (yytable_[yyx + yyn]))
                {
                  if (yycount == YYERROR_VERBOSE_ARGS_MAXIMUM)
                    {
                      yycount = 1;
                      break;
                    }
                  else
                    yyarg[yycount++] = yytname_[yyx];
                }
          }
      }

    char const* yyformat = YY_NULLPTR;
    switch (yycount)
      {
#define YYCASE_(N, S)                         \
        case N:                               \
          yyformat = S;                       \
        break
        YYCASE_(0, YY_("syntax error"));
        YYCASE_(1, YY_("syntax error, unexpected %s"));
        YYCASE_(2, YY_("syntax error, unexpected %s, expecting %s"));
        YYCASE_(3, YY_("syntax error, unexpected %s, expecting %s or %s"));
        YYCASE_(4, YY_("syntax error, unexpected %s, expecting %s or %s or %s"));
        YYCASE_(5, YY_("syntax error, unexpected %s, expecting %s or %s or %s or %s"));
#undef YYCASE_
      }

    std::string yyres;
    // Argument number.
    size_t yyi = 0;
    for (char const* yyp = yyformat; *yyp; ++yyp)
      if (yyp[0] == '%' && yyp[1] == 's' && yyi < yycount)
        {
          yyres += yytnamerr_ (yyarg[yyi++]);
          ++yyp;
        }
      else
        yyres += *yyp;
    return yyres;
  }


  const short int VerilogParser::yypact_ninf_ = -202;

  const signed char VerilogParser::yytable_ninf_ = -124;

  const short int
  VerilogParser::yypact_[] =
  {
     -11,    -8,    73,     4,  -202,  -202,  -202,   -11,  -202,    83,
    -202,  -202,  -202,    72,  -202,  -202,    18,  -202,    11,    83,
      53,  -202,    83,    48,  -202,  -202,  -202,    81,    95,  -202,
    -202,    68,  -202,  -202,  -202,  -202,    74,    97,  -202,  -202,
      -1,    77,  -202,  -202,  -202,  -202,  -202,  -202,    -5,    89,
       8,     1,  -202,  -202,  -202,  -202,    87,    92,  -202,  -202,
    -202,    10,   121,   190,  -202,    53,  -202,    83,  -202,  -202,
    -202,  -202,  -202,  -202,    41,    83,  -202,  -202,  -202,  -202,
    -202,  -202,  -202,  -202,    87,  -202,  -202,  -202,  -202,    87,
    -202,  -202,  -202,  -202,  -202,    98,  -202,    83,  -202,   100,
      99,  -202,    21,  -202,   101,  -202,     3,    90,    83,    83,
      96,    83,    83,    53,   100,    79,    53,  -202,  -202,    46,
    -202,    41,    53,  -202,  -202,    83,  -202,    94,  -202,    49,
     102,    83,  -202,  -202,  -202,   103,  -202,  -202,   105,   104,
    -202,  -202,    83,    88,  -202,    46,   100,  -202,  -202,  -202,
    -202,  -202,  -202,  -202,  -202,    83,  -202,   106,  -202,    50,
    -202,  -202,   107,    83,   109,   108,    83,   111,  -202,   100,
    -202,    85,  -202,  -202,  -202,    83,  -202,   112,    93,  -202,
      83,   113,    41,  -202,  -202,    41,  -202,  -202,  -202,  -202,
      46,  -202,   114,   106,  -202,  -202,   -21,  -202,   117,   118,
    -202,    46,  -202,    83,  -202,   120,  -202,    46,   110,    46,
      46,  -202,  -202,   122,  -202,   119,   123,  -202,  -202,   126,
    -202,  -202,  -202,     5,   124,  -202,    46,  -202,    46,    46,
    -202,  -202,  -202,   125,  -202,  -202,  -202
  };

  const unsigned char
  VerilogParser::yydefact_[] =
  {
     123,     0,     0,     2,     3,     5,   121,   124,   112,     0,
       1,     4,   122,     0,     6,     7,   115,   118,     0,     0,
       0,   117,     0,     0,    97,   113,    13,    58,     0,    14,
      15,     0,   116,    12,   119,   120,   109,     0,    56,    16,
     123,     0,    57,   110,    98,   105,   106,   107,     0,     0,
     123,   123,   111,    22,    23,    24,    18,     0,   100,    25,
     101,   123,     0,     0,   108,     0,    19,     0,    99,   102,
     114,    51,    52,    53,     0,     0,   139,   140,   141,   142,
     143,   144,   145,   146,    18,    43,    44,    41,    46,    18,
      42,    95,   147,   150,    45,     0,    20,     0,    32,    61,
       0,    38,     0,    59,     0,    29,     0,    26,     0,     0,
      93,   125,   125,     0,    61,     0,     0,    63,    33,     0,
      40,     0,     0,    31,    30,     0,    50,    21,    48,     0,
       0,     0,   126,   131,   137,   148,   133,   135,   151,     0,
      35,    34,     0,     0,    10,     0,    61,    67,     8,    11,
      37,    39,    27,    28,    60,     0,    47,     0,    82,     0,
      83,    54,     0,   125,     0,     0,   125,     0,    17,    61,
      62,     0,    64,     9,    49,     0,    90,    92,     0,    96,
       0,     0,     0,   138,   149,     0,   136,   152,    36,    66,
       0,    85,     0,     0,    94,    55,    77,   128,     0,     0,
      65,    87,    91,     0,    75,    79,    81,     0,     0,     0,
       0,    86,    88,     0,    73,     0,     0,    70,    71,    78,
      84,   127,   129,     0,     0,    89,    68,    76,     0,     0,
     132,   134,    69,     0,    72,   130,    74
  };

  const short int
  VerilogParser::yypgoto_[] =
  {
    -202,  -202,  -202,   133,    -9,  -202,   127,  -202,   -61,   -45,
     -25,  -202,  -202,    86,  -202,  -202,  -202,    31,  -202,  -202,
     -94,   -95,  -202,    43,  -202,  -202,  -202,  -202,  -202,    56,
      12,  -202,  -202,   -15,  -202,  -112,  -202,  -202,  -118,  -202,
     -60,  -202,  -202,   -47,  -202,  -202,  -202,  -202,  -202,   -10,
    -202,  -202,  -202,  -202,   -19,  -202,  -202,  -202,  -202,  -202,
     115,  -202,   116,  -202,  -202,   128,  -202,  -202,  -202,  -202,
    -202,  -202,   150,  -202,   168,  -202,   -32,  -106,  -201,    -4,
    -202,    17,  -202,    16,  -202,  -202,  -202,  -202,  -202,  -202,
    -202,  -202,  -202,  -202
  };

  const short int
  VerilogParser::yydefgoto_[] =
  {
      -1,     2,     3,     4,   146,   147,    30,    31,    32,   117,
      67,    45,    57,    56,    58,   104,   153,   105,   106,    85,
      99,   100,   115,   101,   102,    86,    59,    87,    88,   127,
     128,    89,   159,   148,   107,   118,   171,   149,   221,   233,
     218,   219,   215,   204,   205,   206,   207,   208,   160,   161,
     181,   192,   212,   213,   176,   177,   178,   131,    90,   110,
      25,    46,    60,    61,    62,    47,    48,    41,     5,    13,
      36,    21,    17,    18,     6,     7,     8,   133,   222,   198,
     223,   134,   162,   137,   165,   138,   135,    92,    93,    94,
     111,   164,   112,   167
  };

  const short int
  VerilogParser::yytable_[] =
  {
      16,   150,   140,   114,    95,    33,   136,  -123,    49,   224,
      24,    66,  -103,    16,  -104,   203,    33,   -80,    63,    49,
      14,    15,    14,    15,    14,    15,     1,   172,   235,    63,
      51,    44,     9,    52,   173,   123,     1,    43,     1,    66,
     229,     1,    44,   230,    66,     1,    22,     1,   169,    20,
      33,    23,   139,   120,    24,   143,   121,   188,    96,   108,
     136,   152,    14,    15,   109,    98,   103,    14,    15,   144,
      27,    28,   200,    10,    97,    19,    26,    27,    28,   145,
      29,   156,   179,   211,   155,   180,    35,   197,    98,   217,
     197,    26,    27,    28,    53,    54,    55,   103,    33,   126,
     126,    33,   132,   132,    14,    15,    37,    33,   232,    50,
     217,    40,    98,   141,   142,    65,   154,   113,   170,   189,
     190,    38,   158,    42,    68,    70,   125,   113,   116,   155,
     119,   194,   122,    98,   168,   130,    11,   124,   163,   157,
     166,   184,   175,   187,   182,   185,   126,   193,   220,    84,
     196,   201,   209,   210,   132,   216,   226,   132,    39,   203,
     225,   228,   231,   236,   151,   129,   191,   174,   234,   227,
     195,   158,    34,    98,   202,    12,    98,    69,    91,    64,
     183,   199,   186,     0,     0,     0,     0,     0,     0,     0,
       0,     0,     0,     0,   214,    53,    54,    55,    71,    72,
      73,    74,    75,    76,    77,    78,    79,    80,    81,    82,
      83,    14,    15
  };

  const short int
  VerilogParser::yycheck_[] =
  {
       9,   119,   114,    97,    65,    20,   112,     3,    40,   210,
      19,    56,     4,    22,     4,    36,    31,    38,    50,    51,
      21,    22,    21,    22,    21,    22,    37,   145,   229,    61,
      35,    40,    40,    38,   146,    32,    37,    38,    37,    84,
      35,    37,    51,    38,    89,    37,    35,    37,   142,    31,
      65,    40,   113,    32,    63,   116,    35,   169,    67,    84,
     166,   122,    21,    22,    89,    74,    75,    21,    22,    23,
      24,    25,   190,     0,    33,     3,    23,    24,    25,    33,
      27,    32,    32,   201,    35,    35,    38,   182,    97,   207,
     185,    23,    24,    25,     5,     6,     7,   106,   113,   108,
     109,   116,   111,   112,    21,    22,    25,   122,   226,    32,
     228,    37,   121,    34,    35,    28,   125,    29,    30,    34,
      35,    26,   131,    26,    32,     4,    36,    29,    28,    35,
      31,    38,    31,   142,    30,    39,     3,   106,    35,    37,
      35,    32,    36,    32,    37,    37,   155,    35,    38,    63,
      37,    37,    35,    35,   163,    35,    37,   166,    31,    36,
      38,    35,    38,    38,   121,   109,   175,   155,   228,   216,
     180,   180,    22,   182,   193,     7,   185,    61,    63,    51,
     163,   185,   166,    -1,    -1,    -1,    -1,    -1,    -1,    -1,
      -1,    -1,    -1,    -1,   203,     5,     6,     7,     8,     9,
      10,    11,    12,    13,    14,    15,    16,    17,    18,    19,
      20,    21,    22
  };

  const unsigned char
  VerilogParser::yystos_[] =
  {
       0,    37,    42,    43,    44,   109,   115,   116,   117,    40,
       0,    44,   115,   110,    21,    22,    45,   113,   114,     3,
      31,   112,    35,    40,    45,   101,    23,    24,    25,    27,
      47,    48,    49,    74,   113,    38,   111,    25,    26,    47,
      37,   108,    26,    38,    45,    52,   102,   106,   107,   117,
      32,    35,    38,     5,     6,     7,    54,    53,    55,    67,
     103,   104,   105,   117,   106,    28,    50,    51,    32,   103,
       4,     8,     9,    10,    11,    12,    13,    14,    15,    16,
      17,    18,    19,    20,    54,    60,    66,    68,    69,    72,
      99,   101,   128,   129,   130,    49,    45,    33,    45,    61,
      62,    64,    65,    45,    56,    58,    59,    75,    51,    51,
     100,   131,   133,    29,    61,    63,    28,    50,    76,    31,
      32,    35,    31,    32,    58,    36,    45,    70,    71,    70,
      39,    98,    45,   118,   122,   127,   118,   124,   126,    49,
      76,    34,    35,    49,    23,    33,    45,    46,    74,    78,
      79,    64,    49,    57,    45,    35,    32,    37,    45,    73,
      89,    90,   123,    35,   132,   125,    35,   134,    30,    61,
      30,    77,    79,    76,    71,    36,    95,    96,    97,    32,
      35,    91,    37,   122,    32,    37,   124,    32,    76,    34,
      35,    45,    92,    35,    38,    90,    37,    62,   120,   120,
      79,    37,    95,    36,    84,    85,    86,    87,    88,    35,
      35,    79,    93,    94,    45,    83,    35,    79,    81,    82,
      38,    79,   119,   121,   119,    38,    37,    84,    35,    35,
      38,    38,    79,    80,    81,   119,    38
  };

  const unsigned char
  VerilogParser::yyr1_[] =
  {
       0,    41,    42,    43,    43,    44,    45,    45,    46,    46,
      46,    46,    47,    47,    48,    49,    49,    50,    51,    51,
      52,    53,    54,    54,    54,    55,    56,    57,    58,    59,
      59,    60,    61,    62,    62,    63,    63,    64,    65,    65,
      66,    67,    67,    67,    67,    67,    68,    69,    70,    70,
      71,    72,    72,    72,    73,    73,    74,    74,    74,    75,
      75,    76,    76,    76,    77,    77,    78,    79,    80,    80,
      81,    82,    82,    83,    84,    85,    85,    87,    86,    86,
      88,    88,    89,    91,    90,    92,    93,    94,    94,    95,
      96,    96,    97,    98,    98,   100,    99,   101,   102,   103,
     103,   104,   104,   105,   105,   106,   106,   107,   107,   108,
     108,   108,   110,   111,   109,   112,   112,   113,   114,   114,
     115,   116,   116,   117,   117,   118,   118,   119,   120,   121,
     121,   123,   122,   125,   124,   126,   126,   127,   127,   128,
     128,   128,   128,   128,   128,   129,   129,   131,   132,   130,
     133,   134,   130
  };

  const unsigned char
  VerilogParser::yyr2_[] =
  {
       0,     2,     1,     1,     2,     1,     1,     1,     1,     2,
       1,     1,     1,     1,     1,     1,     2,     5,     0,     1,
       4,     4,     1,     1,     1,     1,     1,     1,     3,     1,
       2,     3,     1,     2,     3,     2,     4,     3,     1,     3,
       3,     2,     2,     2,     2,     2,     1,     4,     1,     3,
       1,     1,     1,     1,     1,     3,     2,     3,     1,     1,
       3,     0,     3,     1,     1,     3,     3,     1,     0,     1,
       1,     1,     3,     1,     5,     1,     3,     0,     2,     1,
       0,     1,     1,     0,     5,     1,     1,     0,     1,     5,
       1,     3,     1,     0,     4,     0,     5,     1,     1,     2,
       1,     1,     2,     0,     1,     1,     1,     1,     3,     0,
       2,     3,     0,     0,     9,     0,     2,     2,     1,     3,
       5,     1,     2,     0,     1,     0,     1,     1,     1,     1,
       3,     0,     7,     0,     7,     1,     3,     1,     3,     1,
       1,     1,     1,     1,     1,     1,     1,     0,     0,     5,
       0,     0,     5
  };



  // YYTNAME[SYMBOL-NUM] -- String name of the symbol SYMBOL-NUM.
  // First, the terminals, then, starting at \a yyntokens_, nonterminals.
  const char*
  const VerilogParser::yytname_[] =
  {
  "\"end of file\"", "error", "$undefined", "MODULE_KW", "ENDMODULE_KW",
  "INOUT_KW", "INPUT_KW", "OUTPUT_KW", "SUPPLY0_KW", "SUPPLY1_KW",
  "WIRE_KW", "ASSIGN_KW", "DEFPARAM_KW", "AND_KW", "NAND_KW", "OR_KW",
  "NOR_KW", "XOR_KW", "XNOR_KW", "BUF_KW", "NOT_KW", "IDENTIFIER_TK",
  "ESCAPED_IDENTIFIER_TK", "STRING_TK", "CONSTVAL_TK", "BASE_TK",
  "BASED_CONSTVAL_TK", "SIGN_TK", "'['", "':'", "']'", "'='", "';'", "'{'",
  "'}'", "','", "'.'", "'('", "')'", "'#'", "'*'", "$accept",
  "source_text", "list_of_descriptions", "description", "identifier",
  "primary", "constant_primary", "unary_operator", "constant_expression",
  "range", "range.opt", "port_declaration", "internal_ports_declaration",
  "port_type_io", "non_port_module_item",
  "hierarchical_parameter_identifier", "constant_mintypmax_expression",
  "defparam_assignment", "list_of_defparam_assignments",
  "parameter_override", "hierarchical_net_identifier", "net_lvalue",
  "list_of_net_lvalues", "net_assignment", "list_of_net_assignments",
  "continuous_assign", "module_or_generate_item",
  "module_or_generate_item_declaration", "net_declaration",
  "list_of_identifiers", "net_identifier", "net_type",
  "list_of_module_instances", "number", "hierarchical_identifier",
  "constant_range_expression.opt", "list_of_expressions", "concatenation",
  "expression", "expression.opt", "ordered_port_connection",
  "list_of_ordered_port_connections", "port_identifier",
  "named_port_connection", "list_of_named_port_connections",
  "list_of_port_connections", "$@1", "list_of_port_connections.opt",
  "name_of_module_instance", "module_instance", "$@2",
  "parameter_identifier", "mintypmax_expression",
  "mintypmax_expression.opt", "named_parameter_assignment",
  "list_of_named_parameter_assignments", "list_of_parameter_assignments",
  "parameter_value_assignment", "module_instantiation", "$@3",
  "module_identifier", "port", "module_item", "list_of_module_items",
  "list_of_module_items.opt", "module_arg", "list_of_module_args",
  "list_of_module_args.opt", "module_declaration", "$@4", "$@5",
  "attr_spec_value", "attr_spec", "list_of_attr_spec",
  "attribute_instance", "list_of_attribute_instance",
  "list_of_attribute_instance.opt", "name_of_gate_instance.opt",
  "input_terminal", "output_terminal", "list_of_input_terminals",
  "n_input_gate_instance", "$@6", "n_output_gate_instance", "$@7",
  "list_of_n_output_gate_instances", "list_of_n_input_gate_instances",
  "n_input_gatetype", "n_output_gatetype", "gate_instantiation", "$@8",
  "$@9", "$@10", "$@11", YY_NULLPTR
  };

#if YYDEBUG
  const unsigned short int
  VerilogParser::yyrline_[] =
  {
       0,   198,   198,   200,   200,   202,   205,   210,   223,   226,
     228,   229,   233,   235,   238,   240,   243,   255,   266,   266,
     268,   272,   280,   281,   282,   285,   287,   289,   291,   296,
     296,   298,   300,   302,   305,   310,   313,   319,   324,   324,
     326,   329,   330,   331,   332,   333,   336,   338,   347,   350,
     356,   359,   360,   361,   365,   366,   370,   373,   376,   383,
     386,   392,   393,   401,   406,   409,   414,   416,   418,   418,
     420,   426,   427,   430,   432,   437,   437,   440,   440,   441,
     444,   444,   446,   448,   448,   453,   455,   457,   457,   459,
     465,   466,   469,   471,   471,   474,   474,   482,   484,   489,
     489,   491,   491,   493,   493,   497,   501,   503,   503,   505,
     505,   505,   507,   508,   507,   518,   521,   525,   530,   530,
     533,   535,   535,   537,   537,   539,   539,   541,   546,   553,
     553,   555,   555,   561,   561,   569,   569,   572,   572,   575,
     576,   577,   578,   579,   580,   583,   584,   588,   591,   588,
     596,   599,   596
  };

  // Print the state stack on the debug stream.
  void
  VerilogParser::yystack_print_ ()
  {
    *yycdebug_ << "Stack now";
    for (stack_type::const_iterator
           i = yystack_.begin (),
           i_end = yystack_.end ();
         i != i_end; ++i)
      *yycdebug_ << ' ' << i->state;
    *yycdebug_ << std::endl;
  }

  // Report on the debug stream that the rule \a yyrule is going to be reduced.
  void
  VerilogParser::yy_reduce_print_ (int yyrule)
  {
    unsigned int yylno = yyrline_[yyrule];
    int yynrhs = yyr2_[yyrule];
    // Print the symbols being reduced, and their result.
    *yycdebug_ << "Reducing stack by rule " << yyrule - 1
               << " (line " << yylno << "):" << std::endl;
    // The symbols being reduced.
    for (int yyi = 0; yyi < yynrhs; yyi++)
      YY_SYMBOL_PRINT ("   $" << yyi + 1 << " =",
                       yystack_[(yynrhs) - (yyi + 1)]);
  }
#endif // YYDEBUG

  // Symbol number corresponding to token number t.
  inline
  VerilogParser::token_number_type
  VerilogParser::yytranslate_ (int t)
  {
    static
    const token_number_type
    translate_table[] =
    {
     0,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,    39,     2,     2,     2,     2,
      37,    38,    40,     2,    35,     2,    36,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,    29,    32,
       2,    31,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,    28,     2,    30,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,    33,     2,    34,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     2,     2,     2,     2,
       2,     2,     2,     2,     2,     2,     1,     2,     3,     4,
       5,     6,     7,     8,     9,    10,    11,    12,    13,    14,
      15,    16,    17,    18,    19,    20,    21,    22,    23,    24,
      25,    26,    27
    };
    const unsigned int user_token_number_max_ = 282;
    const token_number_type undef_token_ = 2;

    if (static_cast<int>(t) <= yyeof_)
      return yyeof_;
    else if (static_cast<unsigned int> (t) <= user_token_number_max_)
      return translate_table[t];
    else
      return undef_token_;
  }

#line 9 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:1167
} } // naja::verilog
#line 2906 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/main/build/naja-verilog-build/src/VerilogParser.cpp" // lalr1.cc:1167
#line 605 "/afs/ece.cmu.edu/usr/kx2/Public/re_registers/naja-verilog/src/VerilogParser.yy" // lalr1.cc:1168


void naja::verilog::VerilogParser::error(
  const location_type& l,
  const std::string& err_message ) {
  std::ostringstream reason;
  reason << "Parser error: " << err_message  << '\n'
            << "  begin at line " << l.begin.line <<  " col " << l.begin.column  << '\n' 
            << "  end   at line " << l.end.line <<  " col " << l.end.column << "\n";
  throw VerilogException(reason.str());
}
