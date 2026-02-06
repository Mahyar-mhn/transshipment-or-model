
% =========================================
% Supply Chain Optimization Model - BONUS
% Single-Assignment Version (No capacity, no shortages)
% =========================================

% -------- Parameters --------
int: n_ports;
int: n_inventories;
int: n_stores;

int: min_inv;
int: max_inv;
int: min_distance;

array[1..n_ports] of int: supply;
array[1..n_stores] of int: demand;
array[1..n_inventories] of int: inv_setup_cost;

array[1..n_ports, 1..n_inventories] of int: cost_port_inv;
array[1..n_inventories, 1..n_stores] of int: cost_inv_store;
array[1..n_inventories, 1..n_inventories] of int: inv_dist;

int: BIG_M = 1000000;

% -------- Decision Variables --------
array[1..n_inventories] of var bool: open_inv;

array[1..n_ports, 1..n_inventories] of var bool: assign_port_inv;
array[1..n_inventories, 1..n_stores] of var bool: assign_inv_store;

array[1..n_ports, 1..n_inventories] of var 0..BIG_M: flow_port_inv;
array[1..n_inventories, 1..n_stores] of var 0..BIG_M: flow_inv_store;

% -------- Constraints --------

% 1. Inventory count bounds
constraint sum(open_inv) >= min_inv;
constraint sum(open_inv) <= max_inv;

% 2. Each port ships to exactly ONE inventory
constraint forall(p in 1..n_ports)(
    sum(i in 1..n_inventories)(assign_port_inv[p,i]) = 1
);

% 3. Each store is served by exactly ONE inventory
constraint forall(s in 1..n_stores)(
    sum(i in 1..n_inventories)(assign_inv_store[i,s]) = 1
);

% 4. Assignments only allowed to open inventories
constraint forall(p in 1..n_ports, i in 1..n_inventories)(
    assign_port_inv[p,i] <= open_inv[i]
);

constraint forall(i in 1..n_inventories, s in 1..n_stores)(
    assign_inv_store[i,s] <= open_inv[i]
);

% 5. Flow enforcement (no splitting)
constraint forall(p in 1..n_ports, i in 1..n_inventories)(
    flow_port_inv[p,i] = supply[p] * assign_port_inv[p,i]
);

constraint forall(i in 1..n_inventories, s in 1..n_stores)(
    flow_inv_store[i,s] = demand[s] * assign_inv_store[i,s]
);

% 6. Flow conservation at inventories
constraint forall(i in 1..n_inventories)(
    sum(p in 1..n_ports)(flow_port_inv[p,i])
    =
    sum(s in 1..n_stores)(flow_inv_store[i,s])
);

% 7. Minimum distance between open inventories
constraint forall(i in 1..n_inventories, j in i+1..n_inventories)(
    (open_inv[i] /\ open_inv[j]) -> (inv_dist[i,j] >= min_distance)
);

% 8. Block unreachable arcs
constraint forall(p in 1..n_ports, i in 1..n_inventories)(
    cost_port_inv[p,i] >= 999999 -> assign_port_inv[p,i] = 0
);

constraint forall(i in 1..n_inventories, s in 1..n_stores)(
    cost_inv_store[i,s] >= 999999 -> assign_inv_store[i,s] = 0
);

% -------- Objective --------
var int: total_setup_cost =
    sum(i in 1..n_inventories)(bool2int(open_inv[i]) * inv_setup_cost[i]);

var int: total_transport_cost =
    sum(p in 1..n_ports, i in 1..n_inventories)(
        flow_port_inv[p,i] * cost_port_inv[p,i]
    )
    +
    sum(i in 1..n_inventories, s in 1..n_stores)(
        flow_inv_store[i,s] * cost_inv_store[i,s]
    );

var int: total_cost =
    total_setup_cost + total_transport_cost;

solve minimize total_cost;

% -------- Output --------
output [
    "Total Cost: ", show(total_cost), "\n",
    "Setup Cost: ", show(total_setup_cost), "\n",
    "Transport Cost: ", show(total_transport_cost), "\n",
    "Open Inventories: ",
        show([i | i in 1..n_inventories where open_inv[i]]), "\n"
];
