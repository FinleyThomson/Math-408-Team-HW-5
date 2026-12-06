import pandas as pd
from amplpy import AMPL

ampl = AMPL()
ampl.read("skatepark_TSP.mod")

distances = pd.read_csv("Pairwise Distances.csv", index_col = 0)

ampl.set["V"] = distances.index.to_list()
ampl.set["S"] = ["Bonsor", "Queensborough", "Queen's Park"]
ampl.set["T"] = ["Mahon", "Kirkstone", "Parkgate"]
ampl.set["U"] = ["Town Centre", "Railside", "Victoria"]
ampl.set["P"] = ["Pomo Rotary", "Railside", "Victoria", "Town Centre"]

ampl.param["d"] = distances.stack().to_dict()

ampl.export_data("team_hw5_skate.dat")

ampl.option["solver"] = "cplex"
ampl.solve()

totaldist = ampl.get_objective("obj_fun")
print("New objective value:", totaldist.value())

x = ampl.get_variable("x")
df = x.get_values().to_pandas()
df.to_csv("Relaxation Result.csv")


