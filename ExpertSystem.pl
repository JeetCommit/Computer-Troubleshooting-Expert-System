:- dynamic symptom/1.

diagnose(power_issue) :-
    symptom(no_power),
    symptom(no_display).

diagnose(cooling_problem) :-
    symptom(overheating),
    symptom(noisy_fan).

diagnose(storage_problem) :-
    symptom(slow_system),
    symptom(low_disk_space).

diagnose(network_problem) :-
    symptom(wifi_not_working),
    symptom(adapter_detected).

diagnose(battery_problem) :-
    symptom(fast_battery_drain),
    symptom(poor_battery_health).

show_diagnosis(Problem) :-
    format('Possible Problem: ~w~n', [Problem]),
    recommendation(Problem, Solution),
    format('Recommended Solution: ~w~n', [Solution]).

clear_symptoms :-
    retractall(symptom(_)),
    format('All symptoms have been cleared.~n').

recommendation(power_issue, 'Check the power cable, charger, battery and power supply.').

recommendation(cooling_problem, 'Clean the cooling vents and fan and ensure proper ventilation.').

recommendation(storage_problem, 'Free disk space by removing unnecessary files and programs.').

recommendation(network_problem, 'Restart the network adapter and check the Wi-Fi configuration.').

recommendation(battery_problem, 'Check battery health and consider replacing the battery if required.').

start :-
    format('=================================~n'),
    format('COMPUTER TROUBLESHOOTING EXPERT SYSTEM~n'),
    format('=================================~n'),
    format('Knowledge Base Loaded Successfully.~n'),
    format('Use assertz(symptom(...)) to enter symptoms.~n'),
    format('Use diagnose(X) to identify the problem.~n'),
    format('Use show_diagnosis(X) to display the solution.~n'),
    format('=================================~n').

