module Generator3

import IO;
import Set;
import List;
import AST;
import Syntax;
import String;

import Parser;
import Implode;

str generator3(cast) {
    ast = implode(cast);
    rVal = 
        "Info of the planning DepartmentABC
        'All Persons:
	    '       <for (person <- {name | /personTasks(name, _) := ast }) {><person>
        '       <}>
        'All actions of tasks:
        '======
        '        <printTaskWithDuration(ast)>
        '=====
        'Other way of listing all tasks:
        '        <printTaskWithoutDuration(ast)>
        '";
    return rVal;
}

str printTaskWithDuration(ast) {
    list[str] rVal = [];
    // guardamos también prio en la lista
    for (<a, prio, d> <- [ <action, prio, duration> | /task(action, prio, duration) := ast ]) {
        rVal += "<printAction(a)> <prio> <printDuration(d)>";
    }
    return intercalate(" &\n", rVal);
}

str printTaskWithoutDuration(ast) {
    list[str] rVal = [];
    // guardamos action y prio (sin duration)
    for (<a, prio> <- { <action, prio> | /task(action, prio, _) := ast }) {
        rVal += "<printAction(a)> <prio>";
    }
    return intercalate(" ,\n", rVal);
}


str printAction(action) {
    if (/lunchAction(location)  := action)  return "Lunch at location <location>";
    if (/meetingAction(topic)   := action)  return "Meeting with topic <replaceAll(topic, "\"", "")>";
    if (/paperAction(report)    := action)  return "Paper for journal <report>";
    if (/paymentAction(amount)  := action)  return "Pay <amount> Euro";
    return "Unknown action!";
}

str printDuration(duration) {
    if (/duration(dl, unit) := duration) {
        str u = "";
        if (/minute() := unit) u = "m";
        if (/hour()   := unit) u = "h";
        if (/day()    := unit) u = "d";
        if (/week()   := unit) u = "w";
        return "with duration: <dl> <u>";
    }
    return "";
}