//## begin module%3C6E5D0F02C2.cm preserve=no
//	  %X% %Q% %Z% %W%
//## end module%3C6E5D0F02C2.cm

//## begin module%3C6E5D0F02C2.cp preserve=no
//	+----------------------------------------------+
//	| SVMBR - A program for training SVMs          |
//	+----------------------------------------------+
//	| * Creator, modeling, coding:                 |
//	|    Marcelo Barros de Almeida                 |
//	|    barros@smar.com.br                        |
//	|    http://litc.cpdee.ufmg.br/~barros/        |
//	| * Coding, improvements, bug fixes:           |
//	|    Bernardo Penna                            |
//	|    bprc@brfree.com.br                        |
//	+----------------------------------------------+
//
//	 Copyright(c) 2002 by Marcelo Barros de Almeida
//	                            All rights reserved
//
//	-[CVS]------------------------------------------
//	$Author$
//	$Date$
//	$Source$
//	$Name$
//	$Revision$
//	------------------------------------------------
//## end module%3C6E5D0F02C2.cp

//## Module: pqueue%3C6E5D0F02C2; Package specification
//## Subsystem: <Top Level>
//## Source file: D:\textotese\svmbr\src\pqueue.h

#ifndef pqueue_h
#define pqueue_h 1

//## begin module%3C6E5D0F02C2.additionalIncludes preserve=no
//## end module%3C6E5D0F02C2.additionalIncludes

//## begin module%3C6E5D0F02C2.includes preserve=yes
//## end module%3C6E5D0F02C2.includes

// global
#include "global.h"
//## begin module%3C6E5D0F02C2.declarations preserve=no
//## end module%3C6E5D0F02C2.declarations

//## begin module%3C6E5D0F02C2.additionalDeclarations preserve=yes

typedef struct {
	REAL  value;
	INT   index;
} heapItem;

//## end module%3C6E5D0F02C2.additionalDeclarations


//## begin PQueue%3C694DA502CF.preface preserve=yes
//## end PQueue%3C694DA502CF.preface

//## Class: PQueue%3C694DA502CF
//	/* Priority Queues using heap.
//
//		References:
//
//			http://www.developersdomain.com/vb/articles/heap.htm
//			http://www.cs.mcgill.ca/~cs251/OldCourses/1997/topic15/
//			http://ciips.ee.uwa.edu.au/~morris/Year2/PLDS210/ds_To
//	C.html
//			http://www.leekillough.com/heaps/
//
//			An Empirical Comparison of Priority Queue Algorithms
//			http://citeseer.nj.nec.com/149445.html
//			@misc{ mar-empirical,
//				author = "Mauricio Marín",
//				title = "An Empirical Comparison of Priority Queue
//	Algorithms",
//				url = "citeseer.nj.nec.com/149445.html"
//			}
//
//	             insert     delete     total
//	Sorted list  O(n)        O(1)      O(n)
//	Heap         O(log n)    O(log n)  O(log n)
//
//
//
//	Heap sort : O(n log n)
//	Buble sort: O(n^2)
//
//	*/
//## Category: Utility package%3D7B4A100170
//## Subsystem: <Top Level>
//## Persistence: Transient
//## Cardinality/Multiplicity: n

class PQueue 
{
  //## begin PQueue%3C694DA502CF.initialDeclarations preserve=yes
  //## end PQueue%3C694DA502CF.initialDeclarations

  public:
    //## Constructors (specified)
      //## Operation: PQueue%1013865831
      PQueue (INT sz);

    //## Destructor (specified)
      //## Operation: ~PQueue%1013865832
      ~PQueue ();


    //## Other Operations (specified)
      //## Operation: getnumElements%1013865833
      INT getnumElements () const;

      //## Operation: add%1013865834
      VOID add (REAL val, INT idx);

      //## Operation: remove%1013865835
      INT remove (INT idx);

    // Additional Public Declarations
      //## begin PQueue%3C694DA502CF.public preserve=yes
      //## end PQueue%3C694DA502CF.public

  protected:

    //## Other Operations (specified)
      //## Operation: rebuild%1013865836
      VOID rebuild (INT idx);

    // Additional Protected Declarations
      //## begin PQueue%3C694DA502CF.protected preserve=yes
      //## end PQueue%3C694DA502CF.protected

  private:
    // Additional Private Declarations
      //## begin PQueue%3C694DA502CF.private preserve=yes
      //## end PQueue%3C694DA502CF.private

  private: //## implementation
    // Data Members for Class Attributes

      //## Attribute: size%3C6E5BD401A6
      //## begin PQueue::size%3C6E5BD401A6.attr preserve=no  private: INT {U} 
      INT size;
      //## end PQueue::size%3C6E5BD401A6.attr

      //## Attribute: count%3C6E5BD90208
      //## begin PQueue::count%3C6E5BD90208.attr preserve=no  private: INT {U} 
      INT count;
      //## end PQueue::count%3C6E5BD90208.attr

      //## Attribute: itens%3C6E5BDF0238
      //## begin PQueue::itens%3C6E5BDF0238.attr preserve=no  private: heapItem * {U} 
      heapItem *itens;
      //## end PQueue::itens%3C6E5BDF0238.attr

    // Additional Implementation Declarations
      //## begin PQueue%3C694DA502CF.implementation preserve=yes
      //## end PQueue%3C694DA502CF.implementation

};

//## begin PQueue%3C694DA502CF.postscript preserve=yes
//## end PQueue%3C694DA502CF.postscript

// Class PQueue 


//## Other Operations (inline)
inline INT PQueue::getnumElements () const
{
  //## begin PQueue::getnumElements%1013865833.body preserve=yes
	return count;
  //## end PQueue::getnumElements%1013865833.body
}

//## begin module%3C6E5D0F02C2.epilog preserve=yes
//## end module%3C6E5D0F02C2.epilog


#endif
