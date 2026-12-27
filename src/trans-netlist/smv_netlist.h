/*******************************************************************\

Module: SMV Netlists

Author: Daniel Kroening, dkr@amazon.com

\*******************************************************************/

#ifndef CPROVER_TRANS_NETLIST_SMV_NETLIST_H
#define CPROVER_TRANS_NETLIST_SMV_NETLIST_H

#include <util/irep.h>

#include "netlist.h"

#include <map>
#include <string>

std::string id2smv(const irep_idt &);

enum class smv_property_kindt
{
  ASSERTION,
  ASSUMPTION,
  COVER
};

/// Writes the netlist as an SMV model. The assumptions are written as
/// comments, and are the antecedent of every LTLSPEC. Properties not in
/// the map are assertions.
void smv_netlist(
  const netlistt &,
  const namespacet &,
  const std::map<irep_idt, smv_property_kindt> &property_kinds,
  std::ostream &);

#endif // CPROVER_TRANS_NETLIST_SMV_NETLIST_H
