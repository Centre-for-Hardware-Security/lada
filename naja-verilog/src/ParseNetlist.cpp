#include <iostream>
#include <string>

#include "VerilogConstructor.h"
#include "NetlistGraphTypes.h"
#include "ParseNetlist.h"

namespace nv = naja::verilog;

using namespace std;

namespace re_registers {
  
  // Modification of NajaVerilogSnippet
  // Add nets and gates to the graph as the parser calls these methods   
  void ParseNetlist::startInstantiation(const nv::Identifier& model) {
    instanceType = model.getString();
    instanceGenericType = classifyASAP7Cell(instanceType);
    if (instanceGenericType == GenericGateType::UNKNOWN) {
      std::cout << instanceType << std::endl;
    }
    connectedNets.clear();
    connectedPorts.clear(); 
  }

  // Store gate name (to add it later to the circuit graph)
  void ParseNetlist::addInstance(const nv::Identifier& instance) {
    instanceName = instance.getString();
    // std::cout << instanceName << std::endl;
  }  

  // Store net and port names (to add them later to the circuit graph)
  void ParseNetlist::addInstanceConnection(const nv::Identifier& port, const nv::Expression& expression) {
    connectedNets.push_back(expression.getString());
    connectedPorts.push_back(port.getString());
    // std::cout << "  " << port.getString() << " -> " << expression.getString() << std::endl;
  }

  // Now that we have all the net and gate information, add the gate to its corresponding hash map, and add the net connected gate info 
  void ParseNetlist::endInstantiation() {
    currentNode = GateNode(instanceType, instanceName, instanceGenericType);
    circuitGraph.gates[instanceNum] = currentNode;
    circuitGraph.gates[instanceNum].numID = instanceNum;

    // // If the AOIG preprocessing flag is set, convert the gate to AOIG format and connect the nets accordingly to the multitude of resulting gates
    // if (doAOIG) {
    //   convertToAOIGFormat();
    // }
    // // Otherwise, add the net connections normally
    // else {
    //   
    // }
    addNetPortConnections(&circuitGraph.gates[instanceNum], &circuitGraph.gates[instanceNum]);
    instanceNum++;
  }

  // Return the circuit graph, specifically, the pointer for memory efficiency (?)
  NetlistGraph* ParseNetlist::getNetlistGraph() {
    return &circuitGraph;
  } 

  // Form edge between two gates by adding references to each other in their internal edge lists
  void ParseNetlist::connectTwoGates(GateNode& fromGate, GateNode& toGate) {
    // Give the ports a nonsensical name like "Z" to indicate these are internal AOIG-derived ports, not actual gate ports or nets 
    fromGate.outGates.push_back(std::make_tuple("Z", &toGate)); 
    toGate.inGates.push_back(std::make_tuple("Z", &fromGate));
  }

  // Define net objects by adding the gates in which the nets are connected as an input or output
  // It's guaranteed that the number of nets is the same as the number of ports
  void ParseNetlist::addNetPortConnections(const GateNode* inputBoundaryGate, const GateNode* outputBoundaryGate) {
    for (int i = 0; i < connectedPorts.size(); i++) {
      if (circuitGraph.nets[connectedNets[i]].name.empty()) {
        circuitGraph.nets[connectedNets[i]].name = connectedNets[i];
        circuitGraph.nets[connectedNets[i]].numID = netNum;
        circuitGraph.nets[connectedNets[i]].genericType = GenericGateType::NET;
        netNum++;
      }
      if (outputPorts.count(connectedPorts[i])) {
        circuitGraph.nets[connectedNets[i]].outGates.push_back(std::make_tuple(connectedPorts[i], outputBoundaryGate));
      }
      else {
        circuitGraph.nets[connectedNets[i]].inGates.push_back(std::make_tuple(connectedPorts[i], inputBoundaryGate));
      }
    }
  }

  // Static methods for string comparison
  static char up(char c) {
    return static_cast<char>(std::toupper(static_cast<unsigned char>(c)));
  }

  static bool starts3(std::string_view s, char a, char b, char c) {
    return up(s[0])==a && up(s[1])==b && up(s[2])==c;
  }

  static bool starts4(std::string_view s, char a, char b, char c, char d) {
    return up(s[0])==a && up(s[1])==b && up(s[2])==c && up(s[3])==d;
  }

  static bool starts5(std::string_view s, char a, char b, char c, char d, char e) {
    return up(s[0])==a && up(s[1])==b && up(s[2])==c && up(s[3])==d && up(s[4])==e;
  }

  GenericGateType ParseNetlist::classifyASAP7Cell(std::string_view s) {
    if (s.empty()) return GenericGateType::UNKNOWN;
    switch (up(s[0])) {
        // INV
      case 'I':
        if (starts3(s, 'I','N','V')) return GenericGateType::INV;
        return GenericGateType::UNKNOWN;
      // BUF
      case 'B':
        if (starts3(s, 'B','U','F')) return GenericGateType::BUF;
        return GenericGateType::UNKNOWN;
      // HA, HB
      case 'H':  
        if (s.size() >= 2 && up(s[0])=='H' && up(s[1])=='A') return GenericGateType::HA;
        // HB* in ASAP7 behaves like a buffer family; classify as BUF
        if (s.size() >= 2 && up(s[0])=='H' && up(s[1])=='B') return GenericGateType::BUF;
        return GenericGateType::UNKNOWN;
      // FAx
      case 'F':  
        if (s.size() >= 2 && up(s[0])=='F' && up(s[1])=='A') return GenericGateType::FA;
        return GenericGateType::UNKNOWN;
      // MAJ, MAJI
      case 'M':  
        if (starts3(s, 'M','A','J')) return GenericGateType::MAJ;
        return GenericGateType::UNKNOWN;
      // XOR, XNOR
      case 'X':  
        if (starts4(s, 'X','N','O','R')) return GenericGateType::XNOR;
        if (starts3(s, 'X','O','R'))     return GenericGateType::XOR;
        return GenericGateType::UNKNOWN;
      // NAND, NOR
      case 'N':  
        if (starts4(s, 'N','A','N','D')) return GenericGateType::NAND;
        if (starts3(s, 'N','O','R'))     return GenericGateType::NOR;
        return GenericGateType::UNKNOWN;
      // AND, AOI, AO, A2O
      case 'A': {
        if (starts3(s, 'A','N','D')) return GenericGateType::AND;
        if (starts3(s, 'A','O','I')) return GenericGateType::AOI;
        if (s.size() >= 2 && up(s[0])=='A' && up(s[1])=='O') return GenericGateType::AO;
        // ASAP7 also has A2O1A1I* / A2O1A1O1I* (complex AND/OR with inversion)
        // Treat these as AOI-family (complex gate with inverted output).
        if (starts3(s, 'A','2','O')) return GenericGateType::AOI;
        return GenericGateType::UNKNOWN;
      }
      // OR, OAI, OA, O2A
      case 'O': {
        if (s.size() >= 2 && up(s[0])=='O' && up(s[1])=='R') return GenericGateType::OR;
        if (starts3(s, 'O','A','I')) return GenericGateType::OAI;
        if (s.size() >= 2 && up(s[0])=='O' && up(s[1])=='A') return GenericGateType::OA;
        // O2A1O1I* (complex OR/AND with inversion) -> OAI-family
        if (starts3(s, 'O','2','A')) return GenericGateType::OAI;
        return GenericGateType::UNKNOWN;
      }
      // DFF (DFFASRHQN, DFFHQN), DHL, DLL
      case 'D': {
        if (starts3(s, 'D','F','F')) return GenericGateType::DFF;
        if (starts3(s, 'D','H','L')) return GenericGateType::LATCH;
        if (starts3(s, 'D','L','L')) return GenericGateType::LATCH;
        return GenericGateType::UNKNOWN;
      }
      // SDFH are scan DFFs 
      case 'S': {        
        if (starts4(s, 'S','D','F','H')) return GenericGateType::SDFF;
        return GenericGateType::UNKNOWN;
      }
      // CKINVDC (clock inverter variants)
      case 'C': {
        if (starts5(s, 'C','K','I','N','V')) return GenericGateType::CLKINV;
        return GenericGateType::UNKNOWN;
      }
      // TBUF, TIEHI, TIELO
      case 'T': {
        if (starts4(s, 'T','B','U','F')) return GenericGateType::TBUF;
        if (starts5(s, 'T','I','E','H','I')) return GenericGateType::TIEHI;
        if (starts5(s, 'T','I','E','L','O')) return GenericGateType::TIELO;
        return GenericGateType::UNKNOWN;
      }
      default:
        return GenericGateType::UNKNOWN;
    }
  }
}

// for (int i = 0; i < connectedPorts.size(); i++) {
//   if (outputPorts.count(connectedPorts[i])) {
//     circuitGraph.nets[connectedNets[i]].outGates.push_back(std::make_tuple(connectedPorts[i], instanceName));
//   }
//   else {
//     circuitGraph.nets[connectedNets[i]].inGates.push_back(std::make_tuple(connectedPorts[i], instanceName));
//   }
//   if (circuitGraph.nets[connectedNets[i]].name.empty()) {
//     circuitGraph.nets[connectedNets[i]].name = connectedNets[i];
//   }
// }

/* 
  // Convert selected gate to AIG representation and label the wires that are on original I/O boundaries of this gate 
  void ParseNetlist::convertToAOIGFormat() {
    switch (currentNode.genericType) {
      // No conversion is needed for AND/OR/INV gates themselves
      case GenericGateType::INV:
        addNetPortConnections(instanceName, instanceName);
        break;
      case GenericGateType::AND:
        addNetPortConnections(instanceName, instanceName);
        break;
      case GenericGateType::OR:
        addNetPortConnections(instanceName, instanceName);
        break;
      // 
      case GenericGateType::BUF:
        break;
      // For this case, we can get away with just converting the NAND gate that already exists into an AND gate (to save
      // on memory) and then add an inverter after it
      // Comments here will serve as an illustrative example of the AOIG conversion process (for simple inverted gates)
      case GenericGateType::NAND:
        // Add the AOIG gates to the circuit graph 
        circuitGraph.gates[std::to_string(instanceNameCounter)] = GateNode("", GenericGateType::INV);
        circuitGraph.gates[instanceName].genericType = GenericGateType::AND;

        // Link the gates of the AOIG representation, specifically, add the pointers to each other's edge lists 
        connectTwoGates(circuitGraph.gates[instanceName], circuitGraph.gates[std::to_string(instanceNameCounter)]);

        // Label the nets connected to the original gate as connected to the input and output boundary gates of the AOIG representation
        // Since this method loops over all recognized ports/nets, this will actually handle cases where there are NAND gates with 
        // more than 2 inputs. As long as we tie the output net to the inverter, the rest of the nets can all be connected to the AND gate.
        addNetPortConnections(instanceName, std::to_string(instanceNameCounter));
        instanceNameCounter++;            
        break;
      // Similarly, for NOR, turn the existing gate into an OR gate and add an inverter after it
      case GenericGateType::NOR:
        circuitGraph.gates[std::to_string(instanceNameCounter)] = GateNode("", GenericGateType::INV);
        circuitGraph.gates[instanceName].genericType = GenericGateType::OR;
        connectTwoGates(circuitGraph.gates[instanceName], circuitGraph.gates[std::to_string(instanceNameCounter)]);
        addNetPortConnections(instanceName, std::to_string(instanceNameCounter));
        instanceNameCounter++;          
        break;
      // Luckily, XOR has no variants with more than 2 inputs  
      case GenericGateType::XOR:
        // XOR = a'b + b'a
        // That makes 2 AND gates, 2 inverters, and 1 OR gate
        circuitGraph.gates[std::to_string(instanceNameCounter)] = GateNode("", GenericGateType::INV);
        circuitGraph.gates[std::to_string(instanceNameCounter+1)] = GateNode("", GenericGateType::INV);
        circuitGraph.gates[std::to_string(instanceNameCounter+2)] = GateNode("", GenericGateType::AND);
        circuitGraph.gates[instanceName].genericType = GenericGateType::AND;
        circuitGraph.gates[std::to_string(instanceNameCounter+3)] = GateNode("", GenericGateType::OR);
        
        // Connect an INV to the input of the AND gates
        connectTwoGates(circuitGraph.gates[std::to_string(instanceNameCounter)], circuitGraph.gates[std::to_string(instanceNameCounter+2)]);
        connectTwoGates(circuitGraph.gates[std::to_string(instanceNameCounter+1)], circuitGraph.gates[instanceName]);
        // Connect the two AND gates to the OR gate
        connectTwoGates(circuitGraph.gates[std::to_string(instanceNameCounter+2)], circuitGraph.gates[std::to_string(instanceNameCounter+3)]);
        connectTwoGates(circuitGraph.gates[instanceName], circuitGraph.gates[std::to_string(instanceNameCounter+3)]);
    
        // Is it advisable to just route all of the input connections to one of the gates? It makes the algorithm less 
        // complicated but it also makes the circuit representation less accurate and essentially separates the rest of the
        // AOIG gates from the circuit graph. 
        
        // Well this is my reasoning for not connecting every input of every gate to every input net. Think about how
        // the DFS will proceed. If you go straight down a path, eventually it will "leave" the AOIG gates, go to
        // the gates connected to the actual input nets, and explore them. These gates will be marked as "visited."
        // Therefore, it's redundant for the other AOIG gates to be connected to those AOIG gates, right? You might 
        // as well include the inverters for structural matching, but otherwise these gates wouldn't be able to 
        // the input net gates because they've already been visited. So just connect one of our gates here to the 
        // nets. 
        addNetPortConnections(instanceName, std::to_string(instanceNameCounter+3));

        instanceNameCounter += 4;
        break;
      case GenericGateType::XNOR:
        // XNOR = ab + a'b'
        circuitGraph.gates[std::to_string(instanceNameCounter)] = GateNode("", GenericGateType::INV);
        circuitGraph.gates[std::to_string(instanceNameCounter+1)] = GateNode("", GenericGateType::INV);
        circuitGraph.gates[std::to_string(instanceNameCounter+2)] = GateNode("", GenericGateType::AND);
        circuitGraph.gates[instanceName].genericType = GenericGateType::AND;
        circuitGraph.gates[std::to_string(instanceNameCounter+3)] = GateNode("", GenericGateType::OR);

        // Connect the INV pair to the inputs of the generated AND gate 
        connectTwoGates(circuitGraph.gates[std::to_string(instanceNameCounter)], circuitGraph.gates[std::to_string(instanceNameCounter+2)]);
        connectTwoGates(circuitGraph.gates[std::to_string(instanceNameCounter+1)], circuitGraph.gates[std::to_string(instanceNameCounter+2)]);
        // Connect the two AND gates to the OR gate 
        connectTwoGates(circuitGraph.gates[std::to_string(instanceNameCounter+2)], circuitGraph.gates[std::to_string(instanceNameCounter+3)]);
        connectTwoGates(circuitGraph.gates[instanceName], circuitGraph.gates[std::to_string(instanceNameCounter+3)]);

        addNetPortConnections(instanceName, std::to_string(instanceNameCounter+3));
        instanceNameCounter += 4;
        break;
      case GenericGateType::FA:
        // a ^ b ^ cin
        // cout is not included in the ASAP7 implementations? 
        // (a'b + ab') ^ cin = (a'b + ab') cin' + ((a+b')(a'+b)) cin 
        // = cin'a'b + cin'ab' + (0 + ab + b'a' + 0) cin = cin'a'b + cin'ab' + cinab + cina'b'
        // = a' b cin' + a b' cin' + a b cin + a' b' cin

        // 4 AND3 gates, of which 3 will have 2 inverted inputs (6 inverters)
        // We could simplify by just making 3 inverters and connecting them as needed to the AND gates,
        // which the comment in XOR advised against...Eh. 
        circuitGraph.gates[std::to_string(instanceNameCounter)] = GateNode("", GenericGateType::INV);   // a
        circuitGraph.gates[std::to_string(instanceNameCounter+1)] = GateNode("", GenericGateType::INV); // b
        circuitGraph.gates[std::to_string(instanceNameCounter+2)] = GateNode("", GenericGateType::INV); // cin
        circuitGraph.gates[std::to_string(instanceNameCounter+3)] = GateNode("", GenericGateType::AND);
        circuitGraph.gates[std::to_string(instanceNameCounter+4)] = GateNode("", GenericGateType::AND);
        circuitGraph.gates[std::to_string(instanceNameCounter+5)] = GateNode("", GenericGateType::AND);
        circuitGraph.gates[instanceName].genericType = GenericGateType::AND;  
        
        // a'bcin'
        connectTwoGates(circuitGraph.gates[std::to_string(instanceNameCounter)], circuitGraph.gates[std::to_string(instanceNameCounter+3)]);
        connectTwoGates(circuitGraph.gates[std::to_string(instanceNameCounter+2)], circuitGraph.gates[std::to_string(instanceNameCounter+3)]);

        // ab'cin'
        connectTwoGates(circuitGraph.gates[std::to_string(instanceNameCounter+1)], circuitGraph.gates[std::to_string(instanceNameCounter+4)]);
        connectTwoGates(circuitGraph.gates[std::to_string(instanceNameCounter+2)], circuitGraph.gates[std::to_string(instanceNameCounter+4)]);

        // a'b'cin
        connectTwoGates(circuitGraph.gates[std::to_string(instanceNameCounter)], circuitGraph.gates[std::to_string(instanceNameCounter+5)]);
        connectTwoGates(circuitGraph.gates[std::to_string(instanceNameCounter+1)], circuitGraph.gates[std::to_string(instanceNameCounter+5)]);

        // 4-input OR gate to tie everyone together 
        circuitGraph.gates[std::to_string(instanceNameCounter+6)] = GateNode("", GenericGateType::OR);
        connectTwoGates(circuitGraph.gates[instanceName], circuitGraph.gates[std::to_string(instanceNameCounter+6)]);
        connectTwoGates(circuitGraph.gates[std::to_string(instanceNameCounter+3)], circuitGraph.gates[std::to_string(instanceNameCounter+6)]);
        connectTwoGates(circuitGraph.gates[std::to_string(instanceNameCounter+4)], circuitGraph.gates[std::to_string(instanceNameCounter+6)]);
        connectTwoGates(circuitGraph.gates[std::to_string(instanceNameCounter+5)], circuitGraph.gates[std::to_string(instanceNameCounter+6)]);

        instanceNameCounter += 7;        
        break;
      case GenericGateType::HA:
        // sum = a ^ b
        // We can just reuse the XOR gate code
        // XOR = a'b + b'a
        // That makes 2 AND gates, 2 inverters, and 1 OR gate
        circuitGraph.gates[std::to_string(instanceNameCounter)] = GateNode("", GenericGateType::INV);
        circuitGraph.gates[std::to_string(instanceNameCounter+1)] = GateNode("", GenericGateType::INV);
        circuitGraph.gates[std::to_string(instanceNameCounter+2)] = GateNode("", GenericGateType::AND);
        circuitGraph.gates[instanceName].genericType = GenericGateType::AND;
        circuitGraph.gates[std::to_string(instanceNameCounter+3)] = GateNode("", GenericGateType::OR);
        
        // Connect an INV to the input of the AND gates
        connectTwoGates(circuitGraph.gates[std::to_string(instanceNameCounter)], circuitGraph.gates[std::to_string(instanceNameCounter+2)]);
        connectTwoGates(circuitGraph.gates[std::to_string(instanceNameCounter+1)], circuitGraph.gates[instanceName]);
        // Connect the two AND gates to the OR gate
        connectTwoGates(circuitGraph.gates[std::to_string(instanceNameCounter+2)], circuitGraph.gates[std::to_string(instanceNameCounter+3)]);
        connectTwoGates(circuitGraph.gates[instanceName], circuitGraph.gates[std::to_string(instanceNameCounter+3)]);
    
        // Is it advisable to just route all of the input connections to one of the gates? It makes the algorithm less 
        // complicated but it also makes the circuit representation less accurate and essentially separates the rest of the
        // AOIG gates from the circuit graph. Something to chew on.
        addNetPortConnections(instanceName, std::to_string(instanceNameCounter+3));

        instanceNameCounter += 4;
        break;

      default:
        break;
    }
  } */