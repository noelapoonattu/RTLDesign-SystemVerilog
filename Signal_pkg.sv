package Signal_pkg;

  typedef struct {  
	string Light;
  } SignalLight;

   localparam SignalLight SignalLights[3] = '{ '{"Red"}, '{"Yellow"}, '{"Green"}};
  //localparam string SignalLights[3] = '{ "Red", "Yellow", "Green" };


endpackage
