#ifndef KMEANS_HEADER
#define KMEANS_HEADER

#include "global.h"
#include "cronometer.h"
//#include "iomanip.h"

// class definiton
class Kmeans {

 private:

  INT         dim;
  INT         numIter;
  REAL_MATRIX point;
  REAL_MATRIX tmpPoint;
  REAL_MATRIX center;
  REAL_MATRIX tmpCenter;
  REAL_MATRIX distance;	
  INT         numExamples;
  CHAR	    inFile[_MAX_PATH];
  CHAR	    outFile[_MAX_PATH];             
  CHAR        detailFile[_MAX_PATH];
  INT	    verbLevel;
  INT	    numClusters;
  INT         stop;
  INT         calcDim;
  INT         init;
  INT         value;
  INT_VECTOR  target;
  INT_VECTOR  membership;
  INT_VECTOR  centerChanged;	
  INT_VECTOR  numPointsInCluster;
  INT_VECTOR  offsetMembership;
  INT_VECTOR  swapIter;
  INT_VECTOR  calcDistIter;
  INT_VECTOR  chosenDim;
  INT_VECTOR  chosenValues;
  REAL_VECTOR timeIter;
	INT         dimReduced;

 public:

  Kmeans(){};
  ~Kmeans(){};
  INT 				findClusters();
  INT 				loadParams(INT argn, CHAR** argv);
  INT				printSummary();
  INT 				saveResult();
  INT 				saveResult2();
  INT                             saveDetail();

 private:
  VOID				printHelp(CHAR* argv);
  INT				checkLineArg(INT argn, CHAR** argv);
  INT				loadData();
  VOID	   		        printMsg(CHAR* str,INT level);
  INT				initCenters();
	INT       initCentersRandom();
  INT				isSameVector(REAL_VECTOR v1, REAL_VECTOR v2);
  REAL_NUMBER	                calcDist(REAL_VECTOR& v1, REAL_VECTOR& v2);
  REAL_NUMBER	                calcPartialDist(REAL_VECTOR& v1, REAL_VECTOR& v2);
  Cronometer                      crono;
  Cronometer                      crono2;

};


// These classes are used only to sort an initial center set.
// The ideia is:
// 1) generate n numbers using rand function 
// 2) sort them with heapsort
// 3) Use the number indexes (which range from 0 to n) to 
//    choose the initial centers.

typedef struct {
	float value;
	int	index;
} heapItem;


class heap {
	int size;
	int count;
	heapItem* itens;

public:

	void add(float val, int idx);
	int remove(int idx);
	heap(int sz);
	~heap();

private:
	void rebuild(int idx);
};


/* Priority Queues using heap. References:
		http://www.developersdomain.com/vb/articles/heap.htm
		http://www.cs.mcgill.ca/~cs251/OldCourses/1997/topic15/
		http://ciips.ee.uwa.edu.au/~morris/Year2/PLDS210/ds_ToC.html
		http://www.leekillough.com/heaps/

		An Empirical Comparison of Priority Queue Algorithms
		http://citeseer.nj.nec.com/149445.html
		@misc{ mar-empirical,
			author = "Mauricio Marín",
			title = "An Empirical Comparison of Priority Queue Algorithms",
			url = "citeseer.nj.nec.com/149445.html" 
		}

             insert     delete     total
Sorted list  O(n)        O(1)      O(n)
Heap         O(log n)    O(log n)  O(log n)



Heap sort: O(n log n)
Buble sort: O(n^2)

*/

#endif /* KMEANS_HEADER */


