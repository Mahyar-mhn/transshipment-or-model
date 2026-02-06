
% =========================================
% Supply Chain Optimization Model - Part 2
% (Corrected & Stable Version)
% =========================================

% -------- Parameters --------
int: n_ports;            % Number of ports
int: n_inventories;      % Number of candidate inventories
int: n_stores;           % Number of stores

int: min_inv;            % Minimum open inventories
int: max_inv;            % Maximum open inventories
int: min_distance;       % Minimum distance between inventories
int: shortage_penalty;   % Penalty per unit of unmet demand

array[1..n_ports] of int: supply;                         % Supply at ports
array[1..n_stores] of int: demand;                        % Demand at stores
array[1..n_inventories] of int: inv_setup_cost;           % Setup cost
array[1..n_inventories] of int: inv_capacity;             % Inventory capacity

array[1..n_ports, 1..n_inventories] of int: cost_port_inv;
array[1..n_inventories, 1..n_stores] of int: cost_inv_store;
array[1..n_inventories, 1..n_inventories] of int: inv_dist;

% -------- Decision Variables --------
array[1..n_inventories] of var bool: open_inv;

array[1..n_ports, 1..n_inventories] of var 0..100000: flow_port_inv;
array[1..n_inventories, 1..n_stores] of var 0..100000: flow_inv_store;

array[1..n_stores] of var 0..100000: shortage;

% -------- Constraints --------

% 1. Inventory count bounds
constraint sum(open_inv) >= min_inv;
constraint sum(open_inv) <= max_inv;

% 2. Supply limits at ports
constraint forall(p in 1..n_ports)(
    sum(i in 1..n_inventories)(flow_port_inv[p,i]) <= supply[p]
);

% 3. Demand satisfaction (allowing shortage)
constraint forall(s in 1..n_stores)(
    sum(i in 1..n_inventories)(flow_inv_store[i,s]) + shortage[s] = demand[s]
);

% 4. Inventory capacity (only if open)
constraint forall(i in 1..n_inventories)(
    sum(p in 1..n_ports)(flow_port_inv[p,i])
    <= inv_capacity[i] * bool2int(open_inv[i])
);

% 5. Flow conservation at inventories
constraint forall(i in 1..n_inventories)(
    sum(p in 1..n_ports)(flow_port_inv[p,i])
    =
    sum(s in 1..n_stores)(flow_inv_store[i,s])
);

% 6. Force open inventories to actually ship
constraint forall(i in 1..n_inventories)(
    sum(s in 1..n_stores)(flow_inv_store[i,s]) >= bool2int(open_inv[i])
);

% 7. Minimum distance between open inventories
constraint forall(i in 1..n_inventories, j in i+1..n_inventories)(
    (open_inv[i] /\ open_inv[j]) -> (inv_dist[i,j] >= min_distance)
);

% 8. Block unreachable transport arcs
constraint forall(p in 1..n_ports, i in 1..n_inventories)(
    cost_port_inv[p,i] >= 999999 -> flow_port_inv[p,i] = 0
);

constraint forall(i in 1..n_inventories, s in 1..n_stores)(
    cost_inv_store[i,s] >= 999999 -> flow_inv_store[i,s] = 0
);

% 9. Global feasibility (supply must cover served demand)
constraint
    sum(p in 1..n_ports)(supply[p])
    >=
    sum(s in 1..n_stores)(demand[s] - shortage[s]);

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

var int: total_penalty_cost =
    sum(s in 1..n_stores)(shortage[s] * shortage_penalty);

var int: total_cost =
    total_setup_cost + total_transport_cost + total_penalty_cost;

solve minimize total_cost;

% -------- Output --------
output [
    "Total Cost: ", show(total_cost), "\n",
    "Setup Cost: ", show(total_setup_cost), "\n",
    "Transport Cost: ", show(total_transport_cost), "\n",
    "Penalty Cost: ", show(total_penalty_cost), "\n",
    "Number of Inventories: ", show(sum(open_inv)), "\n",
    "Open Inventories: ",
        show([i | i in 1..n_inventories where open_inv[i]]), "\n",
    "Total Shortage: ", show(sum(shortage)), "\n"
];
