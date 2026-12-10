# Wolf and Moose on Isle Royale

**Haoyang Li** · Student ID `02594840`

Modelling and Simulation coursework on how moose carrying capacity and the form of predation affect wolf and moose populations. The simulations compare linear and saturating predation.

## Run the notebooks

Download the repository and open the `.nb` files in Wolfram Mathematica. Keep the CSV files in the same folder. Evaluate the input cells from top to bottom.

| Figure | Notebook |
| --- | --- |
| 1 · Historical populations | [Wolf and moose data](Figure_1_Wolf_Moose_Populations.nb) |
| 2 · Logistic growth | [Numerical verification](Figure_2_Logistic_Verification.nb) |
| 3A · Carrying capacity | [Capacity comparison](Figure_3A_K_Comparison.nb) |
| 3B · Predation models | [Model comparison](Figure_3B_Model_Comparison.nb) |
| 4 · Population trajectories | [Phase portraits](Figure_4_Phase_Portraits.nb) |
| 5 · Carrying-capacity sweep | [Parameter sweep](Figure_5_K_Sweep.nb) |

## Data and results

Figure 1 uses [wolf_moose_annual.csv](wolf_moose_annual.csv), based on [U.S. National Park Service population estimates](https://www.nps.gov/isro/learn/nature/wolf-moose-populations.htm). Figure 5 exports the sweep statistics. The [sensitivity results](Sensitivity_Ensemble_Stats.csv) record how changing initial populations and wolf mortality affects the simulated outcomes.
