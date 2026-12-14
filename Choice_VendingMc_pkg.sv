package Choice_VendingMc_pkg;


typedef enum logic [1:0] {
    Idle,
    Juice ,
    Icecream  ,
    Tea 
  } Choice;

typedef enum logic [1:0] {
    IdleState,
    Dispense,
    Reject
  } State;

typedef struct { 
	int Coins;
	Choice ch;	
}	VendingMc;

localparam VendingMc VMC[4] = '{
	'{Coins: 0, ch: Idle},
	'{Coins: 15, ch: Juice}, 
	'{Coins: 10, ch: Icecream}, 
	'{Coins: 5, ch: Tea}};

endpackage
