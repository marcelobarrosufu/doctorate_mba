#ifndef CRONOMETER_HEADER
#define CRONOMETER_HEADER

#include "global.h"

class Cronometer {

public:
					Cronometer(){};
	VOID		startCronometer();
	VOID		finishCronometer();
	DOUBLE	getElapsedTime();
				  ~Cronometer(){};
	UINT 		getTime();

private:
	UINT 		startTime;
	UINT		finishTime;

};

#endif /* CRONOMETER_HEADER */
