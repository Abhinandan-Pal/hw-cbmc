/*******************************************************************\

Module: Verilog Lowering

Author: Daniel Kroening, kroening@kroening.com

\*******************************************************************/

#ifndef CPROVER_VERILOG_LOWERING_H
#define CPROVER_VERILOG_LOWERING_H

#include <util/expr.h>

#include <unordered_map>
#include <utility>

class symbol_table_baset;
class typecast_exprt;

exprt verilog_lowering(exprt);
typet verilog_lowering(typet);

/// Lowers expressions as verilog_lowering does, with one cache for all the
/// expressions it is given. A subterm that several of these expressions
/// share is lowered once, and stays shared among their lowered forms.
class verilog_loweringt
{
public:
  exprt operator()(exprt);

  /// The lowered form of each expression lowered so far, keyed by the
  /// address of its node. Each entry holds a copy of the expression, which
  /// keeps the node alive, so that its address is not reused for another
  /// expression.
  using cachet = std::unordered_map<const void *, std::pair<exprt, exprt>>;

private:
  cachet cache;
};

exprt verilog_lowering_cast(typecast_exprt);

/// The type checker gives the symbols in the symbol table their Verilog
/// types, e.g. a four-valued vector type for a variable declared as
/// reg [7:0], or verilog_real for a variable declared as real. The
/// back-ends read the types of symbols from the symbol table, and need the
/// lowered types, see verilog_lowering(typet). This lowers the types of
/// the variables and nets, and of the ports of the modules, once the
/// transition relation has been built.
void verilog_lower_symbol_types(symbol_table_baset &);

/// Convert an aggregate-typed (struct/union/packed-array) expression to
/// its packed bit-vector representation, following the SystemVerilog
/// packed layout (1800-2017 7.2.1: the first struct member and, for
/// packed arrays, the most significant index occupy the most-significant
/// bits). Non-aggregate expressions are returned unchanged.
exprt to_bitvector(const exprt &);

#endif
