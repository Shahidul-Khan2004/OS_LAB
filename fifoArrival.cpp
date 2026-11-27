#include <bits/stdc++.h>

using namespace std;

struct Process
{
    int id, bt, wt, tat;
};

int comp(Process a, Process b) {
    return a.id < b.id;
}

int main()
{
    int n;
    cin >> n;
    vector<Process> p(n);
    for (int i = 0; i < n; i++)
    {
        p[i].id = i + 1;
        cin >> p[i].bt;
    }
    // TODO 1:
    // Compute waiting time for each process.

    // TODO 2:
    // Compute turnaround time for each process .
    sort(p.begin(), p.end(), comp);

    int time = 0;
    for (int i = 0; i < n; i++) {
        p[i].wt = time;
        time += p[i].bt;
        p[i].tat = time;
    }
    // TODO 3:
    // Calculate average waiting time and
    // average turnaround time .
    int total_waiting_time = 0;
    int total_tat = 0;
    for (int i = 0; i < n; i++) {
        total_tat += p[i].tat;
        total_waiting_time += p[i].wt;
    }
    cout << "AVG WT: " << total_waiting_time / (float) n << endl;
    cout << "AVG TAT: " << total_tat / (float) n << endl;
    // TODO 4:
    // Print the scheduling table.
    cout << "\nPID\tAT\tBT\tCT\tTAT\tWT\n";
    for (int i = 0; i < n; i++) {
        cout << p[i].id << " \t"
        << "0" << " \t"
        << p[i].bt << " \t"
        << p[i].tat << " \t"
        << p[i].tat << " \t"
        << p[i].wt << endl;
    }
    // TODO 5:
    // Draw the Gantt Chart .
    cout << "\nGantt Chart" << endl;
    cout << "|";
    for (int i = 0; i < n; i++) {
        cout << "  P" << i + 1 << "  |";
    }
    cout << endl;
    cout << "0      ";
    for (int i = 0; i < n; i++) {
        cout << p[i].tat << setw(7);
    }
    cout << endl;

    return 0;
}